import 'package:flutter/material.dart';

class FormPage extends StatefulWidget {
  @override
  _FormPageState createState() => _FormPageState();
}
class _FormPageState extends State<FormPage> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String hasil = "";

  void submitData(){
    setState(() {
      hasil = "Nama: ${_namaController.text}, Email: ${_emailController.text}";
    });
  }

  
}