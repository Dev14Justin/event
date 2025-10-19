import '../models/mock_models.dart';

class MockEventService {
  // Événements mock pour les tests
  static final List<EventModel> _mockEvents = [
    EventModel(
      id: 'event-1',
      title: 'Conférence Tech 2024',
      description: 'Une conférence passionnante sur les dernières technologies',
      organizerId: 'org-1',
      organizerName: 'Tech Events Togo',
      startDate: DateTime.now().add(const Duration(days: 7)),
      endDate: DateTime.now().add(const Duration(days: 7, hours: 4)),
      location: 'Lomé, Togo',
      maxCapacity: 100,
      currentParticipants: 45,
      isFree: false,
      price: 25.0,
      currency: 'EUR',
      eventType: EventType.tech,
      status: EventStatus.published,
      visibility: EventVisibility.public,
      categories: ['Technologie', 'Innovation'],
      tags: ['AI', 'Blockchain', 'Startup'],
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    EventModel(
      id: 'event-2',
      title: 'Networking Business',
      description: 'Rencontrez des entrepreneurs et développez votre réseau',
      organizerId: 'org-2',
      organizerName: 'Business Network Togo',
      startDate: DateTime.now().add(const Duration(days: 14)),
      endDate: DateTime.now().add(const Duration(days: 14, hours: 3)),
      location: 'Kara, Togo',
      maxCapacity: 50,
      currentParticipants: 23,
      isFree: true,
      eventType: EventType.networking,
      status: EventStatus.published,
      visibility: EventVisibility.public,
      categories: ['Business', 'Networking'],
      tags: ['Entrepreneuriat', 'Collaboration'],
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    EventModel(
      id: 'event-3',
      title: 'Formation Marketing Digital',
      description: 'Apprenez les bases du marketing digital',
      organizerId: 'org-3',
      organizerName: 'Digital Academy',
      startDate: DateTime.now().add(const Duration(days: 21)),
      endDate: DateTime.now().add(const Duration(days: 21, hours: 6)),
      location: 'Sokodé, Togo',
      maxCapacity: 30,
      currentParticipants: 18,
      isFree: false,
      price: 50.0,
      currency: 'EUR',
      eventType: EventType.formation,
      status: EventStatus.published,
      visibility: EventVisibility.public,
      categories: ['Formation', 'Marketing'],
      tags: ['Digital', 'Formation', 'Marketing'],
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      updatedAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  // Simuler un délai réseau
  static Future<void> _simulateDelay() async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  // Récupérer tous les événements publics
  Stream<List<EventModel>> getUpcomingEvents() async* {
    await _simulateDelay();
    yield _mockEvents.where((event) => event.isUpcoming).toList();
  }

  // Récupérer les événements par type
  Stream<List<EventModel>> getEventsByType(EventType type) async* {
    await _simulateDelay();
    yield _mockEvents.where((event) => 
      event.eventType == type && event.isUpcoming
    ).toList();
  }

  // Récupérer les événements d'un organisateur
  Stream<List<EventModel>> getOrganizerEvents(String organizerId) async* {
    await _simulateDelay();
    yield _mockEvents.where((event) => 
      event.organizerId == organizerId
    ).toList();
  }

  // Récupérer un événement par ID
  Future<EventModel?> getEventById(String eventId) async {
    await _simulateDelay();
    try {
      return _mockEvents.firstWhere((event) => event.id == eventId);
    } catch (e) {
      return null;
    }
  }

  // Créer un nouvel événement
  Future<String> createEvent(EventModel event) async {
    await _simulateDelay();
    // Simuler la création
    return 'new-event-${DateTime.now().millisecondsSinceEpoch}';
  }

  // Mettre à jour un événement
  Future<void> updateEvent(EventModel event) async {
    await _simulateDelay();
    // Simuler la mise à jour
  }

  // Supprimer un événement
  Future<void> deleteEvent(String eventId) async {
    await _simulateDelay();
    // Simuler la suppression
  }

  // Rechercher des événements
  Stream<List<EventModel>> searchEvents(String query) async* {
    await _simulateDelay();
    if (query.isEmpty) {
      yield _mockEvents.where((event) => event.isUpcoming).toList();
    } else {
      yield _mockEvents.where((event) =>
        event.isUpcoming &&
        (event.title.toLowerCase().contains(query.toLowerCase()) ||
         event.description.toLowerCase().contains(query.toLowerCase()) ||
         event.location.toLowerCase().contains(query.toLowerCase()) ||
         event.categories.any((category) =>
             category.toLowerCase().contains(query.toLowerCase())))
      ).toList();
    }
  }

  // S'inscrire à un événement
  Future<void> registerForEvent({
    required String eventId,
    required String userId,
    required String userName,
    required String userEmail,
  }) async {
    await _simulateDelay();
    // Simuler l'inscription
  }

  // Se désinscrire d'un événement
  Future<void> unregisterFromEvent({
    required String eventId,
    required String userId,
  }) async {
    await _simulateDelay();
    // Simuler la désinscription
  }

  // Récupérer le QR code d'un participant
  Future<QRCodeModel?> getParticipantQRCode({
    required String eventId,
    required String userId,
  }) async {
    await _simulateDelay();
    // Simuler la récupération du QR code
    return QRCodeModel(
      id: 'qr-$eventId-$userId',
      eventId: eventId,
      participantId: userId,
      participantName: 'Participant Mock',
      participantEmail: 'participant@example.com',
      qrCodeData: 'mock-qr-data-$eventId-$userId',
      createdAt: DateTime.now(),
      expiresAt: DateTime.now().add(const Duration(days: 30)),
    );
  }

  // Scanner un QR code
  Future<void> scanQRCode({
    required String qrCodeId,
    required String adminId,
    String? location,
  }) async {
    await _simulateDelay();
    // Simuler le scan
  }

  // Exporter la liste des participants
  Future<List<Map<String, dynamic>>> exportParticipantsList(String eventId) async {
    await _simulateDelay();
    // Simuler l'export
    return [
      {
        'userId': 'user-1',
        'userName': 'John Doe',
        'userEmail': 'john@example.com',
        'registeredAt': DateTime.now().subtract(const Duration(days: 5)),
        'status': 'registered',
      },
      {
        'userId': 'user-2',
        'userName': 'Jane Smith',
        'userEmail': 'jane@example.com',
        'registeredAt': DateTime.now().subtract(const Duration(days: 3)),
        'status': 'registered',
      },
    ];
  }
}
