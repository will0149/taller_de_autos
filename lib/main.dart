import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:stack_trace/stack_trace.dart' as stack_trace;

import 'app/app.dart';

FutureOr<void> main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  // FirebaseFirestore.instance.settings = const Settings(
  //   persistenceEnabled: true,
  // );
  // F.appFlavor = Flavor.values.firstWhere(
  //       (element) => element.name == appFlavor,
  // );
  // await findSystemLocale();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  runApp(const ProviderScope(child: App()));
  FlutterError.demangleStackTrace = (StackTrace stack) {
    if (stack is stack_trace.Trace) return stack.vmTrace;
    if (stack is stack_trace.Chain) return stack.toTrace().vmTrace;
    return stack;
  };

}

