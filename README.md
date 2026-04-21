# 💳 Flutter Stripe Payment (Full Setup: Android + iOS)

A complete Stripe Payment integration using **Flutter + Payment Sheet + Django backend**.

This repo demonstrates:
- ✅ Flutter Stripe SDK integration
- ✅ Android & iOS configuration


# 📱 App Screenshots

| 🍏 iOS | 🤖 Android |
|--------|------------|
| <img src="https://github.com/user-attachments/assets/ffe13aa1-c175-4bc3-b949-31dfd50bf230" width="320"/> | <img src="https://github.com/user-attachments/assets/54e98b87-2edd-4854-96f1-d8880b67a43a" width="320"/> |


## 🛠 Platform Configuration
### **Add Flutter Official Package**
1.  **Package Url:** `https://pub.dev/packages/flutter_stripe`
```kotlin
    flutter_stripe: ^12.6.0 
```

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
flutter clean -> Clean Project
flutter pub get. -> Re import packages
cd android./ -> Checkout to Android Directory
./gradlew clean -> Clean gradle
cd ..  -> Checkout to Root Directory again
flutter run -> Run flutter App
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
### ENJOY! HAPPY CODING! 🚀