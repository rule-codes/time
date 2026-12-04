import Testing
import Time

private final class LocalReference {
    var value: Int
    init(_ value: Int) { self.value = value }
}

private struct EqualityOnly: Equatable {
    let value: Int
}

private actor EpochReceiver {
    private var epoch: Time.Epoch<LocalReference>?

    func store(_ epoch: sending Time.Epoch<LocalReference>) {
        self.epoch = epoch
    }

    func value() -> Int? { epoch?.reference.value }
}

private func makeLocalEpoch() -> sending Time.Epoch<LocalReference> {
    Time.Epoch(reference: LocalReference(42))
}

private func requireSendable<T: Sendable>(_ value: T) {}

enum `EpochIsolation Tests` {}

extension `EpochIsolation Tests` {
    @Suite struct `Epochs retain their reference ownership` {
        @Test func `local construction does not require transfer or conformances`() {
            let reference = LocalReference(1)
            let epoch = Time.Epoch(reference: reference)
            reference.value = 2
            #expect(epoch.reference === reference)
            #expect(epoch.reference.value == 2)
        }

        @Test func `equality is independent of hashability`() {
            let a = Time.Epoch(reference: EqualityOnly(value: 1))
            let b = Time.Epoch(reference: EqualityOnly(value: 1))
            #expect(a == b)
        }

        @Test func `conditional conformances remain available`() {
            let epoch = Time.Epoch(reference: Time.Instant(secondsSinceUnixEpoch: 0))
            requireSendable(epoch)
            #expect(Set([epoch, epoch]).count == 1)
        }

        @Test func `disconnected non sendable reference can be sent to an actor`() async {
            let receiver = EpochReceiver()
            let epoch = makeLocalEpoch()
            await receiver.store(epoch)
            #expect(await receiver.value() == 42)
        }
    }
}
