import '../models/form_model.dart';
import '../provider/api_provider.dart';

class FormRepository {
  final ApiProvider apiProvider;

  FormRepository({required this.apiProvider});

  Future<List<FormSchema>> getForms({bool isOnline = true}) async {
    if (isOnline) {
      try {
        return await apiProvider.getFormSchema();
      } catch (e) {
        return await apiProvider.getCachedFormSchema();
      }
    } else {
      return await apiProvider.getCachedFormSchema();
    }
  }
}
