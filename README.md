📦 JSON-driven UI

UI screens are dynamically created using the provided JSON structure.

Models generated using json_serializable.

🌐 Offline Support

API response is cached locally using shared_preferences.

When the device is offline, cached data is used to render the screen.

🔁 Mock API Call

API calls are mocked when required to simulate real network behavior.

Ensures app functionality without depending on a live backend.

⚡ State Management

Implemented using GetX for simple, fast, and reactive state handling.

🧱 Clean Architecture

Separation of concerns between:

Models

Controllers

Services

UI layers
