import 'package:flutter/material.dart';
import 'editor_plugin.dart';
import '../models/block.dart';
import '../controllers/notion_editor_controller.dart';

class TextPlugin extends EditorPlugin {
  @override
  bool matches(Block block) => block.type == 'text';

  @override
  Widget build(BuildContext context, Block block, NotionEditorController controller) {
    return _TextBlock(block: block, controller: controller);
  }
}

class _TextBlock extends StatefulWidget {
  final Block block;
  final NotionEditorController controller;

  const _TextBlock({Key? key, required this.block, required this.controller}) : super(key: key);

  @override
  _TextBlockState createState() => _TextBlockState();
}

class _TextBlockState extends State<_TextBlock> {
  late TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.block.content['text'] ?? '');
    _textController.addListener(_onChanged);
  }

  @override
  void didUpdateWidget(_TextBlock oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.block.content['text'] != _textController.text) {
       _textController.text = widget.block.content['text'] ?? '';
    }
  }

  void _onChanged() {
    if (widget.block.content['text'] != _textController.text) {
      widget.controller.updateBlock(
        widget.block.id,
        widget.block.copyWith(content: {'text': _textController.text}),
      );
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: TextField(
        controller: _textController,
        maxLines: null,
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: 'Type something...',
        ),
      ),
    );
  }
}
