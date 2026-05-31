import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartItemTile extends StatelessWidget {
  final CartItem item;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;

  const CartItemTile({
    super.key,
    required this.item,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: _tileDecoration,
      child: _tileBody,
    );
  }

  BoxDecoration get _tileDecoration {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.02),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  Widget get _tileBody {
    return Row(
      children: [
        _imageSection,
        const SizedBox(width: 12),
        _detailsSection,
        _controlsSection,
      ],
    );
  }

  Widget get _imageSection {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        item.product.imageUrl,
        width: 70,
        height: 70,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: 70,
          height: 70,
          color: Colors.grey[100],
          child: const Icon(Icons.image_not_supported, size: 24, color: Colors.grey),
        ),
      ),
    );
  }

  Widget get _detailsSection {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _productName,
          const SizedBox(height: 4),
          _productPrice,
          const SizedBox(height: 8),
          _productTotalPrice,
        ],
      ),
    );
  }

  Widget get _productName {
    return Text(
      item.product.name,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1E293B),
      ),
    );
  }

  Widget get _productPrice {
    return Text(
      '\$${item.product.price.toStringAsFixed(2)}',
      style: const TextStyle(
        fontSize: 13,
        color: Color(0xFF64748B),
      ),
    );
  }

  Widget get _productTotalPrice {
    return Text(
      'Total: \$${item.totalPrice.toStringAsFixed(2)}',
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w800,
        color: Color(0xFF0F172A),
      ),
    );
  }

  Widget get _controlsSection {
    return Row(
      children: [
        _buildQtyBtn(Icons.remove, onDecrease),
        _quantityText,
        _buildQtyBtn(Icons.add, onIncrease),
        const SizedBox(width: 12),
        _deleteButton,
      ],
    );
  }

  Widget get _quantityText {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Text(
        '${item.quantity}',
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1E293B),
        ),
      ),
    );
  }

  Widget get _deleteButton {
    return IconButton(
      onPressed: onRemove,
      icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 22),
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback onPressed) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(8),
      ),
      child: _qtyButton(icon, onPressed),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onPressed) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: 14, color: const Color(0xFF334155)),
      padding: EdgeInsets.zero,
    );
  }
}
