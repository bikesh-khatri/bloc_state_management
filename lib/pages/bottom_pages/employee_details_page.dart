import 'package:bloc_state_management/view_model/employee_event.dart';
import 'package:bloc_state_management/view_model/employee_state.dart';
import 'package:bloc_state_management/view_model/employee_viewmodel.dart';
import 'package:bloc_state_management/widgets/my_loading_button.dart';
import 'package:bloc_state_management/widgets/my_textfield.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class EmployeeDetailsPage extends StatelessWidget {
  EmployeeDetailsPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _ageController = TextEditingController();

  final _selectedDepartment = ValueNotifier<String?>(null);

  static const _departments = [
    'Engineering',
    'Human Resources',
    'Finance',
    'Marketing',
  ];

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    //data lai viewmodel ma send garne

    context.read<EmployeeViewmodel>().add(
      AddEmployeeEvent(
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        age: int.parse(_ageController.text.trim()),
        department: _selectedDepartment.value!,
      ),
    );

    _formKey.currentState!.reset();
    _firstNameController.clear();
    _lastNameController.clear();
    _ageController.clear();
    _selectedDepartment.value = null;
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmployeeViewmodel, EmployeeState>(
      builder: (context, state) {
        final employees = state.lstEmployee;
        return Scaffold(
          appBar: AppBar(
            title: Text('Employee Details (${employees.length})'),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: MyTextField(
                                controller: _firstNameController,
                                labelText: 'First name',
                                validator: (v) =>
                                    (v == null || v.trim().isEmpty)
                                    ? 'First name is required'
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: MyTextField(
                                controller: _lastNameController,
                                labelText: 'Last name',
                                validator: (v) =>
                                    (v == null || v.trim().isEmpty)
                                    ? 'Last name is required'
                                    : null,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        MyTextField(
                          controller: _ageController,
                          labelText: 'Age',
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return 'Age is required';
                            }
                            final age = int.tryParse(v.trim());
                            if (age == null) return 'Enter a valid age';
                            if (age < 18) return 'Age must be 18 or more';
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                            labelText: 'Department',
                          ),
                          items: _departments
                              .map(
                                (d) =>
                                    DropdownMenuItem(value: d, child: Text(d)),
                              )
                              .toList(),
                          onChanged: (v) => _selectedDepartment.value = v,
                          validator: (v) =>
                              v == null ? 'Department is required' : null,
                        ),
                        const SizedBox(height: 16),
                        MyLoadingButton(
                          text: 'Add Employee',
                          icon: Icons.badge,
                          isLoading: state.isLoading,
                          onPressed: () => _submit(context),
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(height: 1),

                if (employees.isEmpty) ...{
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('No employees yet'),
                  ),
                } else ...{
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: employees.length,
                    itemBuilder: (context, index) {
                      final e = employees[index];
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text(e.firstName[0].toUpperCase()),
                        ),
                        title: Text(e.fullName),
                        subtitle: Text('ID ${e.employeeId}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () =>
                              context.read<EmployeeViewmodel>().add(
                                DeleteEmployeeEvent(employeeId: e.employeeId),
                              ),
                        ),
                      );
                    },
                  ),
                },
              ],
            ),
          ),
        );
      },
    );
  }
}
