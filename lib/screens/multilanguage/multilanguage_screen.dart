import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class MultiLanguageScreen extends StatefulWidget {
  const MultiLanguageScreen({super.key});

  @override
  State<MultiLanguageScreen> createState() => _MultiLanguageScreenState();
}

class _MultiLanguageScreenState extends State<MultiLanguageScreen> {
  final TextEditingController inputController = TextEditingController();
  final FlutterTts flutterTts = FlutterTts();
  final stt.SpeechToText speech = stt.SpeechToText();

  String fromLanguage = 'English';
  String toLanguage = 'Hindi';

  String nativeText = '';
  String romanText = '';
  bool isListening = false;

  /// 🌍 20 Languages (MyMemory safe)
  final Map<String, String> languageMap = {
    'English': 'en',
    'Hindi': 'hi',
    'Telugu': 'te',
    'Tamil': 'ta',
    'Urdu': 'ur',
    'Arabic': 'ar',
    'French': 'fr',
    'Spanish': 'es',
    'German': 'de',
    'Italian': 'it',
    'Portuguese': 'pt',
    'Russian': 'ru',
    'Chinese': 'zh',
    'Japanese': 'ja',
    'Korean': 'ko',
    'Malayalam': 'ml',
    'Kannada': 'kn',
    'Bengali': 'bn',
    'Punjabi': 'pa',
    'Marathi': 'mr',
  };

  @override
  void initState() {
    super.initState();
    flutterTts.setSpeechRate(0.45);
    flutterTts.setPitch(1.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4FFF2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text('Smart Translator'),
        actions: [
          IconButton(
            icon: Icon(isListening ? Icons.mic_off : Icons.mic),
            onPressed: listenVoice,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// INPUT
            const Text(
              'Enter Text',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: inputController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Type or speak...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// LANG DROPDOWNS
            Row(
              children: [
                Expanded(
                  child: languageDropdown(
                    'From',
                    fromLanguage,
                    (v) => setState(() => fromLanguage = v!),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: languageDropdown(
                    'To',
                    toLanguage,
                    (v) => setState(() => toLanguage = v!),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// TRANSLATE
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.translate),
                label: const Text('Translate'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: translateText,
              ),
            ),

            const SizedBox(height: 24),

            /// OUTPUT
            const Text(
              'Translation',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nativeText.isEmpty ? 'Native translation here' : nativeText,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    romanText.isEmpty ? '' : '($romanText)',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  IconButton(
                    icon: const Icon(Icons.volume_up),
                    onPressed: nativeText.isEmpty
                        ? null
                        : () => speak(nativeText),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🌐 TRANSLATE
  Future<void> translateText() async {
    final text = inputController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      nativeText = 'Translating...';
      romanText = '';
    });

    final source = languageMap[fromLanguage]!;
    final target = languageMap[toLanguage]!;

    final url = Uri.parse(
      'https://api.mymemory.translated.net/get'
      '?q=${Uri.encodeComponent(text)}'
      '&langpair=$source|$target',
    );

    final res = await http.get(url);
    final data = jsonDecode(res.body);
    nativeText = data['responseData']['translatedText'];

    /// Roman readable (translate back to English)
    final romanUrl = Uri.parse(
      'https://api.mymemory.translated.net/get'
      '?q=${Uri.encodeComponent(nativeText)}'
      '&langpair=$target|en',
    );

    final romanRes = await http.get(romanUrl);
    final romanData = jsonDecode(romanRes.body);

    setState(() {
      romanText = romanData['responseData']['translatedText'];
    });
  }

  /// 🔊 SPEAK
  Future<void> speak(String text) async {
    await flutterTts.setLanguage(languageMap[toLanguage]!);
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  /// 🎤 VOICE INPUT
  Future<void> listenVoice() async {
    if (!isListening) {
      final available = await speech.initialize();
      if (available) {
        setState(() => isListening = true);
        speech.listen(
          onResult: (r) {
            setState(() {
              inputController.text = r.recognizedWords;
            });
          },
        );
      }
    } else {
      setState(() => isListening = false);
      speech.stop();
    }
  }

  /// DROPDOWN
  Widget languageDropdown(
    String label,
    String value,
    ValueChanged<String?> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            items: languageMap.keys
                .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
