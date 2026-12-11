import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppRole {
  inspector('INSPECTOR', 'Legal Metrology Inspector'),
  customer('CUSTOMER', 'Consumer / Citizen'),
  seller('SELLER', 'Product Seller / Packer');

  const AppRole(this.code, this.displayName);
  final String code;
  final String displayName;
}

class LocalAccessState {
  const LocalAccessState({
    this.activeRole,
    this.accessMode = 'LOCAL_DEMO',
  });

  final AppRole? activeRole;
  final String accessMode;

  LocalAccessState copyWith({
    AppRole? activeRole,
    bool clearRole = false,
    String? accessMode,
  }) {
    return LocalAccessState(
      activeRole: clearRole ? null : (activeRole ?? this.activeRole),
      accessMode: accessMode ?? this.accessMode,
    );
  }
}

class LocalAccessController extends Notifier<LocalAccessState> {
  @override
  LocalAccessState build() => const LocalAccessState();

  void selectRole(AppRole role) {
    state = state.copyWith(activeRole: role, accessMode: 'LOCAL_DEMO');
  }

  void clearRole() {
    state = state.copyWith(clearRole: true);
  }
}

final localAccessProvider =
    NotifierProvider<LocalAccessController, LocalAccessState>(
  LocalAccessController.new,
);
