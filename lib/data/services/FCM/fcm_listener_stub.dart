class FcmListener {
  static Future<void> init() async {
    // ❌ No FCM on Windows
    // ✅ Keep async to match Android signature
  }
}
