import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BMIService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get User ID
  Future<String?> _getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_id');
  }

  // Save BMI history to Firebase
  Future<bool> saveBMIHistory({
    required double bmi,
    required String category,
    required double weight,
    required double height,
  }) async {
    try {
      final userId = await _getUserId();
      if (userId == null) {
        print('❌ No user ID found');
        return false;
      }

      print('🔵 Saving BMI history for user: $userId');

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('bmi_history')
          .add({
        'bmi': bmi,
        'category': category,
        'weight': weight,
        'height': height,
        'timestamp': FieldValue.serverTimestamp(),
        'date': DateTime.now().toIso8601String(),
      });

      print('✅ BMI history saved to Firebase');
      return true;
    } catch (e) {
      print('❌ Error saving BMI history: $e');
      return false;
    }
  }

  // Get BMI history from Firebase (Real-time)
  Stream<List<Map<String, dynamic>>> getBMIHistory() async* {
    try {
      final userId = await _getUserId();
      if (userId == null) {
        print('❌ No user ID found');
        yield [];
        return;
      }

      print('🔍 Fetching BMI history for user: $userId');

      yield* _firestore
          .collection('users')
          .doc(userId)
          .collection('bmi_history')
          .orderBy('timestamp', descending: true)
          .snapshots()
          .map((snapshot) {
        print('✅ Got ${snapshot.docs.length} BMI records');
        return snapshot.docs.map((doc) {
          Map<String, dynamic> data = doc.data();
          data['id'] = doc.id;
          return data;
        }).toList();
      });
    } catch (e) {
      print('❌ Error fetching BMI history: $e');
      yield [];
    }
  }

  // Delete single BMI history
  Future<bool> deleteBMIHistory(String docId) async {
    try {
      final userId = await _getUserId();
      if (userId == null) return false;

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('bmi_history')
          .doc(docId)
          .delete();

      print('✅ BMI history item deleted');
      return true;
    } catch (e) {
      print('❌ Error deleting BMI history: $e');
      return false;
    }
  }

  // Clear all BMI history
  Future<bool> clearAllBMIHistory() async {
    try {
      final userId = await _getUserId();
      if (userId == null) return false;

      QuerySnapshot snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('bmi_history')
          .get();

      for (var doc in snapshot.docs) {
        await doc.reference.delete();
      }

      print('✅ All BMI history cleared');
      return true;
    } catch (e) {
      print('❌ Error clearing BMI history: $e');
      return false;
    }
  }

  // Get latest BMI
  Future<Map<String, dynamic>?> getLatestBMI() async {
    try {
      final userId = await _getUserId();
      if (userId == null) return null;

      QuerySnapshot snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('bmi_history')
          .orderBy('timestamp', descending: true)
          .limit(1)
          .get();

      if (snapshot.docs.isNotEmpty) {
        Map<String, dynamic> data = snapshot.docs.first.data() as Map<String, dynamic>;
        data['id'] = snapshot.docs.first.id;
        return data;
      }
      return null;
    } catch (e) {
      print('❌ Error getting latest BMI: $e');
      return null;
    }
  }
}