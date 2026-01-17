# HanmadiSdk

SDK с медиатором и базовыми моделями, которые можно переиспользовать в других проектах.

## Установка (Swift Package Manager)

Добавьте зависимость на репозиторий и подключите продукт `HanmadiSdk` в ваш target.

Пример:
```swift
.package(url: "https://github.com/<org>/<repo>.git", from: "1.0.0")
```

И в target:
```swift
.product(name: "HanmadiSdk", package: "<repo>")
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
        // Здесь любая бизнес-логика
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

## Примечания
- `Mediator` хранит handlers по типу запроса.
- `AnyRequestHandler` используется для стирания типа обработчика.
- Все запросы должны соответствовать `Content` (Vapor), так как медиатор рассчитан на работу в серверном окружении.
