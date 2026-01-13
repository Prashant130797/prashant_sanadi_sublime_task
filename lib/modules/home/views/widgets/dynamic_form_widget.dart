import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/form_model.dart';
import '../../controllers/home_controller.dart';
import 'form_controls.dart';

class DynamicFormWidget extends GetView<HomeController> {
  final FormSchema schema;

  const DynamicFormWidget({Key? key, required this.schema}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Map<String, List<Field>> sections = {};
    if (schema.fields != null) {
      for (var field in schema.fields!) {
        String header = field.sectionHeader ?? "General";
        if (!sections.containsKey(header)) {
          sections[header] = [];
        }
        sections[header]!.add(field);
      }
    }

    var sortedKeys = sections.keys.toList();
    sortedKeys.sort((a, b) {
      int orderA = sections[a]!.first.sectionOrder ?? 999;
      int orderB = sections[b]!.first.sectionOrder ?? 999;
      return orderA.compareTo(orderB);
    });

    return Column(
      children: [
        // Render Main Sections
        ...sortedKeys.map((key) {
          return SectionWidget(
            title: key,
            fields: sections[key]!,
            controller: controller,
          );
        }),

        if (schema.child != null)
          ...schema.child!.map((childTable) {
            return ChildTableWidget(
              childTable: childTable,
              controller: controller,
            );
          }),
      ],
    );
  }
}

class SectionWidget extends StatelessWidget {
  final String title;
  final List<Field> fields;
  final HomeController controller;

  const SectionWidget({
    super.key,
    required this.title,
    required this.fields,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    fields.sort((a, b) => (a.ordering ?? 999).compareTo(b.ordering ?? 999));

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const Divider(),
            const SizedBox(height: 10),
            ...fields.map((field) {
              return _buildControl(field);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildControl(Field field) {
    if (field.isControlShow == false) return SizedBox.shrink();


    if (field.controlname == 'dropdown') {
      return Obx(
        () => CustomDropdown(
          field: field,
          selectedValue: controller.formData[field.fieldname],
          onChanged: (val) => controller.updateField(field.fieldname!, val),
        ),
      );
    } else {
      return Obx(
        () => CustomTextField(
          field: field,
          initialValue: controller.formData[field.fieldname],
          onChanged: (val) => controller.updateField(field.fieldname!, val),
        ),
      );
    }
  }
}

class ChildTableWidget extends StatelessWidget {
  final ChildTable childTable;
  final HomeController controller;

  const ChildTableWidget({required this.childTable, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      List<Map<String, dynamic>> rows =
          controller.childFormData[childTable.tableName] ?? [];

      return Card(
        margin: EdgeInsets.symmetric(vertical: 8.0),
        color: Colors.grey[50],
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    childTable.childHeading ??
                        childTable.tableName ??
                        "Details",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  if (childTable.isChildCopy == true)
                    ElevatedButton.icon(
                      onPressed:
                          () => controller.addChildRow(childTable.tableName!),
                      icon: Icon(Icons.add, size: 18),
                      label: Text("Add"),
                      style: ElevatedButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                ],
              ),
              Divider(),
              ...rows.asMap().entries.map((entry) {
                int index = entry.key;
                return _buildRow(index, rows.length);
              }).toList(),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildRow(int index, int totalRows) {
    childTable.fields?.sort(
      (a, b) => (a.ordering ?? 999).compareTo(b.ordering ?? 999),
    );

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (childTable.isChildCopy == true)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Item #${index + 1}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
                if (totalRows > 1)
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed:
                        () => controller.removeChildRow(
                          childTable.tableName!,
                          index,
                        ),
                  ),
              ],
            ),

          if (childTable.fields != null)
            ...childTable.fields!.map((field) {
              return _buildControl(field, index);
            }).toList(),
        ],
      ),
    );
  }

  Widget _buildControl(Field field, int index) {
    if (field.isControlShow == false) return SizedBox.shrink();

    String? currentValue =
        controller.childFormData[childTable.tableName!]![index][field.fieldname]
            as String?;

    if (field.controlname == 'dropdown') {
      return CustomDropdown(
        field: field,
        selectedValue: currentValue,
        onChanged:
            (val) => controller.updateChildField(
              childTable.tableName!,
              index,
              field.fieldname!,
              val,
            ),
      );
    } else {
      return CustomTextField(
        field: field,
        initialValue: currentValue,
       
        key: ValueKey("${childTable.tableName}_${index}_${field.fieldname}"),
        onChanged:
            (val) => controller.updateChildField(
              childTable.tableName!,
              index,
              field.fieldname!,
              val,
            ),
      );
    }
  }
}
