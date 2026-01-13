// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'form_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FormSchema _$FormSchemaFromJson(Map<String, dynamic> json) => FormSchema(
  id: json['_id'] as String?,
  tableName: json['tableName'] as String?,
  menuID: json['menuID'] as String?,
  fields: (json['fields'] as List<dynamic>?)
      ?.map((e) => Field.fromJson(e as Map<String, dynamic>))
      .toList(),
  child: (json['child'] as List<dynamic>?)
      ?.map((e) => ChildTable.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$FormSchemaToJson(FormSchema instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'tableName': instance.tableName,
      'menuID': instance.menuID,
      'fields': instance.fields,
      'child': instance.child,
    };

Field _$FieldFromJson(Map<String, dynamic> json) => Field(
  id: json['_id'] as String?,
  fieldname: json['fieldname'] as String?,
  yourlabel: json['yourlabel'] as String?,
  controlname: json['controlname'] as String?,
  isControlShow: json['isControlShow'] as bool?,
  type: json['type'] as String?,
  isRequired: json['isRequired'] as bool?,
  isEditable: json['isEditable'] as bool?,
  sectionHeader: json['sectionHeader'] as String?,
  sectionOrder: (json['sectionOrder'] as num?)?.toInt(),
  referenceTable: json['referenceTable'] as String?,
  referenceColumn: json['referenceColumn'] as String?,
  dropdownFilter: json['dropdownFilter'] as String?,
  dropDownValues: json['dropDownValues'] as List<dynamic>?,
  ordering: (json['ordering'] as num?)?.toInt(),
  size: (json['size'] as num?)?.toInt(),
);

Map<String, dynamic> _$FieldToJson(Field instance) => <String, dynamic>{
  '_id': instance.id,
  'fieldname': instance.fieldname,
  'yourlabel': instance.yourlabel,
  'controlname': instance.controlname,
  'isControlShow': instance.isControlShow,
  'type': instance.type,
  'isRequired': instance.isRequired,
  'isEditable': instance.isEditable,
  'sectionHeader': instance.sectionHeader,
  'sectionOrder': instance.sectionOrder,
  'referenceTable': instance.referenceTable,
  'referenceColumn': instance.referenceColumn,
  'dropdownFilter': instance.dropdownFilter,
  'dropDownValues': instance.dropDownValues,
  'ordering': instance.ordering,
  'size': instance.size,
};

ChildTable _$ChildTableFromJson(Map<String, dynamic> json) => ChildTable(
  id: json['_id'] as String?,
  tableName: json['tableName'] as String?,
  childHeading: json['childHeading'] as String?,
  isChildCopy: json['isChildCopy'] as bool?,
  fields: (json['fields'] as List<dynamic>?)
      ?.map((e) => Field.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ChildTableToJson(ChildTable instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'tableName': instance.tableName,
      'childHeading': instance.childHeading,
      'isChildCopy': instance.isChildCopy,
      'fields': instance.fields,
    };
