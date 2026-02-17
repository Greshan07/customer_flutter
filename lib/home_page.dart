import 'package:flutter/material.dart';
import 'order_type_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedCategory = 'Men';

  // Define dress styles for each category (all available collections)
  final Map<String, List<Map<String, String>>> dressStyles = {
    'Men': [
      {
        'name': 'Shirt',
        'category': 'Top Wear',
        'image': 'assets/images/MEN/shirt/1.jpg',
      },
      {
        'name': 'Blazer',
        'category': 'Formal',
        'image': 'assets/images/MEN/blazer/1.jpg',
      },
      {
        'name': 'Kurtha',
        'category': 'Traditional',
        'image': 'assets/images/MEN/kurtha/1.jpg',
      },
      {
        'name': 'Kurtha Pyjama',
        'category': 'Traditional',
        'image': 'assets/images/MEN/kurtha pyjama/1.jpg',
      },
      {
        'name': 'Pants Trousers',
        'category': 'Bottom Wear',
        'image': 'assets/images/MEN/pants_trousers/1.jpg',
      },
      {
        'name': 'Pathani Suit',
        'category': 'Traditional',
        'image': 'assets/images/MEN/pathani suit/1.jpg',
      },
      {
        'name': 'Sherwani',
        'category': 'Traditional',
        'image': 'assets/images/MEN/sherwani/1.jpg',
      },
    ],
    'Women': [
      {
        'name': 'Anarkali',
        'category': 'Traditional',
        'image': 'assets/images/WOMEN/anarkali/1.jpg',
      },
      {
        'name': 'Blouse',
        'category': 'Top Wear',
        'image': 'assets/images/WOMEN/blouse/1.jpg',
      },
      {
        'name': 'Co-ord Set',
        'category': 'Contemporary',
        'image': 'assets/images/WOMEN/co_ord set/1.jpg',
      },
      {
        'name': 'Dress',
        'category': 'Full Body',
        'image': 'assets/images/WOMEN/dress/1.jpg',
      },
      {
        'name': 'Gown',
        'category': 'Formal',
        'image': 'assets/images/WOMEN/gown/1.jpg',
      },
      {
        'name': 'Jumpsuit',
        'category': 'Contemporary',
        'image': 'assets/images/WOMEN/jumpsuit/1.jpg',
      },
      {
        'name': 'Kurti',
        'category': 'Traditional',
        'image': 'assets/images/WOMEN/kurthi/1.jpg',
      },
      {
        'name': 'Lehenga Choli',
        'category': 'Traditional',
        'image': 'assets/images/WOMEN/lehenga choli/1.jpg',
      },
      {
        'name': 'Pants Trousers',
        'category': 'Bottom Wear',
        'image': 'assets/images/WOMEN/pants_trousers/1.jpg',
      },
      {
        'name': 'Salwar',
        'category': 'Traditional',
        'image': 'assets/images/WOMEN/salwar/1.jpg',
      },
      {
        'name': 'Shirt',
        'category': 'Top Wear',
        'image': 'assets/images/WOMEN/shirt/1.jpg',
      },
      {
        'name': 'Skirts',
        'category': 'Bottom Wear',
        'image': 'assets/images/WOMEN/skirts/1.jpg',
      },
      {
        'name': 'Suit',
        'category': 'Traditional',
        'image': 'assets/images/WOMEN/suit/1.jpg',
      },
      {
        'name': 'Tunic',
        'category': 'Top Wear',
        'image': 'assets/images/WOMEN/tunic/1.jpg',
      },
    ],
    'Kids': [
      {
        'name': 'Dress',
        'category': 'Full Body',
        'image': 'assets/images/KIDS/dress/1.jpg',
      },
      {
        'name': 'Ethnic Set',
        'category': 'Traditional',
        'image': 'assets/images/KIDS/ethnic set/1.jpg',
      },
      {
        'name': 'Ghagra',
        'category': 'Traditional',
        'image': 'assets/images/KIDS/ghagra/1.jpg',
      },
      {
        'name': 'Gown',
        'category': 'Formal',
        'image': 'assets/images/KIDS/gown/1.jpg',
      },
      {
        'name': 'Kurtha',
        'category': 'Traditional',
        'image': 'assets/images/KIDS/kurtha/1.jpg',
      },
      {
        'name': 'Pants',
        'category': 'Bottom Wear',
        'image': 'assets/images/KIDS/pants/1.jpg',
      },
      {
        'name': 'Shirt',
        'category': 'Top Wear',
        'image': 'assets/images/KIDS/shirt/1.jpg',
      },
      {
        'name': 'Shorts',
        'category': 'Casual',
        'image': 'assets/images/KIDS/shorts/1.jpg',
      },
      {
        'name': 'Skirts',
        'category': 'Bottom Wear',
        'image': 'assets/images/KIDS/skirts/1.jpg',
      },
      {
        'name': 'Suit',
        'category': 'Formal',
        'image': 'assets/images/KIDS/suit/1.jpg',
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5E6D3),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5E6D3),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFF7A1F1F)),
          onPressed: () {},
        ),
        title: Center(
          child: ClipOval(
            child: Image.asset(
              'assets/images/metaia_logo.png',
              width: 40,
              height: 40,
              fit: BoxFit.cover,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_outlined,
              color: Color(0xFF7A1F1F),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Logo
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF7A1F1F),
                          width: 2,
                        ),
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/metaia_logo.png',
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Welcome Text
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Welcome to METAIA!',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF7A1F1F),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Your journey begins here',
                            style: TextStyle(
                              fontSize: 12,
                              color: const Color(0xFF7A1F1F).withOpacity(0.7),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Experience the finest in royal tailoring.',
                            style: TextStyle(
                              fontSize: 11,
                              color: const Color(0xFF7A1F1F).withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Category Tabs
              Row(
                children: [
                  _buildCategoryTab('Men', Icons.person),
                  const SizedBox(width: 12),
                  _buildCategoryTab('Women', Icons.person_outline),
                  const SizedBox(width: 12),
                  _buildCategoryTab('Kids', Icons.child_care),
                ],
              ),
              const SizedBox(height: 24),
              // Collection Title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "$selectedCategory's Collection",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF7A1F1F),
                    ),
                  ),
                  const Icon(
                    Icons.content_cut,
                    color: Color(0xFFD4A521),
                    size: 24,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Dress Styles Grid (3 columns like React)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 0.75,
                ),
                itemCount: dressStyles[selectedCategory]?.length ?? 0,
                itemBuilder: (context, index) {
                  final style = dressStyles[selectedCategory]![index];
                  return _buildDressStyleCard(style['name']!, style['image']!);
                },
              ),
              const SizedBox(height: 100), // Add bottom padding
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTab(String title, IconData icon) {
    bool isSelected = selectedCategory == title;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedCategory = title;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            gradient: isSelected
                ? const LinearGradient(
                    colors: [Color(0xFF7A1F1F), Color(0xFF5A1515)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
            color: isSelected ? null : Colors.white.withOpacity(0.5),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : const Color(0xFF7A1F1F),
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : const Color(0xFF7A1F1F),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDressStyleCard(String name, String imagePath) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                OrderTypePage(category: selectedCategory, styleName: name),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.8),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFD4A521).withOpacity(0.3),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(10),
                ),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    print('Image error for: $imagePath');
                    return Container(
                      color: const Color(0xFFF5F5F5),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.checkroom,
                            size: 30,
                            color: Color(0xFFD4A521),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              child: Text(
                name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF7A1F1F),
                  height: 1.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
