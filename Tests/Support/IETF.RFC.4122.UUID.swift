extension IETF.RFC.`4122`.UUID {
    public init(fixture text: Swift.String) {
        do throws(Error) {
            try self.init(text)
        } catch {
            preconditionFailure("\(text) is a UUID: \(error)")
        }
    }
}
