import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app.dart';


Future<void> main() async {
  await Supabase.initialize(
    url: 'https://qsuwciitlytzqiljndjo.supabase.co',
    anonKey: 'sb_publishable_F-vuT0Dv8vdpF_T1jBzLlw_pwXuji3g',
  );
  runApp(App());
}