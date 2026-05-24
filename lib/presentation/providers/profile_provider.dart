import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:calc_bro/data/models/university_profile.dart';
import 'package:calc_bro/data/services/storage_service.dart';

// ChangeNotifier provider for the user's university profile and onboarding state.
// The grading scale from this provider is linked to CgpaProvider via ChangeNotifierProxyProvider.
class ProfileProvider extends ChangeNotifier {
  final StorageService _storageService;
  UniversityProfile _profile;
  bool _isLoading = true;
  bool _isOnboardingComplete;
  String? _error;
  final Completer<void> _initCompleter = Completer<void>();

  ProfileProvider({
    required StorageService storageService,
    UniversityProfile? profile,
    bool isOnboardingComplete = false,
  })  : _storageService = storageService,
        _profile = profile ?? UniversityProfile.defaultProfile,
        _isOnboardingComplete = isOnboardingComplete {
    _loadData();
  }

  UniversityProfile get profile => _profile;
  Map<String, double> get gradingScale => _profile.gradingScale;
  bool get isLoading => _isLoading;
  bool get isOnboardingComplete => _isOnboardingComplete;
  String? get error => _error;
  Future<void> get initialized => _initCompleter.future;

  List<String> get gradeLabels => _profile.gradeLabels;

  Future<void> _loadData() async {
    _isLoading = true;
    notifyListeners();

    try {
      final savedProfile = await _storageService.loadProfile();
      if (savedProfile != null) {
        _profile = savedProfile;
      }
    } catch (e) {
      _error = 'Failed to load profile.';
    } finally {
      _isLoading = false;
      _initCompleter.complete();
      notifyListeners();
    }
  }

  // Completes the first-launch onboarding flow with the chosen profile.
  Future<void> completeOnboarding(UniversityProfile profile) async {
    try {
      _profile = profile;
      await _storageService.saveProfile(profile);
      await _storageService.setOnboardingCompleted();
      _isOnboardingComplete = true;
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to save profile.';
      notifyListeners();
    }
  }

  Future<void> updateProfile(UniversityProfile profile) async {
    try {
      _profile = profile;
      await _storageService.saveProfile(profile);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update profile.';
      notifyListeners();
    }
  }

  Future<void> updateGradingScale(Map<String, double> scale) async {
    _profile = _profile.copyWith(gradingScale: scale);
    await _storageService.saveProfile(_profile);
    notifyListeners();
  }

  Future<void> updateUniversityName(String name) async {
    _profile = _profile.copyWith(name: name);
    await _storageService.saveProfile(_profile);
    notifyListeners();
  }
}
