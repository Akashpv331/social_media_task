import 'package:flutter/material.dart';

class SimpleMultiSelectWithOthers extends StatefulWidget {
  final List<String> options;
  final Function(List<String>) onChanged;

  const SimpleMultiSelectWithOthers({
    required this.options,
    required this.onChanged,
    Key? key,
  }) : super(key: key);

  @override
  State<SimpleMultiSelectWithOthers> createState() =>
      _SimpleMultiSelectWithOthersState();
}

class _SimpleMultiSelectWithOthersState
    extends State<SimpleMultiSelectWithOthers> {
  List<String> selected = [];
  String? otherText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Select Interests", style: TextStyle(fontWeight: FontWeight.bold)),
        ...widget.options.map((option) {
          return CheckboxListTile(
            title: Text(option),
            value: selected.contains(option),
            onChanged: (value) {
              setState(() {
                if (value == true) {
                  selected.add(option);
                } else {
                  selected.remove(option);
                  if (option == 'Others') otherText = null;
                }
                updateSelection();
              });
            },
          );
        }).toList(),
        if (selected.contains('Others'))
          TextField(
            decoration: InputDecoration(
              labelText: "Enter other interest",
              border: OutlineInputBorder(),
            ),
            onChanged: (val) {
              otherText = val;
              updateSelection();
            },
          ),
      ],
    );
  }

  void updateSelection() {
    List<String> finalList = List.from(selected);
    if (finalList.contains('Others')) {
      finalList.remove('Others');
      if (otherText != null && otherText!.isNotEmpty) {
        finalList.add(otherText!);
      }
    }
    widget.onChanged(finalList);
  }
}
