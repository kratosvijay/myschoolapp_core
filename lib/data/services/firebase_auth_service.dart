import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../domain/models/user.dart';
import 'firestore_service.dart';

class FirebaseAuthService extends GetxService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirestoreService _firestoreService = Get.put(FirestoreService());

  final Rxn<User> firebaseUser = Rxn<User>();
  final Rxn<UserModel> currentUser = Rxn<UserModel>();

  bool get isAuthenticated => firebaseUser.value != null;
  UserRole? get userRole => currentUser.value?.role;
  String? get schoolId => currentUser.value?.schoolId;

  @override
  void onInit() {
    super.onInit();
    final user = _auth.currentUser;
    firebaseUser.value = user;
    if (user != null) {
      _onAuthStateChanged(user);
    }
    firebaseUser.bindStream(_auth.authStateChanges());
    ever(firebaseUser, _onAuthStateChanged);
  }

  Future<void> _onAuthStateChanged(User? user) async {
    if (user == null) {
      currentUser.value = null;
    } else {
      await refreshUserProfile(user.uid);
    }
  }

  Future<void> refreshUserProfile(String uid) async {
    try {
      final doc = await _firestoreService.getDocument(
        collection: 'users',
        id: uid,
      );
      if (doc.exists && doc.data() != null) {
        currentUser.value = UserModel.fromMap(doc.data()!, doc.id);
      }
    } catch (e) {
      Get.log("Error loading user profile: $e");
    }
  }

  // Sign in
  Future<UserModel?> signIn(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user != null) {
        await refreshUserProfile(credential.user!.uid);
        return currentUser.value;
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Auth Error", e.message ?? "Authentication failed");
      rethrow;
    }
    return null;
  }

  // Sign up and create user document
  Future<UserModel?> signUp({
    required String email,
    required String password,
    required String name,
    required String schoolId,
    required UserRole role,
    required String phone,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user != null) {
        final newUser = UserModel(
          id: credential.user!.uid,
          schoolId: schoolId,
          email: email,
          name: name,
          role: role,
          phone: phone,
          createdAt: DateTime.now(),
        );
        await _firestoreService.createDocument(
          collection: 'users',
          id: newUser.id,
          data: newUser.toMap(),
        );
        currentUser.value = newUser;
        return newUser;
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Auth Error", e.message ?? "Registration failed");
      rethrow;
    }
    return null;
  }

  // Sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
