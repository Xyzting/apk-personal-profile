import 'package:flutter/material.dart';

class AddHobbyDialog extends StatefulWidget {
  const AddHobbyDialog({super.key, required this.validasi});

  final String? Function(String nama) validasi;

  @override
  State<AddHobbyDialog> createState() => _AddHobbyDialogState();
}

class _AddHobbyDialogState extends State<AddHobbyDialog> {
  final _controller = TextEditingController();
  String? _pesanError;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _simpan() {
    final error = widget.validasi(_controller.text);
    if (error != null) {
      setState(() => _pesanError = error);
      return;
    }
    Navigator.pop(context, _controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: const Text('Tambah hobi'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 24,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.done,
        onEditingComplete: _simpan,
        onChanged: (_) {
          if (_pesanError != null) setState(() => _pesanError = null);
        },
        decoration: InputDecoration(
          labelText: 'Nama hobi',
          hintText: 'Misalnya: Memancing',
          errorText: _pesanError,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(onPressed: _simpan, child: const Text('Tambah')),
      ],
    );
  }
}
