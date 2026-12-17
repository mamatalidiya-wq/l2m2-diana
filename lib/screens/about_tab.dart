import 'package:flutter/material.dart';

class AboutTab extends StatelessWidget {
  const AboutTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _Section(
          titile: "About Us",
          text: "We are a team of passionate developers dedicated to creating amazing apps.",
        ),
        _Section(
          titile: "Our Mission",
          text: "Our mission is to provide the best user experience possible with our innovative solutions.",
        ),
        _Section(
          titile: "Contact Us",
          text: "Feel free to reach out to us at contact@example.com.",
        ),
      ]),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.titile, required this.text});

  final String titile;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.only(top: 20),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, 
    children: [
      Text(
        titile,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 8),
      Text(
        text,
        style: const TextStyle(
          fontSize: 16,
        ),
      ),
    ]),

    );
  }
}
