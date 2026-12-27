public import Ratio

extension Time.Second: Time.Unit {
    public static let seconds = Ratio<Time.Second, Time.Second>.identity
}
