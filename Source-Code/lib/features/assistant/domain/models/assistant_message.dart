import '../../../guides/domain/models/guide_item.dart';

enum AssistantSender { user, assistant }

/// A single message in the conversational Formly Assistant thread.
class AssistantMessage {
  const AssistantMessage({
    required this.id,
    required this.sender,
    required this.text,
    required this.timestamp,
    this.sourceGuides = const [],
    this.suggestedFollowUps = const [],
  });

  final String id;
  final AssistantSender sender;
  final String text;
  final DateTime timestamp;
  final List<GuideItem> sourceGuides;
  final List<String> suggestedFollowUps;
}
