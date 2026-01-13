import 'package:get/get.dart';
import '../../../data/models/form_model.dart';
import '../../../data/provider/api_provider.dart';
import '../../../data/repository/form_repository.dart';

class HomeController extends GetxController {
  final FormRepository repository;

  HomeController({FormRepository? repository})
    : this.repository =
          repository ?? FormRepository(apiProvider: ApiProvider());

  var isLoading = true.obs;
  var formList = <FormSchema>[].obs;


  var formData = <String, dynamic>{}.obs;

  var childFormData = <String, List<Map<String, dynamic>>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchForm();
  }

  void fetchForm() async {
    isLoading(true);
    try {
      var result = await repository.getForms(isOnline: true);
      if (result.isNotEmpty) {
        formList.assignAll(result);
        initializeChildData(result);
      }
    } catch (e) {
      print('Error fetching form: $e');
      Get.snackbar("Error", "Failed to load form");
    } finally {
      isLoading(false);
    }
  }

  void initializeChildData(List<FormSchema> schemas) {
    for (var schema in schemas) {
      if (schema.child != null) {
        for (var child in schema.child!) {
          if (!childFormData.containsKey(child.tableName)) {
            childFormData[child.tableName!] = [
              {},
            ]; 
            if (child.isChildCopy == true) {
              childFormData[child.tableName!] = [{}];
            } else {
             
              childFormData[child.tableName!] = [{}];
            }
          }
        }
      }
    }
  }

  void updateField(String fieldName, dynamic value) {
    formData[fieldName] = value;
  }

  void updateChildField(
    String tableName,
    int index,
    String fieldName,
    dynamic value,
  ) {
    if (childFormData.containsKey(tableName)) {
      var rows = childFormData[tableName]!;
      if (index < rows.length) {
        rows[index][fieldName] = value;
        childFormData.refresh(); 
      }
    }
  }

  void addChildRow(String tableName) {
    if (childFormData.containsKey(tableName)) {
      childFormData[tableName]!.add({});
      childFormData.refresh();
    }
  }

  void removeChildRow(String tableName, int index) {
    if (childFormData.containsKey(tableName) &&
        childFormData[tableName]!.length > 1) {
      childFormData[tableName]!.removeAt(index);
      childFormData.refresh();
    }
  }

  void handleSubmit() {

    print('Main Data: $formData');
    print('Child Data: $childFormData');

    Get.snackbar("Success", "Form Submitted (Check Console)");
  }
}
