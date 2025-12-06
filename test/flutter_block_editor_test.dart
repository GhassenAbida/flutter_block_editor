import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_block_editor/flutter_block_editor.dart';

void main() {
  group('NotionEditorController', () {
    test('initializes with default block if empty', () {
      final controller = NotionEditorController();
      expect(controller.blocks.length, 1);
      expect(controller.blocks.first.type, 'text');
    });

    test('initializes with provided blocks', () {
      final blocks = [
        Block(type: 'text', content: {'text': 'Hello'}),
        Block(type: 'image', content: {'url': 'http://example.com/image.png'}),
      ];
      final controller = NotionEditorController(initialBlocks: blocks);
      expect(controller.blocks.length, 2);
      expect(controller.blocks[0].content['text'], 'Hello');
    });

    test('adds block', () {
      final controller = NotionEditorController();
      final newBlock = Block(type: 'text', content: {'text': 'New'});
      controller.addBlock(newBlock);
      expect(controller.blocks.length, 2);
      expect(controller.blocks.last, newBlock);
    });

    test('updates block', () {
      final controller = NotionEditorController();
      final id = controller.blocks.first.id;
      final updatedBlock = controller.blocks.first.copyWith(content: {'text': 'Updated'});
      controller.updateBlock(id, updatedBlock);
      expect(controller.blocks.first.content['text'], 'Updated');
    });

    test('removes block', () {
      final controller = NotionEditorController();
      final block1 = Block(type: 'text', content: {'text': '1'});
      final block2 = Block(type: 'text', content: {'text': '2'});
      controller.addBlock(block1);
      controller.addBlock(block2);
      // Remove default empty block first to be clean, or just ignore it.
      // Default is at index 0.
      controller.removeBlock(controller.blocks.first.id); // removes default
      expect(controller.blocks.length, 2);
      
      controller.removeBlock(block1.id);
      expect(controller.blocks.length, 1);
      expect(controller.blocks.first, block2);
    });
  });

  group('NotionEditor Widget', () {
    testWidgets('renders text blocks', (tester) async {
      final controller = NotionEditorController(initialBlocks: [
        Block(type: 'text', content: {'text': 'Hello World'}),
      ]);
      
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: NotionEditor(
            controller: controller,
            plugins: [TextPlugin()],
          ),
        ),
      ));

      expect(find.text('Hello World'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
    });

    testWidgets('updates controller when typing', (tester) async {
      final controller = NotionEditorController(initialBlocks: [
        Block(type: 'text', content: {'text': ''}),
      ]);
      
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: NotionEditor(
            controller: controller,
            plugins: [TextPlugin()],
          ),
        ),
      ));

      await tester.enterText(find.byType(TextField), 'New Text');
      await tester.pump();

      expect(controller.blocks.first.content['text'], 'New Text');
    });

    testWidgets('renders checklist and updates', (tester) async {
      final controller = NotionEditorController(initialBlocks: [
        Block(type: 'checklist', content: {'text': 'Task 1', 'checked': false}),
      ]);
      
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: NotionEditor(
            controller: controller,
            plugins: [ChecklistPlugin()],
          ),
        ),
      ));

      expect(find.text('Task 1'), findsOneWidget);
      expect(find.byType(Checkbox), findsOneWidget);
      
      await tester.tap(find.byType(Checkbox));
      await tester.pump();
      
      expect(controller.blocks.first.content['checked'], true);
    });

    testWidgets('renders custom widget', (tester) async {
      final controller = NotionEditorController(initialBlocks: [
        Block(type: 'signature'),
      ]);
      
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: NotionEditor(
            controller: controller,
            plugins: [
              WidgetPlugin(
                matcher: 'signature',
                builder: (context) => const Text('Signature Pad'),
              ),
            ],
          ),
        ),
      ));

      expect(find.text('Signature Pad'), findsOneWidget);
    });
  });
}
