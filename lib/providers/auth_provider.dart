import 'package:flutter/foundation.dart';
// import 'package:firebase_auth/firebase_auth.dart'; // Temporairement commenté
import '../models/mock_models.dart';
import '../services/mock_auth_service.dart';
 
enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  final MockAuthService _authService = MockAuthService();
  
  AuthStatus _status = AuthStatus.initial;
  UserModel? _currentUser;
  String? _errorMessage;
  bool _isLoading = false; 

  // Getters
  AuthStatus get status => _status;
  UserModel? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _status == AuthStatus.authenticated;
  bool get isOrganizer => _currentUser?.isOrganizer ?? false;
  bool get isExpert => _currentUser?.isExpert ?? false;

  AuthProvider() {
    _initializeAuth();
  }

  // Initialiser l'authentification
  void _initializeAuth() {
    _authService.authStateChanges.listen((MockUser? firebaseUser) {
      if (firebaseUser != null) {
        _loadUserProfile(firebaseUser.uid);
      } else {
        _setUnauthenticated();
      }
    });
  }

  // Charger le profil utilisateur
  Future<void> _loadUserProfile(String userId) async {
    try {
      _setLoading(true);
      final userProfile = await _authService.getCurrentUserProfile();
      
      if (userProfile != null) {
        _currentUser = userProfile;
        _status = AuthStatus.authenticated;
        _errorMessage = null;
      } else {
        _setUnauthenticated();
      }
    } catch (e) {
      _setError('Erreur lors du chargement du profil: $e');
    } finally {
      _setLoading(false);
      notifyListeners();
    }
  }

  // Inscription
  Future<bool> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required UserType userType,
  }) async {
    try {
      _setLoading(true);
      _setStatus(AuthStatus.loading);
      
      await _authService.signUpWithEmailAndPassword(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        userType: userType,
      );

      // Le profil sera chargé automatiquement via _initializeAuth
      return true;
    } catch (e) {
      _setError('Erreur lors de l\'inscription: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Connexion
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    try {
      _setLoading(true);
      _setStatus(AuthStatus.loading);
      
      await _authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Le profil sera chargé automatiquement via _initializeAuth
      return true;
    } catch (e) {
      _setError('Erreur lors de la connexion: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Déconnexion
  Future<void> signOut() async {
    try {
      _setLoading(true);
      await _authService.signOut();
      _setUnauthenticated();
    } catch (e) {
      _setError('Erreur lors de la déconnexion: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Réinitialisation du mot de passe
  Future<bool> resetPassword(String email) async {
    try {
      _setLoading(true);
      await _authService.resetPassword(email);
      return true;
    } catch (e) {
      _setError('Erreur lors de la réinitialisation: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Mettre à jour le profil
  Future<bool> updateProfile(UserModel updatedUser) async {
    try {
      _setLoading(true);
      await _authService.updateUserProfile(updatedUser);
      
      // Mettre à jour l'utilisateur local
      _currentUser = updatedUser;
      notifyListeners();
      
      return true;
    } catch (e) {
      _setError('Erreur lors de la mise à jour du profil: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Vérifier l'email
  Future<void> sendEmailVerification() async {
    try {
      await _authService.sendEmailVerification();
    } catch (e) {
      _setError('Erreur lors de l\'envoi de la vérification: $e');
    }
  }

  // Supprimer le compte
  Future<bool> deleteAccount() async {
    try {
      _setLoading(true);
      await _authService.deleteAccount();
      _setUnauthenticated();
      return true;
    } catch (e) {
      _setError('Erreur lors de la suppression du compte: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Effacer l'erreur
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Méthodes privées pour la gestion d'état
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setStatus(AuthStatus status) {
    _status = status;
    notifyListeners();
  }

  void _setUnauthenticated() {
    _status = AuthStatus.unauthenticated;
    _currentUser = null;
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    _status = AuthStatus.error;
    _errorMessage = message;
    notifyListeners();
  }

  // Rafraîchir le profil utilisateur
  Future<void> refreshUserProfile() async {
    if (_currentUser != null) {
      await _loadUserProfile(_currentUser!.id);
    }
  }

  // Vérifier si l'utilisateur peut créer des événements
  bool get canCreateEvents => isAuthenticated && (isOrganizer || isExpert);

  // Vérifier si l'utilisateur peut scanner des QR codes
  bool get canScanQRCodes => isAuthenticated && (isOrganizer || isExpert);


}
