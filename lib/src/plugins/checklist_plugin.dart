import 'package:flutter/material.dart';
import 'editor_plugin.dart';
import '../models/block.dart';
import '../controllers/notion_editor_controller.dart';

class ChecklistPlugin extends EditorPlugin {
  @override
  bool matches(Block block) => block.type == 'checklist';

  @override
  Widget build(BuildContext context, Block block, NotionEditorController controller) {
    return _ChecklistBlock(block: block, controller: controller);
  }
}

class _ChecklistBlock extends StatefulWidget {
  final Block block;
  final NotionEditorController controller;

  const _ChecklistBlock({Key? key, required this.block, required this.controller}) : super(key: key);

  @override
  _ChecklistBlockState createState() => _ChecklistBlockState();
}

class _ChecklistBlockState extends State<_ChecklistBlock> {
  late TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.block.content['text'] ?? '');
    _textController.addListener(_onChanged);
  }

  @override
  void didUpdateWidget(_ChecklistBlock oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.block.content['text'] != _textController.text) {
       _textController.text = widget.block.content['text'] ?? '';
    }
  }

  void _onChanged() {
    if (widget.block.content['text'] != _textController.text) {
      widget.controller.updateBlock(
        widget.block.id,
        widget.block.copyWith(content: {...widget.block.content, 'text': _textController.text}),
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
    final checked = widget.block.content['checked'] == true;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Checkbox(
            value: checked,
            onChanged: (value) {
              widget.controller.updateBlock(
                widget.block.id,
                widget.block.copyWith(content: {...widget.block.content, 'checked': value}),
              );
            },
          ),
          Expanded(
            child: TextField(
              controller: _textController,
              maxLines: null,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'To-do item',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
