import 'package:flutter/material.dart';
import 'package:food_app_template/components/categories_items.dart';

final List<Map<String, dynamic>> burgerItems = [
  {
    "id": 7,
    "title": "Classic Beef Burger",
    "price": 6.99,
    "image": "assets/images/item2.png",
    "rating": 4.6,
    "description":
        "Juicy grilled beef patty with lettuce, tomato, onions, and pickles. Topped with melted cheddar cheese and signature sauce. Served on a toasted sesame bun.",
  },
  {
    "id": 8,
    "title": "Cheeseburger Deluxe",
    "price": 7.49,
    "image": "assets/images/burger2.png",
    "rating": 4.7,
    "description":
        "A cheesy delight with double cheddar layers, crispy onions, and tangy pickles. Perfectly grilled patty served with a toasted bun and creamy mayo.",
  },
  {
    "id": 9,
    "title": "BBQ Chicken Burger",
    "price": 7.25,
    "image": "assets/images/burger3.png",
    "rating": 4.5,
    "description":
        "Tender grilled chicken smothered in smoky BBQ sauce. Includes lettuce, red onions, and a slice of cheese. Served with a freshly baked brioche bun.",
  },
  {
    "id": 10,
    "title": "Spicy Zinger Burger",
    "price": 6.80,
    "image": "assets/images/burger4.png",
    "rating": 4.4,
    "description":
        "Crispy fried chicken fillet coated in spicy seasoning. Topped with spicy mayo, lettuce, and jalapeños. A bold choice for heat lovers.",
  },
  {
    "id": 11,
    "title": "Veggie Burger",
    "price": 5.99,
    "image": "assets/images/burger5.png",
    "rating": 4.2,
    "description":
        "A wholesome veggie patty made with beans, corn, and herbs. Served with lettuce, tomato, and a dollop of garlic aioli. A healthy and delicious option.",
  },
  {
    "id": 12,
    "title": "Double Beef Stack",
    "price": 8.50,
    "image": "assets/images/burger6.png",
    "rating": 4.8,
    "description":
        "Two grilled beef patties layered with cheese, crispy bacon, and house sauce. Packed inside a soft, toasted artisan bun. Big on flavor and size.",
  },
];
final List<Map<String, dynamic>> pizzaItems = [
  {
    "id": 23,
    "title": "Margherita Pizza",
    "price": 8.99,
    "image": "assets/images/pizza1.png",
    "rating": 4.5,
    "description":
        "Classic Margherita pizza with tomato base, fresh mozzarella, and basil. Baked with love for a crispy crust and rich flavor.",
  },
  {
    "id": 24,
    "title": "Pepperoni Pizza",
    "price": 9.50,
    "image": "assets/images/pizza2.png",
    "rating": 4.7,
    "description":
        "Loaded with pepperoni slices, mozzarella cheese, and tangy tomato sauce. A bold and spicy choice for pizza lovers.",
  },
];

final List<Map<String, dynamic>> pastaItems = [
  {
    "id": 35,
    "title": "Chicken Alfredo",
    "price": 7.99,
    "image": "assets/images/item3.webp",
    "rating": 4.6,
    "description":
        "Creamy Alfredo sauce with tender chicken over penne pasta. Garnished with parmesan and fresh herbs.",
  },
  {
    "id": 40,
    "title": "Spaghetti Bolognese",
    "price": 8.25,
    "image": "assets/images/pasta2.png",
    "rating": 4.8,
    "description":
        "Rich tomato meat sauce simmered with spices, served on classic spaghetti. A traditional Italian favorite.",
  },
];

final List<Map<String, dynamic>> saladItems = [
  {
    "id": 13,
    "title": "Greek Salad",
    "price": 5.99,
    "image": "assets/images/salad1.png",
    "rating": 4.4,
    "description":
        "Fresh cucumbers, tomatoes, olives, and feta tossed in olive oil. Light, refreshing, and healthy.",
  },
  {
    "id": 14,
    "title": "Caesar Salad",
    "price": 6.25,
    "image": "assets/images/salad2.png",
    "rating": 4.7,
    "description":
        "Romaine lettuce, grilled chicken, parmesan, and croutons with Caesar dressing. A protein-packed classic.",
  },
];

final List<Map<String, dynamic>> dessertItems = [
  {
    "id": 15,
    "title": "Chocolate Cake",
    "price": 5.50,
    "image": "assets/images/item6.png",
    "rating": 4.8,
    "description":
        "Rich and moist chocolate cake topped with creamy frosting and chocolate chips. A sweet indulgence.",
  },
  {
    "id": 16,
    "title": "Vanilla Ice Cream",
    "price": 4.25,
    "image": "assets/images/cream1.png",
    "rating": 4.6,
    "description":
        "Smooth and creamy vanilla ice cream served in a chilled bowl. A perfect treat for warm days.",
  },
];

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  _CategoriesState createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  final List<String> categories = [
    "Pizza",
    "Burger",
    "Pasta",
    "Salad",
    "Dessert",
  ];

  List<Map<String, dynamic>> selectedList = [];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 7.0, right: 7.0),
      child: SizedBox(
        height: 55,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                if (index == 0) {
                  selectedList = pizzaItems;
                } else if (index == 1) {
                  selectedList = burgerItems;
                } else if (index == 2) {
                  selectedList = pastaItems;
                } else if (index == 3) {
                  selectedList = saladItems;
                } else if (index == 4) {
                  selectedList = dessertItems;
                }
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    transitionDuration: Duration(milliseconds: 700),
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        CategoryItems(foodItems: selectedList),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          const begin = Offset(1.0, 0.0); // Slide from right
                          const end = Offset.zero;
                          const curve = Curves.ease;
                          var tween = Tween(
                            begin: begin,
                            end: end,
                          ).chain(CurveTween(curve: curve));
                          return SlideTransition(
                            position: animation.drive(tween),
                            child: child,
                          );
                        },
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 10.0,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(
                          0,
                          3,
                        ), // changes position of shadow
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 5,
                    ),
                    child: Text(
                      categories[index],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
          itemCount: categories.length,
        ),
      ),
    );
  }
}
