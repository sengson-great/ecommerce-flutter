import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isDemo;
  final Color primaryColor;
  final VoidCallback onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    required this.isDemo,
    required this.primaryColor,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _cardDecoration,
      child: _cardBody,
    );
  }

  BoxDecoration get _cardDecoration {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.04),
          blurRadius: 15,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }

  Widget get _cardBody {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _imageSection,
        _infoSection,
      ],
    );
  }

  Widget get _imageSection {
    return Expanded(
      child: Stack(
        children: [
          _productImage,
          _ratingBadge,
        ],
      ),
    );
  }

  Widget get _productImage {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: Image.network(
        product.imageUrl,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          color: Colors.grey[100],
          child: const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
        ),
      ),
    );
  }

  Widget get _ratingBadge {
    return Positioned(
      top: 10,
      right: 10,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.star, color: Colors.amber, size: 14),
          ],
        ),
      ),
    );
  }

  Widget get _infoSection {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _nameLabel,
          _descriptionLabel,
         const SizedBox(height: 4),
          _priceRow,
        ],
      ),
    );
  }

  Widget get _nameLabel {
    return Text(
      product.name,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1E293B),
      ),
    );
  }

  Widget get _descriptionLabel {
    return Text(
      product.description,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 11,
        color: Colors.grey[600],
        height: 1.3,
      ),
    );
  }

  Widget get _priceRow {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _priceText,
        _actionButton,
      ],
    );
  }

  Widget get _priceText {
    return Text(
      '\$${product.price.toStringAsFixed(2)}',
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: Color(0xFF0F172A),
      ),
    );
  }

  Widget get _actionButton {
    if (isDemo) {
      return Container(
        height: 32,
        width: 32,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.lock_outline,
          color: Colors.grey,
          size: 16,
        ),
      );
    }

    return Material(
      color: primaryColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onAddToCart,
        borderRadius: BorderRadius.circular(16),
        child: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(
            Icons.add_shopping_cart,
            color: Colors.white,
            size: 18,
          ),
        ),
      ),
    );
  }
}
