public enum Result<T: Sendable>: Sendable {
    case success(T)
    case error(ApplicationError)
}
