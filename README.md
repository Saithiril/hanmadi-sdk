# HanmadiSdk

Swift SDK с медиатором и базовыми моделями, которые можно переиспользовать в других проектах.

## Установка (Swift Package Manager)

Добавьте зависимость:
```swift
.package(url: "https://github.com/<org>/hanmadi-sdk.git", from: "1.0.0")
```

Подключите продукт:
```swift
.product(name: "HanmadiSdk", package: "hanmadi-sdk")
```

## Пример использования Mediator

### 1. Определяем запрос и обработчик
```swift
import Vapor
import HanmadiSdk

struct GetProfileQuery: Content {
    let profileId: UUID
}

struct ProfileResponse: Content {
    let id: UUID
    let name: String
}

final class GetProfileQueryHandler: RequestHandler {
    func handle(_ request: GetProfileQuery, on req: Request) async throws -> ProfileResponse {
        return ProfileResponse(id: request.profileId, name: "Demo")
    }
}
```

### 2. Регистрируем handler и отправляем запрос
```swift
import Vapor
import HanmadiSdk

let mediator = Mediator()
mediator.register(AnyRequestHandler(GetProfileQueryHandler()))

func getProfile(req: Request) async throws -> ProfileResponse {
    let query = GetProfileQuery(profileId: UUID())
    return try await mediator.send(query, on: req)
}
```

## Состав SDK
- `Mediator` и базовые типы для запросов/обработчиков
- `Models` (ApplicationError, Result)
