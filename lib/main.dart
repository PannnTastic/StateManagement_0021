import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/legacy.dart';

final namaProvider = StateProvider<String>((ref) => "");
final emailProvider = StateProvider<String>((ref) => "");

void main(){
  runApp(
    BlocProvider(
      create: (context) => FormBloc(),
      child: MyApp(),
      ),
  );
}