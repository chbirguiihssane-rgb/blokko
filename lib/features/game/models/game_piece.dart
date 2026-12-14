import '../../../core/utils/grid_offset.dart';

/// The five fixed piece shapes defined by the official specification.
enum PieceShape {
  single,
  duo,
  bar,
  square,
  angle,
}

/// Immutable definition of a playable BLOKOO piece with a fixed orientation.
class GamePiece {
  const GamePiece._({
    required this.shape,
    required this.id,
    required this.label,
    required this.offsets,
    required this.rows,
    required this.cols,
  });

  final PieceShape shape;

  /// Identifier for this piece instance (defaults to the canonical shape name).
  final String id;

  final String label;

  /// Occupied cell coordinates relative to the top-left anchor `(0, 0)`.
  final List<GridOffset> offsets;
  final int rows;
  final int cols;

  /// Number of occupied cells in this piece.
  int get cellCount => offsets.length;

  /// Returns the canonical [GamePiece] for [shape], optionally assigning a unique [id].
  factory GamePiece.fromShape(PieceShape shape, {String? id}) {
    final base = switch (shape) {
      PieceShape.single => single,
      PieceShape.duo => duo,
      PieceShape.bar => bar,
      PieceShape.square => square,
      PieceShape.angle => angle,
    };
    return id == null ? base : base.withId(id);
  }

  /// Returns a copy of this piece with a custom instance [id].
  GamePiece withId(String id) {
    return GamePiece._(
      shape: shape,
      id: id,
      label: label,
      offsets: offsets,
      rows: rows,
      cols: cols,
    );
  }

  static const GamePiece single = GamePiece._(
    shape: PieceShape.single,
    id: 'single',
    label: 'Case simple',
    offsets: [GridOffset(0, 0)],
    rows: 1,
    cols: 1,
  );

  static const GamePiece duo = GamePiece._(
    shape: PieceShape.duo,
    id: 'duo',
    label: 'Duo',
    offsets: [GridOffset(0, 0), GridOffset(0, 1)],
    rows: 1,
    cols: 2,
  );

  static const GamePiece bar = GamePiece._(
    shape: PieceShape.bar,
    id: 'bar',
    label: 'Barre',
    offsets: [GridOffset(0, 0), GridOffset(1, 0), GridOffset(2, 0)],
    rows: 3,
    cols: 1,
  );

  static const GamePiece square = GamePiece._(
    shape: PieceShape.square,
    id: 'square',
    label: 'Carré',
    offsets: [
      GridOffset(0, 0),
      GridOffset(0, 1),
      GridOffset(1, 0),
      GridOffset(1, 1),
    ],
    rows: 2,
    cols: 2,
  );

  static const GamePiece angle = GamePiece._(
    shape: PieceShape.angle,
    id: 'angle',
    label: 'Angle',
    offsets: [
      GridOffset(0, 0),
      GridOffset(1, 0),
      GridOffset(1, 1),
    ],
    rows: 2,
    cols: 2,
  );

  /// All five official shapes in specification order.
  static const List<GamePiece> allShapes = [
    single,
    duo,
    bar,
    square,
    angle,
  ];

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GamePiece && other.shape == shape && other.id == id;
  }

  @override
  int get hashCode => Object.hash(shape, id);

  @override
  String toString() => 'GamePiece(shape: $shape, id: $id, cells: $cellCount)';
}
