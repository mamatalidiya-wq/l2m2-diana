import 'package:flutter/material.dart';
import 'package:l2m2/models/product.dart';
import 'package:l2m2/theme/app_colors.dart';

class ProductCard extends StatefulWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  int _count = 0;
  bool _isLiked = false;

  void _add() {
    setState(() {
      _count++;
    });
  }

  void _remove() {
    setState(() {
      if (_count > 0) {
        _count--;
      }
    });
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
  }

  void _showPrice() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Price: ${widget.product.price.toStringAsFixed(2)}сом'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: _showPrice,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    GestureDetector(
                      onDoubleTap: _toggleLike,
                        child: Text(
                          product.emoji,
                          style: const TextStyle(fontSize: 120),
                        ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            product.name,
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${product.price.toStringAsFixed(0)} сом',
                            style: const TextStyle(
                              fontSize: 26,
                              color: AppColors.green,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: _remove,
                              ),
                              Text('$_count'),
                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: _add,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  icon: const Icon(Icons.favorite_border, color: Colors.pink),
                  onPressed: _toggleLike,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
