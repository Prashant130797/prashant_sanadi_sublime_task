import 'package:dynamic_form_app/data/models/form_model.dart';
import 'package:dynamic_form_app/data/repository/form_repository.dart';
import 'package:dynamic_form_app/main.dart';
import 'package:dynamic_form_app/modules/home/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:dynamic_form_app/data/provider/api_provider.dart'; // Added this import for ApiProvider

// Mock ApiProvider
class MockApiProvider extends ApiProvider {}

// Mock Repository
class MockFormRepository extends FormRepository {
  MockFormRepository() : super(apiProvider: MockApiProvider());

  @override
  Future<List<FormSchema>> getForms({bool isOnline = true}) async {
    // Return mock data directly
    return [
      FormSchema(
        id: "1",
        tableName: "TestTable",
        menuID: "Test Form",
        fields: [
          Field(
            fieldname: "firstName",
            yourlabel: "First Name",
            controlname: "text",
            type: "string",
            isRequired: true,
            isControlShow: true,
            sectionHeader: "BASIC DETAILS",
            sectionOrder: 1,
            ordering: 1,
          ),
          Field(
            fieldname: "job",
            yourlabel: "Job",
            controlname: "dropdown",
            type: "string",
            isRequired: true,
            isControlShow: true,
            sectionHeader: "BASIC DETAILS",
            sectionOrder: 1,
            ordering: 2,
            dropDownValues: ["Developer", "Designer"],
          ),
        ],
        child: [
          ChildTable(
            tableName: "tblExperience",
            childHeading: "Work Experience",
            isChildCopy: true, // Repeater
            fields: [
              Field(
                fieldname: "company",
                yourlabel: "Company Name",
                controlname: "text",
                isControlShow: true,
                ordering: 1,
              ),
            ],
          ),
        ],
      ),
    ];
  }
}

void main() {
  testWidgets('Full form flow test with mock data', (
    WidgetTester tester,
  ) async {
    // Register Mock Controller
    Get.put(HomeController(repository: MockFormRepository()));

    // 1. Pump the app
    await tester.pumpWidget(const MyApp());

    // 2. Wait for async init (fetchForm)
    await tester.pumpAndSettle();

    // 3. Verify that the form is loaded
    expect(find.text('BASIC DETAILS'), findsOneWidget);

    // Verify fields
    // "First Name" appears as Label and Hint, so we might find 2
    expect(find.text('First Name'), findsAtLeastNWidgets(1));
    expect(find.text('Job'), findsAtLeastNWidgets(1));

    // 4. Enter data into First Name
    final firstNameFinder = find.widgetWithText(TextFormField, 'First Name');
    await tester.enterText(firstNameFinder, 'John Doe');
    await tester.pump();

    // 5. Verify data entry matches in UI
    expect(find.text('John Doe'), findsOneWidget);

    // 6. Test Repeater (Child Table)
    expect(find.text('Work Experience'), findsOneWidget);
    expect(find.text('Company Name'), findsOneWidget);

    // Click Add
    final addButton = find.text('Add');
    await tester.tap(addButton);
    await tester.pump();

    // Should now have 2 items
    expect(find.text('Item #1'), findsOneWidget);
    expect(find.text('Item #2'), findsOneWidget);

    // 7. Click Submit
    await tester.tap(find.text('Submit'));
    await tester.pump();

    expect(find.text('Success'), findsOneWidget);

    // Cleanup
    Get.delete<HomeController>();
  });
}
