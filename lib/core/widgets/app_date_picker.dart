import 'package:flutter/material.dart';

class AppDatePicker extends StatefulWidget {
  final DateTime? initialValue;
  final String label;
  final ValueChanged<DateTime?> onChanged;
  final String? errorText;

  const AppDatePicker({
    Key? key,
    this.initialValue,
    required this.label,
    required this.onChanged,
    this.errorText,
  }) : super(key: key);

  @override
  State<AppDatePicker> createState() => _AppDatePickerState();
}

class _AppDatePickerState extends State<AppDatePicker> {
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialValue;
  }

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
      widget.onChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => _pickDate(context),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: widget.label,
              border: OutlineInputBorder(),
              errorText: null, // We'll show error below manually
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: hasError ? Colors.red : Colors.grey,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: hasError ? Colors.red : Theme.of(context).primaryColor,
                  width: 2.0,
                ),
              ),
            ),
            child: Text(
              _selectedDate != null
                  ? "${_selectedDate!.toLocal()}".split(' ')[0]
                  : 'Select date',
              style: TextStyle(
                color: _selectedDate != null
                    ? Colors.black
                    : Theme.of(context).hintColor,
              ),
            ),
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(left: 12.0, top: 4.0),
            child: Text(
              widget.errorText!,
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }
}