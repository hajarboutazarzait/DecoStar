import 'package:decostar/utils/app/components/space.dart';
import 'package:decostar/utils/app/components/text_components.dart';
import 'package:decostar/utils/app/modules/filtre/filtre.dart';
import 'package:decostar/utils/app/modules/panier/view.dart';
import 'package:decostar/utils/app/modules/product/productpage/controller.dart';
import 'package:flutter/material.dart';
import 'package:decostar/utils/Colors.dart';
import 'package:decostar/utils/app/modules/product/product-detail.dart';
import '../../DecorationPage/DecorationPage.dart';
import 'package:decostar/utils/app/modules/category/category.dart';
import 'package:decostar/utils/app/modules/ProfilePage/ProfilePage.dart';
import 'package:decostar/utils/app/modules/authenticate/register.dart';

class Productpage extends StatefulWidget {
  final bool isGuest;
  final String? accessToken;

  const Productpage({super.key, this.isGuest = true, this.accessToken});

  @override
  State<Productpage> createState() => _ProductpageState();
}

class _ProductpageState extends State<Productpage> {
  TextEditingController searchController = TextEditingController();

  List<String> productName = [
    "Égouttoir",
    "Hachoir",
    "Verrerie",
    "Étagère à légumes",
    "Plateau",
    "Rechaudes"
  ];
  List<String> productImg = [
    "assets/images/eg.jpeg",
    "assets/images/hacho.webp",
    "assets/images/Petit Verre À Facettes 0,18l.jpeg",
    "assets/images/eta.jpeg",
    "assets/images/pla.jpeg",
    "assets/images/Son.jpg",
  ];
  List<String> productPrice = [
    "60 MAD",
    "100 MAD",
    "20 MAD",
    "50 MAD",
    "40 MAD",
    "90 MAD"
  ];
  List<String> productRef = [
    "REF01 D40",
    "REF03 D2",
    "REF05 D1",
    "REF02 D1",
    "REF01 D2",
    "REF01 D2"
  ];

  bool isDecoration = false;
  bool isArticleCuisine = false;

  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<String> bannerImages = [
    "assets/images/12.jpg",
    "assets/images/10.jpg",
    "assets/images/6.jpg",
  ];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), _autoScroll);
  }

  void _autoScroll() {
    if (_pageController.hasClients) {
      _currentPage = (_currentPage + 1) % bannerImages.length;
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      Future.delayed(const Duration(seconds: 3), _autoScroll);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: <Widget>[
            // 🔍 Barre de recherche + 🛒 Panier
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                  height: 60,
                  decoration: BoxDecoration(
                    color: grey,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  width: MediaQuery.of(context).size.width / 1.4,
                  child: TextFormField(
                    controller: searchController,
                    decoration: const InputDecoration(
                      suffixIcon: Icon(Icons.search),
                      hintText: "Rechercher",
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                CircleAvatar(
                  backgroundColor: grey,
                  radius: 30,
                  child: IconButton(
                    icon: const Icon(Icons.shopping_cart, size: 30),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Panieer()),
                      );
                    },
                  ),
                ),
              ],
            ),
            h(20),
            // 🧭 Boutons catégorie
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const DecorationPage(),
                          ),
                        );
                        setState(() {
                          isDecoration = true;
                          isArticleCuisine = false;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        height: 40,
                        decoration: BoxDecoration(
                          color: isDecoration ? mainColor : grey,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Center(
                          child: TextComponent(
                            text: "Décoration",
                            color: isDecoration ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                    w(10),
                    InkWell(
                      onTap: () {
                        setState(() {
                          isDecoration = false;
                          isArticleCuisine = true;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        height: 40,
                        decoration: BoxDecoration(
                          color: isArticleCuisine ? mainColor : grey,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Center(
                          child: TextComponent(
                            text: "Articles cuisine",
                            color: isArticleCuisine ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.menu, size: 35),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Filtre()),
                    );
                  },
                ),
              ],
            ),
            h(30),
            // 🖼️ Carrousel
            Container(
              height: 140,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: grey,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: bannerImages.length,
                  itemBuilder: (context, index) {
                    return Image.asset(
                      bannerImages[index],
                      fit: BoxFit.cover,
                    );
                  },
                ),
              ),
            ),
            h(20),
            // 🗂️ Catégories
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextComponent(text: "Categories"),
                TextComponent(text: "Voir tout"),
              ],
            ),
            h(20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  CategoryBox("Égouttoir", context,
                      "assets/images/Égouttoir.jpeg"),
                  CategoryBox("Plateau", context, "assets/images/Plateau.jpg"),
                  CategoryBox("Verrerie", context, "assets/images/Verrerie.jpeg"),
                  CategoryBox("Horloge", context, "assets/images/Horloge.jpeg"),
                  CategoryBox("Hachoir", context, "assets/images/Hachoir.png"),
                  CategoryBox("Corbeille à pain", context,
                      "assets/images/Corbeilleàpain.jpg"),
                  CategoryBox("Couvert de table", context,
                      "assets/images/Couvertdetable.jpg"),
                  CategoryBox("Rechaudes", context,
                      "assets/images/AirFryer.jpeg"),
                  CategoryBox("Étagère à légumes", context,
                      "assets/images/Étagèreàlégumes.jpg"),
                ],
              ),
            ),
            h(20),
            // 🛍️ Tous les produits
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextComponent(text: "Tous les produits"),
              ],
            ),
            h(20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(6, (index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailPage(
                          name: productName[index],
                          image: productImg[index],
                          price: productPrice[index],
                          reference: productRef[index],
                        ),
                      ),
                    );
                  },
                  child: SizedBox(
                    width: (MediaQuery.of(context).size.width / 2) - 20,
                    child: ProductBox(
                      productName[index],
                      productRef[index],
                      productPrice[index],
                      context,
                      productImg[index],
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: mainColor,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: 'Acheter',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Catégories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Panier',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Moi',
          ),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              // Acheter (reste sur la page actuelle)
              break;
            case 2:
              // Panier
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Panieer()),
              );
              break;
            case 3:
              // Profil (Moi)
              if (widget.isGuest) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RegisterPage()),
                );
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfilePage(token: widget.accessToken!),
                  ),
                );
              }
              break;
          }
        },
      ),
    );
  }
}