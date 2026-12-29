
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:my_first_app/view/calculator_screen.dart';
import 'package:provider/provider.dart';


// Firebase configuration
import 'firebase_options.dart';

// Repositories
import 'package:my_first_app/repo/user_repo.dart';
import 'package:my_first_app/repo/user_repo_impl.dart';

import 'package:my_first_app/repo/product_repo.dart';
import 'package:my_first_app/repo/product_repo_impl.dart';

import 'package:my_first_app/repo/image_repo.dart';
import 'package:my_first_app/repo/image_repo_impl.dart';

// ViewModels
import 'package:my_first_app/viewmodel/user_view_model.dart';
import 'package:my_first_app/viewmodel/product_view_model.dart';
import 'package:my_first_app/viewmodel/image_view_model.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [

        // User Repository
        Provider<UserRepo>(
          create: (_) => UserRepoImpl(),
        ),

        // User ViewModel
        ChangeNotifierProvider<UserViewModel>(
          create: (context) => UserViewModel(
            userRepo: context.read<UserRepo>(),
          ),
        ),

        // Product Repository
        Provider<ProductRepo>(
          create: (_) => ProductRepoImpl(),
        ),

        // Product ViewModel
        ChangeNotifierProvider<ProductViewModel>(
          create: (context) => ProductViewModel(
            productRepo: context.read<ProductRepo>(),
          ),
        ),

        // Image Repository
        Provider<ImageRepo>(
          create: (_) => ImageRepoImpl(),
        ),

        // Image ViewModel
        ChangeNotifierProvider<ImageViewModel>(
          create: (context) => ImageViewModel(
            imageRepo: context.read<ImageRepo>(),
          ),
        ),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        title: 'Flutter Demo',

        theme: ThemeData(
          appBarTheme: AppBarThemeData(
            backgroundColor: Colors.white,
          ),
        ),

        home: const CalculatorScreen(),
      ),
    );
  }
}
