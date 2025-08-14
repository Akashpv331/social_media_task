import 'package:flutter/material.dart';

class DropdownWithOthers extends StatefulWidget {
  final String label;
  final List<String> items;
  final String? value;
  final Function(String) onChanged;

  const DropdownWithOthers({
    required this.label,
    required this.items,
    required this.onChanged,
    this.value,
    Key? key,
  }) : super(key: key);

  @override
  State<DropdownWithOthers> createState() => _DropdownWithOthersState();
}

class _DropdownWithOthersState extends State<DropdownWithOthers> {
  String? selectedValue;
  String? otherText;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<String>(
          value: selectedValue,
          hint: Text(widget.label),
          items: widget.items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (val) {
            setState(() {
              selectedValue = val;
              if (val != 'others') {
                widget.onChanged(val!);
              } else {
                widget.onChanged('');
              }
            });
          },
          decoration: InputDecoration(border: OutlineInputBorder()),
        ),
        if (selectedValue == 'others')
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: TextField(
              decoration: InputDecoration(
                labelText: "Please enter",
                border: OutlineInputBorder(),
              ),
              onChanged: (val) {
                otherText = val;
                widget.onChanged(val); 
              },
            ),
          ),
      ],
    );
  }
}
