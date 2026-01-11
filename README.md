# nguyentrinh_erp

NotifyApp

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

lib/
│
├── main.dart              # Entry point
├── app.dart               # Khởi tạo MaterialApp
│
├── core/                  # Thành phần dùng chung
│   ├── api/
│   │   └── api_client.dart
│   ├── routes/
│   │   └── app_routes.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── constants/
│       └── app_constants.dart
│
├── features/              # Chia theo chức năng
│   ├── auth/
│   │   ├── login_screen.dart
│   │   ├── auth_service.dart
│   │   └── user_model.dart
│   │
│   ├── home/
│   │   ├── home_screen.dart
│   │   └── home_widget.dart
│   │
│   └── notification/
│       ├── notification_screen.dart
│       └── notification_service.dart
│
└── widgets/               # Widget dùng chung
    └── custom_button.dart

