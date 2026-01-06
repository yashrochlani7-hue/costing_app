import 'package:flutter/material.dart';

void main() {
  runApp(const CostingApp());
}

class CostingApp extends StatelessWidget {
  const CostingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Costing App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.grey,
      ),
      home: const CostingHomePage(),
    );
  }
}

class CostingHomePage extends StatefulWidget {
  const CostingHomePage({super.key});

  @override
  State<CostingHomePage> createState() => _CostingHomePageState();
}

class _CostingHomePageState extends State<CostingHomePage> {
  final TextEditingController micronCtrl = TextEditingController();
  final TextEditingController densityCtrl = TextEditingController();
  final TextEditingController rateCtrl = TextEditingController();
  final TextEditingController wastageCtrl =
      TextEditingController(text: '3');

  String selectedFilm = 'PET';

  double finalCost = 0;
  double gsm = 0;

  final Map<String, double> filmDensity = {
    'PET': 1.38,
    'BOPP': 0.91,
    'LDPE': 0.92,
    'CPP': 0.90,
    'FOIL': 2.70,
  };

  void calculateCost() {
    final double micron = double.tryParse(micronCtrl.text) ?? 0;
    final double density = double.tryParse(densityCtrl.text) ?? 0;
    final double rate = double.tryParse(rateCtrl.text) ?? 0;
    final double wastage = double.tryParse(wastageCtrl.text) ?? 0;

    // GSM calculation (Excel logic)
    gsm = micron * density;

    // Per KG costing
    final double wastageCost = rate * (wastage / 100);
    finalCost = rate + wastageCost;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Costing Calculator'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: selectedFilm,
              decoration: const InputDecoration(
                labelText: 'Film Type',
                border: OutlineInputBorder(),
              ),
              items: filmDensity.keys
                  .map(
                    (film) => DropdownMenuItem(
                      value: film,
                      child: Text(film),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedFilm = value!;
                  densityCtrl.text =
                      filmDensity[value]!.toString();
                });
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: micronCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Micron',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: densityCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Density',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: rateCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Rate per KG',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: wastageCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Wastage %',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculateCost,
              child: const Text('Calculate'),
            ),
            const SizedBox(height: 24),
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'GSM: ${gsm.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Final Cost / KG',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '₹ ${finalCost.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}