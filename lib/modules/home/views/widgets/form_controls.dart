import 'package:flutter/material.dart';
import '../../../../data/models/form_model.dart';

class CustomTextField extends StatelessWidget {
  final Field field;
  final Function(String) onChanged;
  final String? initialValue;

  const CustomTextField({
    Key? key,
    required this.field,
    required this.onChanged,
    this.initialValue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        initialValue: initialValue,
        decoration: InputDecoration(
          labelText: field.yourlabel ?? field.fieldname,
          border: OutlineInputBorder(),
          hintText: field.yourlabel,
        ),
        keyboardType:
            field.type == 'number' ? TextInputType.number : TextInputType.text,
        enabled: field.isEditable ?? true,
        onChanged: onChanged,
        validator: (value) {
          if (field.isRequired == true && (value == null || value.isEmpty)) {
            return '${field.yourlabel} is required';
          }
          return null;
        },
      ),
    );
  }
}

class CustomDropdown extends StatelessWidget {
  final Field field;
  final Function(String?) onChanged;
  final String? selectedValue;

  const CustomDropdown({
    Key? key,
    required this.field,
    required this.onChanged,
    this.selectedValue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    List<DropdownMenuItem<String>> items = [];

    if (field.dropDownValues != null && field.dropDownValues!.isNotEmpty) {
      items =
          field.dropDownValues!
              .map(
                (e) => DropdownMenuItem<String>(
                  value: e.toString(),
                  child: Text(e.toString()),
                ),
              )
              .toList();
    } else {

      items = [
        DropdownMenuItem(value: "Option 1", child: Text("Option 1")),
        DropdownMenuItem(value: "Option 2", child: Text("Option 2")),
      ];
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: DropdownButtonFormField<String>(
        value: selectedValue,
        decoration: InputDecoration(
          labelText: field.yourlabel ?? field.fieldname,
          border: OutlineInputBorder(),
        ),
        items: items,
        onChanged: (field.isEditable ?? true) ? onChanged : null,
        validator: (value) {
          if (field.isRequired == true && value == null) {
            return '${field.yourlabel} is required';
          }
          return null;
        },
      ),
    );
  }
}
