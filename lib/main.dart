import 'package:flutter/material.dart';


void main() {
  runApp(const KarnaForgeApp());
}

class KarnaForgeApp extends StatelessWidget {
  const KarnaForgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KarnaForge - Open Source with Courage',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: const LandingPage(),
    );
  }
}

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          Image.asset(
            'web/karna.jpg',
            fit: BoxFit.cover,
          ),
          // Dark overlay
          Container(color: Colors.black.withOpacity(0.6)),
          // Centered content
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Forging Code with Courage, Inspired by generosity of Karna',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'An open source community driven by purpose\nBuilt to empower, share, and uplift through technology',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    // GitHub CTA
                    Column(
                      children: [
                        Text(
                          'Explore our GitHub repositories',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[300]),
                        ),
                        const SizedBox(height: 8),
                        const Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 16,
                          runSpacing: 8,
                          children: [
                            _ActionButton(
                              label: 'GitHub',
                              icon: Icons.code,
                              url: 'https://github.com/Karna-Forge',
                            ),
                            _ActionButton(
                              label: 'Email',
                              icon: Icons.mail_outline,
                              url: 'mailto:contact@karnaforge.dev',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Footer
          Positioned(
            left: 0,
            right: 0,
            bottom: 12,
            child: Center(
              child: Text(
                'Contact: contact@karnaforge.dev',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[400]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final String url;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 20),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[850],
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}
