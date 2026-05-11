import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task_model.dart';

class FirestoreService {
  final CollectionReference _tasksCollection =
      FirebaseFirestore.instance.collection('tasks');
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Create
  Future<void> addTask(String title, String description, DateTime dueDate) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _tasksCollection.add({
      'userId': user.uid,
      'title': title,
      'description': description,
      'isCompleted': false,
      'createdAt': FieldValue.serverTimestamp(),
      'dueDate': Timestamp.fromDate(dueDate),
    });
  }

  // Read (only current user's tasks)
  Stream<List<TaskModel>> getTasks() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value([]);

    return _tasksCollection
        .where('userId', isEqualTo: user.uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => TaskModel.fromDocument(doc)).toList();
    });
  }

  // Update
  Future<void> updateTask(String id, String title, String description, DateTime dueDate) async {
    await _tasksCollection.doc(id).update({
      'title': title,
      'description': description,
      'dueDate': Timestamp.fromDate(dueDate),
    });
  }

  // Update Status
  Future<void> updateTaskStatus(String id, bool isCompleted) async {
    await _tasksCollection.doc(id).update({'isCompleted': isCompleted});
  }

  // Delete
  Future<void> deleteTask(String id) async {
    await _tasksCollection.doc(id).delete();
  }
}
