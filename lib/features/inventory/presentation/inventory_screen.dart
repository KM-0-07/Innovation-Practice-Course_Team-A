import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/firebase/firebase_providers.dart';
import '../../../core/widgets/error_snackbar.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../domain/inventory_item.dart';
import 'inventory_view_model.dart';

class InventoryScreen extends ConsumerWidget {
  const InventoryScreen({super.key});

  Future<void> _addItem(BuildContext context, WidgetRef ref) async {
    final input = await showDialog<_NewItemInput>(
      context: context,
      builder: (context) => const _AddItemDialog(),
    );
    if (input == null) return;
    try {
      await ref.read(inventoryViewModelProvider.notifier).addItem(
            name: input.name,
            quantity: input.quantity,
            unit: input.unit,
            expiresOn: input.expiresOn,
          );
    } catch (e) {
      if (context.mounted) showErrorSnackBar(context, e);
    }
  }

  Future<void> _deleteItem(
    BuildContext context,
    WidgetRef ref,
    InventoryItem item,
  ) async {
    try {
      await ref.read(inventoryViewModelProvider.notifier).deleteItem(item.id);
    } catch (e) {
      if (context.mounted) showErrorSnackBar(context, e);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsState = ref.watch(inventoryViewModelProvider);
    final firebaseReady = ref.watch(firebaseReadyProvider);
    ref.listenAsyncErrors(context, inventoryViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('食材在庫')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addItem(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('食材を追加'),
      ),
      body: ContentConstraint(
        child: Column(
          children: [
            if (!firebaseReady)
              MaterialBanner(
                leading: const Icon(Icons.cloud_off),
                content: const Text(
                  'ローカルモードで動作中(Firebase未接続)。データはアプリ終了時に失われます。',
                ),
                actions: const [SizedBox.shrink()],
              ),
            Expanded(
              child: switch (itemsState) {
                AsyncValue(value: final List<InventoryItem> items)
                    when items.isNotEmpty =>
                  ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
                    itemCount: items.length,
                    itemBuilder: (context, index) => _InventoryTile(
                      item: items[index],
                      onDelete: () =>
                          _deleteItem(context, ref, items[index]),
                    ),
                  ),
                AsyncValue(isLoading: true) =>
                  const Center(child: CircularProgressIndicator()),
                // Empty list, or error (details surfaced via SnackBar).
                _ => Center(
                    child: Text(
                      '在庫はまだ登録されていません',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _InventoryTile extends StatelessWidget {
  const _InventoryTile({required this.item, required this.onDelete});

  final InventoryItem item;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final days = item.daysUntilExpiry();
    final (expiryText, expiryColor) = switch (days) {
      null => ('期限なし', colorScheme.outline),
      < 0 => ('期限切れ', colorScheme.error),
      <= 2 => ('あと$days日', colorScheme.error),
      <= 5 => ('あと$days日', colorScheme.tertiary),
      _ => ('あと$days日', colorScheme.outline),
    };

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colorScheme.secondaryContainer,
          child: Text(
            item.name.characters.first,
            style: TextStyle(color: colorScheme.onSecondaryContainer),
          ),
        ),
        title: Text(item.name),
        subtitle: Text('${_formatQuantity(item.quantity)}${item.unit} ・ $expiryText',
            style: TextStyle(color: expiryColor)),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          tooltip: '削除',
          onPressed: onDelete,
        ),
      ),
    );
  }

  String _formatQuantity(double quantity) => quantity == quantity.roundToDouble()
      ? quantity.toInt().toString()
      : quantity.toString();
}

class _NewItemInput {
  const _NewItemInput({
    required this.name,
    required this.quantity,
    required this.unit,
    this.expiresOn,
  });

  final String name;
  final double quantity;
  final String unit;
  final DateTime? expiresOn;
}

class _AddItemDialog extends StatefulWidget {
  const _AddItemDialog();

  @override
  State<_AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends State<_AddItemDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');
  final _unitController = TextEditingController(text: '個');
  DateTime? _expiresOn;

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _unitController.dispose();
    super.dispose();
  }

  Future<void> _pickExpiry() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _expiresOn ?? now,
      firstDate: now.subtract(const Duration(days: 30)),
      lastDate: now.add(const Duration(days: 365 * 3)),
    );
    if (picked != null) setState(() => _expiresOn = picked);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop(
      _NewItemInput(
        name: _nameController.text.trim(),
        quantity: double.parse(_quantityController.text),
        unit: _unitController.text.trim().isEmpty
            ? '個'
            : _unitController.text.trim(),
        expiresOn: _expiresOn,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('食材を追加'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              autofocus: true,
              decoration: const InputDecoration(labelText: '食材名'),
              validator: (value) =>
                  (value == null || value.trim().isEmpty) ? '食材名を入力してください' : null,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _quantityController,
                    decoration: const InputDecoration(labelText: '数量'),
                    keyboardType: const TextInputType.numberWithOptions(
                        decimal: true),
                    validator: (value) {
                      final parsed = double.tryParse(value ?? '');
                      return (parsed == null || parsed <= 0)
                          ? '正の数を入力してください'
                          : null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _unitController,
                    decoration: const InputDecoration(labelText: '単位'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _pickExpiry,
              icon: const Icon(Icons.event),
              label: Text(
                _expiresOn == null
                    ? '賞味期限を設定(任意)'
                    : '期限: ${_expiresOn!.year}/${_expiresOn!.month}/${_expiresOn!.day}',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('キャンセル'),
        ),
        FilledButton(onPressed: _submit, child: const Text('追加')),
      ],
    );
  }
}
