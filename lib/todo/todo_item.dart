class TodoItem {
  final String title;
  final bool isDone;

  TodoItem({required this.title, this.isDone = false});

  TodoItem copyWith({String? title, bool? isDone}) {
    return TodoItem(
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
    );
  }
}