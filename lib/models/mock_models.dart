// Modèles mock simplifiés pour le développement sans Firebase

enum UserType { organizer, participant, expert }
enum EventStatus { draft, published, ongoing, completed, cancelled }
enum EventType { business, tech, culture, formation, networking, other }
enum EventVisibility { public, invitationOnly }
enum QRCodeStatus { active, used, expired, cancelled }

class UserModel {
  final String id;
  final String email;
  final String firstName; 
  final String lastName;
  final String? profileImageUrl;
  final String? company;
  final String? jobTitle;
  final String? location;
  final String? sector;
  final List<String> expertise;
  final int yearsOfExperience;
  final List<String> languages;
  final String? bio;
  final String? lookingFor;
  final String? canOffer;
  final Map<String, String> socialLinks;
  final UserType userType;
  final bool isVerified;
  final DateTime createdAt;
  final DateTime lastActive;

  UserModel({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.profileImageUrl,
    this.company,
    this.jobTitle,
    this.location,
    this.sector,
    this.expertise = const [],
    this.yearsOfExperience = 0,
    this.languages = const [],
    this.bio,
    this.lookingFor,
    this.canOffer,
    this.socialLinks = const {},
    this.userType = UserType.participant,
    this.isVerified = false,
    required this.createdAt,
    required this.lastActive,
  });

  // Getters utiles
  String get fullName => '$firstName $lastName';
  String get displayName => company != null ? '$fullName - $company' : fullName;
  bool get isOrganizer => userType == UserType.organizer;
  bool get isExpert => userType == UserType.expert;
}

class EventModel {
  final String id;
  final String title;
  final String description;
  final String organizerId;
  final String organizerName;
  final String? organizerImageUrl;
  final DateTime startDate;
  final DateTime endDate;
  final String location;
  final int maxCapacity;
  final int currentParticipants;
  final bool isFree;
  final double? price;
  final String? currency;
  final List<String> acceptedPaymentMethods;
  final Map<String, double>? preferentialRates;
  final EventType eventType;
  final EventStatus status;
  final EventVisibility visibility;
  final String? coverImageUrl;
  final DateTime? registrationDeadline;
  final String? customMessage;
  final List<String> categories;
  final List<String> tags;
  final bool hasForum;
  final String? forumId;
  final DateTime createdAt;
  final DateTime updatedAt;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.organizerId,
    required this.organizerName,
    this.organizerImageUrl,
    required this.startDate,
    required this.endDate,
    required this.location,
    required this.maxCapacity,
    this.currentParticipants = 0,
    required this.isFree,
    this.price,
    this.currency,
    this.acceptedPaymentMethods = const [],
    this.preferentialRates,
    required this.eventType,
    this.status = EventStatus.draft,
    this.visibility = EventVisibility.public,
    this.coverImageUrl,
    this.registrationDeadline,
    this.customMessage,
    this.categories = const [],
    this.tags = const [],
    this.hasForum = false,
    this.forumId,
    required this.createdAt,
    required this.updatedAt,
  });

  // Copier avec modifications
  EventModel copyWith({
    String? id,
    String? title,
    String? description,
    String? organizerId,
    String? organizerName,
    String? organizerImageUrl,
    DateTime? startDate,
    DateTime? endDate,
    String? location,
    int? maxCapacity,
    int? currentParticipants,
    bool? isFree,
    double? price,
    String? currency,
    List<String>? acceptedPaymentMethods,
    Map<String, double>? preferentialRates,
    EventType? eventType,
    EventStatus? status,
    EventVisibility? visibility,
    String? coverImageUrl,
    DateTime? registrationDeadline,
    String? customMessage,
    List<String>? categories,
    List<String>? tags,
    bool? hasForum,
    String? forumId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EventModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      organizerId: organizerId ?? this.organizerId,
      organizerName: organizerName ?? this.organizerName,
      organizerImageUrl: organizerImageUrl ?? this.organizerImageUrl,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      location: location ?? this.location,
      maxCapacity: maxCapacity ?? this.maxCapacity,
      currentParticipants: currentParticipants ?? this.currentParticipants,
      isFree: isFree ?? this.isFree,
      price: price ?? this.price,
      currency: currency ?? this.currency,
      acceptedPaymentMethods: acceptedPaymentMethods ?? this.acceptedPaymentMethods,
      preferentialRates: preferentialRates ?? this.preferentialRates,
      eventType: eventType ?? this.eventType,
      status: status ?? this.status,
      visibility: visibility ?? this.visibility,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      registrationDeadline: registrationDeadline ?? this.registrationDeadline,
      customMessage: customMessage ?? this.customMessage,
      categories: categories ?? this.categories,
      tags: tags ?? this.tags,
      hasForum: hasForum ?? this.hasForum,
      forumId: forumId ?? this.forumId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Getters utiles
  bool get isUpcoming => startDate.isAfter(DateTime.now());
  bool get isOngoing => startDate.isBefore(DateTime.now()) && endDate.isAfter(DateTime.now());
  bool get isPast => endDate.isBefore(DateTime.now());
  bool get isFull => currentParticipants >= maxCapacity;
  bool get canRegister => !isFull && (registrationDeadline == null || registrationDeadline!.isAfter(DateTime.now()));
  int get availableSpots => maxCapacity - currentParticipants;
  
  String get statusDisplay {
    if (isPast) return 'Terminé';
    if (isOngoing) return 'En cours';
    if (isFull) return 'Complet';
    if (!canRegister) return 'Inscriptions fermées';
    return 'Inscriptions ouvertes';
  }
  
  String get priceDisplay {
    if (isFree) return 'Gratuit';
    if (price != null && currency != null) return '$price $currency';
    return 'Prix non défini';
  }
}

class QRCodeModel {
  final String id;
  final String eventId;
  final String participantId;
  final String participantName;
  final String participantEmail;
  final String qrCodeData;
  final QRCodeStatus status;
  final DateTime? usedAt;
  final String? usedBy;
  final String? usedLocation;
  final DateTime createdAt;
  final DateTime expiresAt;
  final bool isUnique;

  QRCodeModel({
    required this.id,
    required this.eventId,
    required this.participantId,
    required this.participantName,
    required this.participantEmail,
    required this.qrCodeData,
    this.status = QRCodeStatus.active,
    this.usedAt,
    this.usedBy,
    this.usedLocation,
    required this.createdAt,
    required this.expiresAt,
    this.isUnique = true,
  });

  // Marquer comme utilisé
  QRCodeModel markAsUsed({
    required String adminId,
    String? location,
  }) {
    return QRCodeModel(
      id: id,
      eventId: eventId,
      participantId: participantId,
      participantName: participantName,
      participantEmail: participantEmail,
      qrCodeData: qrCodeData,
      status: QRCodeStatus.used,
      usedAt: DateTime.now(),
      usedBy: adminId,
      usedLocation: location,
      createdAt: createdAt,
      expiresAt: expiresAt,
      isUnique: isUnique,
    );
  }

  // Getters utiles
  bool get isValid => status == QRCodeStatus.active && !isExpired;
  bool get isExpired => DateTime.now().isAfter(expiresAt);
  bool get canBeScanned => isValid && !isExpired;
  
  String get statusDisplay {
    switch (status) {
      case QRCodeStatus.active:
        return isExpired ? 'Expiré' : 'Actif';
      case QRCodeStatus.used:
        return 'Utilisé';
      case QRCodeStatus.expired:
        return 'Expiré';
      case QRCodeStatus.cancelled:
        return 'Annulé';
    }
  }
}
