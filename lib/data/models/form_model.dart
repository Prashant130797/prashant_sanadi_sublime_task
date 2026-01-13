import 'package:json_annotation/json_annotation.dart';

part 'form_model.g.dart';

@JsonSerializable()
class FormSchema {
  @JsonKey(name: '_id')
  final String? id;
  final String? tableName;
  final String? menuID;
  final List<Field>? fields;
  final List<ChildTable>? child;

  FormSchema({this.id, this.tableName, this.menuID, this.fields, this.child});

  factory FormSchema.fromJson(Map<String, dynamic> json) =>
      _$FormSchemaFromJson(json);

  Map<String, dynamic> toJson() => _$FormSchemaToJson(this);
}

@JsonSerializable()
class Field {
  @JsonKey(name: '_id')
  final String? id;
  final String? fieldname;
  final String? yourlabel;
  final String? controlname;
  final bool? isControlShow;
  final String? type;
  final bool? isRequired;
  final bool? isEditable;
  final String? sectionHeader;
  final int? sectionOrder;
  final String? referenceTable;
  final String? referenceColumn;
  final String? dropdownFilter;
  final List<dynamic>? dropDownValues;
  final int? ordering;
  final int? size;

  Field({
    this.id,
    this.fieldname,
    this.yourlabel,
    this.controlname,
    this.isControlShow,
    this.type,
    this.isRequired,
    this.isEditable,
    this.sectionHeader,
    this.sectionOrder,
    this.referenceTable,
    this.referenceColumn,
    this.dropdownFilter,
    this.dropDownValues,
    this.ordering,
    this.size,
  });

  factory Field.fromJson(Map<String, dynamic> json) => _$FieldFromJson(json);

  Map<String, dynamic> toJson() => _$FieldToJson(this);
}

@JsonSerializable()
class ChildTable {
  @JsonKey(name: '_id')
  final String? id;
  final String? tableName;
  final String? childHeading;
  final bool? isChildCopy;
  final List<Field>? fields;

  ChildTable({
    this.id,
    this.tableName,
    this.childHeading,
    this.isChildCopy,
    this.fields,
  });

  factory ChildTable.fromJson(Map<String, dynamic> json) =>
      _$ChildTableFromJson(json);

  Map<String, dynamic> toJson() => _$ChildTableToJson(this);
}
