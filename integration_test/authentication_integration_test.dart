import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:my_first_app/repo/product_repo_impl.dart';
import 'package:my_first_app/repo/user_repo_impl.dart';
import 'package:my_first_app/view/dashboard_screen.dart';
import 'package:my_first_app/view/login_screen.dart';
import 'package:my_first_app/view/registration_screen.dart';
import 'package:my_first_app/viewmodel/product_view_model.dart';
import 'package:my_first_app/viewmodel/user_view_model.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Register, sign in and open the dashboard', (tester) async {
    // Keep test accounts and session data off the real app.
    SharedPreferences.setMockInitialValues({});
    final auth = MockFirebaseAuth();
    final db = FakeFirebaseFirestore();
    final users = UserRepoImpl(firebaseAuth: auth, db: db);
    const email = 'sita@example.com';
    const password = 'sita12345';

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => UserViewModel(userRepo: users),
          ),
          ChangeNotifierProvider(
            create: (_) => ProductViewModel(productRepo: ProductRepoImpl(db: db)),
          ),
        ],
        child: const MaterialApp(home: LoginScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text("Don't have an account? Sign UP"));
    await tester.pumpAndSettle();
    expect(find.byType(RegistrationScreen), findsOneWidget);

    final fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(4));
    await tester.enterText(fields.at(0), 'Sita');
    await tester.enterText(fields.at(1), 'Karki');
    await tester.enterText(fields.at(2), email);
    await tester.enterText(fields.at(3), password);
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ElevatedButton, 'Register'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    final profiles = await db.collection('users').get();
    expect(profiles.docs, hasLength(1));
    final profile = profiles.docs.single.data();
    expect(profile['fname'], 'Sita');
    expect(profile['lname'], 'Karki');
    expect(profile['email'], email);

    // Registration signs in automatically. Start a fresh login.
    await auth.signOut();
    expect(fields, findsNWidgets(2));
    await tester.enterText(fields.at(0), email);
    await tester.enterText(fields.at(1), password);
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(auth.currentUser, isNotNull);
    expect(find.byType(DashboardScreen), findsOneWidget);
  });
}
