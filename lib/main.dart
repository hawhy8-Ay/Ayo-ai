import 'package:flutter/material.dart';

void main() {
  runApp(const AyoAI());
}

class AyoAI extends StatelessWidget {
  const AyoAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AYO AI',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF090018),
              Color(0xFF24104A),
              Color(0xFF090018),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),

                const Center(
                  child: Icon(
                    Icons.smart_toy_rounded,
                    size: 85,
                    color: Colors.purpleAccent,
                  ),
                ),

                const SizedBox(height: 25),

                const Center(
                  child: Text(
                    'AYO AI',
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 4,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                const Center(
                  child: Text(
                    'Your Intelligent AI Assistant',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ),

                const SizedBox(height: 60),

                const Text(
                  'Hello, Welcome!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  'What would you like AYO AI to help you with today?',
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 35),

                featureCard(
                  Icons.chat_rounded,
                  'AI Chat',
                  'Ask anything and get answers',
                ),

                featureCard(
                  Icons.image_rounded,
                  'AI Image Generator',
                  'Create beautiful images',
                ),

                featureCard(
                  Icons.mic_rounded,
                  'AI Voice Assistant',
                  'Talk with your AI assistant',
                ),

                featureCard(
                  Icons.edit_document,
                  'AI Writing',
                  'Write letters and documents',
                ),

                const Spacer(),

                const Center(
                  child: Text(
                    'POWERED BY AYO AI',
                    style: TextStyle(
                      color: Colors.white54,
                      letterSpacing: 2,
                      fontSize: 12,
                    ),
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget featureCard(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white24,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 30,
            color: Colors.purpleAccent,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
