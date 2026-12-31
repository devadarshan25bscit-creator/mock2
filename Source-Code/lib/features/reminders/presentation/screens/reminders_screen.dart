import 'package:flutter/material.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../guides/guides.dart';
import '../../../items/items.dart';
import '../../domain/models/reminder_models.dart';
import '../controllers/reminders_controller.dart';

/// Screen for managing optional reminders and notification preferences.
class RemindersScreen extends StatelessWidget {
  const RemindersScreen({
    required this.remindersController,
    required this.guidesController,
    required this.itemsController,
    super.key,
  });

  final RemindersController remindersController;
  final GuidesController guidesController;
  final ItemsController itemsController;

  Future<void> _openCreateDialog(BuildContext context) async {
    final formKey = GlobalKey<FormState>();
    final titleController = TextEditingController();
    var selectedKind = ReminderKind.deadline;
    var daysAhead = 3;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.xs,
                AppSpacing.lg,
                MediaQuery.of(context).viewInsets.bottom + AppSpacing.lg,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'New Optional Reminder',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      controller: titleController,
                      label: 'Reminder title',
                      hint: 'e.g. Submit Passport renewal',
                      validator: (v) =>
                          Validators.required(v, fieldName: 'Reminder title'),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: [
                        for (final kind in ReminderKind.values)
                          ChoiceChip(
                            label: Text(kind.label),
                            selected: selectedKind == kind,
                            onSelected: (_) =>
                                setModalState(() => selectedKind = kind),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SegmentedButton<int>(
                      segments: const [
                        ButtonSegment(value: 1, label: Text('Tomorrow')),
                        ButtonSegment(value: 3, label: Text('In 3 days')),
                        ButtonSegment(value: 7, label: Text('Next week')),
                      ],
                      selected: {daysAhead},
                      onSelectionChanged: (sel) =>
                          setModalState(() => daysAhead = sel.first),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppButton(
                      label: 'Save Reminder',
                      icon: Icons.add_alert_rounded,
                      isExpanded: true,
                      onPressed: () {
                        if (!(formKey.currentState?.validate() ?? false)) return;
                        remindersController.addReminder(
                          title: titleController.text,
                          kind: selectedKind,
                          dueAt: DateTime.now().add(Duration(days: daysAhead)),
                          subtitle:
                              'Due in $daysAhead ${daysAhead == 1 ? 'day' : 'days'}',
                        );
                        Navigator.of(sheetContext).pop();
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
    titleController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Reminders & Alerts',
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openCreateDialog(context),
        icon: const Icon(Icons.add_alert_rounded),
        label: const Text('Add Reminder'),
      ),
      body: ListenableBuilder(
        listenable: Listenable.merge([
          remindersController,
          guidesController,
          itemsController,
        ]),
        builder: (context, _) {
          final prefs = remindersController.preferences;
          final reminders = remindersController.reminders;
          final incompleteChecklists =
              guidesController.guidesWithSavedChecklists;
          final savedGuides = guidesController.savedGuides;

          return ListView(
            children: [
              const SectionHeader(title: 'Notification Preferences'),
              const SizedBox(height: AppSpacing.xs),
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    SwitchListTile(
                      secondary: const AppIconBadge(
                        icon: Icons.notifications_active_rounded,
                        tone: AppIconBadgeTone.primary,
                        size: 36,
                        iconSize: 20,
                      ),
                      title: const Text('Enable Optional Reminders'),
                      subtitle: const Text(
                        'Show deadline, checklist, and task alerts',
                      ),
                      value: prefs.notificationsEnabled,
                      onChanged: remindersController.setNotificationsEnabled,
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('Deadline Reminders'),
                      subtitle: const Text('Alert before form cut-off dates'),
                      value: prefs.deadlineReminders,
                      onChanged: prefs.notificationsEnabled
                          ? remindersController.setDeadlineReminders
                          : null,
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('Incomplete Checklists'),
                      subtitle: const Text('Nudge for missing documents/steps'),
                      value: prefs.checklistReminders,
                      onChanged: prefs.notificationsEnabled
                          ? remindersController.setChecklistReminders
                          : null,
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('Saved Application Tasks'),
                      subtitle: const Text('Follow up on bookmarked guides'),
                      value: prefs.savedTaskReminders,
                      onChanged: prefs.notificationsEnabled
                          ? remindersController.setSavedTaskReminders
                          : null,
                    ),
                    const Divider(),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Deadline Lead Time',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          SizedBox(
                            width: double.infinity,
                            child: SegmentedButton<int>(
                              segments: const [
                                ButtonSegment(value: 24, label: Text('24h')),
                                ButtonSegment(value: 48, label: Text('48h')),
                                ButtonSegment(value: 72, label: Text('72h')),
                              ],
                              selected: {prefs.leadTimeHours},
                              onSelectionChanged: prefs.notificationsEnabled
                                  ? (sel) => remindersController
                                      .setLeadTimeHours(sel.first)
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const SectionHeader(
                title: 'Quick Add from Your Workspace',
                subtitle: 'Turn checklists or saved guides into reminders',
              ),
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  for (final guide in incompleteChecklists.take(2))
                    ActionChip(
                      avatar: const Icon(Icons.checklist_rounded, size: 16),
                      label: Text('Finish ${guide.title}'),
                      onPressed: () => remindersController.addReminder(
                        title: 'Finish ${guide.title}',
                        subtitle: 'Incomplete checklist reminder',
                        kind: ReminderKind.checklist,
                        dueAt: DateTime.now().add(const Duration(days: 1)),
                        guideId: guide.id,
                      ),
                    ),
                  for (final guide in savedGuides.take(2))
                    ActionChip(
                      avatar: const Icon(Icons.bookmark_rounded, size: 16),
                      label: Text('Review ${guide.title}'),
                      onPressed: () => remindersController.addReminder(
                        title: 'Review ${guide.title}',
                        subtitle: guide.deadlineNote,
                        kind: ReminderKind.savedTask,
                        dueAt: DateTime.now().add(const Duration(days: 2)),
                        guideId: guide.id,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              SectionHeader(
                title: 'Your Reminders',
                subtitle: '${remindersController.activeCount} active',
              ),
              const SizedBox(height: AppSpacing.xs),
              if (reminders.isEmpty)
                EmptyStateView(
                  icon: Icons.notifications_none_rounded,
                  title: 'No reminders set',
                  subtitle:
                      'Tap Add Reminder or use a quick-add chip above to schedule an optional alert.',
                  tone: AppIconBadgeTone.secondary,
                  actionLabel: 'Add Reminder',
                  onAction: () => _openCreateDialog(context),
                )
              else
                for (final reminder in reminders) ...[
                  AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                      vertical: AppSpacing.xs,
                    ),
                    child: ListTile(
                      leading: Checkbox(
                        value: reminder.isCompleted,
                        onChanged: (_) =>
                            remindersController.toggleCompleted(reminder.id),
                      ),
                      title: Text(
                        reminder.title,
                        style: TextStyle(
                          decoration: reminder.isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle: Text(
                        '${reminder.kind.label} • ${reminder.subtitle.isEmpty ? 'Scheduled' : reminder.subtitle}',
                      ),
                      trailing: IconButton(
                        tooltip: 'Delete reminder',
                        icon: const Icon(Icons.delete_outline_rounded),
                        onPressed: () =>
                            remindersController.deleteReminder(reminder.id),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              const SizedBox(height: AppSpacing.xxl),
            ],
          );
        },
      ),
    );
  }
}
