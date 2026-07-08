import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fruit_app/cart_page.dart';
import 'package:fruit_app/colors.dart';
import 'package:fruit_app/model.dart';
import 'package:fruit_app/product_item.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> items = [
    "assets/banners/Slider 1.png",
    "assets/banners/Slider 2.png",
    "assets/banners/Slider 3.png",
  ];

  List<CategoryModel> category = [
    CategoryModel(
      name: "Fruits",
      image: "assets/category/fruits.png",
    ),
    CategoryModel(
      name: "Milk & egg",
      image: "assets/category/egg.png",
    ),
    CategoryModel(
      name: "Beverages",
      image: "assets/category/bavergas.png",
    ),
    CategoryModel(
      name: "Laundry",
      image: "assets/category/luandry.png",
    ),
  ];

  List<ProductModel> product = [
    ProductModel(
      name: "Banana",
      image: "assets/fruits/banana.png",
      price: "3.99",
      rate: "4.8",
      rateCount: "287",
    ),
    ProductModel(
      name: "Lemon",
      image: "assets/fruits/lemmon.png",
      price: "3.99",
      rate: "4.8",
      rateCount: "287",
    ),
    ProductModel(
      name: "Orange",
      image: "assets/fruits/Orange.png",
      price: "3.99",
      rate: "4.8",
      rateCount: "287",
    ),
    ProductModel(
      name: "Pepper",
      image: "assets/fruits/papper.png",
      price: "3.99",
      rate: "4.8",
      rateCount: "28",
    ),
  ];

  List<CartItem> cartItems = [];

  void addToCart(ProductModel product) {
    setState(() {
      final existingItem = cartItems.firstWhere(
            (item) => item.product.name == product.name,
        orElse: () => CartItem(product: product, quantity: 0),
      );

      if (existingItem.quantity > 0) {
        existingItem.quantity++;
      } else {
        cartItems.add(CartItem(product: product));
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${product.name} added to cart'),
          backgroundColor: AppColors.primary,
          duration: const Duration(seconds: 2),
          action: SnackBarAction(
            label: 'VIEW CART',
            textColor: Colors.white,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartPage(
                    cartItems: cartItems,
                    onUpdateQuantity: updateCartItem,
                    onRemoveItem: removeFromCart,
                  ),
                ),
              );
            },
          ),
        ),
      );
    });
  }

  void updateCartItem(CartItem updatedItem) {
    setState(() {});
  }

  void removeFromCart(CartItem itemToRemove) {
    setState(() {
      cartItems.removeWhere((item) => item.product.name == itemToRemove.product.name);
    });
  }

  int get cartItemCount {
    return cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const SizedBox.shrink(),
        leadingWidth: 0,
        title: Row(
          children: [
            SvgPicture.asset("assets/icons/motor.svg"),
            const SizedBox(width: 10),
            const Text(
              "61 Hopper street..",
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.keyboard_arrow_down_rounded, size: 35),
            const Spacer(),
            Stack(
              children: [
                IconButton(
                  icon: SvgPicture.asset("assets/icons/basket.svg"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CartPage(
                          cartItems: cartItems,
                          onUpdateQuantity: updateCartItem,
                          onRemoveItem: removeFromCart,
                        ),
                      ),
                    );
                  },
                ),
                if (cartItemCount > 0)
                  Positioned(
                    right: 5,
                    top: 5,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: Center(
                        child: Text(
                          cartItemCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// SLIDER
            CarouselSlider.builder(
              itemCount: items.length,
              itemBuilder: (context, index, realIndex) {
                return Image.asset(
                  items[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                );
              },
              options: CarouselOptions(
                height: 200,
                aspectRatio: 1,
                viewportFraction: 1,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: false,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                autoPlayAnimationDuration: const Duration(seconds: 3),
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                enlargeFactor: 0.6,
                scrollDirection: Axis.horizontal,
              ),
            ),

            /// CATEGORY
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(category.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.all(9.0),
                    child: Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Center(
                            child: Image.asset(
                              category[index].image,
                              width: 65,
                              height: 65,
                            ),
                          ),
                        ),
                        const SizedBox(height: 9),
                        Text(
                          category[index].name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 20),

            /// FRUITS SECTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0),
              child: Row(
                children: [
                  const Text(
                    "Fruits",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  const Spacer(),
                  Text(
                    "See All",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(product.length, (index) {
                  final item = product[index];
                  return GestureDetector(
                    onTap: () => addToCart(item),
                    child: ProductItem(
                      image: item.image,
                      name: item.name,
                      rate: item.rate,
                      rateCount: item.rateCount,
                      price: item.price,
                      onTap: () => addToCart(item),
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}