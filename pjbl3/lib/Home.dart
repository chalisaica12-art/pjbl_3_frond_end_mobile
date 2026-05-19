import 'package:flutter/material.dart';
import 'Detail.dart';
import 'Kategori.dart'; 
import 'Profile.dart';  

class Home extends StatefulWidget {
  const Home ({super.key});

  @override
  State<Home> createState() => _HomePageState();
}

class _HomePageState extends State<Home> {
  int _selectedIndex = 0; 

  Map<String, bool> likedItems = {};
  final TextEditingController searchController = TextEditingController();
  List<Map<String, String>> filteredItems = [];
  bool showSearchResults = false;

  final PageController _pageController = PageController();
  int _currentBannerPage = 0;
  final List<String> bannerImages = [
    "assets/gambar/ban1.jpeg",
    "assets/gambar/ban2.jpeg",
    "assets/gambar/ban3.jpeg",
  ];

  List<Map<String, String>> allItems = [];

  @override
  void initState() {
    super.initState();
    allItems = [...popularQuiz, ...categories];
    filteredItems = popularQuiz; 
    for (var item in allItems) {
      likedItems[item['title']!] = false;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    searchController.dispose();
    super.dispose();
  }

  void _searchItems(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredItems = popularQuiz;
        showSearchResults = false;
      } else {
        showSearchResults = true;
        filteredItems = allItems.where((item) {
          final title = item['title']!.toLowerCase();
          return title.contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  // LOGIKA NAVIGASI: Mengembalikan widget tanpa navbar tambahan
  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _homeContent();
      case 1:
  return Kategori(onBack: () {
    setState(() {
      _selectedIndex = 0; // Mengarahkan kembali ke Tab Home
    });
  },
  );
      case 2:
  return Profile(onBack: () {
    setState(() {
      _selectedIndex = 1; // Balik ke kategori
    });
  },
  );
  default:
  return _homeContent();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDE7E4),
      // Menghindari layout berantakan saat keyboard muncul
      resizeToAvoidBottomInset: false, 
      
      // AppBar hanya muncul di Home
      appBar: _selectedIndex != 0 ? null : AppBar(
        backgroundColor: const Color(0xFFFDE7E4),
        elevation: 0,
        leading: const Padding(
          padding: EdgeInsets.only(left: 19),
          child: CircleAvatar(
            backgroundImage: AssetImage("assets/gambar/profile.png"),
            radius: 40,
          ),
        ),
        title: RichText(
          text: const TextSpan(
            children: [
              TextSpan(text: "Welcome\n", style: TextStyle(fontSize: 12, color: Colors.black, fontWeight: FontWeight.w700)),
              TextSpan(text: "Hello, Michael!", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
            ],
          ),
        ),
        actions: [
  IconButton(
    icon: const Icon(Icons.notifications_outlined, color: Colors.black),
    onPressed: () {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text("Notification"),
          content: const Text("Do you want to enable notifications?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                "No",
                style: TextStyle(color: Colors.black),
              ),
            ),
            TextButton(
              onPressed: () {
                // nanti bisa disimpan (shared pref / firebase)
                Navigator.pop(context);
              },
              child: const Text(
                "Yes",
                style: TextStyle(color: Color(0xff73090D)),
              ),
            ),
          ],
        ),
      );
    },
  ),
],
      ),
      
      body: Stack(
        children: [
          _buildBody(),
          // Custom Navbar diletakkan di dalam Stack agar selalu di paling atas/depan
          Align(
            alignment: Alignment.bottomCenter,
            child: _customBottomNavbar(),
          ),
        ],
      ),
    );
  }

  // Widget Navbar yang sudah diperbaiki agar tidak dobel
  Widget _customBottomNavbar() {
    return Container(
      height: 61,
      color: const Color(0xFF73090D),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navbarItem(Icons.home, 0),
          _navbarItem(Icons.grid_view, 1),
          _navbarItem(Icons.person, 2),
        ],
      ),
    );
  }

  Widget _navbarItem(IconData icon, int index) {
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Icon(
        icon, 
        color: _selectedIndex == index ? Colors.white54 : Colors.white, 
        size: 32,
      ),
    );
  }

  Widget _homeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: TextField(
  controller: searchController,
  onChanged: _searchItems,
  decoration: InputDecoration(
    hintText: "Search...",
    prefixIcon: const Icon(Icons.search, color: Colors.black),

    suffixIcon: searchController.text.isNotEmpty
        ? IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              setState(() {
                searchController.clear();
                _searchItems('');
              });
            },
          )
        : null,

    border: InputBorder.none,
    contentPadding: const EdgeInsets.symmetric(vertical: 16),
  ),
),
          ),
          const SizedBox(height: 20),
          if (!showSearchResults) ...[
            Column(
              children: [
                Container(
                  height: 180,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) => setState(() => _currentBannerPage = index),
                      itemCount: bannerImages.length,
                      itemBuilder: (context, index) => Image.asset(bannerImages[index], fit: BoxFit.cover),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    bannerImages.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 8,
                      width: _currentBannerPage == index ? 20 : 8,
                      decoration: BoxDecoration(
                        color: _currentBannerPage == index ? const Color(0xFF73090D) : Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
          Text(showSearchResults ? "Search Results" : "Popular Quizzes", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredItems.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 0.75,
            ),
            itemBuilder: (context, index) {
              final item = filteredItems[index];
              return QuizCard(
                title: item['title']!,
                image: item['image']!,
                rating: item['rating']!,
                participants: item['participants']!,
                isLiked: likedItems[item['title']!] ?? false,
                onLikeToggle: () => setState(() => likedItems[item['title']!] = !likedItems[item['title']!]!),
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
                          title: item['title']!,
                          image: item['image']!,
                          rating: item['rating']!,
                          participants: item['participants']!.split(' ')[0], 
                          mode: item['mode'] ?? 'Medium',
                          usia: item['age'] ?? '10+',
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
          const SizedBox(height: 100), // Memberi ruang agar tidak tertutup navbar
        ],
      ),
    );
  }
}

// ================= DATA & QUIZCARD (TETAP SAMA) =================
final List<Map<String, String>> popularQuiz = [
  {"title": "Proklamasi Kemerdekaan", "image": "assets/gambar/proklamasi.jpeg", "rating": "4.5k", "participants": "+10 others are playing", "mode": "Medium", "age": "10+"},
  {"title": "Peristiwa Malari", "image": "assets/gambar/malari.jpeg", "rating": "4.3k", "participants": "+8 others are playing", "mode": "Hard", "age": "13+"},
  {"title": "Peristiwa G30S/PKI", "image": "assets/gambar/g30spki.jpeg", "rating": "4.7k", "participants": "+15 others are playing", "mode": "age", "age": "15+"},
  {"title": "Hari Lahir Pancasila", "image": "assets/gambar/haripancasila.png", "rating": "4.6k", "participants": "+12 others are playing", "mode": "Easy", "age": "7+"},
];

final List<Map<String, String>> categories = [
  {"title": "Reformasi 1998", "image": "assets/gambar/reformasi.png", "rating": "4.5k", "participants": "+10 others are playing", "mode": "Hard", "age": "17+"},
  {"title": "Surabaya", "image": "assets/gambar/pertempuransurabaya.jpeg", "rating": "4.7k", "participants": "+15 others are playing", "mode": "Medium", "age": "12+"},
];

class QuizCard extends StatelessWidget {
  final String title;
  final String image;
  final String rating;
  final String participants;
  final bool isLiked;
  final VoidCallback onLikeToggle;
  final VoidCallback onTap;

  const QuizCard({super.key, required this.title, required this.image, required this.rating, required this.participants, required this.isLiked, required this.onLikeToggle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(image, height: 100, width: double.infinity, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, maxLines: 2, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      GestureDetector(onTap: onLikeToggle, child: Icon(isLiked ? Icons.thumb_up : Icons.thumb_up_outlined, size: 14, color: isLiked ? Colors.black : Colors.grey)),
                      const SizedBox(width: 4),
                      Text(rating, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      SizedBox(
                        height: 18, width: 50,
                        child: Stack(
                          children: const [
                            Positioned(left: 0, child: CircleAvatar(radius: 9, backgroundImage: AssetImage("assets/gambar/gam1.png"))),
                            Positioned(left: 10, child: CircleAvatar(radius: 9, backgroundImage: AssetImage("assets/gambar/gam2.png"))),
                            Positioned(left: 20, child: CircleAvatar(radius: 9, backgroundImage: AssetImage("assets/gambar/gam3.png"))),
                            Positioned(left: 30, child: CircleAvatar(radius: 9, backgroundImage: AssetImage("assets/gambar/gam4.png"))),
                          ],
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(child: Text(participants, style: const TextStyle(fontSize: 8.5, color: Colors.grey), overflow: TextOverflow.ellipsis)),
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