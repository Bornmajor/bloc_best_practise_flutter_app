import 'package:flutter/material.dart';

class GenericDropdownPicker extends StatefulWidget {
  final List<String> options;
  final String? label;
  final String? initialValue;
  final ValueChanged<String?> onChanged;

  const GenericDropdownPicker({
    Key? key,
    required this.options,
    this.label,
    this.initialValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<GenericDropdownPicker> createState() => _GenericDropdownPickerState();
}

class _GenericDropdownPickerState extends State<GenericDropdownPicker> {
  String? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: _selectedValue,
      decoration: InputDecoration(
        labelText: widget.label,
        border: OutlineInputBorder(),
      ),
      items: widget.options
          .map((option) => DropdownMenuItem(
                value: option,
                child: Text(option),
              ))
          .toList(),
      onChanged: (value) {
        setState(() => _selectedValue = value);
        widget.onChanged(value);
      },
    );
  }
}