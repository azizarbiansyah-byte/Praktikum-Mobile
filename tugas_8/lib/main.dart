import 'package:flutter/material.dart';
import 'package:tugas_8/provider_theme.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, tema, child) {
        return MaterialApp(
          title: 'Tema apa yah',
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: tema.themeMode,
          home: HomePage(),
        );
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _nameController = TextEditingController();

  late final ThemeProvider _provider;

  @override
  void initState() {
    super.initState();

    _provider = Provider.of<ThemeProvider>(context, listen: false);

    _nameController.text = _provider.username;

    if (_provider.username.isEmpty) {
      _provider.addListener(_isiNama);
    }
  }

  void _isiNama() {
    if (_provider.username.isNotEmpty) {
      _nameController.text = _provider.username;
      _provider.removeListener(_isiNama);
    }
  }

  @override
  void dispose() {
    _provider.removeListener(_isiNama);
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Gelap Or Terang'), centerTitle: true),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                size: 80,
                color: themeProvider.isDarkMode
                    ? Colors.indigo[200]
                    : Colors.orange,
              ),

              const SizedBox(height: 20),

              Text(
                themeProvider.username.isEmpty
                    ? 'Welcome Brother!'
                    : 'Welcome Brother!, ${themeProvider.username}!',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Pengguna',
                  hintText: 'Masukkan nama kamu',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  final name = _nameController.text.trim();

                  if (name.isNotEmpty) {
                    themeProvider.saveUsername(name);
                  }
                },
                child: const Text('Simpan Nama'),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Mode Gelap'),

                  Switch(
                    value: themeProvider.isDarkMode,
                    onChanged: (value) {
                      themeProvider.toggleTheme(value);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
