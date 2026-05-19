import 'package:flutter/material.dart';
import 'Detail.dart';

class Kategori extends StatefulWidget {
  // Menambahkan fungsi agar bisa berkomunikasi dengan Home.dart
  final VoidCallback onBack; 
  const Kategori({super.key, required this.onBack}); 

  @override
  State<Kategori> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<Kategori> {
  // Track liked state untuk setiap category
  List<bool> likedCategories = [false, false, false, false, false, false, false];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // CUSTOM APP BAR - Desain tetap sama sesuai permintaan
        Container(
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top, left: 8, right: 8),
          color: const Color(0xFFFFDADA),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: widget.onBack, // Tombol panah sekarang memicu kembali ke Home
              ),
              const Text(
                "Category",
                style: TextStyle(
                  color: Colors.black, 
                  fontSize: 20, 
                  fontWeight: FontWeight.bold
                ),
              ),
            ],
          ),
        ),
        
        // BODY GRID - 100% Desain Asli
        Expanded(
          child: Container(
            color: const Color(0xFFFFDADA),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  return CategoryCard(
                    title: categories[index]['title']!,
                    image: categories[index]['image']!,
                    rating: categories[index]['rating']!,
                    participants: categories[index]['participants']!,
                    isLiked: likedCategories[index],
                    onLikeToggle: () {
                      setState(() {
                        likedCategories[index] = !likedCategories[index];
                      });
                    },
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => Padding(
                          padding: const EdgeInsets.only(bottom: 61),
                          child: DraggableScrollableSheet(
                            initialChildSize: 0.5,
                            expand: false,
                            builder: (_, __) => Detail(
                              title: categories[index]['title']!,
                              image: categories[index]['image']!,
                              rating: categories[index]['rating']!,
                              participants: categories[index]['participants']!.split(' ')[0],
                              mode: categories[index]['mode'] ?? 'Medium',
                              usia: categories[index]['age'] ?? '10+',
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// DATA
final List<Map<String, String>> categories = [
  {
    "title": "Peristiwa Reformasi 1998",
    "image": "assets/gambar/reformasi.png",
    "rating": "4.5k",
    "participants": "+10 others are playing",
    "mode": "Hard",
    "age": "15+",
  },
  {
    "title": "Peristiwa Bandung Lautan Api",
    "image": "assets/gambar/bandunglautan.jpeg",
    "rating": "4.3k",
    "participants": "+8 others are playing",
    "mode": "Medium",
    "age": "12+",
  },
  {
    "title": "Pertempuran Surabaya",
    "image": "assets/gambar/pertempuransurabaya.jpeg",
    "rating": "4.7k",
    "participants": "+10 others are playing",
    "mode": "Medium",
    "age": "12+",
  },
  {
    "title": "Konferensi Meja Bundar",
    "image": "assets/gambar/mejabundar.jpeg",
    "rating": "4.6k",
    "participants": "+12 others are playing",
    "mode": "Easy",
    "age": "10+",
  },
  {
    "title": "Candi Prambanan",
    "image": "assets/gambar/perambanan.jpeg",
    "rating": "4.4k",
    "participants": "+10 others are playing",
    "mode": "Easy",
    "age": "7+",
  },
  {
    "title": "Candi Borobudur",
    "image": "assets/gambar/borobudur.jpeg",
    "rating": "4.8k",
    "participants": "+15 others are playing",
    "mode": "Easy",
    "age": "7+",
  },
];

/// CARD WIDGET
class CategoryCard extends StatelessWidget {
  final String title;
  final String image;
  final String rating;
  final String participants;
  final bool isLiked;
  final VoidCallback onLikeToggle;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.title,
    required this.image,
    required this.rating,
    required this.participants,
    required this.isLiked,
    required this.onLikeToggle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  image,
                  height: 100,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold, 
                      fontSize: 12, 
                      height: 1.2
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: onLikeToggle,
                        child: Icon(
                          isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                          size: 14,
                          color: isLiked ? Colors.black : Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        rating, 
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500)
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      SizedBox(
                        height: 18,
                        width: 62,
                        child: Stack(
                          children: const [
                            Positioned(left: 0, child: CircleAvatar(radius: 9, backgroundImage: AssetImage("assets/gambar/gam1.png"))),
                            Positioned(left: 12, child: CircleAvatar(radius: 9, backgroundImage: AssetImage("assets/gambar/gam2.png"))),
                            Positioned(left: 24, child: CircleAvatar(radius: 9, backgroundImage: AssetImage("assets/gambar/gam3.png"))),
                            Positioned(left: 36, child: CircleAvatar(radius: 9, backgroundImage: AssetImage("assets/gambar/gam4.png"))),
                          ],
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          participants,
                          style: TextStyle(fontSize: 8.5, color: Colors.grey[600]),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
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