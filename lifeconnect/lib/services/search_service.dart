
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lifeconnect/models/person.dart';

class SearchService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Person>> searchPeople({
    String? name,
    String? memory,
    String? location,
    int? years,
    List<String>? keywords,
  }) async {
    Query query = _firestore.collection('people');

    if (name != null && name.isNotEmpty) {
      query = query.where('name', isEqualTo: name);
    }

    // We will not be using the other fields for now to keep it simple
    
    final snapshot = await query.get();

    return snapshot.docs.map((doc) => Person.fromMap(doc.data() as Map<String, dynamic>)).toList();
  }
}
