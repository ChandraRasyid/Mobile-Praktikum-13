import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:praktikum_mobile_13/user_model.dart';

class FirestoreService {
  final CollectionReference<Map<String, dynamic>> users =
      FirebaseFirestore.instance.collection('users');

  /// Mengambil semua data users secara real-time.
  Stream<List<User>> streamUsers() {
    return users.snapshots().map((snapshot) {
      final docs = snapshot.docs.toList()
        ..sort(
          (a, b) => (a.data()['createdAt']?.toString() ?? '')
              .compareTo(b.data()['createdAt']?.toString() ?? ''),
        );
      return docs
          .map((doc) => User.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Menambahkan data user ke database.
  Future<void> createUsers(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }

  /// Mengubah data user yang sudah tersimpan di database.
  Future<void> updateUser(String id, String name, String description) {
    return users.doc(id).update({
      'name': name,
      'description': description,
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }

  /// Menghapus data user berdasarkan ID.
  Future<void> deleteUser(String id) {
    return users.doc(id).delete();
  }
}
