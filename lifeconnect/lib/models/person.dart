
class Person {
  final String name;
  final String memory;
  final String location;
  final int metSince;

  Person({
    required this.name,
    required this.memory,
    required this.location,
    required this.metSince,
  });

  factory Person.fromMap(Map<String, dynamic> map) {
    return Person(
      name: map['name'] ?? '',
      memory: map['memory'] ?? '',
      location: map['location'] ?? '',
      metSince: map['metSince'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'memory': memory,
      'location': location,
      'metSince': metSince,
    };
  }
}
