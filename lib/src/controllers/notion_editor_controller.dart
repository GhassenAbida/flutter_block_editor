import 'package:flutter/foundation.dart';
import '../models/block.dart';

class NotionEditorController extends ChangeNotifier {
  List<Block> _blocks = [];
  List<Block> get blocks => List.unmodifiable(_blocks);

  NotionEditorController({List<Block>? initialBlocks}) {
    if (initialBlocks != null) {
      _blocks = List.from(initialBlocks);
    } else {
      _blocks = [Block(type: 'text', content: {'text': ''})];
    }
  }

  void addBlock(Block block, {int? index}) {
    if (index != null && index >= 0 && index <= _blocks.length) {
      _blocks.insert(index, block);
    } else {
      _blocks.add(block);
    }
    notifyListeners();
  }

  void updateBlock(String id, Block newBlock) {
    final index = _blocks.indexWhere((b) => b.id == id);
    if (index != -1) {
      _blocks[index] = newBlock;
      notifyListeners();
    }
  }

  void removeBlock(String id) {
    _blocks.removeWhere((b) => b.id == id);
    if (_blocks.isEmpty) {
       _blocks.add(Block(type: 'text', content: {'text': ''}));
    }
    notifyListeners();
  }
  
  int getBlockIndex(String id) {
    return _blocks.indexWhere((b) => b.id == id);
  }
  
  void insertBlockAfter(String id, Block newBlock) {
    final index = getBlockIndex(id);
    if (index != -1) {
      addBlock(newBlock, index: index + 1);
    } else {
      addBlock(newBlock);
    }
  }
}
