internal import Dependency
internal import Synchronization

extension IETF.RFC.`4122`.UUID.Generator {

    internal final class Sequences: Sendable {

        // swift-linter:disable:next lock without reason
        // REASON: the dependency lookup that reaches the generators per root is synchronous, so an actor cannot hold them; a Mutex owns the list.
        private let entries = Mutex<[Entry]>([])
    }
}

extension IETF.RFC.`4122`.UUID.Generator.Sequences {

    fileprivate struct Entry: Sendable {
        weak let root: __DependencyContext.Root?
        let generator: IETF.RFC.`4122`.UUID.Generator
    }

    internal func generator(for root: __DependencyContext.Root) -> IETF.RFC.`4122`.UUID.Generator {
        entries.withLock { entries in
            if let entry = entries.first(where: { $0.root === root }) {
                return entry.generator
            }
            entries.removeAll { $0.root == nil }
            let generator = IETF.RFC.`4122`.UUID.Generator.incrementing
            entries.append(Entry(root: root, generator: generator))
            return generator
        }
    }
}
