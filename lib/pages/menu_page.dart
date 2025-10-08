// filepath: lib/pages/menu_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../order/order_cubit.dart';
import '../models/menu.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  // Daftar menu
  List<Menu> get menuList => [
    FoodMenu(
      name: "Nasi Goreng",
      desc: "Nasi goreng spesial dengan telur dan ayam.",
      price: 20000,
      image: "assets/Mieayam.jpeg",
      isAsset: true,
    ),
    FoodMenu(
      name: "Mie Ayam",
      desc: "Mie ayam dengan topping ayam melimpah.",
      price: 18000,
      image: "assets/Mieayam.jpeg",
      isAsset: true,
    ),
    FoodMenu(
      name: "Sate Ayam",
      desc: "Sate ayam dengan bumbu kacang.",
      price: 25000,
      image: "assets/SateAyam.jpeg",
      isAsset: true,
    ),
    FoodMenu(
      name: "Pecel Lele",
      desc: "Lele goreng dengan sambal khas.",
      price: 23000,
      image: "assets/PecelLele.jpeg",
      isAsset: true,
    ),
    DrinkMenu(
      name: "Es Teh Manis",
      desc: "Teh manis dingin segar.",
      price: 7000,
      image: "assets/Esteh.jpeg",
      isAsset: true,
      isCold: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = width > 1200
        ? 5
        : width > 900
        ? 4
        : width > 600
        ? 3
        : 2;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          childAspectRatio: 1.35, // Lebih besar agar card lebih pendek
          crossAxisSpacing: 24,
          mainAxisSpacing: 24,
        ),
        itemCount: menuList.length,
        itemBuilder: (context, i) {
          final menu = menuList[i];
          return _AnimatedMenuCard(menu: menu);
        },
      ),
    );
  }
}

// Widget Card dengan animasi hover & logika Add-to-Cart
class _AnimatedMenuCard extends StatefulWidget {
  final Menu menu;
  const _AnimatedMenuCard({required this.menu});

  @override
  State<_AnimatedMenuCard> createState() => _AnimatedMenuCardState();
}

class _AnimatedMenuCardState extends State<_AnimatedMenuCard> {
  bool _hovering = false;
  int _quantity = 0;

  @override
  Widget build(BuildContext context) {
    final menu = widget.menu;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: _hovering
                  ? Colors.orange.withOpacity(0.25)
                  : Colors.black12,
              blurRadius: _hovering ? 12 : 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8), // Kurangi padding bawah
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Gambar
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: menu.isAsset
                    ? Image.asset(
                        menu.image,
                        height: 90, // Kurangi tinggi gambar
                        width: double.infinity,
                        fit: BoxFit.cover,
                      )
                    : Image.network(
                        menu.image,
                        height: 90,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
              ),
              const SizedBox(height: 8),
              // Nama & Deskripsi
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  children: [
                    Text(
                      menu.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      menu.desc,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              // Harga
              Text(
                "Rp${menu.price}",
                style: const TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 6),
              // Tombol Add / Counter
              Expanded(
                // Pastikan tombol selalu muat di bawah
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: _quantity == 0
                      ? ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                          ),
                          onPressed: () {
                            setState(() => _quantity = 1);
                            context.read<OrderCubit>().addOrder(menu);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "${menu.name} ditambahkan ke keranjang",
                                ),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.shopping_cart_outlined,
                            color: Colors.white,
                            size: 16,
                          ),
                          label: const Text(
                            "Add to Cart",
                            style: TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.remove_circle_outline,
                                color: Colors.orange,
                                size: 20,
                              ),
                              onPressed: () {
                                if (_quantity > 0) {
                                  setState(() => _quantity--);
                                  context.read<OrderCubit>().removeOrder(menu);
                                }
                              },
                            ),
                            Text(
                              '$_quantity',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.add_circle_outline,
                                color: Colors.orange,
                                size: 20,
                              ),
                              onPressed: () {
                                setState(() => _quantity++);
                                context.read<OrderCubit>().addOrder(menu);
                              },
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
