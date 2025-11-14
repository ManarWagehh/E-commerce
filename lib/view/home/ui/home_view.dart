import 'dart:convert';
import 'package:e_commerce/core/resources/app_colors.dart';
import 'package:e_commerce/core/resources/app_icons.dart';
import 'package:e_commerce/core/resources/app_text_styles.dart';
import 'package:e_commerce/view/home/data/category_model.dart';
import 'package:e_commerce/view/home/data/product_model.dart';
import 'package:e_commerce/view/home/ui/cart_view.dart';
import 'package:e_commerce/view/home/ui/product_details.dart';
import 'package:e_commerce/view/home/ui/widgets/custom_container.dart';
import 'package:e_commerce/view/home/ui/widgets/custom_category_widget.dart';
import 'package:e_commerce/view/home/ui/widgets/product_card_widget.dart';
import 'package:e_commerce/view/home/logic/home_cubit.dart';
import 'package:e_commerce/view/home/logic/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

// تم نقل تعريف CartItem إلى CartView أو ملف مشترك (للتوضيح فقط)
class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, required this.quantity});

  Map<String, dynamic> toJson() => {
    'product': product.toJson(),
    'quantity': quantity,
  };

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      product: ProductModel.fromJson(json['product']),
      quantity: json['quantity'],
    );
  }
}

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool isGridView = true;

  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().getAllProducts();
  }

  // ===== إضافة منتج للسلة (يجب أن تحدث حالة العداد أيضاً) =====
  Future<void> addToCart(ProductModel product) async {
    final prefs = await SharedPreferences.getInstance();
    List<CartItem> cartItems = [];

    final jsonString = prefs.getString('cart');
    if (jsonString != null) {
      final List decoded = jsonDecode(jsonString);
      cartItems = decoded.map((e) => CartItem.fromJson(e)).toList();
    }

    final existingIndex = cartItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingIndex >= 0) {
      cartItems[existingIndex].quantity += 1;
    } else {
      cartItems.add(CartItem(product: product, quantity: 1));
    }

    await prefs.setString(
      'cart',
      jsonEncode(cartItems.map((e) => e.toJson()).toList()),
    );

    // تحديث حالة HomeView لكي يعاد قراءة FutureBuilder الخاص بعداد السلة
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Added 1 x ${product.title} to cart")),
    );
  }

  // ===== حساب عدد العناصر في السلة =====
  Future<int> getCartCount() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('cart');
    if (jsonString != null) {
      final List decoded = jsonDecode(jsonString);
      final cartItems = decoded.map((e) => CartItem.fromJson(e)).toList();
      return cartItems.fold<int>(0, (sum, item) => sum + item.quantity);
    }
    return 0;
  }

  // ===== الانتقال لتفاصيل المنتج =====
  void navigateToDetails(ProductModel product, BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailsView(product: product),
      ),
    ).then((_) {
      // تحديث حالة HomeView عند العودة من صفحة التفاصيل (إذا كان قد أضاف منتج)
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();

    return Scaffold(
      backgroundColor: AppColors.greybackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        title: Text("Home", style: AppTextStyles.blackColor18SemiBold),
        actions: [
          FutureBuilder<int>(
            future: getCartCount(),
            builder: (context, snapshot) {
              int cartCount = snapshot.data ?? 0;
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart, color: Colors.black),
                    onPressed: () {
                      // **التعديل هنا:** استخدام .then لتحديث عداد السلة عند العودة
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartView()),
                      ).then((_) {
                        // إعادة تحميل FutureBuilder لـ getCartCount() بتحديث حالة HomeView
                        setState(() {});
                      });
                    },
                  ),
                  if (cartCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          cartCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ===== Search & Top Row (تم حذف جزء مكرر) =====
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(AppIcons.gridlist),
                    SvgPicture.asset(AppIcons.logohome),
                    CircleAvatar(
                      backgroundColor: Colors.grey.shade200,
                      child: ClipOval(
                        child: Image.asset(
                          AppIcons.profile,
                          fit: BoxFit.cover,
                          width: 70,
                          height: 70,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Container(
                  height: 40,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Colors.grey, size: 24),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search any Product..',
                            hintStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: 10,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.mic,
                          color: Colors.grey,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // ===== Filters Row =====
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "All Featured",
                      style: AppTextStyles.blackColor18SemiBold,
                    ),
                    Row(
                      children: [
                        customContainer(
                          text: "Sort",
                          ontap: () {
                            setState(() {
                              isGridView = !isGridView;
                            });
                          },
                          icontype: Icon(
                            isGridView ? Icons.view_list : Icons.grid_view,
                          ),
                        ),
                        const SizedBox(width: 8),
                        customContainer(
                          text: "Filter",
                          ontap: () {},
                          icontype: const Icon(Icons.filter),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // ===== Categories =====
                SizedBox(
                  height: 100,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: defaultCategories.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 5),
                    itemBuilder: (context, index) {
                      return CustomCategoryWidget(
                        category: defaultCategories[index],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),

                // ===== Products =====
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is HomeError) {
                      return Center(child: Text("Error: ${state.error}"));
                    } else if (state is HomeSuccess) {
                      final products = cubit.products;

                      if (isGridView) {
                        return GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                childAspectRatio: 3 / 4,
                              ),
                          itemCount: products.length,
                          itemBuilder: (_, index) {
                            final product = products[index] as ProductModel;
                            return ProductCardWidget(
                              product: product,
                              onTap: () => navigateToDetails(product, context),
                              addToCart: () => addToCart(product),
                            );
                          },
                        );
                      } else {
                        return ListView.separated(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: products.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (_, index) {
                            final product = products[index] as ProductModel;
                            return ProductCardWidget(
                              product: product,
                              isList: true,
                              onTap: () => navigateToDetails(product, context),
                              addToCart: () => addToCart(product),
                            );
                          },
                        );
                      }
                    }
                    return const SizedBox();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
