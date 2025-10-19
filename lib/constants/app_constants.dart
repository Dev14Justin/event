import 'package:flutter/material.dart';

class AppConstants {
  // Couleurs principales
  static const Color primaryColor = Color(0xFF2196F3);
  static const Color primaryDarkColor = Color(0xFF1976D2);
  static const Color primaryLightColor = Color(0xFFBBDEFB);
  static const Color accentColor = Color(0xFFFF9800);
  static const Color accentDarkColor = Color(0xFFF57C00);
  
  // Couleurs secondaires
  static const Color secondaryColor = Color(0xFF4CAF50);
  static const Color secondaryDarkColor = Color(0xFF388E3C);
  static const Color errorColor = Color(0xFFF44336);
  static const Color warningColor = Color(0xFFFFC107);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color infoColor = Color(0xFF2196F3);
  
  // Couleurs neutres
  static const Color backgroundColor = Color(0xFFFAFAFA);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color cardColor = Color(0xFFFFFFFF);
  static const Color dividerColor = Color(0xFFE0E0E0);
  static const Color textPrimaryColor = Color(0xFF212121);
  static const Color textSecondaryColor = Color(0xFF757575);
  static const Color textHintColor = Color(0xFFBDBDBD);
  
  // Couleurs spécifiques aux événements
  static const Color eventBusinessColor = Color(0xFF3F51B5);
  static const Color eventTechColor = Color(0xFF009688);
  static const Color eventCultureColor = Color(0xFFE91E63);
  static const Color eventFormationColor = Color(0xFF673AB7);
  static const Color eventNetworkingColor = Color(0xFFFF5722);
  static const Color eventOtherColor = Color(0xFF795548);
  
  // Dimensions et espacements
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  static const double marginSmall = 8.0;
  static const double marginMedium = 16.0;
  static const double marginLarge = 24.0;
  static const double marginXLarge = 32.0;
  
  static const double borderRadiusSmall = 4.0;
  static const double borderRadiusMedium = 8.0;
  static const double borderRadiusLarge = 12.0;
  static const double borderRadiusXLarge = 16.0;
  
  // Tailles de police
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 18.0;
  static const double fontSizeXXLarge = 20.0;
  static const double fontSizeTitle = 24.0;
  static const double fontSizeHeadline = 28.0;
  
  // Hauteurs et largeurs
  static const double buttonHeight = 48.0;
  static const double inputFieldHeight = 56.0;
  static const double cardHeight = 120.0;
  static const double avatarSize = 40.0;
  static const double avatarSizeLarge = 80.0;
  
  // Durées d'animation
  static const Duration animationDurationShort = Duration(milliseconds: 200);
  static const Duration animationDurationMedium = Duration(milliseconds: 300);
  static const Duration animationDurationLong = Duration(milliseconds: 500);
  
  // Limites
  static const int maxEventTitleLength = 100;
  static const int maxEventDescriptionLength = 1000;
  static const int maxUserNameLength = 50;
  static const int maxBioLength = 500;
  static const int maxTagsCount = 10;
  
  // Messages d'erreur
  static const String errorGeneric = 'Une erreur s\'est produite';
  static const String errorNetwork = 'Erreur de connexion réseau';
  static const String errorAuth = 'Erreur d\'authentification';
  static const String errorPermission = 'Permission refusée';
  static const String errorNotFound = 'Ressource introuvable';
  
  // Messages de succès
  static const String successEventCreated = 'Événement créé avec succès';
  static const String successEventUpdated = 'Événement mis à jour avec succès';
  static const String successEventDeleted = 'Événement supprimé avec succès';
  static const String successRegistration = 'Inscription réussie';
  static const String successProfileUpdated = 'Profil mis à jour avec succès';
  
  // Textes de l'interface
  static const String appName = 'InEvent';
  static const String appTagline = 'Révolutionnez vos événements';
  static const String tabEvents = 'Événements';
  static const String tabMyEvents = 'Mes Événements';
  static const String tabProfile = 'Profil';
  
  // Types d'événements
  static const Map<String, String> eventTypeLabels = {
    'business': 'Business',
    'tech': 'Technologie',
    'culture': 'Culture',
    'formation': 'Formation',
    'networking': 'Networking',
    'other': 'Autre',
  };
  
  // Statuts d'événements
  static const Map<String, String> eventStatusLabels = {
    'draft': 'Brouillon',
    'published': 'Publié',
    'ongoing': 'En cours',
    'completed': 'Terminé',
    'cancelled': 'Annulé',
  };
  
  // Statuts de QR codes
  static const Map<String, String> qrCodeStatusLabels = {
    'active': 'Actif',
    'used': 'Utilisé',
    'expired': 'Expiré',
    'cancelled': 'Annulé',
  };
  
  // Types d'utilisateurs
  static const Map<String, String> userTypeLabels = {
    'organizer': 'Organisateur',
    'participant': 'Participant',
    'expert': 'Expert/Intervenant',
  };
  
  // Validation
  static const String validationRequired = 'Ce champ est obligatoire';
  static const String validationEmail = 'Email invalide';
  static const String validationPassword = 'Le mot de passe doit contenir au moins 6 caractères';
  static const String validationPasswordMatch = 'Les mots de passe ne correspondent pas';
  static const String validationMinLength = 'Ce champ doit contenir au moins {min} caractères';
  static const String validationMaxLength = 'Ce champ ne peut pas dépasser {max} caractères';
  
  // Formats de date
  static const String dateFormatShort = 'dd/MM/yyyy';
  static const String dateFormatMedium = 'dd MMMM yyyy';
  static const String dateFormatLong = 'EEEE dd MMMM yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
  
  // URLs et endpoints
  static const String privacyPolicyUrl = 'https://inevent.app/privacy';
  static const String termsOfServiceUrl = 'https://inevent.app/terms';
  static const String supportEmail = 'support@inevent.app';
  static const String websiteUrl = 'https://inevent.app';
  
  // Configuration Firebase
  static const String firebaseCollectionUsers = 'users';
  static const String firebaseCollectionEvents = 'events';
  static const String firebaseCollectionQRCodes = 'qr_codes';
  static const String firebaseCollectionParticipants = 'participants';
  static const String firebaseCollectionConnections = 'connections';
  static const String firebaseCollectionMessages = 'messages';
  
  // Configuration des QR codes
  static const int qrCodeExpirationDays = 30;
  static const int qrCodeSize = 200;
  static const String qrCodeErrorCorrectionLevel = 'M';
  
  // Configuration des notifications
  static const String notificationChannelId = 'inevent_notifications';
  static const String notificationChannelName = 'Notifications InEvent';
  static const String notificationChannelDescription = 'Notifications de l\'application InEvent';
  
  // Configuration des images
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const List<String> allowedImageFormats = ['jpg', 'jpeg', 'png', 'webp'];
  static const double imageCompressionQuality = 0.8;
  
  // Configuration de la pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Configuration du cache
  static const Duration cacheExpiration = Duration(hours: 1);
  static const int maxCacheSize = 100;
}
