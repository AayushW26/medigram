class Patient {
  final String? id;
  final String? name;
  final String? age;
  final DateTime createdAt;
  final List<String> symptoms;
  final Map<String, double> vitals;
  final List<String> imagePaths;
  final bool synced;

  Patient({
    this.id,
    this.name,
    this.age,
    DateTime? createdAt,
    this.symptoms = const [],
    this.vitals = const {},
    this.imagePaths = const [],
    this.synced = false,
  }) : createdAt = createdAt ?? DateTime.now();

  Patient copyWith({
    String? id,
    String? name,
    String? age,
    DateTime? createdAt,
    List<String>? symptoms,
    Map<String, double>? vitals,
    List<String>? imagePaths,
    bool? synced,
  }) {
    return Patient(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      createdAt: createdAt ?? this.createdAt,
      symptoms: symptoms ?? this.symptoms,
      vitals: vitals ?? this.vitals,
      imagePaths: imagePaths ?? this.imagePaths,
      synced: synced ?? this.synced,
    );
  }
}
