import 'package:flutter/widgets.dart';
import '../models/block.dart';
import '../controllers/notion_editor_controller.dart';

abstract class EditorPlugin {
  bool matches(Block block);
  Widget build(BuildContext context, Block block, NotionEditorController controller);
}
