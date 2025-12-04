import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Postcard App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const PostcardScreen(),
    );
  }
}


class PostcardScreen extends StatelessWidget {
  const PostcardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Postcard'),
      ),
      body: const Center(
        child: PostcardScreen(),
      ),
    );
  }
}
class Postcard extends StatelessWidget {
  const Postcard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Beautiful Sunset",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text("Captured this amazing sunset at the beach. Nature is breathtaking!",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildIconButton(
                      icon: Icons.favorite_border,
                      label: 'Like',
                      onPressed: () {
                        // Handle like action
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Liked!')),
                        );
                      },
                    ),
                    _buildIconButton(
                      icon: Icons.comment_outlined,
                      label: 'Comment',
                      onPressed: () {
                        // Handle comment action
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Comment clicked!')),
                        );
                      },
                    ),
                    _buildIconButton(
                      icon: Icons.share_outlined,
                      label: 'Share',
                      onPressed: () {
                        // Handle share action
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Shared!')),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      label: Text(label),
      style: TextButton.styleFrom(
        foregroundColor: Colors.grey[800],
      ),
    );
  }
}

