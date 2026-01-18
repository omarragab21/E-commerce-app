# Flutter E-commerce App - Clean Architecture

A production-ready E-commerce application built with Flutter, following **Clean Architecture** principles and **SOLID** design patterns. This project demonstrates enterprise-grade development practices suitable for large-scale applications.

## 🏗 Architecture

The project is structured using **Feature-first Clean Architecture**, separating concerns into three main layers:

1.  **Presentation Layer**: UI (Widgets) and State Management (BLoC/Cubit). depends on Domain.
2.  **Domain Layer**: Business Logic (Entities, UseCases, Repository Interfaces). Pure Dart, no Flutter dependencies.
3.  **Data Layer**: Data retrieval (API, Local Storage), Models (DTOs), Repository Implementations.

`lib/core` contains shared components like DI, Network Client, Error Handling, and Utilities.

## 🛠 Tech Stack

-   **Flutter**: UI Framework
-   **State Management**: `flutter_bloc` / `cubit`
-   **Dependency Injection**: `get_it`
-   **Networking**: `dio` with interceptors
-   **Routing**: `go_router`
-   **Local Storage**: `hive`
-   **Functional Programming**: `fpdart` (Either type for error handling)
-   **Serialization**: `json_serializable`
-   **Testing**: `flutter_test`, `mocktail`

## 🚀 Features

-   **Authentication**: Login, Register (simulated), Logout.
-   **Products**: Browse products, view details, categories.
-   **Cart**: Add/Remove items, update quantities, persistent storage using Hive.
-   **Orders**: Order history view (mocked).
-   **Profile**: User profile page.

## 📂 Folder Structure

```
lib/
├── core/DI, Network, Routes, Error, UseCase
├── features/
│   ├── auth/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── product/
│   ├── cart/
│   ├── order/
│   └── profile/
├── app.dart
└── main.dart
```

## 🏃‍♂️ How to Run

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/yourusername/ecommerce_app.git
    cd ecommerce_app
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run Code Generation** (if you modified models):
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```

4.  **Run the App**:
    ```bash
    flutter run
    ```

## 🧪 Testing

Run unit tests:
```bash
flutter test
```

## 📝 Design Decisions

-   **Why BLoC?**: Predictable state management, easy to test, and separates business logic from UI effectively.
-   **Why Hive?**: Fast, NoSQL local database suitable for caching products or storing cart items locally.
-   **Why GetIt?**: Simple Service Locator pattern for Dependency Injection, allowing easy mocking in tests.
-   **Why fpdart?**: Functional programming concepts like `Either` make error handling explicit and robust (Result type pattern).
