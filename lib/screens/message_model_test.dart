import 'package:chat_app/constsns.dart';
import 'package:chat_app/models/message_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Message Model Tests', () {
    test('fromJson creates a Message correctly with valid data', () {
      // Arrange
      final jsonData = {kmessage: 'Hello there!', 'id': 'test@test.com'};

      // Act
      final message = Message.fromJson(jsonData);

      // Assert
      expect(message.message, 'Hello there!');
      expect(message.id, 'test@test.com');
    });

    test('fromJson handles null values gracefully', () {
      final jsonData = {kmessage: null, 'id': null};

      final message = Message.fromJson(jsonData);

      expect(message.message, '');
      expect(message.id, '');
    });

    test('fromJson handles missing keys gracefully', () {
      final jsonData = <String, dynamic>{};

      final message = Message.fromJson(jsonData);

      expect(message.message, '');
      expect(message.id, '');
    });
  });
}
