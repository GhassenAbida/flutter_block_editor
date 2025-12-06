import 'package:flutter/widgets.dart';
import 'editor_plugin.dart';
import '../models/block.dart';
import '../controllers/notion_editor_controller.dart';

typedef WidgetBuilder = Widget Function(BuildContext context);

class WidgetPlugin extends EditorPlugin {
  final String matcher;
  final WidgetBuilder builder;

  WidgetPlugin({required this.matcher, required this.builder});

  @override
  bool matches(Block block) => block.type == matcher;

  @override
  Widget build(BuildContext context, Block block, NotionEditorController controller) {
    return builder(context);
  }
}
