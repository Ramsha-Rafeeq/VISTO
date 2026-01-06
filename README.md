# flutter_application_1

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.



# VISTO - Local Vendor Price & Product Management App

VISTO is a **Flutter-based application** designed to help vendors manage their products and allow users to explore verified vendors in their city. The project currently supports **Flutter Web**, and stores data locally with plans for cloud integration in the future.

---

## Features

### Vendor Side
- **Vendor Registration:** Vendors can register by providing their name, contact, location, category, and upload a profile/shop image.
- **Vendor Dashboard:** After registration, vendors can access a dashboard with options:
  - **My Products:** List, add, and manage their products with images (supports Flutter Web images as well).
  - **Map of Vendors:** Placeholder for showing vendor locations on a map (to be implemented in future updates).

### Product Management
- Vendors can add products with:
  - Product name
  - Price
  - Image upload (Web and Mobile supported)
- Products are listed in a clean, interactive interface.

### Technology Stack
- **Flutter:** For cross-platform development
- **Packages Used:**
  - `flutter`
  - `cupertino_icons: ^1.0.8`
  - `http: ^1.1.0`
  - `flutter_tts: ^3.8.5`
  - `speech_to_text: ^6.6.0`
  - `shared_preferences: ^2.1.1`
  - `confetti: ^0.7.0`
  - `image_picker: ^0.8.7+5`
  - `google_maps_flutter: ^2.3.0` (for future map integration)

> Note: Initially tried using **OpenAI API and Google AI API**, but could not integrate due to paid restrictions.

### Project Structure


