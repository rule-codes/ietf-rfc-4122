extension IETF.RFC.`4122`.UUID {
    public static func random() -> Self {
        unsafe Self.v4 { buffer in
            var generator = SystemRandomNumberGenerator()
            for index in buffer.indices {
                unsafe buffer[index] = generator.next()
            }
        }
    }
}
