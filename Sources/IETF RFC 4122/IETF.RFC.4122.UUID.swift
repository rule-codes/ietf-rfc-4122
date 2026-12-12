import ASCII

extension IETF.RFC.`4122` {

    public struct UUID: Sendable {

        public var bytes:
            (
                UInt8, UInt8, UInt8, UInt8,
                UInt8, UInt8, UInt8, UInt8,
                UInt8, UInt8, UInt8, UInt8,
                UInt8, UInt8, UInt8, UInt8
            )

        public init(
            bytes: (
                UInt8, UInt8, UInt8, UInt8,
                UInt8, UInt8, UInt8, UInt8,
                UInt8, UInt8, UInt8, UInt8,
                UInt8, UInt8, UInt8, UInt8
            )
        ) {
            self.bytes = bytes
        }

        public init(_ string: Swift::String) throws(Error) {
            self = try Self.parse(string)
        }

        public init(_ bytes: [UInt8]) throws(Error) {
            guard bytes.count == 16 else {
                throw .invalidLength
            }
            self.bytes = (
                bytes[0], bytes[1], bytes[2], bytes[3],
                bytes[4], bytes[5], bytes[6], bytes[7],
                bytes[8], bytes[9], bytes[10], bytes[11],
                bytes[12], bytes[13], bytes[14], bytes[15]
            )
        }
    }
}

extension IETF.RFC.`4122`.UUID: Equatable {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        Swift::withUnsafeBytes(of: lhs.bytes) { lhsBuffer in
            Swift::withUnsafeBytes(of: rhs.bytes) { rhsBuffer in
                unsafe lhsBuffer.elementsEqual(rhsBuffer)
            }
        }
    }
}

extension IETF.RFC.`4122`.UUID: Hashable {
    public func hash(into hasher: inout Hasher) {
        Swift::withUnsafeBytes(of: bytes) { buffer in
            unsafe hasher.combine(bytes: buffer)
        }
    }
}

extension IETF.RFC.`4122`.UUID {

    public subscript(index: Ordinal) -> UInt8 {
        get {
            precondition(index < 16, "UUID byte index out of range")
            let offset = Int(bitPattern: index)
            return Swift::withUnsafeBytes(of: bytes) { unsafe $0[offset] }
        }
        set {
            precondition(index < 16, "UUID byte index out of range")
            let offset = Int(bitPattern: index)
            Swift::withUnsafeMutableBytes(of: &bytes) { unsafe $0[offset] = newValue }
        }
    }

    @available(*, deprecated, message: "rewrite: [Ordinal(UInt($0))]")
    @_disfavoredOverload
    public subscript(index: Int) -> UInt8 {
        get {
            precondition(index >= 0 && index < 16, "UUID byte index out of range")
            return self[Ordinal(UInt(index))]
        }
        set {
            precondition(index >= 0 && index < 16, "UUID byte index out of range")
            self[Ordinal(UInt(index))] = newValue
        }
    }

    public var byteArray: [UInt8] {
        Swift::withUnsafeBytes(of: bytes) { unsafe Array($0) }
    }
}

extension IETF.RFC.`4122`.UUID {

    private static func parse(_ string: Swift::String) throws(Error) -> Self {
        let utf8 = string.utf8
        let hyphenated: Bool
        switch utf8.count {
        case 36: hyphenated = true
        case 32: hyphenated = false
        default: throw .invalidLength
        }

        if hyphenated {
            var offset = 0
            for unit in utf8 {
                if Self.isHyphenPosition(offset), unit != ASCII.Code.hyphen.underlying {
                    throw .invalidFormat
                }
                offset += 1
            }
        }

        var high: UInt64 = 0
        var low: UInt64 = 0
        var nibbles = 0
        var offset = 0
        for unit in utf8 {
            defer { offset += 1 }
            if hyphenated, Self.isHyphenPosition(offset) { continue }
            guard let value = ASCII.Hexadecimal.value(ASCII.Code(unit)) else {
                throw .invalidCharacter(character(at: offset, in: string), at: offset)
            }
            if nibbles < 16 {
                high = high << 4 | UInt64(value)
            } else {
                low = low << 4 | UInt64(value)
            }
            nibbles += 1
        }

        return Self(
            bytes: (
                UInt8(truncatingIfNeeded: high >> 56), UInt8(truncatingIfNeeded: high >> 48),
                UInt8(truncatingIfNeeded: high >> 40), UInt8(truncatingIfNeeded: high >> 32),
                UInt8(truncatingIfNeeded: high >> 24), UInt8(truncatingIfNeeded: high >> 16),
                UInt8(truncatingIfNeeded: high >> 8), UInt8(truncatingIfNeeded: high),
                UInt8(truncatingIfNeeded: low >> 56), UInt8(truncatingIfNeeded: low >> 48),
                UInt8(truncatingIfNeeded: low >> 40), UInt8(truncatingIfNeeded: low >> 32),
                UInt8(truncatingIfNeeded: low >> 24), UInt8(truncatingIfNeeded: low >> 16),
                UInt8(truncatingIfNeeded: low >> 8), UInt8(truncatingIfNeeded: low)
            )
        )
    }

    private static func isHyphenPosition(_ offset: Int) -> Bool {
        offset == 8 || offset == 13 || offset == 18 || offset == 23
    }

    private static func character(at offset: Int, in string: Swift::String) -> Character {
        let utf8 = string.utf8
        var iterator = utf8[utf8.index(utf8.startIndex, offsetBy: offset)...].makeIterator()
        var decoder = Unicode.UTF8()
        guard case .scalarValue(let scalar) = decoder.decode(&iterator) else {
            return "\u{FFFD}"
        }
        return Character(scalar)
    }
}
