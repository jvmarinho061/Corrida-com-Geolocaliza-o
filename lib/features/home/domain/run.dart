class Run {
  const Run({
    required this.title,
    required this.startedAt,
    required this.distanceKm,
    required this.duration,
  });

  final String title;
  final DateTime startedAt;
  final double distanceKm;
  final Duration duration;
}
