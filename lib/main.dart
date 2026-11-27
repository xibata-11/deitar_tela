import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HorizontalPage(),
  ));
}

class HorizontalPage extends StatefulWidget {
  const HorizontalPage({super.key});
  @override
  State<HorizontalPage> createState() => _HorizontalPageState();
}

class _HorizontalPageState extends State<HorizontalPage> {
  bool _aplicada = false;
  bool _salva = false;

  Future<void> _aplicar() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    setState(() => _aplicada = true);
  }

  void _salvar() {
    setState(() => _salva = true);
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Forçar tela horizontal',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
                const SizedBox(height: 40),
                if (!_aplicada)
                  ElevatedButton(
                    onPressed: _aplicar,
                    child: const Text('Aplicar horizontal'),
                  ),
                if (_aplicada && !_salva)
                  ElevatedButton(
                    onPressed: _salvar,
                    child: const Text('Salvar'),
                  ),
                if (_salva)
                  const Text('Horizontal aplicada!',
                      style: TextStyle(fontSize: 18, color: Colors.green)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
