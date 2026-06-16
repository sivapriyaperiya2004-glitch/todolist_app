

class Todomodel {
  final String title;
  bool isdone;

  Todomodel({
    required this.title,
    this.isdone = false,
  });

  void completed() {
    isdone = !isdone;
  }
}