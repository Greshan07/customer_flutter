import 'package:flutter/material.dart';

class OrderTypePage extends StatelessWidget {
  final String category;
  final String styleName;

  const OrderTypePage({
    super.key,
    required this.category,
    required this.styleName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5E6D3),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFF7A1F1F),
                          size: 24,
                        ),
                        onPressed: () => Navigator.pop(context),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      ClipOval(
                        child: Image.asset(
                          'assets/images/metaia_logo.png',
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 24),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Select Order Type',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF7A1F1F),
                      fontFamily: 'serif',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose the service you need',
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color(0xFF7A1F1F).withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),

            // Content - Centered vertically
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Fresh Stitching Card
                      _buildOrderTypeCard(
                        context: context,
                        title: 'Fresh Stitching',
                        subtitle: 'New garment tailoring from scratch',
                        icon: Icons.content_cut,
                        orderType: 'fresh',
                      ),
                      const SizedBox(height: 16),
                      // Alteration Card
                      _buildOrderTypeCard(
                        context: context,
                        title: 'Alteration',
                        subtitle: 'Modify existing garments',
                        icon: Icons.build,
                        orderType: 'alteration',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderTypeCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required String orderType,
  }) {
    return InkWell(
      onTap: () {
        // TODO: Navigate to next screen with order type
        print('$category - $styleName - $orderType');
      },
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.7),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: const Color(0xFFD4A521).withOpacity(0.3),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon Container
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFF7A1F1F).withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, size: 32, color: const Color(0xFF7A1F1F)),
            ),
            const SizedBox(width: 16),
            // Text Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF7A1F1F),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color(0xFF7A1F1F).withOpacity(0.7),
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
