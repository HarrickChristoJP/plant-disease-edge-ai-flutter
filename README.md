#  Demeter — Plant Disease Detection & Farmer Marketplace

An offline-first Flutter app that detects plant diseases from a photo using an on-device TensorFlow Lite model, then connects farmers to treatment guidance, a community forum, and a produce marketplace — no internet connection required for diagnosis.

---

## Overview

Farmers often can't identify crop disease early enough to save a harvest, and cloud-based diagnosis tools are useless without reliable connectivity. Demeter runs inference **entirely on-device**: point the camera at a leaf, get a disease classification, cause, and treatment plan in seconds, even offline.

Beyond diagnosis, the app also functions as a lightweight community and marketplace platform for farmers to share advice and sell produce.

---

## Features

- 🔍 **Offline disease detection** — TensorFlow Lite model runs locally, classifying 38 disease/healthy states across 10+ crop types (apple, corn, grape, potato, tomato, and more)
- 🌾 **Crop-filtered results** — narrow predictions to a specific crop for more relevant results
- 💊 **Treatment guidance** — cause, recommendation, and fertilizer/fungicide guidance per detected disease
- 👥 **Community page** — farmer discussion and knowledge sharing
- 🛒 **Marketplace** — product listings, cart, checkout, wishlist, and order history for farmers to sell produce directly
- 📊 **Dashboard** — quick actions, weather card, pest control and fertilizer calculator widgets

---

## Tech Stack

| Layer | Technology |
|---|---|
| App framework | Flutter (Dart ≥ 3.0) |
| On-device inference | `tflite_flutter` |
| Image handling | `image`, `image_picker` |
| State management | `provider` |
| Local persistence | `shared_preferences` |
| Platforms | Android, iOS, Web, Windows, macOS, Linux |

---

## Model

- **Input:** 128×128 RGB leaf image
- **Output:** 38-class softmax over crop/disease combinations (PlantVillage-style label set — see `assets/labels.txt`)
- **Runtime:** fully on-device via `tflite_flutter` — no network call required for a diagnosis
- **Format:** `assets/model.tflite`, bundled directly in the app (~25 MB)

<!-- Add your actual training details here before sharing this repo further: base architecture, dataset size/source, train/val split, and validation accuracy -->
_Training details (architecture, dataset, accuracy): TODO — fill in before submitting for review._

---

## Project Structure

```
lib/
├── main.dart                  # App entry point, navigation, providers
├── dashboard.dart             # Home dashboard
├── disease_detection.dart     # Camera/gallery capture + on-device inference
├── community.dart             # Community/forum page
├── market.dart                # Marketplace entry point
├── models/                    # Data models (orders, etc.)
├── services/                  # Cart, wishlist, and product state
├── widgets/                   # Reusable UI: weather card, fertilizer calculator, etc.
└── features/
    └── market/                # Marketplace: screens, models, services, widgets

assets/
├── model.tflite                # Trained TFLite classifier
└── labels.txt                  # Class labels (38 crop/disease combinations)
```

---

## Getting Started

### Prerequisites

- Flutter SDK ≥ 3.0 ([install guide](https://docs.flutter.dev/get-started/install))
- Android Studio / Xcode (for mobile builds) or Chrome (for web)

### Install & run

```bash
git clone https://github.com/HarrickChristoJP/plant-disease-edge-ai-flutter.git
cd plant-disease-edge-ai-flutter

flutter pub get
flutter run
```

To target a specific platform:

```bash
flutter run -d chrome     # Web
flutter run -d windows    # Windows desktop
flutter run -d <device>   # Connected Android/iOS device or emulator
```

### Building a release APK

```bash
flutter build apk --release
```

---

## Known Limitations

Documented honestly so nothing here is a surprise on review:

- **Displayed confidence score is not the model's real output.** Inference runs correctly and the predicted class is genuine, but the confidence percentage shown to the user is currently a randomized placeholder value rather than the model's actual softmax probability. Fix is tracked in [Roadmap](#roadmap).
- **Marketplace "premium" features are scaffolded but not implemented** — wallet, analytics dashboard, notifications, dark mode, and rating widgets exist as empty placeholder files and are not yet wired into the app.
- **Labels are hardcoded in-app** rather than read from `assets/labels.txt` at runtime — the two are currently kept in sync manually.

---

## Roadmap

- [ ] Display the model's actual softmax confidence instead of the placeholder value
- [ ] Load class labels from `assets/labels.txt` at runtime instead of hardcoding them
- [ ] Implement or remove the empty marketplace placeholder screens (wallet, analytics, notifications, dark mode)
- [ ] Add a model card documenting training dataset, architecture, and validation accuracy
- [ ] Add automated widget/unit tests

---

## License

See [LICENSE](./LICENSE) if included, or specify your preferred license here.
