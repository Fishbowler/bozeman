import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Shows a dialog for picking a duration as MM:SS.
/// Returns total seconds, or null if cancelled.
Future<int?> showDurationPicker(
  BuildContext context, {
  required int initialSeconds,
}) async {
  return showDialog<int>(
    context: context,
    builder: (ctx) => _DurationPickerDialog(initialSeconds: initialSeconds),
  );
}

class _DurationPickerDialog extends StatefulWidget {
  const _DurationPickerDialog({required this.initialSeconds});
  final int initialSeconds;

  @override
  State<_DurationPickerDialog> createState() => _DurationPickerDialogState();
}

class _DurationPickerDialogState extends State<_DurationPickerDialog> {
  late final TextEditingController _minutesCtrl;
  late final TextEditingController _secondsCtrl;
  String? _error;

  @override
  void initState() {
    super.initState();
    final m = widget.initialSeconds ~/ 60;
    final s = widget.initialSeconds % 60;
    _minutesCtrl = TextEditingController(text: m.toString());
    _secondsCtrl = TextEditingController(text: s.toString().padLeft(2, '0'));
  }

  @override
  void dispose() {
    _minutesCtrl.dispose();
    _secondsCtrl.dispose();
    super.dispose();
  }

  void _confirm() {
    final minutes = int.tryParse(_minutesCtrl.text) ?? 0;
    final seconds = int.tryParse(_secondsCtrl.text) ?? 0;
    if (seconds > 59) {
      setState(() => _error = 'Seconds must be 0–59');
      return;
    }
    final total = minutes * 60 + seconds;
    if (total <= 0) {
      setState(() => _error = 'Duration must be greater than 0');
      return;
    }
    Navigator.of(context).pop(total);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Set duration'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _minutesCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Minutes',
                    border: OutlineInputBorder(),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text(':', style: TextStyle(fontSize: 24)),
              ),
              Expanded(
                child: TextField(
                  controller: _secondsCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Seconds',
                    border: OutlineInputBorder(),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(null),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _confirm,
          child: const Text('OK'),
        ),
      ],
    );
  }
}
