import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'srceen_home.dart';
import 'package:flutter/services.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: 'https://ufwowzhdvhjjjxtwvrih.supabase.co'
  ,anonKey: 'sb_publishable_GSehJqJkc2hBXe21THrFcg_fu6vLQhD', );
SystemChrome.setSystemUIOverlayStyle(
  const SystemUiOverlayStyle(
    statusBarColor: Colors.white,
  ),
);
  runApp(
    const MaterialApp(
       debugShowCheckedModeBanner: false,
      home: MyApp(
      )
    )
  );
}