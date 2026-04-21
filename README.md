# 💳 Flutter Stripe Payment (Full Setup: Android + iOS + Backend)

A complete Stripe Payment integration using **Flutter + Payment Sheet + Django backend**.

This repo demonstrates:
- ✅ Flutter Stripe SDK integration
- ✅ Android & iOS configuration

---

## 📱 Demo Screenshots

### Android
![Android Screenshot](./android_screenshot.png)

### iOS
![iOS Screenshot](./ios_screenshot.png)

---


## 🛠 Platform Configuration
### **Android Setup**
Stripe requires `FlutterFragmentActivity` to handle native dialogs and security checks.

1.  **File:** `android/app/src/main/kotlin/.../MainActivity.kt`
    ```kotlin
    import io.flutter.embedding.android.FlutterFragmentActivity
    class MainActivity : FlutterFragmentActivity()
    ```
2.  **File:** `android/app/build.gradle`
    * Set `minSdkVersion 21`

### **iOS Setup**
1.  **File:** `ios/Runner/Info.plist`
    * Add permission for card scanning:
    ```xml
    <key>NSCameraUsageDescription</key>
    <string>Scan cards for easier payment</string>
    ```
2.  **Podfile:** Ensure `platform :ios, '13.0'` is set.

---

## 🚀 Build & Run
Run these commands to ensure a clean environment:

```bash
flutter clean
flutter pub get
cd android && ./gradlew clean && cd ..
flutter run
```
## 🛠 Sample Code Configuration
1.  **File:** `android/app/src/main/main.dart`
```dart
    void main() async {
      WidgetsFlutterBinding.ensureInitialized();
      Stripe.publishableKey = "YOUR_PUBLISABLE_KEY";
      await Stripe.instance.applySettings();
      runApp(const MyApp());
}
```
2. **INSTRUCTION TO USE:** `Use this function to call in any widgets e.g button/text/icon etc`
```dart
Future<void> initPayment() async {
  try {
    // 1. Initialize with Client Secret from Backend
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: const SetupPaymentSheetParameters(
        paymentIntentClientSecret: 'YOUR_CLIENT_SECRET',
        merchantDisplayName: 'My Flutter Store',
        style: ThemeMode.light,
      ),
    );

    // 2. Display the UI
    await Stripe.instance.presentPaymentSheet();

    // 3. Success
    print("Payment Successful!");
  } catch (e) {
    print('Error: $e');
  }
}

```
