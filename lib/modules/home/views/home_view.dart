import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import 'widgets/dynamic_form_widget.dart';

class HomeView extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dynamic Form'),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () => controller.fetchForm(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.formList.isEmpty) {
          return Center(child: Text("No Form Data Found"));
        }

        final formSchema = controller.formList.first;

        return SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              DynamicFormWidget(schema: formSchema),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: controller.handleSubmit,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  child: Text("Submit", style: TextStyle(fontSize: 18)),
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        );
      }),
    );
  }
}
