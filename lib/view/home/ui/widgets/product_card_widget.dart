import 'package:e_commerce/core/resources/app_colors.dart';
import 'package:e_commerce/view/home/data/product_model.dart';
import 'package:flutter/material.dart';

class ProductCardWidget extends StatelessWidget {
  final ProductModel product;
  final bool isList;
  // إضافة دالة onTap لجعل البطاقة قابلة للنقر
  final VoidCallback onTap;

  const ProductCardWidget({
    super.key,
    required this.product,
    this.isList = false,
    required this.onTap, required void Function() addToCart,
  });

  @override
  Widget build(BuildContext context) {
    // تغليف البطاقة بـ InkWell لتكون قابلة للنقر
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: isList ? 120 : null,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: isList ? listLayout(context) : gridLayout(),
      ),
    );
  }

  Widget listLayout(BuildContext context) {
    // List Layout لعرض: الصورة، الاسم، السعر، التحكم في الكمية
    return Row(
      children: [
        // 1. صورة المنتج
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            bottomLeft: Radius.circular(12),
          ),
          child: Image.network(
            product.thumbnail,
            width: 120,
            height: 120,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 10),

        // 2. التفاصيل (الاسم، السعر)
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // اسم المنتج
                Text(
                  product.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                // السعر
                Text(
                  "\$${product.price}",
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget gridLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(product.thumbnail, fit: BoxFit.cover),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(6),
          decoration: const BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
          ),
          child: Text(
            product.title,
            style: const TextStyle(color: Colors.white, fontSize: 12),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
