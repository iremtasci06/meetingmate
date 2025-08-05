import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:meetingmate/Details/appBar.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';


class RegaudioPage extends StatefulWidget {
  const RegaudioPage({super.key});

  @override
  State<RegaudioPage> createState() => _RegaudioPageState();
}

class _RegaudioPageState extends State<RegaudioPage> {
  FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _isRecorderInitialized = false;
  bool _isRecording = false;
  String? _filePath;
  SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  String _lastWords = '';

  @override
  void initState() {
    super.initState();
    _initializeRecorder();
    _initSpeech();
  }
  void _initSpeech() async {
    _speechEnabled = await _speechToText.initialize();
    setState(() {});
  }
  void _startListening() async {
    await _speechToText.listen(onResult: _onSpeechResult);
    setState(() {});
  }
  void _stopListening() async {
    await _speechToText.stop();
    setState(() {});
  }
  void _onSpeechResult(SpeechRecognitionResult result) {
    setState(() {
      _lastWords = result.recognizedWords;
    });
  }
  Future<void> _initializeRecorder() async {
    await _recorder.openRecorder();
    setState(() {
      _isRecorderInitialized = true;
    });

    var status = await Permission.microphone.request();
    if (!status.isGranted) {
      throw RecordingPermissionException("Mikrofon izni verilmedi");
    }
  }

  Future<void> _startOrStopRecording() async {
    if (!_isRecorderInitialized) return;

    if (_isRecording) {
      await _recorder.stopRecorder();
      setState(() {
        _isRecording = false;
      });
    } else {
      Directory tempDir = await getTemporaryDirectory();
      String path = '${tempDir.path}/recorded.aac';

      await _recorder.startRecorder(
        toFile: path,
        codec: Codec.aacADTS,
      );

      setState(() {
        _filePath = path;
        _isRecording = true;
      });
    }
  }

  @override
  void dispose() {
    _recorder.closeRecorder();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: CustomAppBar(title: 'MeetingMate Audio'),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //speech to text için eklendi
            Text(
              // If listening is active show the recognized words
              _speechToText.isListening
                  ? '$_lastWords'
              // If listening isn't active but could be tell the user
              // how to start it, otherwise indicate that speech
              // recognition is not yet ready or not supported on
              // the target device
                  : _speechEnabled
                  ? 'Tap the microphone to start listening...'
                  : 'Speech not available',
            ),
            Text(
              _isRecording ? 'Kayıt Ediliyor...' : 'Bir Ses Kaydı Başlatın!',
              style: const TextStyle(color: Colors.white, fontSize: 20),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: _startOrStopRecording,
              icon: Icon(_isRecording ? Icons.stop : Icons.mic),
              label: Text(_isRecording ? 'Durdur' : 'Başlat'),
              style: ElevatedButton.styleFrom(
                backgroundColor: _isRecording ? Colors.red : Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
            if (_filePath != null)
              Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: Text(
                  'Kayıt dosyası: ${_filePath!.split('/').last}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:
        // If not yet listening for speech start, otherwise stop
        _speechToText.isNotListening ? _startListening : _stopListening,
        tooltip: 'Listen',
        child: Icon(_speechToText.isNotListening ? Icons.mic_off : Icons.mic),
      ),
    );
  }
}
