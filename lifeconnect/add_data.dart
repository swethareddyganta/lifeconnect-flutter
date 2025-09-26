
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:lifeconnect/models/person.dart';

void main() async {
  await Firebase.initializeApp();

  final firestore = FirebaseFirestore.instance;

  final people = [
    Person(name: 'Alice', memory: 'Met at a conference', location: 'New York', metSince: 2),
    Person(name: 'Bob', memory: 'Childhood friend', location: 'London', metSince: 15),
    Person(name: 'Charlie', memory: 'Worked together on a project', location: 'San Francisco', metSince: 5),
    Person(name: 'David', memory: 'Met at a party', location: 'New York', metSince: 1),
    Person(name: 'Eve', memory: 'College roommate', location: 'London', metSince: 10),
  ];

  for (final person in people) {
    await firestore.collection('people').add(person.toMap());
  }

  print('Data added successfully!');
}
