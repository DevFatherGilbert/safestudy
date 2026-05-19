import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'features/marketplace/presentation/views/marketplace_home_screen.dart';
import 'features/marketplace/presentation/providers/marketplace_provider.dart';

void main() async {
  // Ensure Flutter engine bindings are initialized properly before native plugins call
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
    debug: kDebugMode,
  );

  runApp(const StudySafeApp());
}

class StudySafeApp extends StatelessWidget {
  const StudySafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<MarketplaceProvider>(
      create: (_) => MarketplaceProvider(),
      child: Consumer<MarketplaceProvider>(
        builder: (context, provider, _) {
          return MaterialApp(
            title: 'StudySafe',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              primaryColor: Colors.blueAccent,
              scaffoldBackgroundColor: Colors.white,
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              primaryColor: Colors.blueAccent,
              scaffoldBackgroundColor: const Color(0xFF0F172A),
            ),
            themeMode: provider.themeMode,
            localizationsDelegates: const [
              quill.FlutterQuillLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            supportedLocales: quill.FlutterQuillLocalizations.supportedLocales,
            home: const MarketplaceHomeScreen(),
          );
        },
      ),
    );
  }
}