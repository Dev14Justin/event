import 'package:flutter/foundation.dart';
import '../models/mock_models.dart';
import '../services/mock_event_service.dart';

enum EventProviderStatus { initial, loading, loaded, error }

class EventProvider extends ChangeNotifier {
  final MockEventService _eventService = MockEventService();
  
  EventProviderStatus _status = EventProviderStatus.initial;
  List<EventModel> _events = [];
  List<EventModel> _myEvents = [];
  String? _errorMessage; 
  bool _isLoading = false;
  String _searchQuery = '';
  EventType? _selectedEventType;

  // Getters
  EventProviderStatus get status => _status;
  List<EventModel> get events => _events;
  List<EventModel> get myEvents => _myEvents;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  EventType? get selectedEventType => _selectedEventType;

  // Charger tous les événements
  Future<void> loadUpcomingEvents() async {
    try {
      _setLoading(true);
      _setStatus(EventProviderStatus.loading);
      
      _eventService.getUpcomingEvents().listen((events) {
        _events = events;
        _setStatus(EventProviderStatus.loaded);
        notifyListeners();
      });
    } catch (e) {
      _setError('Erreur lors du chargement des événements: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Charger les événements par type
  Future<void> loadEventsByType(EventType type) async {
    try {
      _setLoading(true);
      _selectedEventType = type;
      
      _eventService.getEventsByType(type).listen((events) {
        _events = events;
        notifyListeners();
      });
    } catch (e) {
      _setError('Erreur lors du chargement des événements: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Charger les événements d'un organisateur
  Future<void> loadOrganizerEvents(String organizerId) async {
    try {
      _setLoading(true);
      
      _eventService.getOrganizerEvents(organizerId).listen((events) {
        _myEvents = events;
        notifyListeners();
      });
    } catch (e) {
      _setError('Erreur lors du chargement de vos événements: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Rechercher des événements
  Future<void> searchEvents(String query) async {
    try {
      _searchQuery = query;
      _setLoading(true);
      
      _eventService.searchEvents(query).listen((events) {
        _events = events;
        notifyListeners();
      });
    } catch (e) {
      _setError('Erreur lors de la recherche: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Créer un événement
  Future<bool> createEvent(EventModel event) async {
    try {
      _setLoading(true);
      await _eventService.createEvent(event);
      
      // Recharger les événements
      await loadUpcomingEvents();
      
      return true;
    } catch (e) {
      _setError('Erreur lors de la création de l\'événement: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Mettre à jour un événement
  Future<bool> updateEvent(EventModel event) async {
    try {
      _setLoading(true);
      await _eventService.updateEvent(event);
      
      // Mettre à jour la liste locale
      final index = _events.indexWhere((e) => e.id == event.id);
      if (index != -1) {
        _events[index] = event;
      }
      
      final myIndex = _myEvents.indexWhere((e) => e.id == event.id);
      if (myIndex != -1) {
        _myEvents[myIndex] = event;
      }
      
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Erreur lors de la mise à jour de l\'événement: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Supprimer un événement
  Future<bool> deleteEvent(String eventId) async {
    try {
      _setLoading(true);
      await _eventService.deleteEvent(eventId);
      
      // Supprimer de la liste locale
      _events.removeWhere((event) => event.id == eventId);
      _myEvents.removeWhere((event) => event.id == eventId);
      
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Erreur lors de la suppression de l\'événement: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // S'inscrire à un événement
  Future<bool> registerForEvent({
    required String eventId,
    required String userId,
    required String userName,
    required String userEmail,
  }) async {
    try {
      _setLoading(true);
      await _eventService.registerForEvent(
        eventId: eventId,
        userId: userId,
        userName: userName,
        userEmail: userEmail,
      );
      
      // Mettre à jour le nombre de participants localement
      final eventIndex = _events.indexWhere((e) => e.id == eventId);
      if (eventIndex != -1) {
        _events[eventIndex] = _events[eventIndex].copyWith(
          currentParticipants: _events[eventIndex].currentParticipants + 1,
        );
      }
      
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Erreur lors de l\'inscription: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Se désinscrire d'un événement
  Future<bool> unregisterFromEvent({
    required String eventId,
    required String userId,
  }) async {
    try {
      _setLoading(true);
      await _eventService.unregisterFromEvent(
        eventId: eventId,
        userId: userId,
      );
      
      // Mettre à jour le nombre de participants localement
      final eventIndex = _events.indexWhere((e) => e.id == eventId);
      if (eventIndex != -1) {
        _events[eventIndex] = _events[eventIndex].copyWith(
          currentParticipants: _events[eventIndex].currentParticipants - 1,
        );
      }
      
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Erreur lors de la désinscription: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Récupérer un événement par ID
  Future<EventModel?> getEventById(String eventId) async {
    try {
      return await _eventService.getEventById(eventId);
    } catch (e) {
      _setError('Erreur lors de la récupération de l\'événement: $e');
      return null;
    }
  }

  // Récupérer le QR code d'un participant
  Future<QRCodeModel?> getParticipantQRCode({
    required String eventId,
    required String userId,
  }) async {
    try {
      return await _eventService.getParticipantQRCode(
        eventId: eventId,
        userId: userId,
      );
    } catch (e) {
      _setError('Erreur lors de la récupération du QR code: $e');
      return null;
    }
  }

  // Scanner un QR code
  Future<bool> scanQRCode({
    required String qrCodeId,
    required String adminId,
    String? location,
  }) async {
    try {
      _setLoading(true);
      await _eventService.scanQRCode(
        qrCodeId: qrCodeId,
        adminId: adminId,
        location: location,
      );
      
      return true;
    } catch (e) {
      _setError('Erreur lors du scan du QR code: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Exporter la liste des participants
  Future<List<Map<String, dynamic>>> exportParticipantsList(String eventId) async {
    try {
      return await _eventService.exportParticipantsList(eventId);
    } catch (e) {
      _setError('Erreur lors de l\'export: $e');
      return [];
    }
  }

  // Effacer l'erreur
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Réinitialiser les filtres
  void resetFilters() {
    _searchQuery = '';
    _selectedEventType = null;
    loadUpcomingEvents();
  }

  // Méthodes privées pour la gestion d'état
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setStatus(EventProviderStatus status) {
    _status = status;
    notifyListeners();
  }

  void _setError(String message) {
    _status = EventProviderStatus.error;
    _errorMessage = message;
    notifyListeners();
  }

  // Getters utiles
  List<EventModel> get upcomingEvents => _events.where((e) => e.isUpcoming).toList();
  List<EventModel> get ongoingEvents => _events.where((e) => e.isOngoing).toList();
  List<EventModel> get pastEvents => _events.where((e) => e.isPast).toList();
  
  List<EventModel> get myUpcomingEvents => _myEvents.where((e) => e.isUpcoming).toList();
  List<EventModel> get myOngoingEvents => _myEvents.where((e) => e.isOngoing).toList();
  List<EventModel> get myPastEvents => _myEvents.where((e) => e.isPast).toList();

  // Vérifier si un utilisateur est inscrit à un événement
  bool isUserRegistered(String eventId, String userId) {
    // Cette logique sera implémentée quand on aura la liste des participants
    return false;
  }


}
