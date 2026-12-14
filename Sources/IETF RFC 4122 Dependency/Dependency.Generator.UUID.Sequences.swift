internal import Dependency
internal import Synchronization

extension __DependencyGenerator.UUID {

    internal final class Sequences: Sendable {

        // swift-linter:disable:next lock without reason
        // REASON: the dependency lookup that reaches the generators per root is synchronous, so an actor cannot hold them; a Mutex owns the list.
        private let entries = Mutex<[Entry]>([])
    }
}

extension __DependencyGenerator.UUID.Sequences {

    fileprivate struct Entry: Sendable {
        weak let root: __DependencyContext.Root?
        let generator: __DependencyGenerator.UUID
    }

    internal func generator(for root: __DependencyContext.Root) -> __DependencyGenerator.UUID {
        entries.withLock { entries in
            if let entry = entries.first(where: { $0.root === root }) {
                return entry.generator
            }
            entries.removeAll { $0.root == nil }
            let generator = __DependencyGenerator.UUID.incrementing
            entries.append(Entry(root: root, generator: generator))
            return generator
        }
    }
}
