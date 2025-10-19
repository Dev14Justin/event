import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Stream de l'utilisateur actuel
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Utilisateur actuel
  User? get currentUser => _auth.currentUser;

  // Inscription avec email/password
  Future<UserCredential> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required UserType userType,
  }) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Créer le profil utilisateur dans Firestore
      final user = UserModel(
        id: userCredential.user!.uid,
        email: email,
        firstName: firstName,
        lastName: lastName,
        userType: userType,
        createdAt: DateTime.now(),
        lastActive: DateTime.now(),
      );

      await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(user.toFirestore());

      return userCredential;
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Connexion avec email/password
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Mettre à jour lastActive
      if (userCredential.user != null) {
        await _firestore
            .collection('users')
            .doc(userCredential.user!.uid)
            .update({'lastActive': Timestamp.now()});
      }

      return userCredential;
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Déconnexion
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Réinitialisation du mot de passe
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Mettre à jour le profil utilisateur
  Future<void> updateUserProfile(UserModel updatedUser) async {
    try {
      if (currentUser == null) throw Exception('Utilisateur non connecté');

      await _firestore
          .collection('users')
          .doc(currentUser!.uid)
          .update(updatedUser.toFirestore());
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Récupérer le profil utilisateur actuel
  Future<UserModel?> getCurrentUserProfile() async {
    try {
      if (currentUser == null) return null;

      final doc = await _firestore
          .collection('users')
          .doc(currentUser!.uid)
          .get();

      if (doc.exists) {
        return UserModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Stream du profil utilisateur actuel
  Stream<UserModel?> get currentUserProfileStream {
    if (currentUser == null) return Stream.value(null);

    return _firestore
        .collection('users')
        .doc(currentUser!.uid)
        .snapshots()
        .map((doc) {
      if (doc.exists) {
        return UserModel.fromFirestore(doc);
      }
      return null;
    });
  }

  // Vérifier si l'utilisateur est connecté
  bool get isSignedIn => currentUser != null;

  // Vérifier si l'email est vérifié
  bool get isEmailVerified => currentUser?.emailVerified ?? false;

  // Renvoyer l'email de vérification
  Future<void> sendEmailVerification() async {
    try {
      await currentUser?.sendEmailVerification();
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Gestion des erreurs d'authentification
  String _handleAuthError(dynamic error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'user-not-found':
          return 'Aucun utilisateur trouvé avec cet email.';
        case 'wrong-password':
          return 'Mot de passe incorrect.';
        case 'email-already-in-use':
          return 'Cet email est déjà utilisé.';
        case 'weak-password':
          return 'Le mot de passe est trop faible.';
        case 'invalid-email':
          return 'Email invalide.';
        case 'user-disabled':
          return 'Ce compte a été désactivé.';
        case 'too-many-requests':
          return 'Trop de tentatives. Réessayez plus tard.';
        case 'operation-not-allowed':
          return 'Cette opération n\'est pas autorisée.';
        default:
          return 'Erreur d\'authentification: ${error.message}';
      }
    }
    return 'Une erreur inattendue s\'est produite.';
  }

  // Supprimer le compte utilisateur
  Future<void> deleteAccount() async {
    try {
      if (currentUser == null) throw Exception('Utilisateur non connecté');

      // Supprimer le profil Firestore
      await _firestore
          .collection('users')
          .doc(currentUser!.uid)
          .delete();

      // Supprimer le compte Firebase Auth
      await currentUser!.delete();
    } catch (e) {
      throw _handleAuthError(e);
    }
  }
}
