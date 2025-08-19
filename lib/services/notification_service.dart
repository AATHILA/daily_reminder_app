import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';

class NotificationService {
  final AudioPlayer _audioPlayer = AudioPlayer();

  /// Plays custom sound and haptic feedback for reminder notifications
  Future<void> playSound() async {
    try {
      print('Attempting to play notification sound...');

      // Play custom notification sound
      await _audioPlayer.play(AssetSource('sounds/notification.mp3'));

      print('Sound played successfully');

      // Add haptic feedback for better user experience
      HapticFeedback.heavyImpact();
    } catch (e) {
      print('Error playing custom sound: $e');
      // Fallback to system sound if custom sound fails
      //SystemSound.play(SystemSound.click);
      HapticFeedback.heavyImpact();
    }
  }

  /// Test method to check if audio is working
  Future<void> testSound() async {
    try {
      print('Testing sound...');
      await _audioPlayer.play(AssetSource('sounds/notification.mp3'));
    } catch (e) {
      print('Test sound error: $e');
    }
  }

  /// Dispose audio player resources
  void dispose() {
    _audioPlayer.dispose();
  }

  /// Alternative method using vibration pattern
  void playVibration() {
    HapticFeedback.heavyImpact();
  }

  /// Light haptic feedback for UI interactions
  void playLightFeedback() {
    HapticFeedback.lightImpact();
  }

  /// Medium haptic feedback
  void playMediumFeedback() {
    HapticFeedback.mediumImpact();
  }

  /// Selection feedback for dropdowns
  void playSelectionFeedback() {
    HapticFeedback.selectionClick();
  }
}