# 🧪 Practise Sample Auth with BLoC App

A sample Flutter application demonstrating end-to-end usage of the **BLoC (Business Logic Component)** pattern for state management and clean architecture.

---

## 🚀 Features

- User authentication (login, registration, password update)
- State management using `flutter_bloc`
- Repository pattern for data abstraction
- Form validation and error handling
- Persistent login state with `SharedPreferences`
- Modular folder structure for scalability
- SnackBar feedback for user actions
- Navigation using `go_router`

---

## 🛠️ Key Technologies

- Flutter
- flutter_bloc
- go_router
- shared_preferences
- Firebase (Authentication)

---

## 📁 Project Structure

```bash
lib/
│── blocs/            # BLoC classes (events, states, logic)
│── repository/       # Data layer (Firebase abstraction)
│── core/             # Shared widgets, utilities, constants
│── presentations/    # UI screens (login, register, home)
│── main.dart         # App entry point

```

## ⚙️ How It Works

### 🧠 BLoC Pattern
All business logic is handled inside BLoC classes, keeping UI and logic separate.

### 🗄️ Repository Pattern
Repositories abstract data access, making it easy to:
- Swap data sources
- Write unit tests

### 🔄 State Management
UI reacts to state changes using:
- `BlocBuilder`
- `BlocConsumer`
- `BlocListener`

### 💾 Persistence
Login state is saved locally using `SharedPreferences` and restored on app launch.

### ⚠️ Error Handling
Errors are:
- Displayed using SnackBars
- Cleared after being shown

---

## 🏁 Getting Started

### 1. Clone the Repository
```bash
git clone <your-repo-url>
cd <your-project-folder>
```
### 2. Install Dependencies
```bash
flutter pub get
```
### 3. Run the App
```bash
flutter run
```

### 4. Configure Firebase

Add your Firebase config files:


* google-services.json (Android)
* GoogleService-Info.plist (iOS)


Place them in the respective platform folders.

## 💡 Usage
* Register a new user or log in with existing credentials.
* The app validates input and shows feedback for errors.
* On successful login:
* State is persisted
* User is navigated to the home screen
* All logic and state transitions are handled via BLoC.

## 📂 Folder Highlights
<b>blocs/</b>

Contains AppBloc, authentication events, and states.

<b>repository/</b>

Handles Firebase communication and abstracts data logic.

<b>core/</b>

Shared widgets and utilities (e.g., form fields, buttons).

<b>presentations/</b>

UI screens for login, registration, and home.

## ❓ Why BLoC?
* Promotes separation of concerns
* Improves testability
* Scales well for large applications
* 2Makes state transitions predictable and explicit


