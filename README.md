# ShujaaPay Dart/Flutter SDK

Official Dart and Flutter SDK for the ShujaaPay B2B payments API.

## Installation
Add the dependency to your `pubspec.yaml`:
```yaml
dependencies:
  shujaapay_sdk:
    git: https://github.com/ShujaaPay/shujaapay-sdk-dart.git
```

## Usage

```dart
import 'package:shujaapay_sdk/shujaapay_sdk.dart';

void main() async {
  final shujaapay = ShujaaPayClient('sk_live_...');
  final session = await shujaapay.createCheckoutSession(
    amount: 45.0,
    currency: 'USD',
    customerEmail: 'alice@example.com',
    redirectUrl: 'https://yourshop.com/callback',
  );
  print('Checkout URL: ${session["checkoutUrl"]}');
}
```
