class Controller {
  static List<Map<String, dynamic>> cartItems = [];

  static void addToCart(Map<String, dynamic> item) {
    final existingIndex = cartItems.indexWhere((e) => e['title'] == item['title']);
    if (existingIndex != -1) {
      cartItems[existingIndex]['quantity'] += item['quantity'];
    } else {
      cartItems.add(item);
    }
  }

  static void removeFromCart(int index) {
    cartItems.removeAt(index);
  }

  static double getTotalPrice() {
    return cartItems.fold(0, (sum, item) => sum + item['price'] * item['quantity']);
  }
}
