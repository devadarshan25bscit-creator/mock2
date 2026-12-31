import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/assistant/assistant.dart';
import 'package:formly_app/features/guides/guides.dart';

void main() {
  group('AssistantController', () {
    test('starts with welcome message and answers using verified guides', () {
      final controller = AssistantController(SampleGuides.all);
      addTearDown(controller.dispose);

      expect(controller.messages.length, 1);
      expect(controller.messages.first.suggestedFollowUps, isNotEmpty);

      controller.sendMessage('What documents do I need for a passport?');
      expect(controller.messages.length, 3);
      final reply = controller.messages.last;
      expect(reply.sourceGuides.map((g) => g.id), contains('g1'));
      expect(reply.text, contains('Proof of citizenship'));

      controller.sendMessage('What is the difference between Gross and Net?');
      final incomeReply = controller.messages.last;
      expect(incomeReply.sourceGuides.map((g) => g.id), contains('g8'));
      expect(incomeReply.text, contains('Gross vs. Net Monthly Income'));
    });

    test('handles unknown topics gracefully and resets conversation', () {
      final controller = AssistantController(SampleGuides.all);
      addTearDown(controller.dispose);

      controller.sendMessage('xyzzy unknown topic');
      expect(controller.messages.last.sourceGuides, isEmpty);
      expect(controller.messages.last.suggestedFollowUps, isNotEmpty);

      controller.clearConversation();
      expect(controller.messages.length, 1);
    });
  });
}
