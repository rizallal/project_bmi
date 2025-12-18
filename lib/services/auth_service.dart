import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get user ID from SharedPreferences
  Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_id');
  }

  // Check if user exists and credentials match
  Future<Map<String, dynamic>> loginUser({
    required String name,
    required String age,
    required String gender,
  }) async {
    try {
      print('🔍 Checking if user exists...');
      
      // Query Firestore to find matching user
      QuerySnapshot querySnapshot = await _firestore
          .collection('users')
          .where('name', isEqualTo: name)
          .where('age', isEqualTo: age)
          .where('gender', isEqualTo: gender)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        // User found - Login
        DocumentSnapshot userDoc = querySnapshot.docs.first;
        String uid = userDoc.id;
        Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
        
        print('✅ User found! Logging in...');
        
        // Save to SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_id', uid);
        await prefs.setString('user_name', name);
        await prefs.setString('user_age', age);
        await prefs.setString('user_gender', gender);
        await prefs.setBool('is_logged_in', true);

        print('✅ Login successful');

        return {
          'success': true,
          'uid': uid,
          'name': name,
          'isNewUser': false,
        };
      } else {
        // User not found - Need to register
        print('⚠️ User not found, creating new account...');
        return await registerUser(name: name, age: age, gender: gender);
      }
    } catch (e) {
      print('❌ Login error: $e');
      return {
        'success': false,
        'message': 'Error: ${e.toString()}',
      };
    }
  }

  // Register new user
  Future<Map<String, dynamic>> registerUser({
    required String name,
    required String age,
    required String gender,
  }) async {
    try {
      print('🔵 Creating new user account...');
      
      // Generate unique user ID
      String uid = DateTime.now().millisecondsSinceEpoch.toString();
      print('🔵 User ID created: $uid');

      // Save user profile to Firestore
      await _firestore.collection('users').doc(uid).set({
        'name': name,
        'age': age,
        'gender': gender,
        'createdAt': FieldValue.serverTimestamp(),
        'uid': uid,
      });

      print('✅ User profile saved to Firestore');

      // Save to SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_id', uid);
      await prefs.setString('user_name', name);
      await prefs.setString('user_age', age);
      await prefs.setString('user_gender', gender);
      await prefs.setBool('is_logged_in', true);

      print('✅ Registration successful');

      return {
        'success': true,
        'uid': uid,
        'name': name,
        'isNewUser': true,
      };
    } catch (e) {
      print('❌ Registration error: $e');
      return {
        'success': false,
        'message': 'Error: ${e.toString()}',
      };
    }
  }

  // Get user data from Firestore
  Future<Map<String, dynamic>?> getUserData() async {
    try {
      final userId = await getUserId();
      if (userId == null) {
        print('❌ No user ID found');
        return null;
      }

      print('🔍 Fetching user data for: $userId');
      
      DocumentSnapshot doc = await _firestore
          .collection('users')
          .doc(userId)
          .get();
      
      if (doc.exists) {
        print('✅ User data found');
        return doc.data() as Map<String, dynamic>;
      }
      
      print('⚠️ User data not found in Firestore');
      
      // Fallback to SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      return {
        'name': prefs.getString('user_name') ?? 'User',
        'age': prefs.getString('user_age') ?? '0',
        'gender': prefs.getString('user_gender') ?? '',
      };
    } catch (e) {
      print('❌ Error getting user data: $e');
      
      // Fallback to SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      return {
        'name': prefs.getString('user_name') ?? 'User',
        'age': prefs.getString('user_age') ?? '0',
        'gender': prefs.getString('user_gender') ?? '',
      };
    }
  }

  // Check if specific user exists
  Future<bool> checkUserExists({
    required String name,
    required String age,
    required String gender,
  }) async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('users')
          .where('name', isEqualTo: name)
          .where('age', isEqualTo: age)
          .where('gender', isEqualTo: gender)
          .limit(1)
          .get();

      return querySnapshot.docs.isNotEmpty;
    } catch (e) {
      print('❌ Error checking user: $e');
      return false;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      print('✅ User signed out');
    } catch (e) {
      print('❌ Sign out error: $e');
    }
  }
}