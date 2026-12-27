internal import Ratio

extension Time.Conversion {
    public enum Error: Swift.Error, Swift.Hashable {
        case zeroFactor
        case negativeFactor
        case overflow
        case inexact
    }
}

extension Time.Conversion.Error {
    internal init<From, To>(_ error: Ratio<From, To>.Error) {
        self = error == .inexact ? .inexact : .overflow
    }
}
