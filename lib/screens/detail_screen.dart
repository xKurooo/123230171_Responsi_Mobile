import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product_model.dart';
import '../models/cart_item_model.dart';
import '../services/cart_service.dart';

class DetailScreen extends StatefulWidget {
  final Product product;
  final String username;

  const DetailScreen({
    super.key,
    required this.product,
    required this.username,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int _quantity = 1;
  int _currentImageIndex = 0;

  void _incrementQty() {
    if (_quantity < widget.product.stock) {
      setState(() => _quantity++);
    }
  }

  void _decrementQty() {
    if (_quantity > 1) {
      setState(() => _quantity--);
    }
  }

  Future<void> _addToCart() async {
    final cartItem = CartItem(
      productId: widget.product.id,
      productTitle: widget.product.title,
      productPrice: widget.product.price,
      productThumbnail: widget.product.thumbnail,
      quantity: _quantity,
      username: widget.username,
      productCategory: widget.product.category,
    );

    await CartService.addToCart(cartItem);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${widget.product.title} ditambahkan ke keranjang!',
            style: GoogleFonts.poppins(fontSize: 13),
          ),
          backgroundColor: const Color(0xFF4CAF50),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 2),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Image header
                SliverAppBar(
                  expandedHeight: 320,
                  pinned: true,
                  backgroundColor: const Color(0xFFF5F5FA),
                  leading: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.arrow_back_rounded, color: Color(0xFF2D2D3A)),
                    ),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      color: const Color(0xFFF5F5FA),
                      child: PageView.builder(
                        itemCount: product.images.length,
                        onPageChanged: (i) => setState(() => _currentImageIndex = i),
                        itemBuilder: (_, i) => Padding(
                          padding: const EdgeInsets.all(40),
                          child: Image.network(
                            product.images[i],
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, size: 80, color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Product details
                SliverToBoxAdapter(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                    ),
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image indicators
                        if (product.images.length > 1)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              product.images.length,
                              (i) => Container(
                                width: _currentImageIndex == i ? 24 : 8,
                                height: 8,
                                margin: const EdgeInsets.symmetric(horizontal: 3),
                                decoration: BoxDecoration(
                                  color: _currentImageIndex == i ? const Color(0xFF6C63FF) : Colors.grey[300],
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                          ),
                        if (product.images.length > 1) const SizedBox(height: 20),

                        // Category & Rating
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: const Color(0xFF6C63FF).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                product.category.toUpperCase(),
                                style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF6C63FF)),
                              ),
                            ),
                            const Spacer(),
                            Icon(Icons.star_rounded, color: Colors.amber[600], size: 18),
                            const SizedBox(width: 4),
                            Text(product.rating.toStringAsFixed(1), style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600)),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Title
                        Text(product.title, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: const Color(0xFF2D2D3A))),
                        const SizedBox(height: 8),

                        // Brand
                        Text('Brand: ${product.brand}', style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[500])),
                        const SizedBox(height: 14),

                        // Price
                        Row(
                          children: [
                            Text('\$${product.discountedPrice.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: const Color(0xFF6C63FF))),
                            const SizedBox(width: 10),
                            Text('\$${product.price.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 15, color: Colors.grey[400], decoration: TextDecoration.lineThrough)),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(color: const Color(0xFFFF6B6B).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
                              child: Text('-${product.discountPercentage.toStringAsFixed(0)}%', style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFFFF6B6B))),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Description
                        Text('Deskripsi', style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, color: const Color(0xFF2D2D3A))),
                        const SizedBox(height: 8),
                        Text(product.description, style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600], height: 1.6)),
                        const SizedBox(height: 20),

                        // Info chips
                        Wrap(
                          spacing: 8, runSpacing: 8,
                          children: [
                            _infoChip(Icons.inventory_2_outlined, 'Stok: ${product.stock}'),
                            _infoChip(Icons.local_shipping_outlined, product.shippingInformation),
                            _infoChip(Icons.verified_user_outlined, product.warrantyInformation),
                            _infoChip(Icons.assignment_return_outlined, product.returnPolicy),
                          ],
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom bar with qty and add to cart
          Container(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 20, offset: const Offset(0, -5))],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  // Quantity selector
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5FA),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        _qtyButton(Icons.remove, _decrementQty, _quantity > 1),
                        SizedBox(
                          width: 40,
                          child: Text('$_quantity', textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
                        ),
                        _qtyButton(Icons.add, _incrementQty, _quantity < product.stock),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),

                  // Add to Cart button
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: _addToCart,
                        icon: const Icon(Icons.shopping_cart_outlined, size: 20),
                        label: Text('Add to Cart', style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6C63FF),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap, bool enabled) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        padding: const EdgeInsets.all(10),
        child: Icon(icon, size: 18, color: enabled ? const Color(0xFF2D2D3A) : Colors.grey[300]),
      ),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5FA),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.grey[600]),
          const SizedBox(width: 6),
          Flexible(child: Text(text, style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey[600]), overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}
