import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((_) => AuthRepository());
final authStateProvider = StreamProvider<User?>((ref) => ref.watch(authRepositoryProvider).authState());
final localeProvider = StateProvider<Locale?>((_) => null);
