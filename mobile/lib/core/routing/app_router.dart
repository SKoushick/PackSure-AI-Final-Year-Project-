import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/authentication/presentation/role_selection_screen.dart';
import '../../features/authentication/presentation/splash_screen.dart';
import '../../features/customer/presentation/customer_shell.dart';
import '../../features/inspector/presentation/inspector_shell.dart';
import '../../features/seller/presentation/seller_shell.dart';
import '../security/local_access_controller.dart';

class _RouterRefreshNotifier extends ChangeNotifier {
  void refresh() => notifyListeners();
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _RouterRefreshNotifier();
  ref.listen<LocalAccessState>(localAccessProvider, (_, _) {
    refreshNotifier.refresh();
  });
  ref.onDispose(refreshNotifier.dispose);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final loc = state.matchedLocation;
      final role = ref.read(localAccessProvider).activeRole;
      if (loc == '/splash' || loc == '/roles') return null;
      if (role == null) return '/roles';
      if (loc.startsWith('/inspector') && role != AppRole.inspector) {
        return '/roles';
      }
      if (loc.startsWith('/customer') && role != AppRole.customer) {
        return '/roles';
      }
      if (loc.startsWith('/seller') && role != AppRole.seller) {
        return '/roles';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/roles',
        builder: (context, state) => const RoleSelectionScreen(),
      ),
      GoRoute(
        path: '/inspector',
        builder: (context, state) => const InspectorShell(),
      ),
      GoRoute(
        path: '/customer',
        builder: (context, state) => const CustomerShell(),
      ),
      GoRoute(
        path: '/seller',
        builder: (context, state) => const SellerShell(),
      ),
    ],
  );
});
