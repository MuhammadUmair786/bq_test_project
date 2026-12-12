import 'package:flutter/material.dart';

class ValidationFormScreen extends StatefulWidget {
  const ValidationFormScreen({super.key});

  @override
  State<ValidationFormScreen> createState() => ValidationFormScreenState();
}

class ValidationFormScreenState extends State<ValidationFormScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController messageController = TextEditingController();

  bool acceptTerms = false;
  String? gender;
  bool notificationsEnabled = false;

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  void submitForm() {
    bool isValid = formKey.currentState?.validate() ?? false;

    // if (acceptTerms == false) {
    //   showSnackBar('You must accept the terms', isError: true);
    //   return;
    // }

    if (gender == null) {
      showSnackBar('Please select your gender', isError: true);
      return;
    }

    if (isValid) {
      print('========== Form Data ==========');
      print('Message: ${messageController.text}');
      print('Accept Terms: $acceptTerms');
      print('Gender: $gender');
      print('Notifications Enabled: $notificationsEnabled');
      print('===============================');

      showSnackBar('Form submitted successfully!');
    } else {
      showSnackBar('Please fix all errors before submitting', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    print("Rebuild");
    return Scaffold(
      appBar: AppBar(title: const Text('Validation Form')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Fill the form below',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              // Rich Text
              RichText(
                text: const TextSpan(
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                  children: [
                    TextSpan(text: 'Please read our '),
                    TextSpan(
                      text: 'Terms & Conditions',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    TextSpan(text: ' before submitting the form.'),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Text field with validation
              TextFormField(
                controller: messageController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Your Message',
                  hintText: 'Write at least 10 characters',
                  border: OutlineInputBorder(),
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your message';
                  }
                  if (value.trim().length < 10) {
                    return 'Message must be at least 10 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Checkbox validation
              FormField<bool>(
                initialValue: acceptTerms,
                validator: (bool? value) {
                  if (value != true) {
                    return 'You must accept the terms';
                  }
                  return null;
                },
                builder: (FormFieldState<bool> state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CheckboxListTile(
                        title: const Text('I accept Terms & Conditions'),
                        subtitle: Text("It is required"),

                        value: state.value,
                        onChanged: (bool? value) {
                          state.didChange(value);
                          acceptTerms = value ?? false;
                        },
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                      if (state.hasError)
                        Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Text(
                            state.errorText!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 8),

              // Radio button validation
              const Text(
                'Select Gender',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),

              StatefulBuilder(
                builder: (BuildContext context, StateSetter radioState) {
                  print("Rebuild Radio");
                  return RadioGroup<String>(
                    groupValue: gender,
                    onChanged: (String? value) {
                      radioState(() {
                        gender = value;
                      });
                    },
                    child: Column(
                      children: [
                        const RadioListTile<String>(
                          title: Text('I\'m Male'),
                          value: 'Male',
                        ),
                        RadioListTile<String>(
                          title: Text('I\'m Female'),
                          value: 'Female',
                        ),

                        // if (gender == null)
                        //   Text(
                        //     "ENter your gender",
                        //     style: TextStyle(color: Colors.red),
                        //   ),
                      ],
                    ),
                  );
                },
              ),

              // FormField<String>(
              //   initialValue: gender,
              //   validator: (String? value) {
              //     if (value == null || value.isEmpty) {
              //       return 'Please select your gender';
              //     }
              //     return null;
              //   },
              //   builder: (FormFieldState<String> state) {
              //     return Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         RadioGroup<String>(
              //           groupValue: state.value,
              //           onChanged: (String? value) {
              //             state.didChange(value);
              //             gender = value;
              //           },
              //           child: Column(
              //             children: const [
              //               RadioListTile<String>(
              //                 title: Text('I\'m Male'),
              //                 value: 'Male',
              //               ),
              //               RadioListTile<String>(
              //                 title: Text('I\'m Female'),
              //                 value: 'Female',
              //               ),
              //             ],
              //           ),
              //         ),
              //         if (state.hasError)
              //           Padding(
              //             padding: const EdgeInsets.only(left: 12),
              //             child: Text(
              //               state.errorText!,
              //               style: const TextStyle(color: Colors.red),
              //             ),
              //           ),
              //       ],
              //     );
              //   },
              // ),
              const SizedBox(height: 8),

              // Switch validation
              FormField<bool>(
                initialValue: notificationsEnabled,
                validator: (bool? value) {
                  if (value != true) {
                    return 'Please turn on notifications';
                  }
                  return null;
                },
                builder: (FormFieldState<bool> state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SwitchListTile(
                        title: const Text('Enable Notifications'),
                        value: state.value ?? false,
                        onChanged: (bool value) {
                          state.didChange(value);
                          notificationsEnabled = value;
                        },
                      ),
                      if (state.hasError)
                        Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Text(
                            state.errorText!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: submitForm,
                  child: const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
