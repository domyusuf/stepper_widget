import 'package:flutter/material.dart';

void main() {
  runApp(const StepperDemoApp());
}

class StepperDemoApp extends StatelessWidget {
  const StepperDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Stepper Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const StepperExample(),
    );
  }
}

class StepperExample extends StatefulWidget {
  const StepperExample({super.key});

  @override
  State<StepperExample> createState() => _StepperExampleState();
}

class _StepperExampleState extends State<StepperExample> {
  // Keep track of the current step
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stepper Widget Demo'),
        centerTitle: true,
      ),
      // Stepper widget
      body: Stepper(
        type: StepperType.horizontal,
        // Current active step
        currentStep: _index,
        
        // This callback is triggered when a step is tapped directly
        onStepTapped: (int index) {
          setState(() {
            _index = index;
          });
        },

        // Callback is triggered when the "Continue" button is pressed
        onStepContinue: () {
          if (_index < 2) {
            setState(() {
              _index += 1;
            });
          } else {
            // Final step reached
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Form Submitted!')),
            );
          }
        },

        // Callback is triggered when the "Back" button is pressed
        onStepCancel: () {
          
          if (_index > 0) {
            setState(() {
              _index -= 1;
            });
          } else {
            return;
          }

          // else {
          //   ScaffoldMessenger.of(context).showSnackBar(
          //     const SnackBar(content: Text('Already at the first step!')),
          //   );
          // }
        },

        controlsBuilder: (context, details) => Row(
          children: [
            ElevatedButton(
              onPressed: details.onStepContinue,
              child: Text(_index == 2 ? 'Submit' : 'Continue'),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: details.onStepCancel,
              child: const Text('Back'),
            ),
          ],
        ),

        // 3. Define the steps
        steps: <Step>[
          Step(
            // The title of the step
            title: const Text('Account'),
            // The main content of the step
            content: Container(
              alignment: Alignment.centerLeft,
              child: const Column(
                children: [
                  TextField(decoration: InputDecoration(labelText: 'Email')),
                  SizedBox(height: 16),
                  TextField(decoration: InputDecoration(labelText: 'Password')),
                  SizedBox(height: 40),
                ],
              ),
            ),
            // The state of the step
            isActive: _index >= 0,
            state: _index > 0 ? StepState.complete : StepState.indexed,
          ),

          Step(
            title: const Text('Address'),
            content: Container(
              alignment: Alignment.centerLeft,
              child: Column(
                children: const [
                  TextField(decoration: InputDecoration(labelText: 'Home Address')),
                  SizedBox(height: 40),
                ],
              ),
            ),

            isActive: _index >= 1,
            state: _index > 1 ? StepState.complete : StepState.indexed,
          ),

          Step(
            title: const Text('Confirm'),
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Please confirm your details are correct.'),
                SizedBox(height: 20),
              ],
            ),
            isActive: _index >= 2,
          ),
        ],
      ),
    );
  }
}
