import 'package:flutter/foundation.dart';

import '../../../guides/domain/models/guide_item.dart';
import '../../data/formly_assistant_engine.dart';
import '../../domain/models/assistant_message.dart';

/// Manages conversational Q&A state grounded in Formly's verified guides.
class AssistantController extends ChangeNotifier {
  AssistantController(List<GuideItem> guides)
      : _engine = FormlyAssistantEngine(guides) {
    _addWelcomeMessage();
  }

  final FormlyAssistantEngine _engine;
  final List<AssistantMessage> _messages = [];
  int _nextId = 1;

  List<AssistantMessage> get messages => List<AssistantMessage>.unmodifiable(_messages);

  void _addWelcomeMessage() {
    _messages.add(
      AssistantMessage(
        id: 'msg_${_nextId++}',
        sender: AssistantSender.assistant,
        text:
            'Hi! I’m your Formly Assistant. Every answer I give is grounded in Formly’s verified guides. Ask me about documents, eligibility, fees, deadlines, or confusing form fields.',
        timestamp: DateTime.now(),
        suggestedFollowUps: FormlyAssistantEngine.starterQuestions.take(4).toList(),
      ),
    );
  }

  void sendMessage(String rawText) {
    final trimmed = rawText.trim();
    if (trimmed.isEmpty) return;

    _messages.add(
      AssistantMessage(
        id: 'msg_${_nextId++}',
        sender: AssistantSender.user,
        text: trimmed,
        timestamp: DateTime.now(),
      ),
    );

    final reply = _engine.answer(trimmed);
    _messages.add(
      AssistantMessage(
        id: 'msg_${_nextId++}',
        sender: AssistantSender.assistant,
        text: reply.text,
        timestamp: DateTime.now(),
        sourceGuides: reply.sourceGuides,
        suggestedFollowUps: reply.followUps,
      ),
    );

    notifyListeners();
  }

  void clearConversation() {
    _messages.clear();
    _addWelcomeMessage();
    notifyListeners();
  }
}
