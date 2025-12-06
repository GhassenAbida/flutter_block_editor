import 'package:flutter/material.dart';
import 'editor_plugin.dart';
import '../models/block.dart';
import '../controllers/notion_editor_controller.dart';

class ImagePlugin extends EditorPlugin {
  @override
  bool matches(Block block) => block.type == 'image';

  @override
  Widget build(BuildContext context, Block block, NotionEditorController controller) {
    final url = block.content['url'] as String?;
    if (url == null) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Image.network(
        url,
        errorBuilder: (context, error, stackTrace) => Container(
          height: 100,
          color: Colors.grey.shade300,
          child: const Center(child: Icon(Icons.broken_image)),
        ),
      ),
    );
  }
}
