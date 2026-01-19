import 'package:flutter/material.dart';

class ImportantMessageWidget extends StatelessWidget {
  const ImportantMessageWidget({Key? key}) : super(key: key);

  static const List<String> _englishItems = [
    'Please Verify Your Address Before Placing Your Order.',
    'Parcel opening video is must for return.',
    'Shipping depends on parcel weight minimum 200/',
    'Minimum order value 5000.',
    'User have to pay shipping charges in advance.'
  ];

  static const List<String> _hindiItems = [
    'कृपया अपना पूरा पता ठीक से लिखें ऑर्डर करने से पहले। इसके बाद ऑर्डर करें।',
    'पार्सल वापसी के लिए पार्सल खोलने का वीडियो अनिवार्य है।',
    'शिपिंग पार्सल के वजन पर निर्भर करता है न्यूनतम 200/',
    'न्यूनतम ऑर्डर मूल्य 5000।',
    'उपयोगकर्ता को शिपिंग शुल्क अग्रिम रूप से देना होगा।'
  ];

  Widget _buildNumberedList(List<String> items, TextStyle style) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(items.length, (i) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${i + 1}.',
                  style: style.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              Expanded(child: Text(items[i], style: style)),
            ],
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final englishStyle = TextStyle(
      fontSize: 15,
      color: Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black87,
      height: 1.28,
    );
    final hindiStyle = englishStyle;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'IMPORTANT MESSAGE',
                style: TextStyle(
                  color: Colors.red[700],
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(height: 12),
            _buildNumberedList(_englishItems, englishStyle),
            const SizedBox(height: 16),
            Center(
              child: Text(
                'महत्वपूर्ण संदेश',
                style: TextStyle(
                  color: Colors.red[700],
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            _buildNumberedList(_hindiItems, hindiStyle),
          ],
        ),
      ),
    );
  }
}
