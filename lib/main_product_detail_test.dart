import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'Shop/product_screen/product_detail.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.edgeToEdge,
    overlays: [SystemUiOverlay.top],
  );
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const ProductDetailTestApp());
}

class ProductDetailTestApp extends StatefulWidget {
  const ProductDetailTestApp({super.key});

  @override
  State<ProductDetailTestApp> createState() => _ProductDetailTestAppState();
}

class _ProductDetailTestAppState extends State<ProductDetailTestApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.edgeToEdge,
        overlays: [SystemUiOverlay.top],
      );
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Detail Test',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF7B928)),
        useMaterial3: true,
      ),
      home: Builder(
        builder: (context) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final media = MediaQuery.of(context);
            debugPrint('=== DEVICE DISPLAY METRICS ===');
            debugPrint('Logical Size: ${media.size.width} x ${media.size.height}');
            debugPrint('Device Pixel Ratio: ${media.devicePixelRatio}');
            debugPrint('Padding (insets): top=${media.padding.top}, bottom=${media.padding.bottom}');
            debugPrint('ViewInsets: bottom=${media.viewInsets.bottom}');
            debugPrint('Scale factor (to 1080): ${media.size.width / 1080.0}');
            debugPrint('==============================');
          });
          return const ProductDetailScreen();
        },
      ),
    );
  }
}
