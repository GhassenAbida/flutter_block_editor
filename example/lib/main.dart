import 'package:flutter/material.dart';
import 'package:flutter_block_editor/flutter_block_editor.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Block Editor Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const InspectionReportPage(),
    );
  }
}

class InspectionReportPage extends StatefulWidget {
  const InspectionReportPage({super.key});

  @override
  State<InspectionReportPage> createState() => _InspectionReportPageState();
}

class _InspectionReportPageState extends State<InspectionReportPage> {
  late NotionEditorController _controller;

  @override
  void initState() {
    super.initState();
    _controller = NotionEditorController(initialBlocks: [
      Block(
        type: 'text',
        content: {
          'text': 'I arrived at Sector 4 at 09:00 AM. The foundation pouring is delayed.'
        },
      ),
      Block(
        type: 'image',
        content: {
          'url': 'https://picsum.photos/seed/concrete/600/300'
        },
      ),
      Block(
        type: 'text',
        content: {'text': 'Safety Gear Checklist:'},
      ),
      Block(
        type: 'checklist',
        content: {'text': 'Helmet', 'checked': true},
      ),
      Block(
        type: 'checklist',
        content: {'text': 'Boots', 'checked': false},
      ),
      Block(
        type: 'text',
        content: {'text': 'Site Manager Signature:'},
      ),
      Block(
        type: 'signature',
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Field Inspection Report'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              _controller.addBlock(Block(type: 'text', content: {'text': ''}));
            },
          ),
        ],
      ),
      body: NotionEditor(
        controller: _controller,
        plugins: [
          TextPlugin(),
          ImagePlugin(),
          ChecklistPlugin(),
          WidgetPlugin(
            matcher: "signature",
            builder: (context) => const SignaturePad(),
          ),
        ],
      ),
    );
  }
}

class SignaturePad extends StatefulWidget {
  const SignaturePad({super.key});

  @override
  State<SignaturePad> createState() => _SignaturePadState();
}

class _SignaturePadState extends State<SignaturePad> {
  // A real implementation would use CustomPainter to capture strokes.
  // This is a mock UI for demonstration.
  bool _signed = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey.shade50,
      ),
      child: InkWell(
        onTap: () {
          setState(() {
            _signed = !_signed;
          });
        },
        child: Center(
          child: _signed
              ? const Text(
                  'John Doe',
                  style: TextStyle(
                    fontFamily: 'Cursive',
                    fontSize: 32,
                    color: Colors.blue,
                  ),
                )
              : const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.edit, color: Colors.grey),
                    Text('Tap to sign', style: TextStyle(color: Colors.grey)),
                  ],
                ),
        ),
      ),
    );
  }
}
