public import Dependency

extension __Dependency.Values {

    public var uuid: IETF.RFC.`4122`.UUID.Generator {
        get { self[IETF.RFC.`4122`.UUID.Generator.self] }
        set { self[IETF.RFC.`4122`.UUID.Generator.self] = newValue }
    }
}
