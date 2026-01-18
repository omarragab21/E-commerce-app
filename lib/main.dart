import 'package:flutter/material.dart';
import 'app.dart';
import 'core/di/injection_container.dart' as di;

import 'package:hive_flutter/hive_flutter.dart';
import 'app.dart';
import 'core/di/injection_container.dart' as di;
import 'features/cart/data/models/cart_item_model.dart'; // Import generated model

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  // We need to wait for build_runner to generate the adapter.
  // Assuming it will be named CartItemModelAdapter.
  // Ensure this line is Uncommented after code generation or if it exists.
  Hive.registerAdapter(CartItemModelAdapter()); 
  await di.init();
  runApp(const MyApp());
}
