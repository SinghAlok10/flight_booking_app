# Premium Flight Booking App

A high-end, responsive Flutter application for flight searching and booking details, featuring a dark-themed premium aesthetic, custom ticket designs, and robust API integration.

## 🚀 Steps to Run the Project

1.  **Clone the repository:**
    ```bash
    git clone <YOUR_REMOTE_URL>
    cd flight_booking_app
    ```
2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Run the application:**
    ```bash
    flutter run
    ```

---

## 📦 Dependencies Used

This project leverages industry-standard packages to ensure performance, responsiveness, and a premium feel:

*   **State Management:** `provider`
*   **Networking:** `dio` & `dio_smart_retry` (for robust API communication)
*   **Responsiveness:** `flutter_screenutil` (ensures UI consistency across all devices)
*   **UI Components:** 
    *   `shimmer` (for elegant loading skeletons)
    *   `flutter_svg` (to render high-quality vector barcodes)
    *   `cached_network_image` (for optimized image loading and caching)
    *   `barcode_widget` (for on-the-fly ticket code generation)
*   **Utilities:** `intl` (date/time formatting), `shared_preferences` (persistence)

---

## 🧠 Approach & Thought Process

### 1. **Architecture & State Management**
I followed a **Service-Provider-UI** architecture. 
*   **Service Layer (`ApiService`):** Handles raw network requests using Dio, with built-in retry logic and structured error reporting.
*   **Provider Layer (`FlightProvider`):** Manages the application state, including airport search, flight filtering, and booking details. It acts as the "brain" of the app, ensuring data flows correctly between the API and UI.
*   **UI Layer:** Focused on a clean, declarative UI that reacts to provider state changes.

### 2. **UI/UX Design Strategy**
The goal was to create a **"Wow" factor**. I moved away from generic Material components to create a custom design system:
*   **Dark Mode:** Used a deep navy theme (`#0B1020`) for a modern, high-end look.
*   **Ticket Design:** Implemented a custom dashed-line ticket interface in the Details screen to simulate a real-world boarding pass.
*   **Polish:** Added **Shimmer Loading Skeletons** and **Fade-In animations** to make the app feel alive and highly responsive.

### 3. **Resilience & Null Safety**
API data can often be unpredictable. I implemented extensive null-coalescing and fallback logic across all UI components and data models to prevent crashes and ensure the app remains stable even if certain API fields are missing.

---

## ⏱️ Approximate Time Taken
*   **Research & Planning:** 30 mins
*   **Core Logic & API Integration:** 1.5 hours
*   **UI/UX Implementation & Custom Designs:** 2 hours
*   **Stability, Null Safety & Final Polish:** 1 hour
*   **Total:** **~5 Hours**
