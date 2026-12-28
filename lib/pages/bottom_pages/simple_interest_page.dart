import 'package:bloc_state_management/view_model/simple_interest_state.dart';
import 'package:bloc_state_management/view_model/simple_interest_viewmodel.dart';
import 'package:bloc_state_management/widgets/my_button.dart';
import 'package:bloc_state_management/widgets/my_outlined_button.dart';
import 'package:bloc_state_management/widgets/my_textfield.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatelessWidget {
  SimpleInterestPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _timeController = TextEditingController();

  bool _isValid() => _formKey.currentState!.validate();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Interest')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MyTextField(
                controller: _principalController,
                labelText: 'Principal (P)',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Principal is required';
                  }
                  if (double.tryParse(v.trim()) == null) {
                    return 'Enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              MyTextField(
                controller: _rateController,
                labelText: 'Rate per year in % (R)',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Rate is required';
                  if (double.tryParse(v.trim()) == null) {
                    return 'Enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              MyTextField(
                controller: _timeController,
                labelText: 'Time in years (T)',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Time is required';
                  if (double.tryParse(v.trim()) == null) {
                    return 'Enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              MyButton(
                text: 'Calculate',
                onPressed: () {
                  if (!_isValid()) return;
                  context.read<SimpleInterestViewmodel>().calculate(
                    double.parse(_principalController.text.trim()),
                    double.parse(_rateController.text.trim()),
                    double.parse(_timeController.text.trim()),
                  );
                },
              ),
              const SizedBox(height: 8),
              MyOutlinedButton(
                text: 'Reset',
                onPressed: () {
                  _formKey.currentState!.reset();
                  _principalController.clear();
                  _rateController.clear();
                  _timeController.clear();
                  context.read<SimpleInterestViewmodel>().reset();
                },
              ),
              const SizedBox(height: 24),
              //view model le farkako data lai dekhaune
              BlocBuilder<SimpleInterestViewmodel, SimpleInterestState>(
                builder: (context, state) {
                  return Text(
                    state.error ??
                        'Simple Interest : ${(state.result ?? 0).toStringAsFixed(2)}',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
