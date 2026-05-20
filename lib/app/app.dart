import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:harpy_registry/app/pages/auth/login_page.dart';
import 'package:harpy_registry/core/themes/app_theme.dart';


class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    // var router = ref.watch(routerProvider);
    return MaterialApp(
      title: 'Harpy Registry',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: LoginPage(),
    );
    // return MaterialApp.router(
    //   // routerConfig: router,
    //   debugShowCheckedModeBanner: true,
    //   title: '',//F.title,
    //   // theme: getAppTheme(context, false),
    //   // localizationsDelegates: const [
    //   //   GlobalMaterialLocalizations.delegate,
    //   //   GlobalWidgetsLocalizations.delegate,
    //   //   GlobalCupertinoLocalizations.delegate,
    //   //   S.delegate
    //   // ],
    //   // supportedLocales: S.delegate.supportedLocales,
    //   builder: (context, child) {
    //     // Obtain the current media query information.
    //     final mediaQueryData = MediaQuery.of(context);
    //
    //     return MediaQuery(
    //       // Set the default textScaleFactor to 1.0 for
    //       // the whole subtree.
    //       data:
    //       mediaQueryData.copyWith(textScaler: const TextScaler.linear(1.0)),
    //       child: child!,
    //     );
    //   },
    // );
  }
}
