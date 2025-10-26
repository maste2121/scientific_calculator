import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:audioplayers/audioplayers.dart';

class MoodCalculatorPage extends StatefulWidget {
  @override
  _MoodCalculatorPageState createState() => _MoodCalculatorPageState();
}

class _MoodCalculatorPageState extends State<MoodCalculatorPage> {
  final TextEditingController _controller = TextEditingController();
  final FlutterTts flutterTts = FlutterTts();
  final AudioPlayer _player = AudioPlayer();
  String moodMessage = '';

  @override
  void initState() {
    super.initState();
    initTts();
  }

  void initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
    await flutterTts.setSpeechRate(0.5);
  }

  void detectMood(String input) async {
    String newMood = '';
    String voiceMessage = '';
    String soundEffect =
        'assets/sounds/video.mp3'; // Make sure this is in /assets

    if (input == "123456") {
      newMood = " You're feeling linear today!";
      voiceMessage = "You are feeling linear today!";
    } else if (input == "112233") {
      newMood = " You like balance and symmetry!";
      voiceMessage = "You like balance and symmetry!";
    } else if (input.length > 10) {
      newMood = " You're a deep thinker!";
      voiceMessage = "You are a deep thinker!";
    } else if (input.isEmpty) {
      newMood = "";
      voiceMessage = "";
    } else {
      newMood = " Just crunching numbers, huh?";
      voiceMessage = "Just crunching numbers, huh?";
    }

    setState(() {
      moodMessage = newMood;
    });

    if (voiceMessage.isNotEmpty) {
      await flutterTts.stop();
      await flutterTts.speak(voiceMessage);
      await _player.play(AssetSource(soundEffect));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    flutterTts.stop();
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("🎭 Mood Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              onChanged: detectMood,
              decoration: InputDecoration(
                labelText: 'Enter a number pattern',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            Text(
              moodMessage,
              style: TextStyle(fontSize: 22, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
