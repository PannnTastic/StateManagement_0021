import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(
    ChangeNotifierProvider(
      create: (context) => FormProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: FormPage3(),
    );
  }
}

class FormProvider extends ChangeNotifier {
  String nama = "";
  String email = "";

  void setNama(String newNama) {
    nama = newNama;
    notifyListeners();
  }

  void setEmail(String newEmail) {
    email = newEmail;
    notifyListeners();
  }
}

class FormPage3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final formProvider = Provider.of<FormProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Form Provider'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              onChanged: (value) => formProvider.setNama(value),
              decoration: InputDecoration(labelText: 'Nama'),
            ),
            TextField(
              onChanged: (value) => formProvider.setEmail(value),
              decoration: InputDecoration(labelText: 'Email'),
            ),
            SizedBox(height: 20),
            Text('Nama: ${formProvider.nama}'),
            Text('Email: ${formProvider.email}'),
          ],
        ),
      ),
    );
  }
}