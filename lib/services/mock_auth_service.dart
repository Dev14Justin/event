import '../models/mock_models.dart';

class MockAuthService {
  // Utilisateur mock pour les tests
  static final UserModel _mockUser = UserModel(
    id: 'mock-user-id',
    email: 'test@example.com',
    firstName: 'John',
    lastName: 'Doe',
    userType: UserType.participant,
    createdAt: DateTime.now(),
    lastActive: DateTime.now(),
  );

  // Simuler un délai réseau
  static Future<void> _simulateDelay() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  // Inscription avec email/password
  Future<MockUserCredential> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required UserType userType,
  }) async {
    await _simulateDelay();
    
    // Simuler une erreur si l'email existe déjà
    if (email == 'test@example.com') {
      throw Exception('Cet email est déjà utilisé.');
    }

    // Retourner un utilisateur mock
    return MockUserCredential(_mockUser);
  }

  // Connexion avec email/password
  Future<MockUserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    await _simulateDelay();
    
    // Simuler une erreur si les identifiants sont incorrects
    if (email != 'test@example.com' || password != 'password123') {
      throw Exception('Email ou mot de passe incorrect.');
    }

    // Retourner un utilisateur mock
    return MockUserCredential(_mockUser);
  }

  // Déconnexion
  Future<void> signOut() async {
    await _simulateDelay();
    // Rien à faire pour le mock
  }

  // Réinitialisation du mot de passe
  Future<void> resetPassword(String email) async {
    await _simulateDelay();
    // Simuler l'envoi d'un email
  }

  // Mettre à jour le profil utilisateur
  Future<void> updateUserProfile(UserModel updatedUser) async {
    await _simulateDelay();
    // Simuler la mise à jour
  }

  // Récupérer le profil utilisateur actuel
  Future<UserModel?> getCurrentUserProfile() async {
    await _simulateDelay();
    return _mockUser;
  }

  // Stream du profil utilisateur actuel
  Stream<UserModel?> get currentUserProfileStream {
    return Stream.value(_mockUser);
  }

  // Vérifier si l'utilisateur est connecté
  bool get isSignedIn => true;

  // Vérifier si l'email est vérifié
  bool get isEmailVerified => true;

  // Renvoyer l'email de vérification
  Future<void> sendEmailVerification() async {
    await _simulateDelay();
    // Simuler l'envoi
  }

  // Supprimer le compte utilisateur
  Future<void> deleteAccount() async {
    await _simulateDelay();
    // Simuler la suppression
  }

  // Stream de l'utilisateur actuel
  Stream<MockUser?> get authStateChanges {
    return Stream.value(MockUser(_mockUser));
  }

  // Utilisateur actuel
  MockUser? get currentUser => MockUser(_mockUser);
}

// Classes mock pour simuler Firebase
class MockUserCredential {
  final UserModel user;
  MockUserCredential(this.user);
}

class MockUser {
  final UserModel _user;
  MockUser(this._user);
  
  String get uid => _user.id;
  String get email => _user.email;
  bool get emailVerified => true;
  
  Future<void> sendEmailVerification() async {}
  Future<void> delete() async {}
}

class UserCredential {
  final User? user;
  UserCredential({this.user});
}

class User {
  final String uid;
  final String email;
  final bool emailVerified;
  
  User({
    required this.uid,
    required this.email,
    required this.emailVerified,
  });
  
  Future<void> sendEmailVerification() async {}
  Future<void> delete() async {}
}
