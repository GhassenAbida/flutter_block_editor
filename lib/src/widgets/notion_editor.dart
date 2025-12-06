import 'package:flutter/material.dart';
import '../controllers/notion_editor_controller.dart';
import '../plugins/editor_plugin.dart';
import '../models/block.dart';

class NotionEditor extends StatefulWidget {
  final NotionEditorController controller;
  final List<EditorPlugin> plugins;

  const NotionEditor({
    Key? key,
    required this.controller,
    required this.plugins,
  }) : super(key: key);

  @override
  _NotionEditorState createState() => _NotionEditorState();
}

class _NotionEditorState extends State<NotionEditor> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_update);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_update);
    super.dispose();
  }

  void _update() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.controller.blocks.length,
      itemBuilder: (context, index) {
        final block = widget.controller.blocks[index];
        final plugin = widget.plugins.firstWhere(
          (p) => p.matches(block),
          orElse: () => _UnsupportedBlockPlugin(),
        );
        return plugin.build(context, block, widget.controller);
      },
    );
  }
}

class _UnsupportedBlockPlugin extends EditorPlugin {
  @override
  bool matches(Block block) => true;

  @override
  Widget build(BuildContext context, Block block, NotionEditorController controller) {
    return Container(
      padding: const EdgeInsets.all(8),
      color: Colors.red.shade100,
      child: Text('Unsupported block type: ${block.type}'),
    );
  }
}
