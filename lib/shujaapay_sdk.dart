import 'dart:convert';
import 'package:http/http.dart' as http;

class ShujaaPayClient {
  final String apiKey;
  final String baseUrl = 'https://api.shujaapay.me/api/b2b';

  ShujaaPayClient(this.apiKey);

  Future<Map<String, dynamic>> _post(String path, Map<String, dynamic> payload) async {
    final url = Uri.parse(baseUrl + path);
    final response = await http.post(
      url,
      headers: {
        'Authorization': 'Bearer ' + apiKey,
        'Content-Type': 'application/json',
      },
      body: jsonEncode(payload),
    );
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> createCheckoutSession({
    required double amount,
    required String currency,
    required String customerEmail,
    required String redirectUrl,
  }) {
    return _post('/checkouts', {
      'amount': amount,
      'currency': currency,
      'customerEmail': customerEmail,
      'redirectUrl': redirectUrl,
    });
  }

  Future<Map<String, dynamic>> createLedgerAccount({
    required String customerId,
    required String customerName,
    required String currency,
  }) {
    return _post('/ledger/accounts', {
      'customerId': customerId,
      'customerName': customerName,
      'currency': currency,
    });
  }

  Future<Map<String, dynamic>> transferLedgerFunds({
    required String debitAccountId,
    required String creditAccountId,
    required double amount,
  }) {
    return _post('/ledger/transfers', {
      'debitAccountId': debitAccountId,
      'creditAccountId': creditAccountId,
      'amount': amount,
    });
  }

  Future<Map<String, dynamic>> registerPaymentPointer({
    required String customerId,
    required String customerName,
    required String currency,
  }) {
    return _post('/ilp/pointers', {
      'customerId': customerId,
      'customerName': customerName,
      'currency': currency,
    });
  }

  Future<Map<String, dynamic>> createCryptoWallet({
    required String customerId,
    required String customerName,
    required String blockchain,
  }) {
    return _post('/crypto/wallets', {
      'customerId': customerId,
      'customerName': customerName,
      'blockchain': blockchain,
    });
  }

  Future<Map<String, dynamic>> executeStkPushToCrypto({
    required String phoneNumber,
    required double amountKes,
    required String destinationCryptoWalletId,
  }) {
    return _post('/hybrid/cash-in', {
      'phoneNumber': phoneNumber,
      'amountKes': amountKes,
      'destinationCryptoWalletId': destinationCryptoWalletId,
    });
  }
}
