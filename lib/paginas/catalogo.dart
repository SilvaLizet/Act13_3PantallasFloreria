
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import 'detalle.dart';

// ==========================================
// PÁGINA 2: CATÁLOGO
// ==========================================
class PaginaCatalogo extends StatelessWidget {
  const PaginaCatalogo({super.key});

  @override
  Widget build(BuildContext context) {
    const Color colorLila = Color.fromARGB(255, 193, 154, 245);
    bool esWeb = kIsWeb;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: colorLila,
        elevation: 0,
        title: const Text(
          "Aura - Lizet Silva 6º - J",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.person_outline, color: Colors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Enviar a:",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const SelectorChip(
                    iconData: Icons.location_on,
                    text: "Ecatepec de Morelos",
                    iconColor: Colors.black,
                  ),
                  const SizedBox(height: 10),
                  const SelectorChip(
                    iconData: Icons.calendar_today,
                    text: "Miércoles 4 de marzo",
                    iconColor: Colors.black,
                  ),
                  const SizedBox(height: 25),

                  // Título y subtítulo
                  const Text(
                    "Todos",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const Text(
                    "los mejores ramos para cualquier ocasion",
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),

                  const SizedBox(height: 15),

                  // BOTÓN FILTRAR Y ORDENAR
                  SizedBox(
                    height: 40,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.tune,
                        size: 18,
                        color: Colors.black,
                      ),
                      label: const Text(
                        "Filtrar y ordenar",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorLila,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.count(
                crossAxisCount: esWeb ? 4 : 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 0.72,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                children: const [
                  ProductCard(
                    title: "Clásico Ramo Ensueño",
                    price: "699",
                    imageUrl:
                        "https://raw.githubusercontent.com/SilvaLizet/imagenes_floreria_6J_2026/refs/heads/main/ramo.jpg",
                  ),
                  ProductCard(
                    title: "Clásico Arcoiris",
                    price: "899",
                    imageUrl:
                        "https://raw.githubusercontent.com/SilvaLizet/imagenes_floreria_6J_2026/refs/heads/main/arcoiris.jpg",
                  ),
                  ProductCard(
                    title: "Beige and white",
                    price: "1,569",
                    imageUrl:
                    "https://raw.githubusercontent.com/SilvaLizet/imagenes_floreria_6J_2026/refs/heads/main/byw.jpg",
                  ),
                  ProductCard(
                    title: "Esencia",
                    price: "1,949",
                    imageUrl:
                        "https://raw.githubusercontent.com/SilvaLizet/imagenes_floreria_6J_2026/refs/heads/main/eencia.jpg",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// Componentes Auxiliares
class ProductCard extends StatefulWidget {
  final String title, price, imageUrl;
  const ProductCard({
    super.key,
    required this.title,
    required this.price,
    required this.imageUrl,
  });
  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isHovered = false;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/detalle'),
      onHover: (val) => setState(() => isHovered = val),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: isHovered
              ? [
                  const BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      widget.imageUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                  if (isHovered)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text(
                          "ver producto",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                    maxLines: 1,
                  ),
                  Text(
                    "\$${widget.price}.00 MXN",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SelectorChip extends StatelessWidget {
  final IconData iconData;
  final String text;
  final Color iconColor;
  const SelectorChip({
    super.key,
    required this.iconData,
    required this.text,
    required this.iconColor,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(iconData, size: 18, color: iconColor),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(color: Colors.black)),
        ],
      ),
    );
  }
}
