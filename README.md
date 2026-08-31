# 🌾 KrishiDoctor AI (কৃষিডাক্তার এআই)

An AI-powered, bilingual (**Bangla & English**) agricultural assistant built with **Flutter** and **Python**, integrated with the **bdapps (Robi / Airtel)** Carrier Billing, SMS, and USSD ecosystem for Bangladeshi farmers.

---

## ✨ Key Features

- **🔬 AI Leaf & Crop Disease Diagnosis (`scan_screen.dart`, `diagnosis_result_screen.dart`)**  
  Upload or capture a photo of an infected crop leaf to receive instant disease identification, severity assessment, and organic/chemical treatment prescriptions with dosage guidelines.
- **🤖 24/7 Krishi Bondhu AI Voice & Chat Assistant (`ai_chat_screen.dart`, `voice_service.dart`)**  
  Interactive Bangla and English farming assistant with Text-to-Speech (TTS) audio playback for accessible guidance.
- **🧪 Smart Fertilizer Calculator (`fertilizer_calculator_screen.dart`)**  
  Calculates exact fertilizer requirements (Urea, TSP, MOP, etc.) tailored to crop type and land area.
- **📚 Crop Library & Market Prices (`crop_library_screen.dart`, `market_prices_screen.dart`)**  
  Reference guide for major crops, disease prevention, and daily agricultural market prices.
- **🌦️ Agro-Weather Widget (`weather_widget.dart`)**  
  Displays local weather conditions and farming advisories.
- **🌐 Global Bilingual Switcher (`language_selector_button.dart`, `app_translations.dart`)**  
  One-tap toggle between **Bangla (বাং)** and **English (EN)** from the home AppBar, updating all screens and widgets.
- **📲 bdapps Telco Integration (`bdapps_service.dart`, `paywall_screen.dart`, `subscription_manager_screen.dart`)**  
  Supports OTP-based Carrier Billing subscriptions (`APP_140050`), SMS keyword queries (`21213`), and USSD menus for low-connectivity/feature-phone access.

---

## 🗂️ Project Structure

```text
KrishiDoctor AI/
├── assets/
│   └── images/
│       ├── krishi_ai_mascot.jpg
│       └── smart_farm_bg.jpg
├── lib/
│   ├── main.dart
│   ├── core/
│   │   ├── constants/        # Colors, Bangla strings, translations, crop data
│   │   └── theme/            # App theme configuration
│   ├── data/
│   │   ├── models/           # Disease, prescription, market, chat, subscription models
│   │   └── services/         # AI diagnosis, knowledge engine, bdapps, TTS/voice, weather, storage
│   └── presentation/
│       ├── providers/        # State management (chat, diagnosis, language, market, subscription)
│       ├── screens/          # Home, scanner, chat, calculator, library, market, history, bdapps
│       └── widgets/          # AppBackground, language toggle, weather, crop card, prescription
├── server.py                 # Python backend for Flutter Web hosting, TTS, AI chat & bdapps webhooks
└── pubspec.yaml
```

---

## 🛠️ Setup & Running Locally

### 1. Install Flutter Dependencies
```bash
flutter pub get
```

### 2. Run the App (Development)
```bash
flutter run
```

### 3. Build for Web & Serve with Python Backend
```bash
flutter build web --release --no-tree-shake-icons
python server.py
```
The app and API endpoints will be available at `http://localhost:5000`.

---

## 🔌 Backend & bdapps Endpoints (`server.py`)

| Endpoint | Purpose |
| :--- | :--- |
| `/tts` | Bangla & English Text-to-Speech audio generation |
| `/ai_chat` | Krishi Bondhu AI conversational endpoint |
| `/api/bdapps/request_otp` | Initiates bdapps Carrier Billing OTP request |
| `/api/bdapps/verify_otp` | Verifies OTP and activates subscription |
| `/api/sms/receive` | bdapps Mobile-Originated SMS webhook (`21213`) |
| `/api/ussd` | bdapps USSD session handler |
| `/api/subscription/notification` | bdapps subscription & unsubscription callback |

---

## 📄 License
This project was developed for **KrishiDoctor AI**.
