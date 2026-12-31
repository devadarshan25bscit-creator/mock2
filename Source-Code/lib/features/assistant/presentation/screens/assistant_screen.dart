import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../guides/guides.dart';
import '../../data/formly_assistant_engine.dart';
import '../../domain/models/assistant_message.dart';
import '../controllers/assistant_controller.dart';

/// Conversational Formly Assistant screen grounded in verified guide content.
class AssistantScreen extends StatefulWidget {
  const AssistantScreen({
    required this.assistantController,
    required this.guidesController,
    super.key,
  });

  final AssistantController assistantController;
  final GuidesController guidesController;

  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  final _inputController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    _inputController.clear();
    widget.assistantController.sendMessage(trimmed);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _openGuide(GuideItem guide) {
    widget.guidesController.markViewed(guide);
    Navigator.of(context).pushNamed(AppRoutes.guideDetail, arguments: guide);
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Formly Assistant',
      actions: [
        IconButton(
          tooltip: 'Reset chat',
          icon: const Icon(Icons.refresh_rounded),
          onPressed: widget.assistantController.clearConversation,
        ),
      ],
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.xs,
        AppSpacing.md,
        AppSpacing.md,
      ),
      body: ListenableBuilder(
        listenable: widget.assistantController,
        builder: (context, _) {
          final messages = widget.assistantController.messages;
          final latestSuggestions = messages.isNotEmpty &&
                  messages.last.suggestedFollowUps.isNotEmpty
              ? messages.last.suggestedFollowUps
              : FormlyAssistantEngine.starterQuestions.take(3).toList();

          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  controller: _scrollController,
                  itemCount: messages.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    return _MessageBubble(
                      message: message,
                      onOpenGuide: _openGuide,
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: latestSuggestions.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(width: AppSpacing.xs),
                  itemBuilder: (context, index) {
                    final question = latestSuggestions[index];
                    return ActionChip(
                      avatar: Icon(
                        Icons.auto_awesome_rounded,
                        size: 16,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      label: Text(question),
                      onPressed: () => _send(question),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      controller: _inputController,
                      hint: 'Ask about forms, fees, documents, or fields...',
                      textInputAction: TextInputAction.send,
                      onFieldSubmitted: _send,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  FilledButton(
                    onPressed: () => _send(_inputController.text),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(48, 48),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.message,
    required this.onOpenGuide,
  });

  final AssistantMessage message;
  final ValueChanged<GuideItem> onOpenGuide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isUser = message.sender == AssistantSender.user;

    if (isUser) {
      return Align(
        alignment: Alignment.centerRight,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 320),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(AppRadii.lg),
          ),
          child: Text(
            message.text,
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white),
          ),
        ),
      );
    }

    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: AppCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const AppIconBadge(
                    icon: Icons.auto_awesome_rounded,
                    tone: AppIconBadgeTone.primary,
                    size: 28,
                    iconSize: 16,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    'Formly Assistant',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                message.text,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              if (message.sourceGuides.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Verified Guide Sources',
                  style: theme.textTheme.labelMedium,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    for (final guide in message.sourceGuides)
                      ActionChip(
                        avatar: Icon(guide.icon, size: 16),
                        label: Text(guide.title),
                        onPressed: () => onOpenGuide(guide),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
