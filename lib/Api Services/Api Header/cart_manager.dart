class CartManager {
  // Singleton instance
  static final CartManager _instance = CartManager._internal();

  // Private constructor
  CartManager._internal();

  // Factory method to get the instance
  factory CartManager() => _instance;

  // Cart count variable
  int _cartCount = 0;

  // Getter for cart count
  int get cartCount => _cartCount;

  // Function to update cart count
  void updateCartCount(int newCount) {
    _cartCount = newCount;

    // Notify listeners about the change
    // You can use a state management solution like Provider or Riverpod
    // or implement your custom listener mechanism.
    // For simplicity, I'm using a print statement here.
    // log('Cart count updated: $_cartCount');
  }
}
