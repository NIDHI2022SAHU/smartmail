
# 📧 Smart Email Templates

**Smart Email Templates** is a cross-platform productivity tool built with Flutter that helps users save, manage, and reuse email formats with customizable fields. It also integrates AI to help compose new emails faster. Whether you're on a PC or mobile, this app simplifies emailing workflows and saves time.

---

## ✨ Features

- 🔖 **Reusable Email Templates**: Save email formats with dynamic fields (e.g., Name, Date, Project Name)
- 🧠 **AI-Assisted Email Writing**: Generate professional emails using built-in AI integration
- 📝 **Editable Fields Before Sending**: Fill or update fields just before sending
- 📤 **One-Click Send via Outlook/Gmail**: Send directly using your email client
- 📇 **Pre-saved CC, Subject, and To**: Automatically populate frequent details
- 📱 **Cross-platform Support**: Use it on mobile or desktop (Flutter-powered)
- 🔐 **Secure User Profiles**: Templates and defaults linked to your profile ID

---

## 🚀 Technologies Used

| Technology     | Purpose                    |
|----------------|----------------------------|
| Flutter        | Mobile + Web App Framework |
| Firebase       | Auth, Firestore (backend)  |
| Vertex AI      | Smart AI Email Suggestions |
| Provider       | State Management           |
| SharedPreferences | Local Defaults           |
| Flutter Web    | For desktop/browser usage  |

---

## 📲 Getting Started

### Prerequisites
- Flutter SDK
- Firebase Project (set up Auth & Firestore)
- Android Studio / VS Code

### Clone & Run
```bash
git clone https://github.com/your-username/smart-email.git
cd smart-email-templates
flutter pub get
flutter run
```

---

## 📁 Project Structure
```
lib/
├── models/
├── screens/
│   ├── home/
│   ├── templates/
│   ├── editor/
│   └── ai_compose/
├── widgets/
├── services/
├── providers/
└── main.dart
```

---

## 🗂️ Screens

- Login / Signup
- Dashboard
- My Templates
- Create/Edit Template
- AI Compose Email
- Preview and Fill Fields
- Send Email
- Settings
- Profile & Saved Defaults

---

## ✅ Future Enhancements

- Outlook & Gmail API Integration
- Template Sharing Among Teams
- Smart Tag Suggestions Based on Context
- Voice Dictation for Email Writing

---

## 📃 License

This project is licensed under the MIT License.
