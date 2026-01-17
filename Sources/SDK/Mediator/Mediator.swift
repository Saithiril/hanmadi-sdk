import Foundation
import Vapor

// Протокол обработчика запроса
public protocol RequestHandler {
    associatedtype RequestType: Content
    associatedtype ResponseType
    func handle(_ request: RequestType, on req: Request) async throws -> ResponseType
}

// Базовый медиатор
public final class Mediator: @unchecked Sendable {
    private var handlers: [String: Any] = [:]

    public func register<R: Content, T>(_ handler: AnyRequestHandler<R, T>) {
        let key = String(describing: R.self)
        print("Registering handler: \(key)")
        handlers[key] = handler
    }

    public func send<R: Content, T>(_ request: R, on req: Request) async throws -> T {
        let key = String(describing: R.self)
        print("Sending request: \(key)")
        guard let handler = handlers[key] as? AnyRequestHandler<R, T> else {
            throw NSError(
                domain: "MediatorError",
                code: 404,
                userInfo: [
                    NSLocalizedDescriptionKey: "No handler registered for request type: \(key)"
                ]
            )
        }
        return try await handler.handle(request, on: req)
    }

    public init() {
        print("Mediator initialized")
    }
}

// Type-erased обёртка для RequestHandler
public final class AnyRequestHandler<R: Content, T>: RequestHandler {
    private let _handle: (R, Request) async throws -> T
    public init<H: RequestHandler>(_ handler: H) where H.RequestType == R, H.ResponseType == T {
        _handle = handler.handle
    }
    public func handle(_ request: R, on req: Request) async throws -> T {
        try await _handle(request, req)
    }
}
