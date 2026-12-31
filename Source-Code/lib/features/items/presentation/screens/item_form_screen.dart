import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/models/sample_item.dart';
import '../controllers/items_controller.dart';

/// Form screen for creating a new [SampleItem] or editing an existing one.
class ItemFormScreen extends StatefulWidget {
  const ItemFormScreen({
    required this.controller,
    this.existingItem,
    super.key,
  });

  final ItemsController controller;
  final SampleItem? existingItem;

  bool get isEditing => existingItem != null;

  @override
  State<ItemFormScreen> createState() => _ItemFormScreenState();
}

class _ItemFormScreenState extends State<ItemFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.existingItem?.title ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.existingItem?.description ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmitting = true);

    final bool success;
    if (widget.isEditing) {
      success = await widget.controller.updateItem(
        widget.existingItem!.copyWith(
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
        ),
      );
    } else {
      success = await widget.controller.addItem(
        title: _titleController.text,
        description: _descriptionController.text,
      );
    }

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (success) {
      context.showSnackBar(
        widget.isEditing ? AppStrings.itemUpdated : AppStrings.itemCreated,
      );
      Navigator.of(context).pop(true);
    } else {
      context.showSnackBar(
        widget.controller.errorMessage ?? AppStrings.genericError,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: widget.isEditing
          ? AppStrings.editItemTitle
          : AppStrings.createItemTitle,
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                controller: _titleController,
                label: AppStrings.titleLabel,
                hint: AppStrings.titleHint,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                autofocus: !widget.isEditing,
                validator: (value) => Validators.compose(value, [
                  (v) => Validators.required(v, fieldName: 'Title'),
                  (v) => Validators.minLength(v, 3, fieldName: 'Title'),
                ]),
              ),
              const SizedBox(height: AppConstants.spacingMd),
              AppTextField(
                controller: _descriptionController,
                label: AppStrings.descriptionLabel,
                hint: AppStrings.descriptionHint,
                textCapitalization: TextCapitalization.sentences,
                maxLines: 4,
                minLines: 3,
                validator: (value) => Validators.maxLength(
                  value,
                  280,
                  fieldName: 'Description',
                ),
              ),
              const SizedBox(height: AppConstants.spacingLg),
              AppButton(
                label: AppStrings.save,
                icon: Icons.check,
                isLoading: _isSubmitting,
                isExpanded: true,
                onPressed: _submit,
              ),
              const SizedBox(height: AppConstants.spacingXs),
              AppButton(
                label: AppStrings.cancel,
                variant: AppButtonVariant.text,
                isExpanded: true,
                onPressed: _isSubmitting
                    ? null
                    : () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
