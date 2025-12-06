import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

class Block extends Equatable {
  final String id;
  final String type;
  final Map<String, dynamic> content;
  final Map<String, dynamic> metadata;

  Block({
    String? id,
    required this.type,
    this.content = const {},
    this.metadata = const {},
  }) : id = id ?? const Uuid().v4();

  Block copyWith({
    String? type,
    Map<String, dynamic>? content,
    Map<String, dynamic>? metadata,
  }) {
    return Block(
      id: id,
      type: type ?? this.type,
      content: content ?? this.content,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  List<Object?> get props => [id, type, content, metadata];
}
