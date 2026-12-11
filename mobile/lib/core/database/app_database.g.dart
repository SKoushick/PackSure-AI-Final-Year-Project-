// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pinHashMeta = const VerificationMeta(
    'pinHash',
  );
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
    'pin_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _preferredLanguageMeta = const VerificationMeta(
    'preferredLanguage',
  );
  @override
  late final GeneratedColumn<String> preferredLanguage =
      GeneratedColumn<String>(
        'preferred_language',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('en'),
      );
  static const VerificationMeta _isDemoUserMeta = const VerificationMeta(
    'isDemoUser',
  );
  @override
  late final GeneratedColumn<bool> isDemoUser = GeneratedColumn<bool>(
    'is_demo_user',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_demo_user" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    email,
    phone,
    fullName,
    pinHash,
    preferredLanguage,
    isDemoUser,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<User> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('pin_hash')) {
      context.handle(
        _pinHashMeta,
        pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta),
      );
    }
    if (data.containsKey('preferred_language')) {
      context.handle(
        _preferredLanguageMeta,
        preferredLanguage.isAcceptableOrUnknown(
          data['preferred_language']!,
          _preferredLanguageMeta,
        ),
      );
    }
    if (data.containsKey('is_demo_user')) {
      context.handle(
        _isDemoUserMeta,
        isDemoUser.isAcceptableOrUnknown(
          data['is_demo_user']!,
          _isDemoUserMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      ),
      preferredLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_language'],
      )!,
      isDemoUser: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_demo_user'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final String id;
  final String? email;
  final String? phone;
  final String fullName;
  final String? pinHash;
  final String preferredLanguage;
  final bool isDemoUser;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const User({
    required this.id,
    this.email,
    this.phone,
    required this.fullName,
    this.pinHash,
    required this.preferredLanguage,
    required this.isDemoUser,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    map['full_name'] = Variable<String>(fullName);
    if (!nullToAbsent || pinHash != null) {
      map['pin_hash'] = Variable<String>(pinHash);
    }
    map['preferred_language'] = Variable<String>(preferredLanguage);
    map['is_demo_user'] = Variable<bool>(isDemoUser);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      fullName: Value(fullName),
      pinHash: pinHash == null && nullToAbsent
          ? const Value.absent()
          : Value(pinHash),
      preferredLanguage: Value(preferredLanguage),
      isDemoUser: Value(isDemoUser),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory User.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<String>(json['id']),
      email: serializer.fromJson<String?>(json['email']),
      phone: serializer.fromJson<String?>(json['phone']),
      fullName: serializer.fromJson<String>(json['fullName']),
      pinHash: serializer.fromJson<String?>(json['pinHash']),
      preferredLanguage: serializer.fromJson<String>(json['preferredLanguage']),
      isDemoUser: serializer.fromJson<bool>(json['isDemoUser']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'email': serializer.toJson<String?>(email),
      'phone': serializer.toJson<String?>(phone),
      'fullName': serializer.toJson<String>(fullName),
      'pinHash': serializer.toJson<String?>(pinHash),
      'preferredLanguage': serializer.toJson<String>(preferredLanguage),
      'isDemoUser': serializer.toJson<bool>(isDemoUser),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  User copyWith({
    String? id,
    Value<String?> email = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    String? fullName,
    Value<String?> pinHash = const Value.absent(),
    String? preferredLanguage,
    bool? isDemoUser,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => User(
    id: id ?? this.id,
    email: email.present ? email.value : this.email,
    phone: phone.present ? phone.value : this.phone,
    fullName: fullName ?? this.fullName,
    pinHash: pinHash.present ? pinHash.value : this.pinHash,
    preferredLanguage: preferredLanguage ?? this.preferredLanguage,
    isDemoUser: isDemoUser ?? this.isDemoUser,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      email: data.email.present ? data.email.value : this.email,
      phone: data.phone.present ? data.phone.value : this.phone,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      preferredLanguage: data.preferredLanguage.present
          ? data.preferredLanguage.value
          : this.preferredLanguage,
      isDemoUser: data.isDemoUser.present
          ? data.isDemoUser.value
          : this.isDemoUser,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('fullName: $fullName, ')
          ..write('pinHash: $pinHash, ')
          ..write('preferredLanguage: $preferredLanguage, ')
          ..write('isDemoUser: $isDemoUser, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    email,
    phone,
    fullName,
    pinHash,
    preferredLanguage,
    isDemoUser,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.email == this.email &&
          other.phone == this.phone &&
          other.fullName == this.fullName &&
          other.pinHash == this.pinHash &&
          other.preferredLanguage == this.preferredLanguage &&
          other.isDemoUser == this.isDemoUser &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<String> id;
  final Value<String?> email;
  final Value<String?> phone;
  final Value<String> fullName;
  final Value<String?> pinHash;
  final Value<String> preferredLanguage;
  final Value<bool> isDemoUser;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.fullName = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.preferredLanguage = const Value.absent(),
    this.isDemoUser = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersCompanion.insert({
    required String id,
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    required String fullName,
    this.pinHash = const Value.absent(),
    this.preferredLanguage = const Value.absent(),
    this.isDemoUser = const Value.absent(),
    this.isActive = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       fullName = Value(fullName),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<User> custom({
    Expression<String>? id,
    Expression<String>? email,
    Expression<String>? phone,
    Expression<String>? fullName,
    Expression<String>? pinHash,
    Expression<String>? preferredLanguage,
    Expression<bool>? isDemoUser,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (fullName != null) 'full_name': fullName,
      if (pinHash != null) 'pin_hash': pinHash,
      if (preferredLanguage != null) 'preferred_language': preferredLanguage,
      if (isDemoUser != null) 'is_demo_user': isDemoUser,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersCompanion copyWith({
    Value<String>? id,
    Value<String?>? email,
    Value<String?>? phone,
    Value<String>? fullName,
    Value<String?>? pinHash,
    Value<String>? preferredLanguage,
    Value<bool>? isDemoUser,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      fullName: fullName ?? this.fullName,
      pinHash: pinHash ?? this.pinHash,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      isDemoUser: isDemoUser ?? this.isDemoUser,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (preferredLanguage.present) {
      map['preferred_language'] = Variable<String>(preferredLanguage.value);
    }
    if (isDemoUser.present) {
      map['is_demo_user'] = Variable<bool>(isDemoUser.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('fullName: $fullName, ')
          ..write('pinHash: $pinHash, ')
          ..write('preferredLanguage: $preferredLanguage, ')
          ..write('isDemoUser: $isDemoUser, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalRolesTable extends LocalRoles
    with TableInfo<$LocalRolesTable, LocalRole> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalRolesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _roleCodeMeta = const VerificationMeta(
    'roleCode',
  );
  @override
  late final GeneratedColumn<String> roleCode = GeneratedColumn<String>(
    'role_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accessModeMeta = const VerificationMeta(
    'accessMode',
  );
  @override
  late final GeneratedColumn<String> accessMode = GeneratedColumn<String>(
    'access_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('LOCAL_DEMO'),
  );
  static const VerificationMeta _inspectorBadgeIdMeta = const VerificationMeta(
    'inspectorBadgeId',
  );
  @override
  late final GeneratedColumn<String> inspectorBadgeId = GeneratedColumn<String>(
    'inspector_badge_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _assignedAtMeta = const VerificationMeta(
    'assignedAt',
  );
  @override
  late final GeneratedColumn<DateTime> assignedAt = GeneratedColumn<DateTime>(
    'assigned_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    roleCode,
    accessMode,
    inspectorBadgeId,
    assignedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_roles';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalRole> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('role_code')) {
      context.handle(
        _roleCodeMeta,
        roleCode.isAcceptableOrUnknown(data['role_code']!, _roleCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_roleCodeMeta);
    }
    if (data.containsKey('access_mode')) {
      context.handle(
        _accessModeMeta,
        accessMode.isAcceptableOrUnknown(data['access_mode']!, _accessModeMeta),
      );
    }
    if (data.containsKey('inspector_badge_id')) {
      context.handle(
        _inspectorBadgeIdMeta,
        inspectorBadgeId.isAcceptableOrUnknown(
          data['inspector_badge_id']!,
          _inspectorBadgeIdMeta,
        ),
      );
    }
    if (data.containsKey('assigned_at')) {
      context.handle(
        _assignedAtMeta,
        assignedAt.isAcceptableOrUnknown(data['assigned_at']!, _assignedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_assignedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {userId, roleCode},
  ];
  @override
  LocalRole map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalRole(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      roleCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role_code'],
      )!,
      accessMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}access_mode'],
      )!,
      inspectorBadgeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspector_badge_id'],
      ),
      assignedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}assigned_at'],
      )!,
    );
  }

  @override
  $LocalRolesTable createAlias(String alias) {
    return $LocalRolesTable(attachedDatabase, alias);
  }
}

class LocalRole extends DataClass implements Insertable<LocalRole> {
  final String id;
  final String userId;
  final String roleCode;
  final String accessMode;
  final String? inspectorBadgeId;
  final DateTime assignedAt;
  const LocalRole({
    required this.id,
    required this.userId,
    required this.roleCode,
    required this.accessMode,
    this.inspectorBadgeId,
    required this.assignedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['role_code'] = Variable<String>(roleCode);
    map['access_mode'] = Variable<String>(accessMode);
    if (!nullToAbsent || inspectorBadgeId != null) {
      map['inspector_badge_id'] = Variable<String>(inspectorBadgeId);
    }
    map['assigned_at'] = Variable<DateTime>(assignedAt);
    return map;
  }

  LocalRolesCompanion toCompanion(bool nullToAbsent) {
    return LocalRolesCompanion(
      id: Value(id),
      userId: Value(userId),
      roleCode: Value(roleCode),
      accessMode: Value(accessMode),
      inspectorBadgeId: inspectorBadgeId == null && nullToAbsent
          ? const Value.absent()
          : Value(inspectorBadgeId),
      assignedAt: Value(assignedAt),
    );
  }

  factory LocalRole.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalRole(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      roleCode: serializer.fromJson<String>(json['roleCode']),
      accessMode: serializer.fromJson<String>(json['accessMode']),
      inspectorBadgeId: serializer.fromJson<String?>(json['inspectorBadgeId']),
      assignedAt: serializer.fromJson<DateTime>(json['assignedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'roleCode': serializer.toJson<String>(roleCode),
      'accessMode': serializer.toJson<String>(accessMode),
      'inspectorBadgeId': serializer.toJson<String?>(inspectorBadgeId),
      'assignedAt': serializer.toJson<DateTime>(assignedAt),
    };
  }

  LocalRole copyWith({
    String? id,
    String? userId,
    String? roleCode,
    String? accessMode,
    Value<String?> inspectorBadgeId = const Value.absent(),
    DateTime? assignedAt,
  }) => LocalRole(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    roleCode: roleCode ?? this.roleCode,
    accessMode: accessMode ?? this.accessMode,
    inspectorBadgeId: inspectorBadgeId.present
        ? inspectorBadgeId.value
        : this.inspectorBadgeId,
    assignedAt: assignedAt ?? this.assignedAt,
  );
  LocalRole copyWithCompanion(LocalRolesCompanion data) {
    return LocalRole(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      roleCode: data.roleCode.present ? data.roleCode.value : this.roleCode,
      accessMode: data.accessMode.present
          ? data.accessMode.value
          : this.accessMode,
      inspectorBadgeId: data.inspectorBadgeId.present
          ? data.inspectorBadgeId.value
          : this.inspectorBadgeId,
      assignedAt: data.assignedAt.present
          ? data.assignedAt.value
          : this.assignedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalRole(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('roleCode: $roleCode, ')
          ..write('accessMode: $accessMode, ')
          ..write('inspectorBadgeId: $inspectorBadgeId, ')
          ..write('assignedAt: $assignedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    roleCode,
    accessMode,
    inspectorBadgeId,
    assignedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalRole &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.roleCode == this.roleCode &&
          other.accessMode == this.accessMode &&
          other.inspectorBadgeId == this.inspectorBadgeId &&
          other.assignedAt == this.assignedAt);
}

class LocalRolesCompanion extends UpdateCompanion<LocalRole> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> roleCode;
  final Value<String> accessMode;
  final Value<String?> inspectorBadgeId;
  final Value<DateTime> assignedAt;
  final Value<int> rowid;
  const LocalRolesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.roleCode = const Value.absent(),
    this.accessMode = const Value.absent(),
    this.inspectorBadgeId = const Value.absent(),
    this.assignedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalRolesCompanion.insert({
    required String id,
    required String userId,
    required String roleCode,
    this.accessMode = const Value.absent(),
    this.inspectorBadgeId = const Value.absent(),
    required DateTime assignedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       roleCode = Value(roleCode),
       assignedAt = Value(assignedAt);
  static Insertable<LocalRole> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? roleCode,
    Expression<String>? accessMode,
    Expression<String>? inspectorBadgeId,
    Expression<DateTime>? assignedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (roleCode != null) 'role_code': roleCode,
      if (accessMode != null) 'access_mode': accessMode,
      if (inspectorBadgeId != null) 'inspector_badge_id': inspectorBadgeId,
      if (assignedAt != null) 'assigned_at': assignedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalRolesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? roleCode,
    Value<String>? accessMode,
    Value<String?>? inspectorBadgeId,
    Value<DateTime>? assignedAt,
    Value<int>? rowid,
  }) {
    return LocalRolesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      roleCode: roleCode ?? this.roleCode,
      accessMode: accessMode ?? this.accessMode,
      inspectorBadgeId: inspectorBadgeId ?? this.inspectorBadgeId,
      assignedAt: assignedAt ?? this.assignedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (roleCode.present) {
      map['role_code'] = Variable<String>(roleCode.value);
    }
    if (accessMode.present) {
      map['access_mode'] = Variable<String>(accessMode.value);
    }
    if (inspectorBadgeId.present) {
      map['inspector_badge_id'] = Variable<String>(inspectorBadgeId.value);
    }
    if (assignedAt.present) {
      map['assigned_at'] = Variable<DateTime>(assignedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalRolesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('roleCode: $roleCode, ')
          ..write('accessMode: $accessMode, ')
          ..write('inspectorBadgeId: $inspectorBadgeId, ')
          ..write('assignedAt: $assignedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ManufacturersTable extends Manufacturers
    with TableInfo<$ManufacturersTable, Manufacturer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ManufacturersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _legalNameMeta = const VerificationMeta(
    'legalName',
  );
  @override
  late final GeneratedColumn<String> legalName = GeneratedColumn<String>(
    'legal_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressTextMeta = const VerificationMeta(
    'addressText',
  );
  @override
  late final GeneratedColumn<String> addressText = GeneratedColumn<String>(
    'address_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pinCodeMeta = const VerificationMeta(
    'pinCode',
  );
  @override
  late final GeneratedColumn<String> pinCode = GeneratedColumn<String>(
    'pin_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    legalName,
    addressText,
    pinCode,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'manufacturers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Manufacturer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('legal_name')) {
      context.handle(
        _legalNameMeta,
        legalName.isAcceptableOrUnknown(data['legal_name']!, _legalNameMeta),
      );
    } else if (isInserting) {
      context.missing(_legalNameMeta);
    }
    if (data.containsKey('address_text')) {
      context.handle(
        _addressTextMeta,
        addressText.isAcceptableOrUnknown(
          data['address_text']!,
          _addressTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_addressTextMeta);
    }
    if (data.containsKey('pin_code')) {
      context.handle(
        _pinCodeMeta,
        pinCode.isAcceptableOrUnknown(data['pin_code']!, _pinCodeMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Manufacturer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Manufacturer(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      legalName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}legal_name'],
      )!,
      addressText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_text'],
      )!,
      pinCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_code'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ManufacturersTable createAlias(String alias) {
    return $ManufacturersTable(attachedDatabase, alias);
  }
}

class Manufacturer extends DataClass implements Insertable<Manufacturer> {
  final String id;
  final String legalName;
  final String addressText;
  final String? pinCode;
  final DateTime createdAt;
  const Manufacturer({
    required this.id,
    required this.legalName,
    required this.addressText,
    this.pinCode,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['legal_name'] = Variable<String>(legalName);
    map['address_text'] = Variable<String>(addressText);
    if (!nullToAbsent || pinCode != null) {
      map['pin_code'] = Variable<String>(pinCode);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ManufacturersCompanion toCompanion(bool nullToAbsent) {
    return ManufacturersCompanion(
      id: Value(id),
      legalName: Value(legalName),
      addressText: Value(addressText),
      pinCode: pinCode == null && nullToAbsent
          ? const Value.absent()
          : Value(pinCode),
      createdAt: Value(createdAt),
    );
  }

  factory Manufacturer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Manufacturer(
      id: serializer.fromJson<String>(json['id']),
      legalName: serializer.fromJson<String>(json['legalName']),
      addressText: serializer.fromJson<String>(json['addressText']),
      pinCode: serializer.fromJson<String?>(json['pinCode']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'legalName': serializer.toJson<String>(legalName),
      'addressText': serializer.toJson<String>(addressText),
      'pinCode': serializer.toJson<String?>(pinCode),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Manufacturer copyWith({
    String? id,
    String? legalName,
    String? addressText,
    Value<String?> pinCode = const Value.absent(),
    DateTime? createdAt,
  }) => Manufacturer(
    id: id ?? this.id,
    legalName: legalName ?? this.legalName,
    addressText: addressText ?? this.addressText,
    pinCode: pinCode.present ? pinCode.value : this.pinCode,
    createdAt: createdAt ?? this.createdAt,
  );
  Manufacturer copyWithCompanion(ManufacturersCompanion data) {
    return Manufacturer(
      id: data.id.present ? data.id.value : this.id,
      legalName: data.legalName.present ? data.legalName.value : this.legalName,
      addressText: data.addressText.present
          ? data.addressText.value
          : this.addressText,
      pinCode: data.pinCode.present ? data.pinCode.value : this.pinCode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Manufacturer(')
          ..write('id: $id, ')
          ..write('legalName: $legalName, ')
          ..write('addressText: $addressText, ')
          ..write('pinCode: $pinCode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, legalName, addressText, pinCode, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Manufacturer &&
          other.id == this.id &&
          other.legalName == this.legalName &&
          other.addressText == this.addressText &&
          other.pinCode == this.pinCode &&
          other.createdAt == this.createdAt);
}

class ManufacturersCompanion extends UpdateCompanion<Manufacturer> {
  final Value<String> id;
  final Value<String> legalName;
  final Value<String> addressText;
  final Value<String?> pinCode;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ManufacturersCompanion({
    this.id = const Value.absent(),
    this.legalName = const Value.absent(),
    this.addressText = const Value.absent(),
    this.pinCode = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ManufacturersCompanion.insert({
    required String id,
    required String legalName,
    required String addressText,
    this.pinCode = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       legalName = Value(legalName),
       addressText = Value(addressText),
       createdAt = Value(createdAt);
  static Insertable<Manufacturer> custom({
    Expression<String>? id,
    Expression<String>? legalName,
    Expression<String>? addressText,
    Expression<String>? pinCode,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (legalName != null) 'legal_name': legalName,
      if (addressText != null) 'address_text': addressText,
      if (pinCode != null) 'pin_code': pinCode,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ManufacturersCompanion copyWith({
    Value<String>? id,
    Value<String>? legalName,
    Value<String>? addressText,
    Value<String?>? pinCode,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ManufacturersCompanion(
      id: id ?? this.id,
      legalName: legalName ?? this.legalName,
      addressText: addressText ?? this.addressText,
      pinCode: pinCode ?? this.pinCode,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (legalName.present) {
      map['legal_name'] = Variable<String>(legalName.value);
    }
    if (addressText.present) {
      map['address_text'] = Variable<String>(addressText.value);
    }
    if (pinCode.present) {
      map['pin_code'] = Variable<String>(pinCode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ManufacturersCompanion(')
          ..write('id: $id, ')
          ..write('legalName: $legalName, ')
          ..write('addressText: $addressText, ')
          ..write('pinCode: $pinCode, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProductsTable extends Products with TableInfo<$ProductsTable, Product> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manufacturerIdMeta = const VerificationMeta(
    'manufacturerId',
  );
  @override
  late final GeneratedColumn<String> manufacturerId = GeneratedColumn<String>(
    'manufacturer_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES manufacturers (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _gtinBarcodeMeta = const VerificationMeta(
    'gtinBarcode',
  );
  @override
  late final GeneratedColumn<String> gtinBarcode = GeneratedColumn<String>(
    'gtin_barcode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _productNameMeta = const VerificationMeta(
    'productName',
  );
  @override
  late final GeneratedColumn<String> productName = GeneratedColumn<String>(
    'product_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _brandNameMeta = const VerificationMeta(
    'brandName',
  );
  @override
  late final GeneratedColumn<String> brandName = GeneratedColumn<String>(
    'brand_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    manufacturerId,
    gtinBarcode,
    productName,
    brandName,
    category,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'products';
  @override
  VerificationContext validateIntegrity(
    Insertable<Product> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('manufacturer_id')) {
      context.handle(
        _manufacturerIdMeta,
        manufacturerId.isAcceptableOrUnknown(
          data['manufacturer_id']!,
          _manufacturerIdMeta,
        ),
      );
    }
    if (data.containsKey('gtin_barcode')) {
      context.handle(
        _gtinBarcodeMeta,
        gtinBarcode.isAcceptableOrUnknown(
          data['gtin_barcode']!,
          _gtinBarcodeMeta,
        ),
      );
    }
    if (data.containsKey('product_name')) {
      context.handle(
        _productNameMeta,
        productName.isAcceptableOrUnknown(
          data['product_name']!,
          _productNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_productNameMeta);
    }
    if (data.containsKey('brand_name')) {
      context.handle(
        _brandNameMeta,
        brandName.isAcceptableOrUnknown(data['brand_name']!, _brandNameMeta),
      );
    } else if (isInserting) {
      context.missing(_brandNameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Product map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Product(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      manufacturerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer_id'],
      ),
      gtinBarcode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gtin_barcode'],
      ),
      productName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_name'],
      )!,
      brandName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand_name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class Product extends DataClass implements Insertable<Product> {
  final String id;
  final String? manufacturerId;
  final String? gtinBarcode;
  final String productName;
  final String brandName;
  final String category;
  final DateTime createdAt;
  const Product({
    required this.id,
    this.manufacturerId,
    this.gtinBarcode,
    required this.productName,
    required this.brandName,
    required this.category,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || manufacturerId != null) {
      map['manufacturer_id'] = Variable<String>(manufacturerId);
    }
    if (!nullToAbsent || gtinBarcode != null) {
      map['gtin_barcode'] = Variable<String>(gtinBarcode);
    }
    map['product_name'] = Variable<String>(productName);
    map['brand_name'] = Variable<String>(brandName);
    map['category'] = Variable<String>(category);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      manufacturerId: manufacturerId == null && nullToAbsent
          ? const Value.absent()
          : Value(manufacturerId),
      gtinBarcode: gtinBarcode == null && nullToAbsent
          ? const Value.absent()
          : Value(gtinBarcode),
      productName: Value(productName),
      brandName: Value(brandName),
      category: Value(category),
      createdAt: Value(createdAt),
    );
  }

  factory Product.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Product(
      id: serializer.fromJson<String>(json['id']),
      manufacturerId: serializer.fromJson<String?>(json['manufacturerId']),
      gtinBarcode: serializer.fromJson<String?>(json['gtinBarcode']),
      productName: serializer.fromJson<String>(json['productName']),
      brandName: serializer.fromJson<String>(json['brandName']),
      category: serializer.fromJson<String>(json['category']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'manufacturerId': serializer.toJson<String?>(manufacturerId),
      'gtinBarcode': serializer.toJson<String?>(gtinBarcode),
      'productName': serializer.toJson<String>(productName),
      'brandName': serializer.toJson<String>(brandName),
      'category': serializer.toJson<String>(category),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Product copyWith({
    String? id,
    Value<String?> manufacturerId = const Value.absent(),
    Value<String?> gtinBarcode = const Value.absent(),
    String? productName,
    String? brandName,
    String? category,
    DateTime? createdAt,
  }) => Product(
    id: id ?? this.id,
    manufacturerId: manufacturerId.present
        ? manufacturerId.value
        : this.manufacturerId,
    gtinBarcode: gtinBarcode.present ? gtinBarcode.value : this.gtinBarcode,
    productName: productName ?? this.productName,
    brandName: brandName ?? this.brandName,
    category: category ?? this.category,
    createdAt: createdAt ?? this.createdAt,
  );
  Product copyWithCompanion(ProductsCompanion data) {
    return Product(
      id: data.id.present ? data.id.value : this.id,
      manufacturerId: data.manufacturerId.present
          ? data.manufacturerId.value
          : this.manufacturerId,
      gtinBarcode: data.gtinBarcode.present
          ? data.gtinBarcode.value
          : this.gtinBarcode,
      productName: data.productName.present
          ? data.productName.value
          : this.productName,
      brandName: data.brandName.present ? data.brandName.value : this.brandName,
      category: data.category.present ? data.category.value : this.category,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Product(')
          ..write('id: $id, ')
          ..write('manufacturerId: $manufacturerId, ')
          ..write('gtinBarcode: $gtinBarcode, ')
          ..write('productName: $productName, ')
          ..write('brandName: $brandName, ')
          ..write('category: $category, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    manufacturerId,
    gtinBarcode,
    productName,
    brandName,
    category,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Product &&
          other.id == this.id &&
          other.manufacturerId == this.manufacturerId &&
          other.gtinBarcode == this.gtinBarcode &&
          other.productName == this.productName &&
          other.brandName == this.brandName &&
          other.category == this.category &&
          other.createdAt == this.createdAt);
}

class ProductsCompanion extends UpdateCompanion<Product> {
  final Value<String> id;
  final Value<String?> manufacturerId;
  final Value<String?> gtinBarcode;
  final Value<String> productName;
  final Value<String> brandName;
  final Value<String> category;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.manufacturerId = const Value.absent(),
    this.gtinBarcode = const Value.absent(),
    this.productName = const Value.absent(),
    this.brandName = const Value.absent(),
    this.category = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductsCompanion.insert({
    required String id,
    this.manufacturerId = const Value.absent(),
    this.gtinBarcode = const Value.absent(),
    required String productName,
    required String brandName,
    required String category,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       productName = Value(productName),
       brandName = Value(brandName),
       category = Value(category),
       createdAt = Value(createdAt);
  static Insertable<Product> custom({
    Expression<String>? id,
    Expression<String>? manufacturerId,
    Expression<String>? gtinBarcode,
    Expression<String>? productName,
    Expression<String>? brandName,
    Expression<String>? category,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (manufacturerId != null) 'manufacturer_id': manufacturerId,
      if (gtinBarcode != null) 'gtin_barcode': gtinBarcode,
      if (productName != null) 'product_name': productName,
      if (brandName != null) 'brand_name': brandName,
      if (category != null) 'category': category,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductsCompanion copyWith({
    Value<String>? id,
    Value<String?>? manufacturerId,
    Value<String?>? gtinBarcode,
    Value<String>? productName,
    Value<String>? brandName,
    Value<String>? category,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ProductsCompanion(
      id: id ?? this.id,
      manufacturerId: manufacturerId ?? this.manufacturerId,
      gtinBarcode: gtinBarcode ?? this.gtinBarcode,
      productName: productName ?? this.productName,
      brandName: brandName ?? this.brandName,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (manufacturerId.present) {
      map['manufacturer_id'] = Variable<String>(manufacturerId.value);
    }
    if (gtinBarcode.present) {
      map['gtin_barcode'] = Variable<String>(gtinBarcode.value);
    }
    if (productName.present) {
      map['product_name'] = Variable<String>(productName.value);
    }
    if (brandName.present) {
      map['brand_name'] = Variable<String>(brandName.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('manufacturerId: $manufacturerId, ')
          ..write('gtinBarcode: $gtinBarcode, ')
          ..write('productName: $productName, ')
          ..write('brandName: $brandName, ')
          ..write('category: $category, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PackagesTable extends Packages with TableInfo<$PackagesTable, Package> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PackagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _packageTypeMeta = const VerificationMeta(
    'packageType',
  );
  @override
  late final GeneratedColumn<String> packageType = GeneratedColumn<String>(
    'package_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _declaredQtyValueMeta = const VerificationMeta(
    'declaredQtyValue',
  );
  @override
  late final GeneratedColumn<double> declaredQtyValue = GeneratedColumn<double>(
    'declared_qty_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _declaredQtyUnitMeta = const VerificationMeta(
    'declaredQtyUnit',
  );
  @override
  late final GeneratedColumn<String> declaredQtyUnit = GeneratedColumn<String>(
    'declared_qty_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _declaredMrpMeta = const VerificationMeta(
    'declaredMrp',
  );
  @override
  late final GeneratedColumn<double> declaredMrp = GeneratedColumn<double>(
    'declared_mrp',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _saleChannelMeta = const VerificationMeta(
    'saleChannel',
  );
  @override
  late final GeneratedColumn<String> saleChannel = GeneratedColumn<String>(
    'sale_channel',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('RETAIL'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    productId,
    packageType,
    declaredQtyValue,
    declaredQtyUnit,
    declaredMrp,
    saleChannel,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'packages';
  @override
  VerificationContext validateIntegrity(
    Insertable<Package> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('package_type')) {
      context.handle(
        _packageTypeMeta,
        packageType.isAcceptableOrUnknown(
          data['package_type']!,
          _packageTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageTypeMeta);
    }
    if (data.containsKey('declared_qty_value')) {
      context.handle(
        _declaredQtyValueMeta,
        declaredQtyValue.isAcceptableOrUnknown(
          data['declared_qty_value']!,
          _declaredQtyValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_declaredQtyValueMeta);
    }
    if (data.containsKey('declared_qty_unit')) {
      context.handle(
        _declaredQtyUnitMeta,
        declaredQtyUnit.isAcceptableOrUnknown(
          data['declared_qty_unit']!,
          _declaredQtyUnitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_declaredQtyUnitMeta);
    }
    if (data.containsKey('declared_mrp')) {
      context.handle(
        _declaredMrpMeta,
        declaredMrp.isAcceptableOrUnknown(
          data['declared_mrp']!,
          _declaredMrpMeta,
        ),
      );
    }
    if (data.containsKey('sale_channel')) {
      context.handle(
        _saleChannelMeta,
        saleChannel.isAcceptableOrUnknown(
          data['sale_channel']!,
          _saleChannelMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Package map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Package(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      )!,
      packageType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_type'],
      )!,
      declaredQtyValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}declared_qty_value'],
      )!,
      declaredQtyUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}declared_qty_unit'],
      )!,
      declaredMrp: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}declared_mrp'],
      ),
      saleChannel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sale_channel'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PackagesTable createAlias(String alias) {
    return $PackagesTable(attachedDatabase, alias);
  }
}

class Package extends DataClass implements Insertable<Package> {
  final String id;
  final String productId;
  final String packageType;
  final double declaredQtyValue;
  final String declaredQtyUnit;
  final double? declaredMrp;
  final String saleChannel;
  final DateTime createdAt;
  const Package({
    required this.id,
    required this.productId,
    required this.packageType,
    required this.declaredQtyValue,
    required this.declaredQtyUnit,
    this.declaredMrp,
    required this.saleChannel,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['product_id'] = Variable<String>(productId);
    map['package_type'] = Variable<String>(packageType);
    map['declared_qty_value'] = Variable<double>(declaredQtyValue);
    map['declared_qty_unit'] = Variable<String>(declaredQtyUnit);
    if (!nullToAbsent || declaredMrp != null) {
      map['declared_mrp'] = Variable<double>(declaredMrp);
    }
    map['sale_channel'] = Variable<String>(saleChannel);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PackagesCompanion toCompanion(bool nullToAbsent) {
    return PackagesCompanion(
      id: Value(id),
      productId: Value(productId),
      packageType: Value(packageType),
      declaredQtyValue: Value(declaredQtyValue),
      declaredQtyUnit: Value(declaredQtyUnit),
      declaredMrp: declaredMrp == null && nullToAbsent
          ? const Value.absent()
          : Value(declaredMrp),
      saleChannel: Value(saleChannel),
      createdAt: Value(createdAt),
    );
  }

  factory Package.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Package(
      id: serializer.fromJson<String>(json['id']),
      productId: serializer.fromJson<String>(json['productId']),
      packageType: serializer.fromJson<String>(json['packageType']),
      declaredQtyValue: serializer.fromJson<double>(json['declaredQtyValue']),
      declaredQtyUnit: serializer.fromJson<String>(json['declaredQtyUnit']),
      declaredMrp: serializer.fromJson<double?>(json['declaredMrp']),
      saleChannel: serializer.fromJson<String>(json['saleChannel']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'productId': serializer.toJson<String>(productId),
      'packageType': serializer.toJson<String>(packageType),
      'declaredQtyValue': serializer.toJson<double>(declaredQtyValue),
      'declaredQtyUnit': serializer.toJson<String>(declaredQtyUnit),
      'declaredMrp': serializer.toJson<double?>(declaredMrp),
      'saleChannel': serializer.toJson<String>(saleChannel),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Package copyWith({
    String? id,
    String? productId,
    String? packageType,
    double? declaredQtyValue,
    String? declaredQtyUnit,
    Value<double?> declaredMrp = const Value.absent(),
    String? saleChannel,
    DateTime? createdAt,
  }) => Package(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    packageType: packageType ?? this.packageType,
    declaredQtyValue: declaredQtyValue ?? this.declaredQtyValue,
    declaredQtyUnit: declaredQtyUnit ?? this.declaredQtyUnit,
    declaredMrp: declaredMrp.present ? declaredMrp.value : this.declaredMrp,
    saleChannel: saleChannel ?? this.saleChannel,
    createdAt: createdAt ?? this.createdAt,
  );
  Package copyWithCompanion(PackagesCompanion data) {
    return Package(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      packageType: data.packageType.present
          ? data.packageType.value
          : this.packageType,
      declaredQtyValue: data.declaredQtyValue.present
          ? data.declaredQtyValue.value
          : this.declaredQtyValue,
      declaredQtyUnit: data.declaredQtyUnit.present
          ? data.declaredQtyUnit.value
          : this.declaredQtyUnit,
      declaredMrp: data.declaredMrp.present
          ? data.declaredMrp.value
          : this.declaredMrp,
      saleChannel: data.saleChannel.present
          ? data.saleChannel.value
          : this.saleChannel,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Package(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('packageType: $packageType, ')
          ..write('declaredQtyValue: $declaredQtyValue, ')
          ..write('declaredQtyUnit: $declaredQtyUnit, ')
          ..write('declaredMrp: $declaredMrp, ')
          ..write('saleChannel: $saleChannel, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    productId,
    packageType,
    declaredQtyValue,
    declaredQtyUnit,
    declaredMrp,
    saleChannel,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Package &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.packageType == this.packageType &&
          other.declaredQtyValue == this.declaredQtyValue &&
          other.declaredQtyUnit == this.declaredQtyUnit &&
          other.declaredMrp == this.declaredMrp &&
          other.saleChannel == this.saleChannel &&
          other.createdAt == this.createdAt);
}

class PackagesCompanion extends UpdateCompanion<Package> {
  final Value<String> id;
  final Value<String> productId;
  final Value<String> packageType;
  final Value<double> declaredQtyValue;
  final Value<String> declaredQtyUnit;
  final Value<double?> declaredMrp;
  final Value<String> saleChannel;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PackagesCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.packageType = const Value.absent(),
    this.declaredQtyValue = const Value.absent(),
    this.declaredQtyUnit = const Value.absent(),
    this.declaredMrp = const Value.absent(),
    this.saleChannel = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PackagesCompanion.insert({
    required String id,
    required String productId,
    required String packageType,
    required double declaredQtyValue,
    required String declaredQtyUnit,
    this.declaredMrp = const Value.absent(),
    this.saleChannel = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       productId = Value(productId),
       packageType = Value(packageType),
       declaredQtyValue = Value(declaredQtyValue),
       declaredQtyUnit = Value(declaredQtyUnit),
       createdAt = Value(createdAt);
  static Insertable<Package> custom({
    Expression<String>? id,
    Expression<String>? productId,
    Expression<String>? packageType,
    Expression<double>? declaredQtyValue,
    Expression<String>? declaredQtyUnit,
    Expression<double>? declaredMrp,
    Expression<String>? saleChannel,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'product_id': productId,
      if (packageType != null) 'package_type': packageType,
      if (declaredQtyValue != null) 'declared_qty_value': declaredQtyValue,
      if (declaredQtyUnit != null) 'declared_qty_unit': declaredQtyUnit,
      if (declaredMrp != null) 'declared_mrp': declaredMrp,
      if (saleChannel != null) 'sale_channel': saleChannel,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PackagesCompanion copyWith({
    Value<String>? id,
    Value<String>? productId,
    Value<String>? packageType,
    Value<double>? declaredQtyValue,
    Value<String>? declaredQtyUnit,
    Value<double?>? declaredMrp,
    Value<String>? saleChannel,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return PackagesCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      packageType: packageType ?? this.packageType,
      declaredQtyValue: declaredQtyValue ?? this.declaredQtyValue,
      declaredQtyUnit: declaredQtyUnit ?? this.declaredQtyUnit,
      declaredMrp: declaredMrp ?? this.declaredMrp,
      saleChannel: saleChannel ?? this.saleChannel,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (packageType.present) {
      map['package_type'] = Variable<String>(packageType.value);
    }
    if (declaredQtyValue.present) {
      map['declared_qty_value'] = Variable<double>(declaredQtyValue.value);
    }
    if (declaredQtyUnit.present) {
      map['declared_qty_unit'] = Variable<String>(declaredQtyUnit.value);
    }
    if (declaredMrp.present) {
      map['declared_mrp'] = Variable<double>(declaredMrp.value);
    }
    if (saleChannel.present) {
      map['sale_channel'] = Variable<String>(saleChannel.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PackagesCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('packageType: $packageType, ')
          ..write('declaredQtyValue: $declaredQtyValue, ')
          ..write('declaredQtyUnit: $declaredQtyUnit, ')
          ..write('declaredMrp: $declaredMrp, ')
          ..write('saleChannel: $saleChannel, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LegalRuleSourcesTable extends LegalRuleSources
    with TableInfo<$LegalRuleSourcesTable, LegalRuleSource> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LegalRuleSourcesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTitleMeta = const VerificationMeta(
    'sourceTitle',
  );
  @override
  late final GeneratedColumn<String> sourceTitle = GeneratedColumn<String>(
    'source_title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorityMeta = const VerificationMeta(
    'authority',
  );
  @override
  late final GeneratedColumn<String> authority = GeneratedColumn<String>(
    'authority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gazetteNotificationNoMeta =
      const VerificationMeta('gazetteNotificationNo');
  @override
  late final GeneratedColumn<String> gazetteNotificationNo =
      GeneratedColumn<String>(
        'gazette_notification_no',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _officialUrlMeta = const VerificationMeta(
    'officialUrl',
  );
  @override
  late final GeneratedColumn<String> officialUrl = GeneratedColumn<String>(
    'official_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _publishedDateMeta = const VerificationMeta(
    'publishedDate',
  );
  @override
  late final GeneratedColumn<String> publishedDate = GeneratedColumn<String>(
    'published_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _retrievedAtMeta = const VerificationMeta(
    'retrievedAt',
  );
  @override
  late final GeneratedColumn<DateTime> retrievedAt = GeneratedColumn<DateTime>(
    'retrieved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sourceTitle,
    authority,
    gazetteNotificationNo,
    officialUrl,
    publishedDate,
    retrievedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'legal_rule_sources';
  @override
  VerificationContext validateIntegrity(
    Insertable<LegalRuleSource> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('source_title')) {
      context.handle(
        _sourceTitleMeta,
        sourceTitle.isAcceptableOrUnknown(
          data['source_title']!,
          _sourceTitleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTitleMeta);
    }
    if (data.containsKey('authority')) {
      context.handle(
        _authorityMeta,
        authority.isAcceptableOrUnknown(data['authority']!, _authorityMeta),
      );
    } else if (isInserting) {
      context.missing(_authorityMeta);
    }
    if (data.containsKey('gazette_notification_no')) {
      context.handle(
        _gazetteNotificationNoMeta,
        gazetteNotificationNo.isAcceptableOrUnknown(
          data['gazette_notification_no']!,
          _gazetteNotificationNoMeta,
        ),
      );
    }
    if (data.containsKey('official_url')) {
      context.handle(
        _officialUrlMeta,
        officialUrl.isAcceptableOrUnknown(
          data['official_url']!,
          _officialUrlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_officialUrlMeta);
    }
    if (data.containsKey('published_date')) {
      context.handle(
        _publishedDateMeta,
        publishedDate.isAcceptableOrUnknown(
          data['published_date']!,
          _publishedDateMeta,
        ),
      );
    }
    if (data.containsKey('retrieved_at')) {
      context.handle(
        _retrievedAtMeta,
        retrievedAt.isAcceptableOrUnknown(
          data['retrieved_at']!,
          _retrievedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_retrievedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LegalRuleSource map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LegalRuleSource(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sourceTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_title'],
      )!,
      authority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}authority'],
      )!,
      gazetteNotificationNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gazette_notification_no'],
      ),
      officialUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}official_url'],
      )!,
      publishedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}published_date'],
      ),
      retrievedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}retrieved_at'],
      )!,
    );
  }

  @override
  $LegalRuleSourcesTable createAlias(String alias) {
    return $LegalRuleSourcesTable(attachedDatabase, alias);
  }
}

class LegalRuleSource extends DataClass implements Insertable<LegalRuleSource> {
  final String id;
  final String sourceTitle;
  final String authority;
  final String? gazetteNotificationNo;
  final String officialUrl;
  final String? publishedDate;
  final DateTime retrievedAt;
  const LegalRuleSource({
    required this.id,
    required this.sourceTitle,
    required this.authority,
    this.gazetteNotificationNo,
    required this.officialUrl,
    this.publishedDate,
    required this.retrievedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['source_title'] = Variable<String>(sourceTitle);
    map['authority'] = Variable<String>(authority);
    if (!nullToAbsent || gazetteNotificationNo != null) {
      map['gazette_notification_no'] = Variable<String>(gazetteNotificationNo);
    }
    map['official_url'] = Variable<String>(officialUrl);
    if (!nullToAbsent || publishedDate != null) {
      map['published_date'] = Variable<String>(publishedDate);
    }
    map['retrieved_at'] = Variable<DateTime>(retrievedAt);
    return map;
  }

  LegalRuleSourcesCompanion toCompanion(bool nullToAbsent) {
    return LegalRuleSourcesCompanion(
      id: Value(id),
      sourceTitle: Value(sourceTitle),
      authority: Value(authority),
      gazetteNotificationNo: gazetteNotificationNo == null && nullToAbsent
          ? const Value.absent()
          : Value(gazetteNotificationNo),
      officialUrl: Value(officialUrl),
      publishedDate: publishedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(publishedDate),
      retrievedAt: Value(retrievedAt),
    );
  }

  factory LegalRuleSource.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LegalRuleSource(
      id: serializer.fromJson<String>(json['id']),
      sourceTitle: serializer.fromJson<String>(json['sourceTitle']),
      authority: serializer.fromJson<String>(json['authority']),
      gazetteNotificationNo: serializer.fromJson<String?>(
        json['gazetteNotificationNo'],
      ),
      officialUrl: serializer.fromJson<String>(json['officialUrl']),
      publishedDate: serializer.fromJson<String?>(json['publishedDate']),
      retrievedAt: serializer.fromJson<DateTime>(json['retrievedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sourceTitle': serializer.toJson<String>(sourceTitle),
      'authority': serializer.toJson<String>(authority),
      'gazetteNotificationNo': serializer.toJson<String?>(
        gazetteNotificationNo,
      ),
      'officialUrl': serializer.toJson<String>(officialUrl),
      'publishedDate': serializer.toJson<String?>(publishedDate),
      'retrievedAt': serializer.toJson<DateTime>(retrievedAt),
    };
  }

  LegalRuleSource copyWith({
    String? id,
    String? sourceTitle,
    String? authority,
    Value<String?> gazetteNotificationNo = const Value.absent(),
    String? officialUrl,
    Value<String?> publishedDate = const Value.absent(),
    DateTime? retrievedAt,
  }) => LegalRuleSource(
    id: id ?? this.id,
    sourceTitle: sourceTitle ?? this.sourceTitle,
    authority: authority ?? this.authority,
    gazetteNotificationNo: gazetteNotificationNo.present
        ? gazetteNotificationNo.value
        : this.gazetteNotificationNo,
    officialUrl: officialUrl ?? this.officialUrl,
    publishedDate: publishedDate.present
        ? publishedDate.value
        : this.publishedDate,
    retrievedAt: retrievedAt ?? this.retrievedAt,
  );
  LegalRuleSource copyWithCompanion(LegalRuleSourcesCompanion data) {
    return LegalRuleSource(
      id: data.id.present ? data.id.value : this.id,
      sourceTitle: data.sourceTitle.present
          ? data.sourceTitle.value
          : this.sourceTitle,
      authority: data.authority.present ? data.authority.value : this.authority,
      gazetteNotificationNo: data.gazetteNotificationNo.present
          ? data.gazetteNotificationNo.value
          : this.gazetteNotificationNo,
      officialUrl: data.officialUrl.present
          ? data.officialUrl.value
          : this.officialUrl,
      publishedDate: data.publishedDate.present
          ? data.publishedDate.value
          : this.publishedDate,
      retrievedAt: data.retrievedAt.present
          ? data.retrievedAt.value
          : this.retrievedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LegalRuleSource(')
          ..write('id: $id, ')
          ..write('sourceTitle: $sourceTitle, ')
          ..write('authority: $authority, ')
          ..write('gazetteNotificationNo: $gazetteNotificationNo, ')
          ..write('officialUrl: $officialUrl, ')
          ..write('publishedDate: $publishedDate, ')
          ..write('retrievedAt: $retrievedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sourceTitle,
    authority,
    gazetteNotificationNo,
    officialUrl,
    publishedDate,
    retrievedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LegalRuleSource &&
          other.id == this.id &&
          other.sourceTitle == this.sourceTitle &&
          other.authority == this.authority &&
          other.gazetteNotificationNo == this.gazetteNotificationNo &&
          other.officialUrl == this.officialUrl &&
          other.publishedDate == this.publishedDate &&
          other.retrievedAt == this.retrievedAt);
}

class LegalRuleSourcesCompanion extends UpdateCompanion<LegalRuleSource> {
  final Value<String> id;
  final Value<String> sourceTitle;
  final Value<String> authority;
  final Value<String?> gazetteNotificationNo;
  final Value<String> officialUrl;
  final Value<String?> publishedDate;
  final Value<DateTime> retrievedAt;
  final Value<int> rowid;
  const LegalRuleSourcesCompanion({
    this.id = const Value.absent(),
    this.sourceTitle = const Value.absent(),
    this.authority = const Value.absent(),
    this.gazetteNotificationNo = const Value.absent(),
    this.officialUrl = const Value.absent(),
    this.publishedDate = const Value.absent(),
    this.retrievedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LegalRuleSourcesCompanion.insert({
    required String id,
    required String sourceTitle,
    required String authority,
    this.gazetteNotificationNo = const Value.absent(),
    required String officialUrl,
    this.publishedDate = const Value.absent(),
    required DateTime retrievedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sourceTitle = Value(sourceTitle),
       authority = Value(authority),
       officialUrl = Value(officialUrl),
       retrievedAt = Value(retrievedAt);
  static Insertable<LegalRuleSource> custom({
    Expression<String>? id,
    Expression<String>? sourceTitle,
    Expression<String>? authority,
    Expression<String>? gazetteNotificationNo,
    Expression<String>? officialUrl,
    Expression<String>? publishedDate,
    Expression<DateTime>? retrievedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceTitle != null) 'source_title': sourceTitle,
      if (authority != null) 'authority': authority,
      if (gazetteNotificationNo != null)
        'gazette_notification_no': gazetteNotificationNo,
      if (officialUrl != null) 'official_url': officialUrl,
      if (publishedDate != null) 'published_date': publishedDate,
      if (retrievedAt != null) 'retrieved_at': retrievedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LegalRuleSourcesCompanion copyWith({
    Value<String>? id,
    Value<String>? sourceTitle,
    Value<String>? authority,
    Value<String?>? gazetteNotificationNo,
    Value<String>? officialUrl,
    Value<String?>? publishedDate,
    Value<DateTime>? retrievedAt,
    Value<int>? rowid,
  }) {
    return LegalRuleSourcesCompanion(
      id: id ?? this.id,
      sourceTitle: sourceTitle ?? this.sourceTitle,
      authority: authority ?? this.authority,
      gazetteNotificationNo:
          gazetteNotificationNo ?? this.gazetteNotificationNo,
      officialUrl: officialUrl ?? this.officialUrl,
      publishedDate: publishedDate ?? this.publishedDate,
      retrievedAt: retrievedAt ?? this.retrievedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sourceTitle.present) {
      map['source_title'] = Variable<String>(sourceTitle.value);
    }
    if (authority.present) {
      map['authority'] = Variable<String>(authority.value);
    }
    if (gazetteNotificationNo.present) {
      map['gazette_notification_no'] = Variable<String>(
        gazetteNotificationNo.value,
      );
    }
    if (officialUrl.present) {
      map['official_url'] = Variable<String>(officialUrl.value);
    }
    if (publishedDate.present) {
      map['published_date'] = Variable<String>(publishedDate.value);
    }
    if (retrievedAt.present) {
      map['retrieved_at'] = Variable<DateTime>(retrievedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LegalRuleSourcesCompanion(')
          ..write('id: $id, ')
          ..write('sourceTitle: $sourceTitle, ')
          ..write('authority: $authority, ')
          ..write('gazetteNotificationNo: $gazetteNotificationNo, ')
          ..write('officialUrl: $officialUrl, ')
          ..write('publishedDate: $publishedDate, ')
          ..write('retrievedAt: $retrievedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LegalRulesTable extends LegalRules
    with TableInfo<$LegalRulesTable, LegalRule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LegalRulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ruleCodeMeta = const VerificationMeta(
    'ruleCode',
  );
  @override
  late final GeneratedColumn<String> ruleCode = GeneratedColumn<String>(
    'rule_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _actOrRuleNameMeta = const VerificationMeta(
    'actOrRuleName',
  );
  @override
  late final GeneratedColumn<String> actOrRuleName = GeneratedColumn<String>(
    'act_or_rule_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clauseReferenceMeta = const VerificationMeta(
    'clauseReference',
  );
  @override
  late final GeneratedColumn<String> clauseReference = GeneratedColumn<String>(
    'clause_reference',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requiredDeclarationFieldMeta =
      const VerificationMeta('requiredDeclarationField');
  @override
  late final GeneratedColumn<String> requiredDeclarationField =
      GeneratedColumn<String>(
        'required_declaration_field',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ruleCode,
    actOrRuleName,
    clauseReference,
    requiredDeclarationField,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'legal_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<LegalRule> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('rule_code')) {
      context.handle(
        _ruleCodeMeta,
        ruleCode.isAcceptableOrUnknown(data['rule_code']!, _ruleCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_ruleCodeMeta);
    }
    if (data.containsKey('act_or_rule_name')) {
      context.handle(
        _actOrRuleNameMeta,
        actOrRuleName.isAcceptableOrUnknown(
          data['act_or_rule_name']!,
          _actOrRuleNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actOrRuleNameMeta);
    }
    if (data.containsKey('clause_reference')) {
      context.handle(
        _clauseReferenceMeta,
        clauseReference.isAcceptableOrUnknown(
          data['clause_reference']!,
          _clauseReferenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clauseReferenceMeta);
    }
    if (data.containsKey('required_declaration_field')) {
      context.handle(
        _requiredDeclarationFieldMeta,
        requiredDeclarationField.isAcceptableOrUnknown(
          data['required_declaration_field']!,
          _requiredDeclarationFieldMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requiredDeclarationFieldMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LegalRule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LegalRule(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      ruleCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rule_code'],
      )!,
      actOrRuleName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}act_or_rule_name'],
      )!,
      clauseReference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clause_reference'],
      )!,
      requiredDeclarationField: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}required_declaration_field'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LegalRulesTable createAlias(String alias) {
    return $LegalRulesTable(attachedDatabase, alias);
  }
}

class LegalRule extends DataClass implements Insertable<LegalRule> {
  final String id;
  final String ruleCode;
  final String actOrRuleName;
  final String clauseReference;
  final String requiredDeclarationField;
  final DateTime createdAt;
  const LegalRule({
    required this.id,
    required this.ruleCode,
    required this.actOrRuleName,
    required this.clauseReference,
    required this.requiredDeclarationField,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['rule_code'] = Variable<String>(ruleCode);
    map['act_or_rule_name'] = Variable<String>(actOrRuleName);
    map['clause_reference'] = Variable<String>(clauseReference);
    map['required_declaration_field'] = Variable<String>(
      requiredDeclarationField,
    );
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LegalRulesCompanion toCompanion(bool nullToAbsent) {
    return LegalRulesCompanion(
      id: Value(id),
      ruleCode: Value(ruleCode),
      actOrRuleName: Value(actOrRuleName),
      clauseReference: Value(clauseReference),
      requiredDeclarationField: Value(requiredDeclarationField),
      createdAt: Value(createdAt),
    );
  }

  factory LegalRule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LegalRule(
      id: serializer.fromJson<String>(json['id']),
      ruleCode: serializer.fromJson<String>(json['ruleCode']),
      actOrRuleName: serializer.fromJson<String>(json['actOrRuleName']),
      clauseReference: serializer.fromJson<String>(json['clauseReference']),
      requiredDeclarationField: serializer.fromJson<String>(
        json['requiredDeclarationField'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ruleCode': serializer.toJson<String>(ruleCode),
      'actOrRuleName': serializer.toJson<String>(actOrRuleName),
      'clauseReference': serializer.toJson<String>(clauseReference),
      'requiredDeclarationField': serializer.toJson<String>(
        requiredDeclarationField,
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LegalRule copyWith({
    String? id,
    String? ruleCode,
    String? actOrRuleName,
    String? clauseReference,
    String? requiredDeclarationField,
    DateTime? createdAt,
  }) => LegalRule(
    id: id ?? this.id,
    ruleCode: ruleCode ?? this.ruleCode,
    actOrRuleName: actOrRuleName ?? this.actOrRuleName,
    clauseReference: clauseReference ?? this.clauseReference,
    requiredDeclarationField:
        requiredDeclarationField ?? this.requiredDeclarationField,
    createdAt: createdAt ?? this.createdAt,
  );
  LegalRule copyWithCompanion(LegalRulesCompanion data) {
    return LegalRule(
      id: data.id.present ? data.id.value : this.id,
      ruleCode: data.ruleCode.present ? data.ruleCode.value : this.ruleCode,
      actOrRuleName: data.actOrRuleName.present
          ? data.actOrRuleName.value
          : this.actOrRuleName,
      clauseReference: data.clauseReference.present
          ? data.clauseReference.value
          : this.clauseReference,
      requiredDeclarationField: data.requiredDeclarationField.present
          ? data.requiredDeclarationField.value
          : this.requiredDeclarationField,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LegalRule(')
          ..write('id: $id, ')
          ..write('ruleCode: $ruleCode, ')
          ..write('actOrRuleName: $actOrRuleName, ')
          ..write('clauseReference: $clauseReference, ')
          ..write('requiredDeclarationField: $requiredDeclarationField, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ruleCode,
    actOrRuleName,
    clauseReference,
    requiredDeclarationField,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LegalRule &&
          other.id == this.id &&
          other.ruleCode == this.ruleCode &&
          other.actOrRuleName == this.actOrRuleName &&
          other.clauseReference == this.clauseReference &&
          other.requiredDeclarationField == this.requiredDeclarationField &&
          other.createdAt == this.createdAt);
}

class LegalRulesCompanion extends UpdateCompanion<LegalRule> {
  final Value<String> id;
  final Value<String> ruleCode;
  final Value<String> actOrRuleName;
  final Value<String> clauseReference;
  final Value<String> requiredDeclarationField;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const LegalRulesCompanion({
    this.id = const Value.absent(),
    this.ruleCode = const Value.absent(),
    this.actOrRuleName = const Value.absent(),
    this.clauseReference = const Value.absent(),
    this.requiredDeclarationField = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LegalRulesCompanion.insert({
    required String id,
    required String ruleCode,
    required String actOrRuleName,
    required String clauseReference,
    required String requiredDeclarationField,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       ruleCode = Value(ruleCode),
       actOrRuleName = Value(actOrRuleName),
       clauseReference = Value(clauseReference),
       requiredDeclarationField = Value(requiredDeclarationField),
       createdAt = Value(createdAt);
  static Insertable<LegalRule> custom({
    Expression<String>? id,
    Expression<String>? ruleCode,
    Expression<String>? actOrRuleName,
    Expression<String>? clauseReference,
    Expression<String>? requiredDeclarationField,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ruleCode != null) 'rule_code': ruleCode,
      if (actOrRuleName != null) 'act_or_rule_name': actOrRuleName,
      if (clauseReference != null) 'clause_reference': clauseReference,
      if (requiredDeclarationField != null)
        'required_declaration_field': requiredDeclarationField,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LegalRulesCompanion copyWith({
    Value<String>? id,
    Value<String>? ruleCode,
    Value<String>? actOrRuleName,
    Value<String>? clauseReference,
    Value<String>? requiredDeclarationField,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return LegalRulesCompanion(
      id: id ?? this.id,
      ruleCode: ruleCode ?? this.ruleCode,
      actOrRuleName: actOrRuleName ?? this.actOrRuleName,
      clauseReference: clauseReference ?? this.clauseReference,
      requiredDeclarationField:
          requiredDeclarationField ?? this.requiredDeclarationField,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ruleCode.present) {
      map['rule_code'] = Variable<String>(ruleCode.value);
    }
    if (actOrRuleName.present) {
      map['act_or_rule_name'] = Variable<String>(actOrRuleName.value);
    }
    if (clauseReference.present) {
      map['clause_reference'] = Variable<String>(clauseReference.value);
    }
    if (requiredDeclarationField.present) {
      map['required_declaration_field'] = Variable<String>(
        requiredDeclarationField.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LegalRulesCompanion(')
          ..write('id: $id, ')
          ..write('ruleCode: $ruleCode, ')
          ..write('actOrRuleName: $actOrRuleName, ')
          ..write('clauseReference: $clauseReference, ')
          ..write('requiredDeclarationField: $requiredDeclarationField, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LegalRuleVersionsTable extends LegalRuleVersions
    with TableInfo<$LegalRuleVersionsTable, LegalRuleVersion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LegalRuleVersionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _legalRuleIdMeta = const VerificationMeta(
    'legalRuleId',
  );
  @override
  late final GeneratedColumn<String> legalRuleId = GeneratedColumn<String>(
    'legal_rule_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES legal_rules (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
    'source_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES legal_rule_sources (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _versionTagMeta = const VerificationMeta(
    'versionTag',
  );
  @override
  late final GeneratedColumn<String> versionTag = GeneratedColumn<String>(
    'version_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requirementTextMeta = const VerificationMeta(
    'requirementText',
  );
  @override
  late final GeneratedColumn<String> requirementText = GeneratedColumn<String>(
    'requirement_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _applicabilityConditionsJsonMeta =
      const VerificationMeta('applicabilityConditionsJson');
  @override
  late final GeneratedColumn<String> applicabilityConditionsJson =
      GeneratedColumn<String>(
        'applicability_conditions_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  static const VerificationMeta _exemptionsJsonMeta = const VerificationMeta(
    'exemptionsJson',
  );
  @override
  late final GeneratedColumn<String> exemptionsJson = GeneratedColumn<String>(
    'exemptions_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _effectiveFromMeta = const VerificationMeta(
    'effectiveFrom',
  );
  @override
  late final GeneratedColumn<String> effectiveFrom = GeneratedColumn<String>(
    'effective_from',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveToMeta = const VerificationMeta(
    'effectiveTo',
  );
  @override
  late final GeneratedColumn<String> effectiveTo = GeneratedColumn<String>(
    'effective_to',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _verificationStatusMeta =
      const VerificationMeta('verificationStatus');
  @override
  late final GeneratedColumn<String> verificationStatus =
      GeneratedColumn<String>(
        'verification_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _approvalStatusMeta = const VerificationMeta(
    'approvalStatus',
  );
  @override
  late final GeneratedColumn<String> approvalStatus = GeneratedColumn<String>(
    'approval_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('DRAFT'),
  );
  static const VerificationMeta _sha256HashMeta = const VerificationMeta(
    'sha256Hash',
  );
  @override
  late final GeneratedColumn<String> sha256Hash = GeneratedColumn<String>(
    'sha256_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    legalRuleId,
    sourceId,
    versionTag,
    requirementText,
    applicabilityConditionsJson,
    exemptionsJson,
    effectiveFrom,
    effectiveTo,
    verificationStatus,
    approvalStatus,
    sha256Hash,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'legal_rule_versions';
  @override
  VerificationContext validateIntegrity(
    Insertable<LegalRuleVersion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('legal_rule_id')) {
      context.handle(
        _legalRuleIdMeta,
        legalRuleId.isAcceptableOrUnknown(
          data['legal_rule_id']!,
          _legalRuleIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_legalRuleIdMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    }
    if (data.containsKey('version_tag')) {
      context.handle(
        _versionTagMeta,
        versionTag.isAcceptableOrUnknown(data['version_tag']!, _versionTagMeta),
      );
    } else if (isInserting) {
      context.missing(_versionTagMeta);
    }
    if (data.containsKey('requirement_text')) {
      context.handle(
        _requirementTextMeta,
        requirementText.isAcceptableOrUnknown(
          data['requirement_text']!,
          _requirementTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requirementTextMeta);
    }
    if (data.containsKey('applicability_conditions_json')) {
      context.handle(
        _applicabilityConditionsJsonMeta,
        applicabilityConditionsJson.isAcceptableOrUnknown(
          data['applicability_conditions_json']!,
          _applicabilityConditionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('exemptions_json')) {
      context.handle(
        _exemptionsJsonMeta,
        exemptionsJson.isAcceptableOrUnknown(
          data['exemptions_json']!,
          _exemptionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('effective_from')) {
      context.handle(
        _effectiveFromMeta,
        effectiveFrom.isAcceptableOrUnknown(
          data['effective_from']!,
          _effectiveFromMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveFromMeta);
    }
    if (data.containsKey('effective_to')) {
      context.handle(
        _effectiveToMeta,
        effectiveTo.isAcceptableOrUnknown(
          data['effective_to']!,
          _effectiveToMeta,
        ),
      );
    }
    if (data.containsKey('verification_status')) {
      context.handle(
        _verificationStatusMeta,
        verificationStatus.isAcceptableOrUnknown(
          data['verification_status']!,
          _verificationStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_verificationStatusMeta);
    }
    if (data.containsKey('approval_status')) {
      context.handle(
        _approvalStatusMeta,
        approvalStatus.isAcceptableOrUnknown(
          data['approval_status']!,
          _approvalStatusMeta,
        ),
      );
    }
    if (data.containsKey('sha256_hash')) {
      context.handle(
        _sha256HashMeta,
        sha256Hash.isAcceptableOrUnknown(data['sha256_hash']!, _sha256HashMeta),
      );
    } else if (isInserting) {
      context.missing(_sha256HashMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {legalRuleId, versionTag},
  ];
  @override
  LegalRuleVersion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LegalRuleVersion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      legalRuleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}legal_rule_id'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_id'],
      ),
      versionTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version_tag'],
      )!,
      requirementText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}requirement_text'],
      )!,
      applicabilityConditionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}applicability_conditions_json'],
      )!,
      exemptionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exemptions_json'],
      )!,
      effectiveFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}effective_from'],
      )!,
      effectiveTo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}effective_to'],
      ),
      verificationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verification_status'],
      )!,
      approvalStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}approval_status'],
      )!,
      sha256Hash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256_hash'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LegalRuleVersionsTable createAlias(String alias) {
    return $LegalRuleVersionsTable(attachedDatabase, alias);
  }
}

class LegalRuleVersion extends DataClass
    implements Insertable<LegalRuleVersion> {
  final String id;
  final String legalRuleId;
  final String? sourceId;
  final String versionTag;
  final String requirementText;
  final String applicabilityConditionsJson;
  final String exemptionsJson;
  final String effectiveFrom;
  final String? effectiveTo;
  final String verificationStatus;
  final String approvalStatus;
  final String sha256Hash;
  final DateTime createdAt;
  const LegalRuleVersion({
    required this.id,
    required this.legalRuleId,
    this.sourceId,
    required this.versionTag,
    required this.requirementText,
    required this.applicabilityConditionsJson,
    required this.exemptionsJson,
    required this.effectiveFrom,
    this.effectiveTo,
    required this.verificationStatus,
    required this.approvalStatus,
    required this.sha256Hash,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['legal_rule_id'] = Variable<String>(legalRuleId);
    if (!nullToAbsent || sourceId != null) {
      map['source_id'] = Variable<String>(sourceId);
    }
    map['version_tag'] = Variable<String>(versionTag);
    map['requirement_text'] = Variable<String>(requirementText);
    map['applicability_conditions_json'] = Variable<String>(
      applicabilityConditionsJson,
    );
    map['exemptions_json'] = Variable<String>(exemptionsJson);
    map['effective_from'] = Variable<String>(effectiveFrom);
    if (!nullToAbsent || effectiveTo != null) {
      map['effective_to'] = Variable<String>(effectiveTo);
    }
    map['verification_status'] = Variable<String>(verificationStatus);
    map['approval_status'] = Variable<String>(approvalStatus);
    map['sha256_hash'] = Variable<String>(sha256Hash);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LegalRuleVersionsCompanion toCompanion(bool nullToAbsent) {
    return LegalRuleVersionsCompanion(
      id: Value(id),
      legalRuleId: Value(legalRuleId),
      sourceId: sourceId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceId),
      versionTag: Value(versionTag),
      requirementText: Value(requirementText),
      applicabilityConditionsJson: Value(applicabilityConditionsJson),
      exemptionsJson: Value(exemptionsJson),
      effectiveFrom: Value(effectiveFrom),
      effectiveTo: effectiveTo == null && nullToAbsent
          ? const Value.absent()
          : Value(effectiveTo),
      verificationStatus: Value(verificationStatus),
      approvalStatus: Value(approvalStatus),
      sha256Hash: Value(sha256Hash),
      createdAt: Value(createdAt),
    );
  }

  factory LegalRuleVersion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LegalRuleVersion(
      id: serializer.fromJson<String>(json['id']),
      legalRuleId: serializer.fromJson<String>(json['legalRuleId']),
      sourceId: serializer.fromJson<String?>(json['sourceId']),
      versionTag: serializer.fromJson<String>(json['versionTag']),
      requirementText: serializer.fromJson<String>(json['requirementText']),
      applicabilityConditionsJson: serializer.fromJson<String>(
        json['applicabilityConditionsJson'],
      ),
      exemptionsJson: serializer.fromJson<String>(json['exemptionsJson']),
      effectiveFrom: serializer.fromJson<String>(json['effectiveFrom']),
      effectiveTo: serializer.fromJson<String?>(json['effectiveTo']),
      verificationStatus: serializer.fromJson<String>(
        json['verificationStatus'],
      ),
      approvalStatus: serializer.fromJson<String>(json['approvalStatus']),
      sha256Hash: serializer.fromJson<String>(json['sha256Hash']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'legalRuleId': serializer.toJson<String>(legalRuleId),
      'sourceId': serializer.toJson<String?>(sourceId),
      'versionTag': serializer.toJson<String>(versionTag),
      'requirementText': serializer.toJson<String>(requirementText),
      'applicabilityConditionsJson': serializer.toJson<String>(
        applicabilityConditionsJson,
      ),
      'exemptionsJson': serializer.toJson<String>(exemptionsJson),
      'effectiveFrom': serializer.toJson<String>(effectiveFrom),
      'effectiveTo': serializer.toJson<String?>(effectiveTo),
      'verificationStatus': serializer.toJson<String>(verificationStatus),
      'approvalStatus': serializer.toJson<String>(approvalStatus),
      'sha256Hash': serializer.toJson<String>(sha256Hash),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LegalRuleVersion copyWith({
    String? id,
    String? legalRuleId,
    Value<String?> sourceId = const Value.absent(),
    String? versionTag,
    String? requirementText,
    String? applicabilityConditionsJson,
    String? exemptionsJson,
    String? effectiveFrom,
    Value<String?> effectiveTo = const Value.absent(),
    String? verificationStatus,
    String? approvalStatus,
    String? sha256Hash,
    DateTime? createdAt,
  }) => LegalRuleVersion(
    id: id ?? this.id,
    legalRuleId: legalRuleId ?? this.legalRuleId,
    sourceId: sourceId.present ? sourceId.value : this.sourceId,
    versionTag: versionTag ?? this.versionTag,
    requirementText: requirementText ?? this.requirementText,
    applicabilityConditionsJson:
        applicabilityConditionsJson ?? this.applicabilityConditionsJson,
    exemptionsJson: exemptionsJson ?? this.exemptionsJson,
    effectiveFrom: effectiveFrom ?? this.effectiveFrom,
    effectiveTo: effectiveTo.present ? effectiveTo.value : this.effectiveTo,
    verificationStatus: verificationStatus ?? this.verificationStatus,
    approvalStatus: approvalStatus ?? this.approvalStatus,
    sha256Hash: sha256Hash ?? this.sha256Hash,
    createdAt: createdAt ?? this.createdAt,
  );
  LegalRuleVersion copyWithCompanion(LegalRuleVersionsCompanion data) {
    return LegalRuleVersion(
      id: data.id.present ? data.id.value : this.id,
      legalRuleId: data.legalRuleId.present
          ? data.legalRuleId.value
          : this.legalRuleId,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      versionTag: data.versionTag.present
          ? data.versionTag.value
          : this.versionTag,
      requirementText: data.requirementText.present
          ? data.requirementText.value
          : this.requirementText,
      applicabilityConditionsJson: data.applicabilityConditionsJson.present
          ? data.applicabilityConditionsJson.value
          : this.applicabilityConditionsJson,
      exemptionsJson: data.exemptionsJson.present
          ? data.exemptionsJson.value
          : this.exemptionsJson,
      effectiveFrom: data.effectiveFrom.present
          ? data.effectiveFrom.value
          : this.effectiveFrom,
      effectiveTo: data.effectiveTo.present
          ? data.effectiveTo.value
          : this.effectiveTo,
      verificationStatus: data.verificationStatus.present
          ? data.verificationStatus.value
          : this.verificationStatus,
      approvalStatus: data.approvalStatus.present
          ? data.approvalStatus.value
          : this.approvalStatus,
      sha256Hash: data.sha256Hash.present
          ? data.sha256Hash.value
          : this.sha256Hash,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LegalRuleVersion(')
          ..write('id: $id, ')
          ..write('legalRuleId: $legalRuleId, ')
          ..write('sourceId: $sourceId, ')
          ..write('versionTag: $versionTag, ')
          ..write('requirementText: $requirementText, ')
          ..write('applicabilityConditionsJson: $applicabilityConditionsJson, ')
          ..write('exemptionsJson: $exemptionsJson, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('effectiveTo: $effectiveTo, ')
          ..write('verificationStatus: $verificationStatus, ')
          ..write('approvalStatus: $approvalStatus, ')
          ..write('sha256Hash: $sha256Hash, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    legalRuleId,
    sourceId,
    versionTag,
    requirementText,
    applicabilityConditionsJson,
    exemptionsJson,
    effectiveFrom,
    effectiveTo,
    verificationStatus,
    approvalStatus,
    sha256Hash,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LegalRuleVersion &&
          other.id == this.id &&
          other.legalRuleId == this.legalRuleId &&
          other.sourceId == this.sourceId &&
          other.versionTag == this.versionTag &&
          other.requirementText == this.requirementText &&
          other.applicabilityConditionsJson ==
              this.applicabilityConditionsJson &&
          other.exemptionsJson == this.exemptionsJson &&
          other.effectiveFrom == this.effectiveFrom &&
          other.effectiveTo == this.effectiveTo &&
          other.verificationStatus == this.verificationStatus &&
          other.approvalStatus == this.approvalStatus &&
          other.sha256Hash == this.sha256Hash &&
          other.createdAt == this.createdAt);
}

class LegalRuleVersionsCompanion extends UpdateCompanion<LegalRuleVersion> {
  final Value<String> id;
  final Value<String> legalRuleId;
  final Value<String?> sourceId;
  final Value<String> versionTag;
  final Value<String> requirementText;
  final Value<String> applicabilityConditionsJson;
  final Value<String> exemptionsJson;
  final Value<String> effectiveFrom;
  final Value<String?> effectiveTo;
  final Value<String> verificationStatus;
  final Value<String> approvalStatus;
  final Value<String> sha256Hash;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const LegalRuleVersionsCompanion({
    this.id = const Value.absent(),
    this.legalRuleId = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.versionTag = const Value.absent(),
    this.requirementText = const Value.absent(),
    this.applicabilityConditionsJson = const Value.absent(),
    this.exemptionsJson = const Value.absent(),
    this.effectiveFrom = const Value.absent(),
    this.effectiveTo = const Value.absent(),
    this.verificationStatus = const Value.absent(),
    this.approvalStatus = const Value.absent(),
    this.sha256Hash = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LegalRuleVersionsCompanion.insert({
    required String id,
    required String legalRuleId,
    this.sourceId = const Value.absent(),
    required String versionTag,
    required String requirementText,
    this.applicabilityConditionsJson = const Value.absent(),
    this.exemptionsJson = const Value.absent(),
    required String effectiveFrom,
    this.effectiveTo = const Value.absent(),
    required String verificationStatus,
    this.approvalStatus = const Value.absent(),
    required String sha256Hash,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       legalRuleId = Value(legalRuleId),
       versionTag = Value(versionTag),
       requirementText = Value(requirementText),
       effectiveFrom = Value(effectiveFrom),
       verificationStatus = Value(verificationStatus),
       sha256Hash = Value(sha256Hash),
       createdAt = Value(createdAt);
  static Insertable<LegalRuleVersion> custom({
    Expression<String>? id,
    Expression<String>? legalRuleId,
    Expression<String>? sourceId,
    Expression<String>? versionTag,
    Expression<String>? requirementText,
    Expression<String>? applicabilityConditionsJson,
    Expression<String>? exemptionsJson,
    Expression<String>? effectiveFrom,
    Expression<String>? effectiveTo,
    Expression<String>? verificationStatus,
    Expression<String>? approvalStatus,
    Expression<String>? sha256Hash,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (legalRuleId != null) 'legal_rule_id': legalRuleId,
      if (sourceId != null) 'source_id': sourceId,
      if (versionTag != null) 'version_tag': versionTag,
      if (requirementText != null) 'requirement_text': requirementText,
      if (applicabilityConditionsJson != null)
        'applicability_conditions_json': applicabilityConditionsJson,
      if (exemptionsJson != null) 'exemptions_json': exemptionsJson,
      if (effectiveFrom != null) 'effective_from': effectiveFrom,
      if (effectiveTo != null) 'effective_to': effectiveTo,
      if (verificationStatus != null) 'verification_status': verificationStatus,
      if (approvalStatus != null) 'approval_status': approvalStatus,
      if (sha256Hash != null) 'sha256_hash': sha256Hash,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LegalRuleVersionsCompanion copyWith({
    Value<String>? id,
    Value<String>? legalRuleId,
    Value<String?>? sourceId,
    Value<String>? versionTag,
    Value<String>? requirementText,
    Value<String>? applicabilityConditionsJson,
    Value<String>? exemptionsJson,
    Value<String>? effectiveFrom,
    Value<String?>? effectiveTo,
    Value<String>? verificationStatus,
    Value<String>? approvalStatus,
    Value<String>? sha256Hash,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return LegalRuleVersionsCompanion(
      id: id ?? this.id,
      legalRuleId: legalRuleId ?? this.legalRuleId,
      sourceId: sourceId ?? this.sourceId,
      versionTag: versionTag ?? this.versionTag,
      requirementText: requirementText ?? this.requirementText,
      applicabilityConditionsJson:
          applicabilityConditionsJson ?? this.applicabilityConditionsJson,
      exemptionsJson: exemptionsJson ?? this.exemptionsJson,
      effectiveFrom: effectiveFrom ?? this.effectiveFrom,
      effectiveTo: effectiveTo ?? this.effectiveTo,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      approvalStatus: approvalStatus ?? this.approvalStatus,
      sha256Hash: sha256Hash ?? this.sha256Hash,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (legalRuleId.present) {
      map['legal_rule_id'] = Variable<String>(legalRuleId.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (versionTag.present) {
      map['version_tag'] = Variable<String>(versionTag.value);
    }
    if (requirementText.present) {
      map['requirement_text'] = Variable<String>(requirementText.value);
    }
    if (applicabilityConditionsJson.present) {
      map['applicability_conditions_json'] = Variable<String>(
        applicabilityConditionsJson.value,
      );
    }
    if (exemptionsJson.present) {
      map['exemptions_json'] = Variable<String>(exemptionsJson.value);
    }
    if (effectiveFrom.present) {
      map['effective_from'] = Variable<String>(effectiveFrom.value);
    }
    if (effectiveTo.present) {
      map['effective_to'] = Variable<String>(effectiveTo.value);
    }
    if (verificationStatus.present) {
      map['verification_status'] = Variable<String>(verificationStatus.value);
    }
    if (approvalStatus.present) {
      map['approval_status'] = Variable<String>(approvalStatus.value);
    }
    if (sha256Hash.present) {
      map['sha256_hash'] = Variable<String>(sha256Hash.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LegalRuleVersionsCompanion(')
          ..write('id: $id, ')
          ..write('legalRuleId: $legalRuleId, ')
          ..write('sourceId: $sourceId, ')
          ..write('versionTag: $versionTag, ')
          ..write('requirementText: $requirementText, ')
          ..write('applicabilityConditionsJson: $applicabilityConditionsJson, ')
          ..write('exemptionsJson: $exemptionsJson, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('effectiveTo: $effectiveTo, ')
          ..write('verificationStatus: $verificationStatus, ')
          ..write('approvalStatus: $approvalStatus, ')
          ..write('sha256Hash: $sha256Hash, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ComplaintsTable extends Complaints
    with TableInfo<$ComplaintsTable, Complaint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComplaintsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _complaintCodeMeta = const VerificationMeta(
    'complaintCode',
  );
  @override
  late final GeneratedColumn<String> complaintCode = GeneratedColumn<String>(
    'complaint_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _assignedInspectorIdMeta =
      const VerificationMeta('assignedInspectorId');
  @override
  late final GeneratedColumn<String> assignedInspectorId =
      GeneratedColumn<String>(
        'assigned_inspector_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES users (id) ON DELETE SET NULL',
        ),
      );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _productNameMeta = const VerificationMeta(
    'productName',
  );
  @override
  late final GeneratedColumn<String> productName = GeneratedColumn<String>(
    'product_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storeLocationMeta = const VerificationMeta(
    'storeLocation',
  );
  @override
  late final GeneratedColumn<String> storeLocation = GeneratedColumn<String>(
    'store_location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _geoLatMeta = const VerificationMeta('geoLat');
  @override
  late final GeneratedColumn<double> geoLat = GeneratedColumn<double>(
    'geo_lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _geoLngMeta = const VerificationMeta('geoLng');
  @override
  late final GeneratedColumn<double> geoLng = GeneratedColumn<double>(
    'geo_lng',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Medium'),
  );
  static const VerificationMeta _currentStatusMeta = const VerificationMeta(
    'currentStatus',
  );
  @override
  late final GeneratedColumn<String> currentStatus = GeneratedColumn<String>(
    'current_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Submitted'),
  );
  static const VerificationMeta _evidenceImageRelPathMeta =
      const VerificationMeta('evidenceImageRelPath');
  @override
  late final GeneratedColumn<String> evidenceImageRelPath =
      GeneratedColumn<String>(
        'evidence_image_rel_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('LOCAL_ONLY'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    complaintCode,
    customerId,
    assignedInspectorId,
    productId,
    productName,
    category,
    storeLocation,
    geoLat,
    geoLng,
    reason,
    description,
    priority,
    currentStatus,
    evidenceImageRelPath,
    syncState,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'complaints';
  @override
  VerificationContext validateIntegrity(
    Insertable<Complaint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('complaint_code')) {
      context.handle(
        _complaintCodeMeta,
        complaintCode.isAcceptableOrUnknown(
          data['complaint_code']!,
          _complaintCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_complaintCodeMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('assigned_inspector_id')) {
      context.handle(
        _assignedInspectorIdMeta,
        assignedInspectorId.isAcceptableOrUnknown(
          data['assigned_inspector_id']!,
          _assignedInspectorIdMeta,
        ),
      );
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    }
    if (data.containsKey('product_name')) {
      context.handle(
        _productNameMeta,
        productName.isAcceptableOrUnknown(
          data['product_name']!,
          _productNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_productNameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('store_location')) {
      context.handle(
        _storeLocationMeta,
        storeLocation.isAcceptableOrUnknown(
          data['store_location']!,
          _storeLocationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_storeLocationMeta);
    }
    if (data.containsKey('geo_lat')) {
      context.handle(
        _geoLatMeta,
        geoLat.isAcceptableOrUnknown(data['geo_lat']!, _geoLatMeta),
      );
    }
    if (data.containsKey('geo_lng')) {
      context.handle(
        _geoLngMeta,
        geoLng.isAcceptableOrUnknown(data['geo_lng']!, _geoLngMeta),
      );
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('current_status')) {
      context.handle(
        _currentStatusMeta,
        currentStatus.isAcceptableOrUnknown(
          data['current_status']!,
          _currentStatusMeta,
        ),
      );
    }
    if (data.containsKey('evidence_image_rel_path')) {
      context.handle(
        _evidenceImageRelPathMeta,
        evidenceImageRelPath.isAcceptableOrUnknown(
          data['evidence_image_rel_path']!,
          _evidenceImageRelPathMeta,
        ),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Complaint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Complaint(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      complaintCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}complaint_code'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      )!,
      assignedInspectorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assigned_inspector_id'],
      ),
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      ),
      productName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      storeLocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store_location'],
      )!,
      geoLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}geo_lat'],
      ),
      geoLng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}geo_lng'],
      ),
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      currentStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}current_status'],
      )!,
      evidenceImageRelPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evidence_image_rel_path'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ComplaintsTable createAlias(String alias) {
    return $ComplaintsTable(attachedDatabase, alias);
  }
}

class Complaint extends DataClass implements Insertable<Complaint> {
  final String id;
  final String complaintCode;
  final String customerId;
  final String? assignedInspectorId;
  final String? productId;
  final String productName;
  final String category;
  final String storeLocation;
  final double? geoLat;
  final double? geoLng;
  final String reason;
  final String description;
  final String priority;
  final String currentStatus;
  final String? evidenceImageRelPath;
  final String syncState;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Complaint({
    required this.id,
    required this.complaintCode,
    required this.customerId,
    this.assignedInspectorId,
    this.productId,
    required this.productName,
    required this.category,
    required this.storeLocation,
    this.geoLat,
    this.geoLng,
    required this.reason,
    required this.description,
    required this.priority,
    required this.currentStatus,
    this.evidenceImageRelPath,
    required this.syncState,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['complaint_code'] = Variable<String>(complaintCode);
    map['customer_id'] = Variable<String>(customerId);
    if (!nullToAbsent || assignedInspectorId != null) {
      map['assigned_inspector_id'] = Variable<String>(assignedInspectorId);
    }
    if (!nullToAbsent || productId != null) {
      map['product_id'] = Variable<String>(productId);
    }
    map['product_name'] = Variable<String>(productName);
    map['category'] = Variable<String>(category);
    map['store_location'] = Variable<String>(storeLocation);
    if (!nullToAbsent || geoLat != null) {
      map['geo_lat'] = Variable<double>(geoLat);
    }
    if (!nullToAbsent || geoLng != null) {
      map['geo_lng'] = Variable<double>(geoLng);
    }
    map['reason'] = Variable<String>(reason);
    map['description'] = Variable<String>(description);
    map['priority'] = Variable<String>(priority);
    map['current_status'] = Variable<String>(currentStatus);
    if (!nullToAbsent || evidenceImageRelPath != null) {
      map['evidence_image_rel_path'] = Variable<String>(evidenceImageRelPath);
    }
    map['sync_state'] = Variable<String>(syncState);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ComplaintsCompanion toCompanion(bool nullToAbsent) {
    return ComplaintsCompanion(
      id: Value(id),
      complaintCode: Value(complaintCode),
      customerId: Value(customerId),
      assignedInspectorId: assignedInspectorId == null && nullToAbsent
          ? const Value.absent()
          : Value(assignedInspectorId),
      productId: productId == null && nullToAbsent
          ? const Value.absent()
          : Value(productId),
      productName: Value(productName),
      category: Value(category),
      storeLocation: Value(storeLocation),
      geoLat: geoLat == null && nullToAbsent
          ? const Value.absent()
          : Value(geoLat),
      geoLng: geoLng == null && nullToAbsent
          ? const Value.absent()
          : Value(geoLng),
      reason: Value(reason),
      description: Value(description),
      priority: Value(priority),
      currentStatus: Value(currentStatus),
      evidenceImageRelPath: evidenceImageRelPath == null && nullToAbsent
          ? const Value.absent()
          : Value(evidenceImageRelPath),
      syncState: Value(syncState),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Complaint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Complaint(
      id: serializer.fromJson<String>(json['id']),
      complaintCode: serializer.fromJson<String>(json['complaintCode']),
      customerId: serializer.fromJson<String>(json['customerId']),
      assignedInspectorId: serializer.fromJson<String?>(
        json['assignedInspectorId'],
      ),
      productId: serializer.fromJson<String?>(json['productId']),
      productName: serializer.fromJson<String>(json['productName']),
      category: serializer.fromJson<String>(json['category']),
      storeLocation: serializer.fromJson<String>(json['storeLocation']),
      geoLat: serializer.fromJson<double?>(json['geoLat']),
      geoLng: serializer.fromJson<double?>(json['geoLng']),
      reason: serializer.fromJson<String>(json['reason']),
      description: serializer.fromJson<String>(json['description']),
      priority: serializer.fromJson<String>(json['priority']),
      currentStatus: serializer.fromJson<String>(json['currentStatus']),
      evidenceImageRelPath: serializer.fromJson<String?>(
        json['evidenceImageRelPath'],
      ),
      syncState: serializer.fromJson<String>(json['syncState']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'complaintCode': serializer.toJson<String>(complaintCode),
      'customerId': serializer.toJson<String>(customerId),
      'assignedInspectorId': serializer.toJson<String?>(assignedInspectorId),
      'productId': serializer.toJson<String?>(productId),
      'productName': serializer.toJson<String>(productName),
      'category': serializer.toJson<String>(category),
      'storeLocation': serializer.toJson<String>(storeLocation),
      'geoLat': serializer.toJson<double?>(geoLat),
      'geoLng': serializer.toJson<double?>(geoLng),
      'reason': serializer.toJson<String>(reason),
      'description': serializer.toJson<String>(description),
      'priority': serializer.toJson<String>(priority),
      'currentStatus': serializer.toJson<String>(currentStatus),
      'evidenceImageRelPath': serializer.toJson<String?>(evidenceImageRelPath),
      'syncState': serializer.toJson<String>(syncState),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Complaint copyWith({
    String? id,
    String? complaintCode,
    String? customerId,
    Value<String?> assignedInspectorId = const Value.absent(),
    Value<String?> productId = const Value.absent(),
    String? productName,
    String? category,
    String? storeLocation,
    Value<double?> geoLat = const Value.absent(),
    Value<double?> geoLng = const Value.absent(),
    String? reason,
    String? description,
    String? priority,
    String? currentStatus,
    Value<String?> evidenceImageRelPath = const Value.absent(),
    String? syncState,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Complaint(
    id: id ?? this.id,
    complaintCode: complaintCode ?? this.complaintCode,
    customerId: customerId ?? this.customerId,
    assignedInspectorId: assignedInspectorId.present
        ? assignedInspectorId.value
        : this.assignedInspectorId,
    productId: productId.present ? productId.value : this.productId,
    productName: productName ?? this.productName,
    category: category ?? this.category,
    storeLocation: storeLocation ?? this.storeLocation,
    geoLat: geoLat.present ? geoLat.value : this.geoLat,
    geoLng: geoLng.present ? geoLng.value : this.geoLng,
    reason: reason ?? this.reason,
    description: description ?? this.description,
    priority: priority ?? this.priority,
    currentStatus: currentStatus ?? this.currentStatus,
    evidenceImageRelPath: evidenceImageRelPath.present
        ? evidenceImageRelPath.value
        : this.evidenceImageRelPath,
    syncState: syncState ?? this.syncState,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Complaint copyWithCompanion(ComplaintsCompanion data) {
    return Complaint(
      id: data.id.present ? data.id.value : this.id,
      complaintCode: data.complaintCode.present
          ? data.complaintCode.value
          : this.complaintCode,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      assignedInspectorId: data.assignedInspectorId.present
          ? data.assignedInspectorId.value
          : this.assignedInspectorId,
      productId: data.productId.present ? data.productId.value : this.productId,
      productName: data.productName.present
          ? data.productName.value
          : this.productName,
      category: data.category.present ? data.category.value : this.category,
      storeLocation: data.storeLocation.present
          ? data.storeLocation.value
          : this.storeLocation,
      geoLat: data.geoLat.present ? data.geoLat.value : this.geoLat,
      geoLng: data.geoLng.present ? data.geoLng.value : this.geoLng,
      reason: data.reason.present ? data.reason.value : this.reason,
      description: data.description.present
          ? data.description.value
          : this.description,
      priority: data.priority.present ? data.priority.value : this.priority,
      currentStatus: data.currentStatus.present
          ? data.currentStatus.value
          : this.currentStatus,
      evidenceImageRelPath: data.evidenceImageRelPath.present
          ? data.evidenceImageRelPath.value
          : this.evidenceImageRelPath,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Complaint(')
          ..write('id: $id, ')
          ..write('complaintCode: $complaintCode, ')
          ..write('customerId: $customerId, ')
          ..write('assignedInspectorId: $assignedInspectorId, ')
          ..write('productId: $productId, ')
          ..write('productName: $productName, ')
          ..write('category: $category, ')
          ..write('storeLocation: $storeLocation, ')
          ..write('geoLat: $geoLat, ')
          ..write('geoLng: $geoLng, ')
          ..write('reason: $reason, ')
          ..write('description: $description, ')
          ..write('priority: $priority, ')
          ..write('currentStatus: $currentStatus, ')
          ..write('evidenceImageRelPath: $evidenceImageRelPath, ')
          ..write('syncState: $syncState, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    complaintCode,
    customerId,
    assignedInspectorId,
    productId,
    productName,
    category,
    storeLocation,
    geoLat,
    geoLng,
    reason,
    description,
    priority,
    currentStatus,
    evidenceImageRelPath,
    syncState,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Complaint &&
          other.id == this.id &&
          other.complaintCode == this.complaintCode &&
          other.customerId == this.customerId &&
          other.assignedInspectorId == this.assignedInspectorId &&
          other.productId == this.productId &&
          other.productName == this.productName &&
          other.category == this.category &&
          other.storeLocation == this.storeLocation &&
          other.geoLat == this.geoLat &&
          other.geoLng == this.geoLng &&
          other.reason == this.reason &&
          other.description == this.description &&
          other.priority == this.priority &&
          other.currentStatus == this.currentStatus &&
          other.evidenceImageRelPath == this.evidenceImageRelPath &&
          other.syncState == this.syncState &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ComplaintsCompanion extends UpdateCompanion<Complaint> {
  final Value<String> id;
  final Value<String> complaintCode;
  final Value<String> customerId;
  final Value<String?> assignedInspectorId;
  final Value<String?> productId;
  final Value<String> productName;
  final Value<String> category;
  final Value<String> storeLocation;
  final Value<double?> geoLat;
  final Value<double?> geoLng;
  final Value<String> reason;
  final Value<String> description;
  final Value<String> priority;
  final Value<String> currentStatus;
  final Value<String?> evidenceImageRelPath;
  final Value<String> syncState;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ComplaintsCompanion({
    this.id = const Value.absent(),
    this.complaintCode = const Value.absent(),
    this.customerId = const Value.absent(),
    this.assignedInspectorId = const Value.absent(),
    this.productId = const Value.absent(),
    this.productName = const Value.absent(),
    this.category = const Value.absent(),
    this.storeLocation = const Value.absent(),
    this.geoLat = const Value.absent(),
    this.geoLng = const Value.absent(),
    this.reason = const Value.absent(),
    this.description = const Value.absent(),
    this.priority = const Value.absent(),
    this.currentStatus = const Value.absent(),
    this.evidenceImageRelPath = const Value.absent(),
    this.syncState = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ComplaintsCompanion.insert({
    required String id,
    required String complaintCode,
    required String customerId,
    this.assignedInspectorId = const Value.absent(),
    this.productId = const Value.absent(),
    required String productName,
    required String category,
    required String storeLocation,
    this.geoLat = const Value.absent(),
    this.geoLng = const Value.absent(),
    required String reason,
    required String description,
    this.priority = const Value.absent(),
    this.currentStatus = const Value.absent(),
    this.evidenceImageRelPath = const Value.absent(),
    this.syncState = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       complaintCode = Value(complaintCode),
       customerId = Value(customerId),
       productName = Value(productName),
       category = Value(category),
       storeLocation = Value(storeLocation),
       reason = Value(reason),
       description = Value(description),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Complaint> custom({
    Expression<String>? id,
    Expression<String>? complaintCode,
    Expression<String>? customerId,
    Expression<String>? assignedInspectorId,
    Expression<String>? productId,
    Expression<String>? productName,
    Expression<String>? category,
    Expression<String>? storeLocation,
    Expression<double>? geoLat,
    Expression<double>? geoLng,
    Expression<String>? reason,
    Expression<String>? description,
    Expression<String>? priority,
    Expression<String>? currentStatus,
    Expression<String>? evidenceImageRelPath,
    Expression<String>? syncState,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (complaintCode != null) 'complaint_code': complaintCode,
      if (customerId != null) 'customer_id': customerId,
      if (assignedInspectorId != null)
        'assigned_inspector_id': assignedInspectorId,
      if (productId != null) 'product_id': productId,
      if (productName != null) 'product_name': productName,
      if (category != null) 'category': category,
      if (storeLocation != null) 'store_location': storeLocation,
      if (geoLat != null) 'geo_lat': geoLat,
      if (geoLng != null) 'geo_lng': geoLng,
      if (reason != null) 'reason': reason,
      if (description != null) 'description': description,
      if (priority != null) 'priority': priority,
      if (currentStatus != null) 'current_status': currentStatus,
      if (evidenceImageRelPath != null)
        'evidence_image_rel_path': evidenceImageRelPath,
      if (syncState != null) 'sync_state': syncState,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ComplaintsCompanion copyWith({
    Value<String>? id,
    Value<String>? complaintCode,
    Value<String>? customerId,
    Value<String?>? assignedInspectorId,
    Value<String?>? productId,
    Value<String>? productName,
    Value<String>? category,
    Value<String>? storeLocation,
    Value<double?>? geoLat,
    Value<double?>? geoLng,
    Value<String>? reason,
    Value<String>? description,
    Value<String>? priority,
    Value<String>? currentStatus,
    Value<String?>? evidenceImageRelPath,
    Value<String>? syncState,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ComplaintsCompanion(
      id: id ?? this.id,
      complaintCode: complaintCode ?? this.complaintCode,
      customerId: customerId ?? this.customerId,
      assignedInspectorId: assignedInspectorId ?? this.assignedInspectorId,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      category: category ?? this.category,
      storeLocation: storeLocation ?? this.storeLocation,
      geoLat: geoLat ?? this.geoLat,
      geoLng: geoLng ?? this.geoLng,
      reason: reason ?? this.reason,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      currentStatus: currentStatus ?? this.currentStatus,
      evidenceImageRelPath: evidenceImageRelPath ?? this.evidenceImageRelPath,
      syncState: syncState ?? this.syncState,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (complaintCode.present) {
      map['complaint_code'] = Variable<String>(complaintCode.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (assignedInspectorId.present) {
      map['assigned_inspector_id'] = Variable<String>(
        assignedInspectorId.value,
      );
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (productName.present) {
      map['product_name'] = Variable<String>(productName.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (storeLocation.present) {
      map['store_location'] = Variable<String>(storeLocation.value);
    }
    if (geoLat.present) {
      map['geo_lat'] = Variable<double>(geoLat.value);
    }
    if (geoLng.present) {
      map['geo_lng'] = Variable<double>(geoLng.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (currentStatus.present) {
      map['current_status'] = Variable<String>(currentStatus.value);
    }
    if (evidenceImageRelPath.present) {
      map['evidence_image_rel_path'] = Variable<String>(
        evidenceImageRelPath.value,
      );
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComplaintsCompanion(')
          ..write('id: $id, ')
          ..write('complaintCode: $complaintCode, ')
          ..write('customerId: $customerId, ')
          ..write('assignedInspectorId: $assignedInspectorId, ')
          ..write('productId: $productId, ')
          ..write('productName: $productName, ')
          ..write('category: $category, ')
          ..write('storeLocation: $storeLocation, ')
          ..write('geoLat: $geoLat, ')
          ..write('geoLng: $geoLng, ')
          ..write('reason: $reason, ')
          ..write('description: $description, ')
          ..write('priority: $priority, ')
          ..write('currentStatus: $currentStatus, ')
          ..write('evidenceImageRelPath: $evidenceImageRelPath, ')
          ..write('syncState: $syncState, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ComplaintStatusHistoryTable extends ComplaintStatusHistory
    with TableInfo<$ComplaintStatusHistoryTable, ComplaintStatusHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComplaintStatusHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _complaintIdMeta = const VerificationMeta(
    'complaintId',
  );
  @override
  late final GeneratedColumn<String> complaintId = GeneratedColumn<String>(
    'complaint_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES complaints (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _previousStatusMeta = const VerificationMeta(
    'previousStatus',
  );
  @override
  late final GeneratedColumn<String> previousStatus = GeneratedColumn<String>(
    'previous_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _newStatusMeta = const VerificationMeta(
    'newStatus',
  );
  @override
  late final GeneratedColumn<String> newStatus = GeneratedColumn<String>(
    'new_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changedByMeta = const VerificationMeta(
    'changedBy',
  );
  @override
  late final GeneratedColumn<String> changedBy = GeneratedColumn<String>(
    'changed_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<DateTime> changedAt = GeneratedColumn<DateTime>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    complaintId,
    previousStatus,
    newStatus,
    changedBy,
    note,
    changedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'complaint_status_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<ComplaintStatusHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('complaint_id')) {
      context.handle(
        _complaintIdMeta,
        complaintId.isAcceptableOrUnknown(
          data['complaint_id']!,
          _complaintIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_complaintIdMeta);
    }
    if (data.containsKey('previous_status')) {
      context.handle(
        _previousStatusMeta,
        previousStatus.isAcceptableOrUnknown(
          data['previous_status']!,
          _previousStatusMeta,
        ),
      );
    }
    if (data.containsKey('new_status')) {
      context.handle(
        _newStatusMeta,
        newStatus.isAcceptableOrUnknown(data['new_status']!, _newStatusMeta),
      );
    } else if (isInserting) {
      context.missing(_newStatusMeta);
    }
    if (data.containsKey('changed_by')) {
      context.handle(
        _changedByMeta,
        changedBy.isAcceptableOrUnknown(data['changed_by']!, _changedByMeta),
      );
    } else if (isInserting) {
      context.missing(_changedByMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_changedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ComplaintStatusHistoryData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ComplaintStatusHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      complaintId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}complaint_id'],
      )!,
      previousStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_status'],
      ),
      newStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_status'],
      )!,
      changedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}changed_by'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}changed_at'],
      )!,
    );
  }

  @override
  $ComplaintStatusHistoryTable createAlias(String alias) {
    return $ComplaintStatusHistoryTable(attachedDatabase, alias);
  }
}

class ComplaintStatusHistoryData extends DataClass
    implements Insertable<ComplaintStatusHistoryData> {
  final String id;
  final String complaintId;
  final String? previousStatus;
  final String newStatus;
  final String changedBy;
  final String? note;
  final DateTime changedAt;
  const ComplaintStatusHistoryData({
    required this.id,
    required this.complaintId,
    this.previousStatus,
    required this.newStatus,
    required this.changedBy,
    this.note,
    required this.changedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['complaint_id'] = Variable<String>(complaintId);
    if (!nullToAbsent || previousStatus != null) {
      map['previous_status'] = Variable<String>(previousStatus);
    }
    map['new_status'] = Variable<String>(newStatus);
    map['changed_by'] = Variable<String>(changedBy);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['changed_at'] = Variable<DateTime>(changedAt);
    return map;
  }

  ComplaintStatusHistoryCompanion toCompanion(bool nullToAbsent) {
    return ComplaintStatusHistoryCompanion(
      id: Value(id),
      complaintId: Value(complaintId),
      previousStatus: previousStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(previousStatus),
      newStatus: Value(newStatus),
      changedBy: Value(changedBy),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      changedAt: Value(changedAt),
    );
  }

  factory ComplaintStatusHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ComplaintStatusHistoryData(
      id: serializer.fromJson<String>(json['id']),
      complaintId: serializer.fromJson<String>(json['complaintId']),
      previousStatus: serializer.fromJson<String?>(json['previousStatus']),
      newStatus: serializer.fromJson<String>(json['newStatus']),
      changedBy: serializer.fromJson<String>(json['changedBy']),
      note: serializer.fromJson<String?>(json['note']),
      changedAt: serializer.fromJson<DateTime>(json['changedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'complaintId': serializer.toJson<String>(complaintId),
      'previousStatus': serializer.toJson<String?>(previousStatus),
      'newStatus': serializer.toJson<String>(newStatus),
      'changedBy': serializer.toJson<String>(changedBy),
      'note': serializer.toJson<String?>(note),
      'changedAt': serializer.toJson<DateTime>(changedAt),
    };
  }

  ComplaintStatusHistoryData copyWith({
    String? id,
    String? complaintId,
    Value<String?> previousStatus = const Value.absent(),
    String? newStatus,
    String? changedBy,
    Value<String?> note = const Value.absent(),
    DateTime? changedAt,
  }) => ComplaintStatusHistoryData(
    id: id ?? this.id,
    complaintId: complaintId ?? this.complaintId,
    previousStatus: previousStatus.present
        ? previousStatus.value
        : this.previousStatus,
    newStatus: newStatus ?? this.newStatus,
    changedBy: changedBy ?? this.changedBy,
    note: note.present ? note.value : this.note,
    changedAt: changedAt ?? this.changedAt,
  );
  ComplaintStatusHistoryData copyWithCompanion(
    ComplaintStatusHistoryCompanion data,
  ) {
    return ComplaintStatusHistoryData(
      id: data.id.present ? data.id.value : this.id,
      complaintId: data.complaintId.present
          ? data.complaintId.value
          : this.complaintId,
      previousStatus: data.previousStatus.present
          ? data.previousStatus.value
          : this.previousStatus,
      newStatus: data.newStatus.present ? data.newStatus.value : this.newStatus,
      changedBy: data.changedBy.present ? data.changedBy.value : this.changedBy,
      note: data.note.present ? data.note.value : this.note,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ComplaintStatusHistoryData(')
          ..write('id: $id, ')
          ..write('complaintId: $complaintId, ')
          ..write('previousStatus: $previousStatus, ')
          ..write('newStatus: $newStatus, ')
          ..write('changedBy: $changedBy, ')
          ..write('note: $note, ')
          ..write('changedAt: $changedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    complaintId,
    previousStatus,
    newStatus,
    changedBy,
    note,
    changedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ComplaintStatusHistoryData &&
          other.id == this.id &&
          other.complaintId == this.complaintId &&
          other.previousStatus == this.previousStatus &&
          other.newStatus == this.newStatus &&
          other.changedBy == this.changedBy &&
          other.note == this.note &&
          other.changedAt == this.changedAt);
}

class ComplaintStatusHistoryCompanion
    extends UpdateCompanion<ComplaintStatusHistoryData> {
  final Value<String> id;
  final Value<String> complaintId;
  final Value<String?> previousStatus;
  final Value<String> newStatus;
  final Value<String> changedBy;
  final Value<String?> note;
  final Value<DateTime> changedAt;
  final Value<int> rowid;
  const ComplaintStatusHistoryCompanion({
    this.id = const Value.absent(),
    this.complaintId = const Value.absent(),
    this.previousStatus = const Value.absent(),
    this.newStatus = const Value.absent(),
    this.changedBy = const Value.absent(),
    this.note = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ComplaintStatusHistoryCompanion.insert({
    required String id,
    required String complaintId,
    this.previousStatus = const Value.absent(),
    required String newStatus,
    required String changedBy,
    this.note = const Value.absent(),
    required DateTime changedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       complaintId = Value(complaintId),
       newStatus = Value(newStatus),
       changedBy = Value(changedBy),
       changedAt = Value(changedAt);
  static Insertable<ComplaintStatusHistoryData> custom({
    Expression<String>? id,
    Expression<String>? complaintId,
    Expression<String>? previousStatus,
    Expression<String>? newStatus,
    Expression<String>? changedBy,
    Expression<String>? note,
    Expression<DateTime>? changedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (complaintId != null) 'complaint_id': complaintId,
      if (previousStatus != null) 'previous_status': previousStatus,
      if (newStatus != null) 'new_status': newStatus,
      if (changedBy != null) 'changed_by': changedBy,
      if (note != null) 'note': note,
      if (changedAt != null) 'changed_at': changedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ComplaintStatusHistoryCompanion copyWith({
    Value<String>? id,
    Value<String>? complaintId,
    Value<String?>? previousStatus,
    Value<String>? newStatus,
    Value<String>? changedBy,
    Value<String?>? note,
    Value<DateTime>? changedAt,
    Value<int>? rowid,
  }) {
    return ComplaintStatusHistoryCompanion(
      id: id ?? this.id,
      complaintId: complaintId ?? this.complaintId,
      previousStatus: previousStatus ?? this.previousStatus,
      newStatus: newStatus ?? this.newStatus,
      changedBy: changedBy ?? this.changedBy,
      note: note ?? this.note,
      changedAt: changedAt ?? this.changedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (complaintId.present) {
      map['complaint_id'] = Variable<String>(complaintId.value);
    }
    if (previousStatus.present) {
      map['previous_status'] = Variable<String>(previousStatus.value);
    }
    if (newStatus.present) {
      map['new_status'] = Variable<String>(newStatus.value);
    }
    if (changedBy.present) {
      map['changed_by'] = Variable<String>(changedBy.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<DateTime>(changedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComplaintStatusHistoryCompanion(')
          ..write('id: $id, ')
          ..write('complaintId: $complaintId, ')
          ..write('previousStatus: $previousStatus, ')
          ..write('newStatus: $newStatus, ')
          ..write('changedBy: $changedBy, ')
          ..write('note: $note, ')
          ..write('changedAt: $changedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InspectionsTable extends Inspections
    with TableInfo<$InspectionsTable, Inspection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InspectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionCodeMeta = const VerificationMeta(
    'inspectionCode',
  );
  @override
  late final GeneratedColumn<String> inspectionCode = GeneratedColumn<String>(
    'inspection_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _inspectorIdMeta = const VerificationMeta(
    'inspectorId',
  );
  @override
  late final GeneratedColumn<String> inspectorId = GeneratedColumn<String>(
    'inspector_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _packageIdMeta = const VerificationMeta(
    'packageId',
  );
  @override
  late final GeneratedColumn<String> packageId = GeneratedColumn<String>(
    'package_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES packages (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _sourceComplaintIdMeta = const VerificationMeta(
    'sourceComplaintId',
  );
  @override
  late final GeneratedColumn<String> sourceComplaintId =
      GeneratedColumn<String>(
        'source_complaint_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES complaints (id) ON DELETE SET NULL',
        ),
      );
  static const VerificationMeta _offlineClientUuidMeta = const VerificationMeta(
    'offlineClientUuid',
  );
  @override
  late final GeneratedColumn<String> offlineClientUuid =
      GeneratedColumn<String>(
        'offline_client_uuid',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
      );
  static const VerificationMeta _productNameMeta = const VerificationMeta(
    'productName',
  );
  @override
  late final GeneratedColumn<String> productName = GeneratedColumn<String>(
    'product_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packageTypeMeta = const VerificationMeta(
    'packageType',
  );
  @override
  late final GeneratedColumn<String> packageType = GeneratedColumn<String>(
    'package_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saleChannelMeta = const VerificationMeta(
    'saleChannel',
  );
  @override
  late final GeneratedColumn<String> saleChannel = GeneratedColumn<String>(
    'sale_channel',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('RETAIL'),
  );
  static const VerificationMeta _referenceDateMeta = const VerificationMeta(
    'referenceDate',
  );
  @override
  late final GeneratedColumn<String> referenceDate = GeneratedColumn<String>(
    'reference_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _overallStatusMeta = const VerificationMeta(
    'overallStatus',
  );
  @override
  late final GeneratedColumn<String> overallStatus = GeneratedColumn<String>(
    'overall_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('DRAFT'),
  );
  static const VerificationMeta _riskScoreMeta = const VerificationMeta(
    'riskScore',
  );
  @override
  late final GeneratedColumn<double> riskScore = GeneratedColumn<double>(
    'risk_score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStateMeta = const VerificationMeta(
    'syncState',
  );
  @override
  late final GeneratedColumn<String> syncState = GeneratedColumn<String>(
    'sync_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('LOCAL_ONLY'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finalizedAtMeta = const VerificationMeta(
    'finalizedAt',
  );
  @override
  late final GeneratedColumn<DateTime> finalizedAt = GeneratedColumn<DateTime>(
    'finalized_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    inspectionCode,
    inspectorId,
    packageId,
    sourceComplaintId,
    offlineClientUuid,
    productName,
    category,
    packageType,
    saleChannel,
    referenceDate,
    overallStatus,
    riskScore,
    syncState,
    createdAt,
    finalizedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inspections';
  @override
  VerificationContext validateIntegrity(
    Insertable<Inspection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspection_code')) {
      context.handle(
        _inspectionCodeMeta,
        inspectionCode.isAcceptableOrUnknown(
          data['inspection_code']!,
          _inspectionCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionCodeMeta);
    }
    if (data.containsKey('inspector_id')) {
      context.handle(
        _inspectorIdMeta,
        inspectorId.isAcceptableOrUnknown(
          data['inspector_id']!,
          _inspectorIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectorIdMeta);
    }
    if (data.containsKey('package_id')) {
      context.handle(
        _packageIdMeta,
        packageId.isAcceptableOrUnknown(data['package_id']!, _packageIdMeta),
      );
    }
    if (data.containsKey('source_complaint_id')) {
      context.handle(
        _sourceComplaintIdMeta,
        sourceComplaintId.isAcceptableOrUnknown(
          data['source_complaint_id']!,
          _sourceComplaintIdMeta,
        ),
      );
    }
    if (data.containsKey('offline_client_uuid')) {
      context.handle(
        _offlineClientUuidMeta,
        offlineClientUuid.isAcceptableOrUnknown(
          data['offline_client_uuid']!,
          _offlineClientUuidMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offlineClientUuidMeta);
    }
    if (data.containsKey('product_name')) {
      context.handle(
        _productNameMeta,
        productName.isAcceptableOrUnknown(
          data['product_name']!,
          _productNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_productNameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('package_type')) {
      context.handle(
        _packageTypeMeta,
        packageType.isAcceptableOrUnknown(
          data['package_type']!,
          _packageTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageTypeMeta);
    }
    if (data.containsKey('sale_channel')) {
      context.handle(
        _saleChannelMeta,
        saleChannel.isAcceptableOrUnknown(
          data['sale_channel']!,
          _saleChannelMeta,
        ),
      );
    }
    if (data.containsKey('reference_date')) {
      context.handle(
        _referenceDateMeta,
        referenceDate.isAcceptableOrUnknown(
          data['reference_date']!,
          _referenceDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_referenceDateMeta);
    }
    if (data.containsKey('overall_status')) {
      context.handle(
        _overallStatusMeta,
        overallStatus.isAcceptableOrUnknown(
          data['overall_status']!,
          _overallStatusMeta,
        ),
      );
    }
    if (data.containsKey('risk_score')) {
      context.handle(
        _riskScoreMeta,
        riskScore.isAcceptableOrUnknown(data['risk_score']!, _riskScoreMeta),
      );
    }
    if (data.containsKey('sync_state')) {
      context.handle(
        _syncStateMeta,
        syncState.isAcceptableOrUnknown(data['sync_state']!, _syncStateMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('finalized_at')) {
      context.handle(
        _finalizedAtMeta,
        finalizedAt.isAcceptableOrUnknown(
          data['finalized_at']!,
          _finalizedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Inspection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Inspection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      inspectionCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspection_code'],
      )!,
      inspectorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspector_id'],
      )!,
      packageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_id'],
      ),
      sourceComplaintId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_complaint_id'],
      ),
      offlineClientUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}offline_client_uuid'],
      )!,
      productName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      packageType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_type'],
      )!,
      saleChannel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sale_channel'],
      )!,
      referenceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_date'],
      )!,
      overallStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}overall_status'],
      )!,
      riskScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}risk_score'],
      ),
      syncState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_state'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      finalizedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}finalized_at'],
      ),
    );
  }

  @override
  $InspectionsTable createAlias(String alias) {
    return $InspectionsTable(attachedDatabase, alias);
  }
}

class Inspection extends DataClass implements Insertable<Inspection> {
  final String id;
  final String inspectionCode;
  final String inspectorId;
  final String? packageId;
  final String? sourceComplaintId;
  final String offlineClientUuid;
  final String productName;
  final String category;
  final String packageType;
  final String saleChannel;
  final String referenceDate;
  final String overallStatus;
  final double? riskScore;
  final String syncState;
  final DateTime createdAt;
  final DateTime? finalizedAt;
  const Inspection({
    required this.id,
    required this.inspectionCode,
    required this.inspectorId,
    this.packageId,
    this.sourceComplaintId,
    required this.offlineClientUuid,
    required this.productName,
    required this.category,
    required this.packageType,
    required this.saleChannel,
    required this.referenceDate,
    required this.overallStatus,
    this.riskScore,
    required this.syncState,
    required this.createdAt,
    this.finalizedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspection_code'] = Variable<String>(inspectionCode);
    map['inspector_id'] = Variable<String>(inspectorId);
    if (!nullToAbsent || packageId != null) {
      map['package_id'] = Variable<String>(packageId);
    }
    if (!nullToAbsent || sourceComplaintId != null) {
      map['source_complaint_id'] = Variable<String>(sourceComplaintId);
    }
    map['offline_client_uuid'] = Variable<String>(offlineClientUuid);
    map['product_name'] = Variable<String>(productName);
    map['category'] = Variable<String>(category);
    map['package_type'] = Variable<String>(packageType);
    map['sale_channel'] = Variable<String>(saleChannel);
    map['reference_date'] = Variable<String>(referenceDate);
    map['overall_status'] = Variable<String>(overallStatus);
    if (!nullToAbsent || riskScore != null) {
      map['risk_score'] = Variable<double>(riskScore);
    }
    map['sync_state'] = Variable<String>(syncState);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || finalizedAt != null) {
      map['finalized_at'] = Variable<DateTime>(finalizedAt);
    }
    return map;
  }

  InspectionsCompanion toCompanion(bool nullToAbsent) {
    return InspectionsCompanion(
      id: Value(id),
      inspectionCode: Value(inspectionCode),
      inspectorId: Value(inspectorId),
      packageId: packageId == null && nullToAbsent
          ? const Value.absent()
          : Value(packageId),
      sourceComplaintId: sourceComplaintId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceComplaintId),
      offlineClientUuid: Value(offlineClientUuid),
      productName: Value(productName),
      category: Value(category),
      packageType: Value(packageType),
      saleChannel: Value(saleChannel),
      referenceDate: Value(referenceDate),
      overallStatus: Value(overallStatus),
      riskScore: riskScore == null && nullToAbsent
          ? const Value.absent()
          : Value(riskScore),
      syncState: Value(syncState),
      createdAt: Value(createdAt),
      finalizedAt: finalizedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finalizedAt),
    );
  }

  factory Inspection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Inspection(
      id: serializer.fromJson<String>(json['id']),
      inspectionCode: serializer.fromJson<String>(json['inspectionCode']),
      inspectorId: serializer.fromJson<String>(json['inspectorId']),
      packageId: serializer.fromJson<String?>(json['packageId']),
      sourceComplaintId: serializer.fromJson<String?>(
        json['sourceComplaintId'],
      ),
      offlineClientUuid: serializer.fromJson<String>(json['offlineClientUuid']),
      productName: serializer.fromJson<String>(json['productName']),
      category: serializer.fromJson<String>(json['category']),
      packageType: serializer.fromJson<String>(json['packageType']),
      saleChannel: serializer.fromJson<String>(json['saleChannel']),
      referenceDate: serializer.fromJson<String>(json['referenceDate']),
      overallStatus: serializer.fromJson<String>(json['overallStatus']),
      riskScore: serializer.fromJson<double?>(json['riskScore']),
      syncState: serializer.fromJson<String>(json['syncState']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      finalizedAt: serializer.fromJson<DateTime?>(json['finalizedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspectionCode': serializer.toJson<String>(inspectionCode),
      'inspectorId': serializer.toJson<String>(inspectorId),
      'packageId': serializer.toJson<String?>(packageId),
      'sourceComplaintId': serializer.toJson<String?>(sourceComplaintId),
      'offlineClientUuid': serializer.toJson<String>(offlineClientUuid),
      'productName': serializer.toJson<String>(productName),
      'category': serializer.toJson<String>(category),
      'packageType': serializer.toJson<String>(packageType),
      'saleChannel': serializer.toJson<String>(saleChannel),
      'referenceDate': serializer.toJson<String>(referenceDate),
      'overallStatus': serializer.toJson<String>(overallStatus),
      'riskScore': serializer.toJson<double?>(riskScore),
      'syncState': serializer.toJson<String>(syncState),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'finalizedAt': serializer.toJson<DateTime?>(finalizedAt),
    };
  }

  Inspection copyWith({
    String? id,
    String? inspectionCode,
    String? inspectorId,
    Value<String?> packageId = const Value.absent(),
    Value<String?> sourceComplaintId = const Value.absent(),
    String? offlineClientUuid,
    String? productName,
    String? category,
    String? packageType,
    String? saleChannel,
    String? referenceDate,
    String? overallStatus,
    Value<double?> riskScore = const Value.absent(),
    String? syncState,
    DateTime? createdAt,
    Value<DateTime?> finalizedAt = const Value.absent(),
  }) => Inspection(
    id: id ?? this.id,
    inspectionCode: inspectionCode ?? this.inspectionCode,
    inspectorId: inspectorId ?? this.inspectorId,
    packageId: packageId.present ? packageId.value : this.packageId,
    sourceComplaintId: sourceComplaintId.present
        ? sourceComplaintId.value
        : this.sourceComplaintId,
    offlineClientUuid: offlineClientUuid ?? this.offlineClientUuid,
    productName: productName ?? this.productName,
    category: category ?? this.category,
    packageType: packageType ?? this.packageType,
    saleChannel: saleChannel ?? this.saleChannel,
    referenceDate: referenceDate ?? this.referenceDate,
    overallStatus: overallStatus ?? this.overallStatus,
    riskScore: riskScore.present ? riskScore.value : this.riskScore,
    syncState: syncState ?? this.syncState,
    createdAt: createdAt ?? this.createdAt,
    finalizedAt: finalizedAt.present ? finalizedAt.value : this.finalizedAt,
  );
  Inspection copyWithCompanion(InspectionsCompanion data) {
    return Inspection(
      id: data.id.present ? data.id.value : this.id,
      inspectionCode: data.inspectionCode.present
          ? data.inspectionCode.value
          : this.inspectionCode,
      inspectorId: data.inspectorId.present
          ? data.inspectorId.value
          : this.inspectorId,
      packageId: data.packageId.present ? data.packageId.value : this.packageId,
      sourceComplaintId: data.sourceComplaintId.present
          ? data.sourceComplaintId.value
          : this.sourceComplaintId,
      offlineClientUuid: data.offlineClientUuid.present
          ? data.offlineClientUuid.value
          : this.offlineClientUuid,
      productName: data.productName.present
          ? data.productName.value
          : this.productName,
      category: data.category.present ? data.category.value : this.category,
      packageType: data.packageType.present
          ? data.packageType.value
          : this.packageType,
      saleChannel: data.saleChannel.present
          ? data.saleChannel.value
          : this.saleChannel,
      referenceDate: data.referenceDate.present
          ? data.referenceDate.value
          : this.referenceDate,
      overallStatus: data.overallStatus.present
          ? data.overallStatus.value
          : this.overallStatus,
      riskScore: data.riskScore.present ? data.riskScore.value : this.riskScore,
      syncState: data.syncState.present ? data.syncState.value : this.syncState,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      finalizedAt: data.finalizedAt.present
          ? data.finalizedAt.value
          : this.finalizedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Inspection(')
          ..write('id: $id, ')
          ..write('inspectionCode: $inspectionCode, ')
          ..write('inspectorId: $inspectorId, ')
          ..write('packageId: $packageId, ')
          ..write('sourceComplaintId: $sourceComplaintId, ')
          ..write('offlineClientUuid: $offlineClientUuid, ')
          ..write('productName: $productName, ')
          ..write('category: $category, ')
          ..write('packageType: $packageType, ')
          ..write('saleChannel: $saleChannel, ')
          ..write('referenceDate: $referenceDate, ')
          ..write('overallStatus: $overallStatus, ')
          ..write('riskScore: $riskScore, ')
          ..write('syncState: $syncState, ')
          ..write('createdAt: $createdAt, ')
          ..write('finalizedAt: $finalizedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    inspectionCode,
    inspectorId,
    packageId,
    sourceComplaintId,
    offlineClientUuid,
    productName,
    category,
    packageType,
    saleChannel,
    referenceDate,
    overallStatus,
    riskScore,
    syncState,
    createdAt,
    finalizedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Inspection &&
          other.id == this.id &&
          other.inspectionCode == this.inspectionCode &&
          other.inspectorId == this.inspectorId &&
          other.packageId == this.packageId &&
          other.sourceComplaintId == this.sourceComplaintId &&
          other.offlineClientUuid == this.offlineClientUuid &&
          other.productName == this.productName &&
          other.category == this.category &&
          other.packageType == this.packageType &&
          other.saleChannel == this.saleChannel &&
          other.referenceDate == this.referenceDate &&
          other.overallStatus == this.overallStatus &&
          other.riskScore == this.riskScore &&
          other.syncState == this.syncState &&
          other.createdAt == this.createdAt &&
          other.finalizedAt == this.finalizedAt);
}

class InspectionsCompanion extends UpdateCompanion<Inspection> {
  final Value<String> id;
  final Value<String> inspectionCode;
  final Value<String> inspectorId;
  final Value<String?> packageId;
  final Value<String?> sourceComplaintId;
  final Value<String> offlineClientUuid;
  final Value<String> productName;
  final Value<String> category;
  final Value<String> packageType;
  final Value<String> saleChannel;
  final Value<String> referenceDate;
  final Value<String> overallStatus;
  final Value<double?> riskScore;
  final Value<String> syncState;
  final Value<DateTime> createdAt;
  final Value<DateTime?> finalizedAt;
  final Value<int> rowid;
  const InspectionsCompanion({
    this.id = const Value.absent(),
    this.inspectionCode = const Value.absent(),
    this.inspectorId = const Value.absent(),
    this.packageId = const Value.absent(),
    this.sourceComplaintId = const Value.absent(),
    this.offlineClientUuid = const Value.absent(),
    this.productName = const Value.absent(),
    this.category = const Value.absent(),
    this.packageType = const Value.absent(),
    this.saleChannel = const Value.absent(),
    this.referenceDate = const Value.absent(),
    this.overallStatus = const Value.absent(),
    this.riskScore = const Value.absent(),
    this.syncState = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.finalizedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InspectionsCompanion.insert({
    required String id,
    required String inspectionCode,
    required String inspectorId,
    this.packageId = const Value.absent(),
    this.sourceComplaintId = const Value.absent(),
    required String offlineClientUuid,
    required String productName,
    required String category,
    required String packageType,
    this.saleChannel = const Value.absent(),
    required String referenceDate,
    this.overallStatus = const Value.absent(),
    this.riskScore = const Value.absent(),
    this.syncState = const Value.absent(),
    required DateTime createdAt,
    this.finalizedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       inspectionCode = Value(inspectionCode),
       inspectorId = Value(inspectorId),
       offlineClientUuid = Value(offlineClientUuid),
       productName = Value(productName),
       category = Value(category),
       packageType = Value(packageType),
       referenceDate = Value(referenceDate),
       createdAt = Value(createdAt);
  static Insertable<Inspection> custom({
    Expression<String>? id,
    Expression<String>? inspectionCode,
    Expression<String>? inspectorId,
    Expression<String>? packageId,
    Expression<String>? sourceComplaintId,
    Expression<String>? offlineClientUuid,
    Expression<String>? productName,
    Expression<String>? category,
    Expression<String>? packageType,
    Expression<String>? saleChannel,
    Expression<String>? referenceDate,
    Expression<String>? overallStatus,
    Expression<double>? riskScore,
    Expression<String>? syncState,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? finalizedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspectionCode != null) 'inspection_code': inspectionCode,
      if (inspectorId != null) 'inspector_id': inspectorId,
      if (packageId != null) 'package_id': packageId,
      if (sourceComplaintId != null) 'source_complaint_id': sourceComplaintId,
      if (offlineClientUuid != null) 'offline_client_uuid': offlineClientUuid,
      if (productName != null) 'product_name': productName,
      if (category != null) 'category': category,
      if (packageType != null) 'package_type': packageType,
      if (saleChannel != null) 'sale_channel': saleChannel,
      if (referenceDate != null) 'reference_date': referenceDate,
      if (overallStatus != null) 'overall_status': overallStatus,
      if (riskScore != null) 'risk_score': riskScore,
      if (syncState != null) 'sync_state': syncState,
      if (createdAt != null) 'created_at': createdAt,
      if (finalizedAt != null) 'finalized_at': finalizedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InspectionsCompanion copyWith({
    Value<String>? id,
    Value<String>? inspectionCode,
    Value<String>? inspectorId,
    Value<String?>? packageId,
    Value<String?>? sourceComplaintId,
    Value<String>? offlineClientUuid,
    Value<String>? productName,
    Value<String>? category,
    Value<String>? packageType,
    Value<String>? saleChannel,
    Value<String>? referenceDate,
    Value<String>? overallStatus,
    Value<double?>? riskScore,
    Value<String>? syncState,
    Value<DateTime>? createdAt,
    Value<DateTime?>? finalizedAt,
    Value<int>? rowid,
  }) {
    return InspectionsCompanion(
      id: id ?? this.id,
      inspectionCode: inspectionCode ?? this.inspectionCode,
      inspectorId: inspectorId ?? this.inspectorId,
      packageId: packageId ?? this.packageId,
      sourceComplaintId: sourceComplaintId ?? this.sourceComplaintId,
      offlineClientUuid: offlineClientUuid ?? this.offlineClientUuid,
      productName: productName ?? this.productName,
      category: category ?? this.category,
      packageType: packageType ?? this.packageType,
      saleChannel: saleChannel ?? this.saleChannel,
      referenceDate: referenceDate ?? this.referenceDate,
      overallStatus: overallStatus ?? this.overallStatus,
      riskScore: riskScore ?? this.riskScore,
      syncState: syncState ?? this.syncState,
      createdAt: createdAt ?? this.createdAt,
      finalizedAt: finalizedAt ?? this.finalizedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspectionCode.present) {
      map['inspection_code'] = Variable<String>(inspectionCode.value);
    }
    if (inspectorId.present) {
      map['inspector_id'] = Variable<String>(inspectorId.value);
    }
    if (packageId.present) {
      map['package_id'] = Variable<String>(packageId.value);
    }
    if (sourceComplaintId.present) {
      map['source_complaint_id'] = Variable<String>(sourceComplaintId.value);
    }
    if (offlineClientUuid.present) {
      map['offline_client_uuid'] = Variable<String>(offlineClientUuid.value);
    }
    if (productName.present) {
      map['product_name'] = Variable<String>(productName.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (packageType.present) {
      map['package_type'] = Variable<String>(packageType.value);
    }
    if (saleChannel.present) {
      map['sale_channel'] = Variable<String>(saleChannel.value);
    }
    if (referenceDate.present) {
      map['reference_date'] = Variable<String>(referenceDate.value);
    }
    if (overallStatus.present) {
      map['overall_status'] = Variable<String>(overallStatus.value);
    }
    if (riskScore.present) {
      map['risk_score'] = Variable<double>(riskScore.value);
    }
    if (syncState.present) {
      map['sync_state'] = Variable<String>(syncState.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (finalizedAt.present) {
      map['finalized_at'] = Variable<DateTime>(finalizedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InspectionsCompanion(')
          ..write('id: $id, ')
          ..write('inspectionCode: $inspectionCode, ')
          ..write('inspectorId: $inspectorId, ')
          ..write('packageId: $packageId, ')
          ..write('sourceComplaintId: $sourceComplaintId, ')
          ..write('offlineClientUuid: $offlineClientUuid, ')
          ..write('productName: $productName, ')
          ..write('category: $category, ')
          ..write('packageType: $packageType, ')
          ..write('saleChannel: $saleChannel, ')
          ..write('referenceDate: $referenceDate, ')
          ..write('overallStatus: $overallStatus, ')
          ..write('riskScore: $riskScore, ')
          ..write('syncState: $syncState, ')
          ..write('createdAt: $createdAt, ')
          ..write('finalizedAt: $finalizedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InspectionImagesTable extends InspectionImages
    with TableInfo<$InspectionImagesTable, InspectionImage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InspectionImagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionIdMeta = const VerificationMeta(
    'inspectionId',
  );
  @override
  late final GeneratedColumn<String> inspectionId = GeneratedColumn<String>(
    'inspection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES inspections (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _panelTypeMeta = const VerificationMeta(
    'panelType',
  );
  @override
  late final GeneratedColumn<String> panelType = GeneratedColumn<String>(
    'panel_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localFilePathMeta = const VerificationMeta(
    'localFilePath',
  );
  @override
  late final GeneratedColumn<String> localFilePath = GeneratedColumn<String>(
    'local_file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileSizeBytesMeta = const VerificationMeta(
    'fileSizeBytes',
  );
  @override
  late final GeneratedColumn<int> fileSizeBytes = GeneratedColumn<int>(
    'file_size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iqaStatusMeta = const VerificationMeta(
    'iqaStatus',
  );
  @override
  late final GeneratedColumn<String> iqaStatus = GeneratedColumn<String>(
    'iqa_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blurScoreMeta = const VerificationMeta(
    'blurScore',
  );
  @override
  late final GeneratedColumn<double> blurScore = GeneratedColumn<double>(
    'blur_score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _glarePctMeta = const VerificationMeta(
    'glarePct',
  );
  @override
  late final GeneratedColumn<double> glarePct = GeneratedColumn<double>(
    'glare_pct',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _luminanceMeanMeta = const VerificationMeta(
    'luminanceMean',
  );
  @override
  late final GeneratedColumn<double> luminanceMean = GeneratedColumn<double>(
    'luminance_mean',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _capturedAtMeta = const VerificationMeta(
    'capturedAt',
  );
  @override
  late final GeneratedColumn<DateTime> capturedAt = GeneratedColumn<DateTime>(
    'captured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    inspectionId,
    panelType,
    localFilePath,
    fileSizeBytes,
    iqaStatus,
    blurScore,
    glarePct,
    luminanceMean,
    capturedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inspection_images';
  @override
  VerificationContext validateIntegrity(
    Insertable<InspectionImage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspection_id')) {
      context.handle(
        _inspectionIdMeta,
        inspectionId.isAcceptableOrUnknown(
          data['inspection_id']!,
          _inspectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionIdMeta);
    }
    if (data.containsKey('panel_type')) {
      context.handle(
        _panelTypeMeta,
        panelType.isAcceptableOrUnknown(data['panel_type']!, _panelTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_panelTypeMeta);
    }
    if (data.containsKey('local_file_path')) {
      context.handle(
        _localFilePathMeta,
        localFilePath.isAcceptableOrUnknown(
          data['local_file_path']!,
          _localFilePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localFilePathMeta);
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
        _fileSizeBytesMeta,
        fileSizeBytes.isAcceptableOrUnknown(
          data['file_size_bytes']!,
          _fileSizeBytesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fileSizeBytesMeta);
    }
    if (data.containsKey('iqa_status')) {
      context.handle(
        _iqaStatusMeta,
        iqaStatus.isAcceptableOrUnknown(data['iqa_status']!, _iqaStatusMeta),
      );
    } else if (isInserting) {
      context.missing(_iqaStatusMeta);
    }
    if (data.containsKey('blur_score')) {
      context.handle(
        _blurScoreMeta,
        blurScore.isAcceptableOrUnknown(data['blur_score']!, _blurScoreMeta),
      );
    }
    if (data.containsKey('glare_pct')) {
      context.handle(
        _glarePctMeta,
        glarePct.isAcceptableOrUnknown(data['glare_pct']!, _glarePctMeta),
      );
    }
    if (data.containsKey('luminance_mean')) {
      context.handle(
        _luminanceMeanMeta,
        luminanceMean.isAcceptableOrUnknown(
          data['luminance_mean']!,
          _luminanceMeanMeta,
        ),
      );
    }
    if (data.containsKey('captured_at')) {
      context.handle(
        _capturedAtMeta,
        capturedAt.isAcceptableOrUnknown(data['captured_at']!, _capturedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_capturedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InspectionImage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InspectionImage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      inspectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspection_id'],
      )!,
      panelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}panel_type'],
      )!,
      localFilePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_file_path'],
      )!,
      fileSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size_bytes'],
      )!,
      iqaStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}iqa_status'],
      )!,
      blurScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}blur_score'],
      ),
      glarePct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}glare_pct'],
      ),
      luminanceMean: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}luminance_mean'],
      ),
      capturedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}captured_at'],
      )!,
    );
  }

  @override
  $InspectionImagesTable createAlias(String alias) {
    return $InspectionImagesTable(attachedDatabase, alias);
  }
}

class InspectionImage extends DataClass implements Insertable<InspectionImage> {
  final String id;
  final String inspectionId;
  final String panelType;
  final String localFilePath;
  final int fileSizeBytes;
  final String iqaStatus;
  final double? blurScore;
  final double? glarePct;
  final double? luminanceMean;
  final DateTime capturedAt;
  const InspectionImage({
    required this.id,
    required this.inspectionId,
    required this.panelType,
    required this.localFilePath,
    required this.fileSizeBytes,
    required this.iqaStatus,
    this.blurScore,
    this.glarePct,
    this.luminanceMean,
    required this.capturedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspection_id'] = Variable<String>(inspectionId);
    map['panel_type'] = Variable<String>(panelType);
    map['local_file_path'] = Variable<String>(localFilePath);
    map['file_size_bytes'] = Variable<int>(fileSizeBytes);
    map['iqa_status'] = Variable<String>(iqaStatus);
    if (!nullToAbsent || blurScore != null) {
      map['blur_score'] = Variable<double>(blurScore);
    }
    if (!nullToAbsent || glarePct != null) {
      map['glare_pct'] = Variable<double>(glarePct);
    }
    if (!nullToAbsent || luminanceMean != null) {
      map['luminance_mean'] = Variable<double>(luminanceMean);
    }
    map['captured_at'] = Variable<DateTime>(capturedAt);
    return map;
  }

  InspectionImagesCompanion toCompanion(bool nullToAbsent) {
    return InspectionImagesCompanion(
      id: Value(id),
      inspectionId: Value(inspectionId),
      panelType: Value(panelType),
      localFilePath: Value(localFilePath),
      fileSizeBytes: Value(fileSizeBytes),
      iqaStatus: Value(iqaStatus),
      blurScore: blurScore == null && nullToAbsent
          ? const Value.absent()
          : Value(blurScore),
      glarePct: glarePct == null && nullToAbsent
          ? const Value.absent()
          : Value(glarePct),
      luminanceMean: luminanceMean == null && nullToAbsent
          ? const Value.absent()
          : Value(luminanceMean),
      capturedAt: Value(capturedAt),
    );
  }

  factory InspectionImage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InspectionImage(
      id: serializer.fromJson<String>(json['id']),
      inspectionId: serializer.fromJson<String>(json['inspectionId']),
      panelType: serializer.fromJson<String>(json['panelType']),
      localFilePath: serializer.fromJson<String>(json['localFilePath']),
      fileSizeBytes: serializer.fromJson<int>(json['fileSizeBytes']),
      iqaStatus: serializer.fromJson<String>(json['iqaStatus']),
      blurScore: serializer.fromJson<double?>(json['blurScore']),
      glarePct: serializer.fromJson<double?>(json['glarePct']),
      luminanceMean: serializer.fromJson<double?>(json['luminanceMean']),
      capturedAt: serializer.fromJson<DateTime>(json['capturedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspectionId': serializer.toJson<String>(inspectionId),
      'panelType': serializer.toJson<String>(panelType),
      'localFilePath': serializer.toJson<String>(localFilePath),
      'fileSizeBytes': serializer.toJson<int>(fileSizeBytes),
      'iqaStatus': serializer.toJson<String>(iqaStatus),
      'blurScore': serializer.toJson<double?>(blurScore),
      'glarePct': serializer.toJson<double?>(glarePct),
      'luminanceMean': serializer.toJson<double?>(luminanceMean),
      'capturedAt': serializer.toJson<DateTime>(capturedAt),
    };
  }

  InspectionImage copyWith({
    String? id,
    String? inspectionId,
    String? panelType,
    String? localFilePath,
    int? fileSizeBytes,
    String? iqaStatus,
    Value<double?> blurScore = const Value.absent(),
    Value<double?> glarePct = const Value.absent(),
    Value<double?> luminanceMean = const Value.absent(),
    DateTime? capturedAt,
  }) => InspectionImage(
    id: id ?? this.id,
    inspectionId: inspectionId ?? this.inspectionId,
    panelType: panelType ?? this.panelType,
    localFilePath: localFilePath ?? this.localFilePath,
    fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
    iqaStatus: iqaStatus ?? this.iqaStatus,
    blurScore: blurScore.present ? blurScore.value : this.blurScore,
    glarePct: glarePct.present ? glarePct.value : this.glarePct,
    luminanceMean: luminanceMean.present
        ? luminanceMean.value
        : this.luminanceMean,
    capturedAt: capturedAt ?? this.capturedAt,
  );
  InspectionImage copyWithCompanion(InspectionImagesCompanion data) {
    return InspectionImage(
      id: data.id.present ? data.id.value : this.id,
      inspectionId: data.inspectionId.present
          ? data.inspectionId.value
          : this.inspectionId,
      panelType: data.panelType.present ? data.panelType.value : this.panelType,
      localFilePath: data.localFilePath.present
          ? data.localFilePath.value
          : this.localFilePath,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      iqaStatus: data.iqaStatus.present ? data.iqaStatus.value : this.iqaStatus,
      blurScore: data.blurScore.present ? data.blurScore.value : this.blurScore,
      glarePct: data.glarePct.present ? data.glarePct.value : this.glarePct,
      luminanceMean: data.luminanceMean.present
          ? data.luminanceMean.value
          : this.luminanceMean,
      capturedAt: data.capturedAt.present
          ? data.capturedAt.value
          : this.capturedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InspectionImage(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('panelType: $panelType, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('iqaStatus: $iqaStatus, ')
          ..write('blurScore: $blurScore, ')
          ..write('glarePct: $glarePct, ')
          ..write('luminanceMean: $luminanceMean, ')
          ..write('capturedAt: $capturedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    inspectionId,
    panelType,
    localFilePath,
    fileSizeBytes,
    iqaStatus,
    blurScore,
    glarePct,
    luminanceMean,
    capturedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InspectionImage &&
          other.id == this.id &&
          other.inspectionId == this.inspectionId &&
          other.panelType == this.panelType &&
          other.localFilePath == this.localFilePath &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.iqaStatus == this.iqaStatus &&
          other.blurScore == this.blurScore &&
          other.glarePct == this.glarePct &&
          other.luminanceMean == this.luminanceMean &&
          other.capturedAt == this.capturedAt);
}

class InspectionImagesCompanion extends UpdateCompanion<InspectionImage> {
  final Value<String> id;
  final Value<String> inspectionId;
  final Value<String> panelType;
  final Value<String> localFilePath;
  final Value<int> fileSizeBytes;
  final Value<String> iqaStatus;
  final Value<double?> blurScore;
  final Value<double?> glarePct;
  final Value<double?> luminanceMean;
  final Value<DateTime> capturedAt;
  final Value<int> rowid;
  const InspectionImagesCompanion({
    this.id = const Value.absent(),
    this.inspectionId = const Value.absent(),
    this.panelType = const Value.absent(),
    this.localFilePath = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.iqaStatus = const Value.absent(),
    this.blurScore = const Value.absent(),
    this.glarePct = const Value.absent(),
    this.luminanceMean = const Value.absent(),
    this.capturedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InspectionImagesCompanion.insert({
    required String id,
    required String inspectionId,
    required String panelType,
    required String localFilePath,
    required int fileSizeBytes,
    required String iqaStatus,
    this.blurScore = const Value.absent(),
    this.glarePct = const Value.absent(),
    this.luminanceMean = const Value.absent(),
    required DateTime capturedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       inspectionId = Value(inspectionId),
       panelType = Value(panelType),
       localFilePath = Value(localFilePath),
       fileSizeBytes = Value(fileSizeBytes),
       iqaStatus = Value(iqaStatus),
       capturedAt = Value(capturedAt);
  static Insertable<InspectionImage> custom({
    Expression<String>? id,
    Expression<String>? inspectionId,
    Expression<String>? panelType,
    Expression<String>? localFilePath,
    Expression<int>? fileSizeBytes,
    Expression<String>? iqaStatus,
    Expression<double>? blurScore,
    Expression<double>? glarePct,
    Expression<double>? luminanceMean,
    Expression<DateTime>? capturedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspectionId != null) 'inspection_id': inspectionId,
      if (panelType != null) 'panel_type': panelType,
      if (localFilePath != null) 'local_file_path': localFilePath,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (iqaStatus != null) 'iqa_status': iqaStatus,
      if (blurScore != null) 'blur_score': blurScore,
      if (glarePct != null) 'glare_pct': glarePct,
      if (luminanceMean != null) 'luminance_mean': luminanceMean,
      if (capturedAt != null) 'captured_at': capturedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InspectionImagesCompanion copyWith({
    Value<String>? id,
    Value<String>? inspectionId,
    Value<String>? panelType,
    Value<String>? localFilePath,
    Value<int>? fileSizeBytes,
    Value<String>? iqaStatus,
    Value<double?>? blurScore,
    Value<double?>? glarePct,
    Value<double?>? luminanceMean,
    Value<DateTime>? capturedAt,
    Value<int>? rowid,
  }) {
    return InspectionImagesCompanion(
      id: id ?? this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      panelType: panelType ?? this.panelType,
      localFilePath: localFilePath ?? this.localFilePath,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      iqaStatus: iqaStatus ?? this.iqaStatus,
      blurScore: blurScore ?? this.blurScore,
      glarePct: glarePct ?? this.glarePct,
      luminanceMean: luminanceMean ?? this.luminanceMean,
      capturedAt: capturedAt ?? this.capturedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspectionId.present) {
      map['inspection_id'] = Variable<String>(inspectionId.value);
    }
    if (panelType.present) {
      map['panel_type'] = Variable<String>(panelType.value);
    }
    if (localFilePath.present) {
      map['local_file_path'] = Variable<String>(localFilePath.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes.value);
    }
    if (iqaStatus.present) {
      map['iqa_status'] = Variable<String>(iqaStatus.value);
    }
    if (blurScore.present) {
      map['blur_score'] = Variable<double>(blurScore.value);
    }
    if (glarePct.present) {
      map['glare_pct'] = Variable<double>(glarePct.value);
    }
    if (luminanceMean.present) {
      map['luminance_mean'] = Variable<double>(luminanceMean.value);
    }
    if (capturedAt.present) {
      map['captured_at'] = Variable<DateTime>(capturedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InspectionImagesCompanion(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('panelType: $panelType, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('iqaStatus: $iqaStatus, ')
          ..write('blurScore: $blurScore, ')
          ..write('glarePct: $glarePct, ')
          ..write('luminanceMean: $luminanceMean, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OcrExtractionsTable extends OcrExtractions
    with TableInfo<$OcrExtractionsTable, OcrExtraction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OcrExtractionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionImageIdMeta = const VerificationMeta(
    'inspectionImageId',
  );
  @override
  late final GeneratedColumn<String> inspectionImageId =
      GeneratedColumn<String>(
        'inspection_image_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES inspection_images (id) ON DELETE CASCADE',
        ),
      );
  static const VerificationMeta _engineNameMeta = const VerificationMeta(
    'engineName',
  );
  @override
  late final GeneratedColumn<String> engineName = GeneratedColumn<String>(
    'engine_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rawPayloadJsonMeta = const VerificationMeta(
    'rawPayloadJson',
  );
  @override
  late final GeneratedColumn<String> rawPayloadJson = GeneratedColumn<String>(
    'raw_payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _meanConfidenceMeta = const VerificationMeta(
    'meanConfidence',
  );
  @override
  late final GeneratedColumn<double> meanConfidence = GeneratedColumn<double>(
    'mean_confidence',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _processingMsMeta = const VerificationMeta(
    'processingMs',
  );
  @override
  late final GeneratedColumn<int> processingMs = GeneratedColumn<int>(
    'processing_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _extractedAtMeta = const VerificationMeta(
    'extractedAt',
  );
  @override
  late final GeneratedColumn<DateTime> extractedAt = GeneratedColumn<DateTime>(
    'extracted_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    inspectionImageId,
    engineName,
    rawPayloadJson,
    meanConfidence,
    processingMs,
    extractedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ocr_extractions';
  @override
  VerificationContext validateIntegrity(
    Insertable<OcrExtraction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspection_image_id')) {
      context.handle(
        _inspectionImageIdMeta,
        inspectionImageId.isAcceptableOrUnknown(
          data['inspection_image_id']!,
          _inspectionImageIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionImageIdMeta);
    }
    if (data.containsKey('engine_name')) {
      context.handle(
        _engineNameMeta,
        engineName.isAcceptableOrUnknown(data['engine_name']!, _engineNameMeta),
      );
    } else if (isInserting) {
      context.missing(_engineNameMeta);
    }
    if (data.containsKey('raw_payload_json')) {
      context.handle(
        _rawPayloadJsonMeta,
        rawPayloadJson.isAcceptableOrUnknown(
          data['raw_payload_json']!,
          _rawPayloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rawPayloadJsonMeta);
    }
    if (data.containsKey('mean_confidence')) {
      context.handle(
        _meanConfidenceMeta,
        meanConfidence.isAcceptableOrUnknown(
          data['mean_confidence']!,
          _meanConfidenceMeta,
        ),
      );
    }
    if (data.containsKey('processing_ms')) {
      context.handle(
        _processingMsMeta,
        processingMs.isAcceptableOrUnknown(
          data['processing_ms']!,
          _processingMsMeta,
        ),
      );
    }
    if (data.containsKey('extracted_at')) {
      context.handle(
        _extractedAtMeta,
        extractedAt.isAcceptableOrUnknown(
          data['extracted_at']!,
          _extractedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_extractedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OcrExtraction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OcrExtraction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      inspectionImageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspection_image_id'],
      )!,
      engineName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}engine_name'],
      )!,
      rawPayloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_payload_json'],
      )!,
      meanConfidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}mean_confidence'],
      ),
      processingMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}processing_ms'],
      ),
      extractedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}extracted_at'],
      )!,
    );
  }

  @override
  $OcrExtractionsTable createAlias(String alias) {
    return $OcrExtractionsTable(attachedDatabase, alias);
  }
}

class OcrExtraction extends DataClass implements Insertable<OcrExtraction> {
  final String id;
  final String inspectionImageId;
  final String engineName;
  final String rawPayloadJson;
  final double? meanConfidence;
  final int? processingMs;
  final DateTime extractedAt;
  const OcrExtraction({
    required this.id,
    required this.inspectionImageId,
    required this.engineName,
    required this.rawPayloadJson,
    this.meanConfidence,
    this.processingMs,
    required this.extractedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspection_image_id'] = Variable<String>(inspectionImageId);
    map['engine_name'] = Variable<String>(engineName);
    map['raw_payload_json'] = Variable<String>(rawPayloadJson);
    if (!nullToAbsent || meanConfidence != null) {
      map['mean_confidence'] = Variable<double>(meanConfidence);
    }
    if (!nullToAbsent || processingMs != null) {
      map['processing_ms'] = Variable<int>(processingMs);
    }
    map['extracted_at'] = Variable<DateTime>(extractedAt);
    return map;
  }

  OcrExtractionsCompanion toCompanion(bool nullToAbsent) {
    return OcrExtractionsCompanion(
      id: Value(id),
      inspectionImageId: Value(inspectionImageId),
      engineName: Value(engineName),
      rawPayloadJson: Value(rawPayloadJson),
      meanConfidence: meanConfidence == null && nullToAbsent
          ? const Value.absent()
          : Value(meanConfidence),
      processingMs: processingMs == null && nullToAbsent
          ? const Value.absent()
          : Value(processingMs),
      extractedAt: Value(extractedAt),
    );
  }

  factory OcrExtraction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OcrExtraction(
      id: serializer.fromJson<String>(json['id']),
      inspectionImageId: serializer.fromJson<String>(json['inspectionImageId']),
      engineName: serializer.fromJson<String>(json['engineName']),
      rawPayloadJson: serializer.fromJson<String>(json['rawPayloadJson']),
      meanConfidence: serializer.fromJson<double?>(json['meanConfidence']),
      processingMs: serializer.fromJson<int?>(json['processingMs']),
      extractedAt: serializer.fromJson<DateTime>(json['extractedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspectionImageId': serializer.toJson<String>(inspectionImageId),
      'engineName': serializer.toJson<String>(engineName),
      'rawPayloadJson': serializer.toJson<String>(rawPayloadJson),
      'meanConfidence': serializer.toJson<double?>(meanConfidence),
      'processingMs': serializer.toJson<int?>(processingMs),
      'extractedAt': serializer.toJson<DateTime>(extractedAt),
    };
  }

  OcrExtraction copyWith({
    String? id,
    String? inspectionImageId,
    String? engineName,
    String? rawPayloadJson,
    Value<double?> meanConfidence = const Value.absent(),
    Value<int?> processingMs = const Value.absent(),
    DateTime? extractedAt,
  }) => OcrExtraction(
    id: id ?? this.id,
    inspectionImageId: inspectionImageId ?? this.inspectionImageId,
    engineName: engineName ?? this.engineName,
    rawPayloadJson: rawPayloadJson ?? this.rawPayloadJson,
    meanConfidence: meanConfidence.present
        ? meanConfidence.value
        : this.meanConfidence,
    processingMs: processingMs.present ? processingMs.value : this.processingMs,
    extractedAt: extractedAt ?? this.extractedAt,
  );
  OcrExtraction copyWithCompanion(OcrExtractionsCompanion data) {
    return OcrExtraction(
      id: data.id.present ? data.id.value : this.id,
      inspectionImageId: data.inspectionImageId.present
          ? data.inspectionImageId.value
          : this.inspectionImageId,
      engineName: data.engineName.present
          ? data.engineName.value
          : this.engineName,
      rawPayloadJson: data.rawPayloadJson.present
          ? data.rawPayloadJson.value
          : this.rawPayloadJson,
      meanConfidence: data.meanConfidence.present
          ? data.meanConfidence.value
          : this.meanConfidence,
      processingMs: data.processingMs.present
          ? data.processingMs.value
          : this.processingMs,
      extractedAt: data.extractedAt.present
          ? data.extractedAt.value
          : this.extractedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OcrExtraction(')
          ..write('id: $id, ')
          ..write('inspectionImageId: $inspectionImageId, ')
          ..write('engineName: $engineName, ')
          ..write('rawPayloadJson: $rawPayloadJson, ')
          ..write('meanConfidence: $meanConfidence, ')
          ..write('processingMs: $processingMs, ')
          ..write('extractedAt: $extractedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    inspectionImageId,
    engineName,
    rawPayloadJson,
    meanConfidence,
    processingMs,
    extractedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OcrExtraction &&
          other.id == this.id &&
          other.inspectionImageId == this.inspectionImageId &&
          other.engineName == this.engineName &&
          other.rawPayloadJson == this.rawPayloadJson &&
          other.meanConfidence == this.meanConfidence &&
          other.processingMs == this.processingMs &&
          other.extractedAt == this.extractedAt);
}

class OcrExtractionsCompanion extends UpdateCompanion<OcrExtraction> {
  final Value<String> id;
  final Value<String> inspectionImageId;
  final Value<String> engineName;
  final Value<String> rawPayloadJson;
  final Value<double?> meanConfidence;
  final Value<int?> processingMs;
  final Value<DateTime> extractedAt;
  final Value<int> rowid;
  const OcrExtractionsCompanion({
    this.id = const Value.absent(),
    this.inspectionImageId = const Value.absent(),
    this.engineName = const Value.absent(),
    this.rawPayloadJson = const Value.absent(),
    this.meanConfidence = const Value.absent(),
    this.processingMs = const Value.absent(),
    this.extractedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OcrExtractionsCompanion.insert({
    required String id,
    required String inspectionImageId,
    required String engineName,
    required String rawPayloadJson,
    this.meanConfidence = const Value.absent(),
    this.processingMs = const Value.absent(),
    required DateTime extractedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       inspectionImageId = Value(inspectionImageId),
       engineName = Value(engineName),
       rawPayloadJson = Value(rawPayloadJson),
       extractedAt = Value(extractedAt);
  static Insertable<OcrExtraction> custom({
    Expression<String>? id,
    Expression<String>? inspectionImageId,
    Expression<String>? engineName,
    Expression<String>? rawPayloadJson,
    Expression<double>? meanConfidence,
    Expression<int>? processingMs,
    Expression<DateTime>? extractedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspectionImageId != null) 'inspection_image_id': inspectionImageId,
      if (engineName != null) 'engine_name': engineName,
      if (rawPayloadJson != null) 'raw_payload_json': rawPayloadJson,
      if (meanConfidence != null) 'mean_confidence': meanConfidence,
      if (processingMs != null) 'processing_ms': processingMs,
      if (extractedAt != null) 'extracted_at': extractedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OcrExtractionsCompanion copyWith({
    Value<String>? id,
    Value<String>? inspectionImageId,
    Value<String>? engineName,
    Value<String>? rawPayloadJson,
    Value<double?>? meanConfidence,
    Value<int?>? processingMs,
    Value<DateTime>? extractedAt,
    Value<int>? rowid,
  }) {
    return OcrExtractionsCompanion(
      id: id ?? this.id,
      inspectionImageId: inspectionImageId ?? this.inspectionImageId,
      engineName: engineName ?? this.engineName,
      rawPayloadJson: rawPayloadJson ?? this.rawPayloadJson,
      meanConfidence: meanConfidence ?? this.meanConfidence,
      processingMs: processingMs ?? this.processingMs,
      extractedAt: extractedAt ?? this.extractedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspectionImageId.present) {
      map['inspection_image_id'] = Variable<String>(inspectionImageId.value);
    }
    if (engineName.present) {
      map['engine_name'] = Variable<String>(engineName.value);
    }
    if (rawPayloadJson.present) {
      map['raw_payload_json'] = Variable<String>(rawPayloadJson.value);
    }
    if (meanConfidence.present) {
      map['mean_confidence'] = Variable<double>(meanConfidence.value);
    }
    if (processingMs.present) {
      map['processing_ms'] = Variable<int>(processingMs.value);
    }
    if (extractedAt.present) {
      map['extracted_at'] = Variable<DateTime>(extractedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OcrExtractionsCompanion(')
          ..write('id: $id, ')
          ..write('inspectionImageId: $inspectionImageId, ')
          ..write('engineName: $engineName, ')
          ..write('rawPayloadJson: $rawPayloadJson, ')
          ..write('meanConfidence: $meanConfidence, ')
          ..write('processingMs: $processingMs, ')
          ..write('extractedAt: $extractedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExtractedDeclarationsTable extends ExtractedDeclarations
    with TableInfo<$ExtractedDeclarationsTable, ExtractedDeclaration> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExtractedDeclarationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionIdMeta = const VerificationMeta(
    'inspectionId',
  );
  @override
  late final GeneratedColumn<String> inspectionId = GeneratedColumn<String>(
    'inspection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES inspections (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ocrExtractionIdMeta = const VerificationMeta(
    'ocrExtractionId',
  );
  @override
  late final GeneratedColumn<String> ocrExtractionId = GeneratedColumn<String>(
    'ocr_extraction_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ocr_extractions (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _sourceImageIdMeta = const VerificationMeta(
    'sourceImageId',
  );
  @override
  late final GeneratedColumn<String> sourceImageId = GeneratedColumn<String>(
    'source_image_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES inspection_images (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _fieldKeyMeta = const VerificationMeta(
    'fieldKey',
  );
  @override
  late final GeneratedColumn<String> fieldKey = GeneratedColumn<String>(
    'field_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _extractedValueMeta = const VerificationMeta(
    'extractedValue',
  );
  @override
  late final GeneratedColumn<String> extractedValue = GeneratedColumn<String>(
    'extracted_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correctedValueMeta = const VerificationMeta(
    'correctedValue',
  );
  @override
  late final GeneratedColumn<String> correctedValue = GeneratedColumn<String>(
    'corrected_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ocrConfidenceMeta = const VerificationMeta(
    'ocrConfidence',
  );
  @override
  late final GeneratedColumn<double> ocrConfidence = GeneratedColumn<double>(
    'ocr_confidence',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fieldExtractionConfidenceMeta =
      const VerificationMeta('fieldExtractionConfidence');
  @override
  late final GeneratedColumn<double> fieldExtractionConfidence =
      GeneratedColumn<double>(
        'field_extraction_confidence',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _extractionStatusMeta = const VerificationMeta(
    'extractionStatus',
  );
  @override
  late final GeneratedColumn<String> extractionStatus = GeneratedColumn<String>(
    'extraction_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('MANUAL_REVIEW_REQUIRED'),
  );
  static const VerificationMeta _scriptCodeMeta = const VerificationMeta(
    'scriptCode',
  );
  @override
  late final GeneratedColumn<String> scriptCode = GeneratedColumn<String>(
    'script_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bboxJsonMeta = const VerificationMeta(
    'bboxJson',
  );
  @override
  late final GeneratedColumn<String> bboxJson = GeneratedColumn<String>(
    'bbox_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originTierMeta = const VerificationMeta(
    'originTier',
  );
  @override
  late final GeneratedColumn<String> originTier = GeneratedColumn<String>(
    'origin_tier',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('AI_SUGGESTION'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    inspectionId,
    ocrExtractionId,
    sourceImageId,
    fieldKey,
    extractedValue,
    correctedValue,
    confidence,
    ocrConfidence,
    fieldExtractionConfidence,
    extractionStatus,
    scriptCode,
    bboxJson,
    originTier,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'extracted_declarations';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExtractedDeclaration> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspection_id')) {
      context.handle(
        _inspectionIdMeta,
        inspectionId.isAcceptableOrUnknown(
          data['inspection_id']!,
          _inspectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionIdMeta);
    }
    if (data.containsKey('ocr_extraction_id')) {
      context.handle(
        _ocrExtractionIdMeta,
        ocrExtractionId.isAcceptableOrUnknown(
          data['ocr_extraction_id']!,
          _ocrExtractionIdMeta,
        ),
      );
    }
    if (data.containsKey('source_image_id')) {
      context.handle(
        _sourceImageIdMeta,
        sourceImageId.isAcceptableOrUnknown(
          data['source_image_id']!,
          _sourceImageIdMeta,
        ),
      );
    }
    if (data.containsKey('field_key')) {
      context.handle(
        _fieldKeyMeta,
        fieldKey.isAcceptableOrUnknown(data['field_key']!, _fieldKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_fieldKeyMeta);
    }
    if (data.containsKey('extracted_value')) {
      context.handle(
        _extractedValueMeta,
        extractedValue.isAcceptableOrUnknown(
          data['extracted_value']!,
          _extractedValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_extractedValueMeta);
    }
    if (data.containsKey('corrected_value')) {
      context.handle(
        _correctedValueMeta,
        correctedValue.isAcceptableOrUnknown(
          data['corrected_value']!,
          _correctedValueMeta,
        ),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    } else if (isInserting) {
      context.missing(_confidenceMeta);
    }
    if (data.containsKey('ocr_confidence')) {
      context.handle(
        _ocrConfidenceMeta,
        ocrConfidence.isAcceptableOrUnknown(
          data['ocr_confidence']!,
          _ocrConfidenceMeta,
        ),
      );
    }
    if (data.containsKey('field_extraction_confidence')) {
      context.handle(
        _fieldExtractionConfidenceMeta,
        fieldExtractionConfidence.isAcceptableOrUnknown(
          data['field_extraction_confidence']!,
          _fieldExtractionConfidenceMeta,
        ),
      );
    }
    if (data.containsKey('extraction_status')) {
      context.handle(
        _extractionStatusMeta,
        extractionStatus.isAcceptableOrUnknown(
          data['extraction_status']!,
          _extractionStatusMeta,
        ),
      );
    }
    if (data.containsKey('script_code')) {
      context.handle(
        _scriptCodeMeta,
        scriptCode.isAcceptableOrUnknown(data['script_code']!, _scriptCodeMeta),
      );
    }
    if (data.containsKey('bbox_json')) {
      context.handle(
        _bboxJsonMeta,
        bboxJson.isAcceptableOrUnknown(data['bbox_json']!, _bboxJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_bboxJsonMeta);
    }
    if (data.containsKey('origin_tier')) {
      context.handle(
        _originTierMeta,
        originTier.isAcceptableOrUnknown(data['origin_tier']!, _originTierMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExtractedDeclaration map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExtractedDeclaration(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      inspectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspection_id'],
      )!,
      ocrExtractionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ocr_extraction_id'],
      ),
      sourceImageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_image_id'],
      ),
      fieldKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_key'],
      )!,
      extractedValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extracted_value'],
      )!,
      correctedValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}corrected_value'],
      ),
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      )!,
      ocrConfidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ocr_confidence'],
      ),
      fieldExtractionConfidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}field_extraction_confidence'],
      ),
      extractionStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extraction_status'],
      )!,
      scriptCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}script_code'],
      ),
      bboxJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bbox_json'],
      )!,
      originTier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin_tier'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ExtractedDeclarationsTable createAlias(String alias) {
    return $ExtractedDeclarationsTable(attachedDatabase, alias);
  }
}

class ExtractedDeclaration extends DataClass
    implements Insertable<ExtractedDeclaration> {
  final String id;
  final String inspectionId;
  final String? ocrExtractionId;
  final String? sourceImageId;
  final String fieldKey;
  final String extractedValue;
  final String? correctedValue;
  final double confidence;
  final double? ocrConfidence;
  final double? fieldExtractionConfidence;
  final String extractionStatus;
  final String? scriptCode;
  final String bboxJson;
  final String originTier;
  final DateTime updatedAt;
  const ExtractedDeclaration({
    required this.id,
    required this.inspectionId,
    this.ocrExtractionId,
    this.sourceImageId,
    required this.fieldKey,
    required this.extractedValue,
    this.correctedValue,
    required this.confidence,
    this.ocrConfidence,
    this.fieldExtractionConfidence,
    required this.extractionStatus,
    this.scriptCode,
    required this.bboxJson,
    required this.originTier,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspection_id'] = Variable<String>(inspectionId);
    if (!nullToAbsent || ocrExtractionId != null) {
      map['ocr_extraction_id'] = Variable<String>(ocrExtractionId);
    }
    if (!nullToAbsent || sourceImageId != null) {
      map['source_image_id'] = Variable<String>(sourceImageId);
    }
    map['field_key'] = Variable<String>(fieldKey);
    map['extracted_value'] = Variable<String>(extractedValue);
    if (!nullToAbsent || correctedValue != null) {
      map['corrected_value'] = Variable<String>(correctedValue);
    }
    map['confidence'] = Variable<double>(confidence);
    if (!nullToAbsent || ocrConfidence != null) {
      map['ocr_confidence'] = Variable<double>(ocrConfidence);
    }
    if (!nullToAbsent || fieldExtractionConfidence != null) {
      map['field_extraction_confidence'] = Variable<double>(
        fieldExtractionConfidence,
      );
    }
    map['extraction_status'] = Variable<String>(extractionStatus);
    if (!nullToAbsent || scriptCode != null) {
      map['script_code'] = Variable<String>(scriptCode);
    }
    map['bbox_json'] = Variable<String>(bboxJson);
    map['origin_tier'] = Variable<String>(originTier);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ExtractedDeclarationsCompanion toCompanion(bool nullToAbsent) {
    return ExtractedDeclarationsCompanion(
      id: Value(id),
      inspectionId: Value(inspectionId),
      ocrExtractionId: ocrExtractionId == null && nullToAbsent
          ? const Value.absent()
          : Value(ocrExtractionId),
      sourceImageId: sourceImageId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceImageId),
      fieldKey: Value(fieldKey),
      extractedValue: Value(extractedValue),
      correctedValue: correctedValue == null && nullToAbsent
          ? const Value.absent()
          : Value(correctedValue),
      confidence: Value(confidence),
      ocrConfidence: ocrConfidence == null && nullToAbsent
          ? const Value.absent()
          : Value(ocrConfidence),
      fieldExtractionConfidence:
          fieldExtractionConfidence == null && nullToAbsent
          ? const Value.absent()
          : Value(fieldExtractionConfidence),
      extractionStatus: Value(extractionStatus),
      scriptCode: scriptCode == null && nullToAbsent
          ? const Value.absent()
          : Value(scriptCode),
      bboxJson: Value(bboxJson),
      originTier: Value(originTier),
      updatedAt: Value(updatedAt),
    );
  }

  factory ExtractedDeclaration.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExtractedDeclaration(
      id: serializer.fromJson<String>(json['id']),
      inspectionId: serializer.fromJson<String>(json['inspectionId']),
      ocrExtractionId: serializer.fromJson<String?>(json['ocrExtractionId']),
      sourceImageId: serializer.fromJson<String?>(json['sourceImageId']),
      fieldKey: serializer.fromJson<String>(json['fieldKey']),
      extractedValue: serializer.fromJson<String>(json['extractedValue']),
      correctedValue: serializer.fromJson<String?>(json['correctedValue']),
      confidence: serializer.fromJson<double>(json['confidence']),
      ocrConfidence: serializer.fromJson<double?>(json['ocrConfidence']),
      fieldExtractionConfidence: serializer.fromJson<double?>(
        json['fieldExtractionConfidence'],
      ),
      extractionStatus: serializer.fromJson<String>(json['extractionStatus']),
      scriptCode: serializer.fromJson<String?>(json['scriptCode']),
      bboxJson: serializer.fromJson<String>(json['bboxJson']),
      originTier: serializer.fromJson<String>(json['originTier']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspectionId': serializer.toJson<String>(inspectionId),
      'ocrExtractionId': serializer.toJson<String?>(ocrExtractionId),
      'sourceImageId': serializer.toJson<String?>(sourceImageId),
      'fieldKey': serializer.toJson<String>(fieldKey),
      'extractedValue': serializer.toJson<String>(extractedValue),
      'correctedValue': serializer.toJson<String?>(correctedValue),
      'confidence': serializer.toJson<double>(confidence),
      'ocrConfidence': serializer.toJson<double?>(ocrConfidence),
      'fieldExtractionConfidence': serializer.toJson<double?>(
        fieldExtractionConfidence,
      ),
      'extractionStatus': serializer.toJson<String>(extractionStatus),
      'scriptCode': serializer.toJson<String?>(scriptCode),
      'bboxJson': serializer.toJson<String>(bboxJson),
      'originTier': serializer.toJson<String>(originTier),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ExtractedDeclaration copyWith({
    String? id,
    String? inspectionId,
    Value<String?> ocrExtractionId = const Value.absent(),
    Value<String?> sourceImageId = const Value.absent(),
    String? fieldKey,
    String? extractedValue,
    Value<String?> correctedValue = const Value.absent(),
    double? confidence,
    Value<double?> ocrConfidence = const Value.absent(),
    Value<double?> fieldExtractionConfidence = const Value.absent(),
    String? extractionStatus,
    Value<String?> scriptCode = const Value.absent(),
    String? bboxJson,
    String? originTier,
    DateTime? updatedAt,
  }) => ExtractedDeclaration(
    id: id ?? this.id,
    inspectionId: inspectionId ?? this.inspectionId,
    ocrExtractionId: ocrExtractionId.present
        ? ocrExtractionId.value
        : this.ocrExtractionId,
    sourceImageId: sourceImageId.present
        ? sourceImageId.value
        : this.sourceImageId,
    fieldKey: fieldKey ?? this.fieldKey,
    extractedValue: extractedValue ?? this.extractedValue,
    correctedValue: correctedValue.present
        ? correctedValue.value
        : this.correctedValue,
    confidence: confidence ?? this.confidence,
    ocrConfidence: ocrConfidence.present
        ? ocrConfidence.value
        : this.ocrConfidence,
    fieldExtractionConfidence: fieldExtractionConfidence.present
        ? fieldExtractionConfidence.value
        : this.fieldExtractionConfidence,
    extractionStatus: extractionStatus ?? this.extractionStatus,
    scriptCode: scriptCode.present ? scriptCode.value : this.scriptCode,
    bboxJson: bboxJson ?? this.bboxJson,
    originTier: originTier ?? this.originTier,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ExtractedDeclaration copyWithCompanion(ExtractedDeclarationsCompanion data) {
    return ExtractedDeclaration(
      id: data.id.present ? data.id.value : this.id,
      inspectionId: data.inspectionId.present
          ? data.inspectionId.value
          : this.inspectionId,
      ocrExtractionId: data.ocrExtractionId.present
          ? data.ocrExtractionId.value
          : this.ocrExtractionId,
      sourceImageId: data.sourceImageId.present
          ? data.sourceImageId.value
          : this.sourceImageId,
      fieldKey: data.fieldKey.present ? data.fieldKey.value : this.fieldKey,
      extractedValue: data.extractedValue.present
          ? data.extractedValue.value
          : this.extractedValue,
      correctedValue: data.correctedValue.present
          ? data.correctedValue.value
          : this.correctedValue,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      ocrConfidence: data.ocrConfidence.present
          ? data.ocrConfidence.value
          : this.ocrConfidence,
      fieldExtractionConfidence: data.fieldExtractionConfidence.present
          ? data.fieldExtractionConfidence.value
          : this.fieldExtractionConfidence,
      extractionStatus: data.extractionStatus.present
          ? data.extractionStatus.value
          : this.extractionStatus,
      scriptCode: data.scriptCode.present
          ? data.scriptCode.value
          : this.scriptCode,
      bboxJson: data.bboxJson.present ? data.bboxJson.value : this.bboxJson,
      originTier: data.originTier.present
          ? data.originTier.value
          : this.originTier,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExtractedDeclaration(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('ocrExtractionId: $ocrExtractionId, ')
          ..write('sourceImageId: $sourceImageId, ')
          ..write('fieldKey: $fieldKey, ')
          ..write('extractedValue: $extractedValue, ')
          ..write('correctedValue: $correctedValue, ')
          ..write('confidence: $confidence, ')
          ..write('ocrConfidence: $ocrConfidence, ')
          ..write('fieldExtractionConfidence: $fieldExtractionConfidence, ')
          ..write('extractionStatus: $extractionStatus, ')
          ..write('scriptCode: $scriptCode, ')
          ..write('bboxJson: $bboxJson, ')
          ..write('originTier: $originTier, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    inspectionId,
    ocrExtractionId,
    sourceImageId,
    fieldKey,
    extractedValue,
    correctedValue,
    confidence,
    ocrConfidence,
    fieldExtractionConfidence,
    extractionStatus,
    scriptCode,
    bboxJson,
    originTier,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExtractedDeclaration &&
          other.id == this.id &&
          other.inspectionId == this.inspectionId &&
          other.ocrExtractionId == this.ocrExtractionId &&
          other.sourceImageId == this.sourceImageId &&
          other.fieldKey == this.fieldKey &&
          other.extractedValue == this.extractedValue &&
          other.correctedValue == this.correctedValue &&
          other.confidence == this.confidence &&
          other.ocrConfidence == this.ocrConfidence &&
          other.fieldExtractionConfidence == this.fieldExtractionConfidence &&
          other.extractionStatus == this.extractionStatus &&
          other.scriptCode == this.scriptCode &&
          other.bboxJson == this.bboxJson &&
          other.originTier == this.originTier &&
          other.updatedAt == this.updatedAt);
}

class ExtractedDeclarationsCompanion
    extends UpdateCompanion<ExtractedDeclaration> {
  final Value<String> id;
  final Value<String> inspectionId;
  final Value<String?> ocrExtractionId;
  final Value<String?> sourceImageId;
  final Value<String> fieldKey;
  final Value<String> extractedValue;
  final Value<String?> correctedValue;
  final Value<double> confidence;
  final Value<double?> ocrConfidence;
  final Value<double?> fieldExtractionConfidence;
  final Value<String> extractionStatus;
  final Value<String?> scriptCode;
  final Value<String> bboxJson;
  final Value<String> originTier;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ExtractedDeclarationsCompanion({
    this.id = const Value.absent(),
    this.inspectionId = const Value.absent(),
    this.ocrExtractionId = const Value.absent(),
    this.sourceImageId = const Value.absent(),
    this.fieldKey = const Value.absent(),
    this.extractedValue = const Value.absent(),
    this.correctedValue = const Value.absent(),
    this.confidence = const Value.absent(),
    this.ocrConfidence = const Value.absent(),
    this.fieldExtractionConfidence = const Value.absent(),
    this.extractionStatus = const Value.absent(),
    this.scriptCode = const Value.absent(),
    this.bboxJson = const Value.absent(),
    this.originTier = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExtractedDeclarationsCompanion.insert({
    required String id,
    required String inspectionId,
    this.ocrExtractionId = const Value.absent(),
    this.sourceImageId = const Value.absent(),
    required String fieldKey,
    required String extractedValue,
    this.correctedValue = const Value.absent(),
    required double confidence,
    this.ocrConfidence = const Value.absent(),
    this.fieldExtractionConfidence = const Value.absent(),
    this.extractionStatus = const Value.absent(),
    this.scriptCode = const Value.absent(),
    required String bboxJson,
    this.originTier = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       inspectionId = Value(inspectionId),
       fieldKey = Value(fieldKey),
       extractedValue = Value(extractedValue),
       confidence = Value(confidence),
       bboxJson = Value(bboxJson),
       updatedAt = Value(updatedAt);
  static Insertable<ExtractedDeclaration> custom({
    Expression<String>? id,
    Expression<String>? inspectionId,
    Expression<String>? ocrExtractionId,
    Expression<String>? sourceImageId,
    Expression<String>? fieldKey,
    Expression<String>? extractedValue,
    Expression<String>? correctedValue,
    Expression<double>? confidence,
    Expression<double>? ocrConfidence,
    Expression<double>? fieldExtractionConfidence,
    Expression<String>? extractionStatus,
    Expression<String>? scriptCode,
    Expression<String>? bboxJson,
    Expression<String>? originTier,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspectionId != null) 'inspection_id': inspectionId,
      if (ocrExtractionId != null) 'ocr_extraction_id': ocrExtractionId,
      if (sourceImageId != null) 'source_image_id': sourceImageId,
      if (fieldKey != null) 'field_key': fieldKey,
      if (extractedValue != null) 'extracted_value': extractedValue,
      if (correctedValue != null) 'corrected_value': correctedValue,
      if (confidence != null) 'confidence': confidence,
      if (ocrConfidence != null) 'ocr_confidence': ocrConfidence,
      if (fieldExtractionConfidence != null)
        'field_extraction_confidence': fieldExtractionConfidence,
      if (extractionStatus != null) 'extraction_status': extractionStatus,
      if (scriptCode != null) 'script_code': scriptCode,
      if (bboxJson != null) 'bbox_json': bboxJson,
      if (originTier != null) 'origin_tier': originTier,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExtractedDeclarationsCompanion copyWith({
    Value<String>? id,
    Value<String>? inspectionId,
    Value<String?>? ocrExtractionId,
    Value<String?>? sourceImageId,
    Value<String>? fieldKey,
    Value<String>? extractedValue,
    Value<String?>? correctedValue,
    Value<double>? confidence,
    Value<double?>? ocrConfidence,
    Value<double?>? fieldExtractionConfidence,
    Value<String>? extractionStatus,
    Value<String?>? scriptCode,
    Value<String>? bboxJson,
    Value<String>? originTier,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ExtractedDeclarationsCompanion(
      id: id ?? this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      ocrExtractionId: ocrExtractionId ?? this.ocrExtractionId,
      sourceImageId: sourceImageId ?? this.sourceImageId,
      fieldKey: fieldKey ?? this.fieldKey,
      extractedValue: extractedValue ?? this.extractedValue,
      correctedValue: correctedValue ?? this.correctedValue,
      confidence: confidence ?? this.confidence,
      ocrConfidence: ocrConfidence ?? this.ocrConfidence,
      fieldExtractionConfidence:
          fieldExtractionConfidence ?? this.fieldExtractionConfidence,
      extractionStatus: extractionStatus ?? this.extractionStatus,
      scriptCode: scriptCode ?? this.scriptCode,
      bboxJson: bboxJson ?? this.bboxJson,
      originTier: originTier ?? this.originTier,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspectionId.present) {
      map['inspection_id'] = Variable<String>(inspectionId.value);
    }
    if (ocrExtractionId.present) {
      map['ocr_extraction_id'] = Variable<String>(ocrExtractionId.value);
    }
    if (sourceImageId.present) {
      map['source_image_id'] = Variable<String>(sourceImageId.value);
    }
    if (fieldKey.present) {
      map['field_key'] = Variable<String>(fieldKey.value);
    }
    if (extractedValue.present) {
      map['extracted_value'] = Variable<String>(extractedValue.value);
    }
    if (correctedValue.present) {
      map['corrected_value'] = Variable<String>(correctedValue.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (ocrConfidence.present) {
      map['ocr_confidence'] = Variable<double>(ocrConfidence.value);
    }
    if (fieldExtractionConfidence.present) {
      map['field_extraction_confidence'] = Variable<double>(
        fieldExtractionConfidence.value,
      );
    }
    if (extractionStatus.present) {
      map['extraction_status'] = Variable<String>(extractionStatus.value);
    }
    if (scriptCode.present) {
      map['script_code'] = Variable<String>(scriptCode.value);
    }
    if (bboxJson.present) {
      map['bbox_json'] = Variable<String>(bboxJson.value);
    }
    if (originTier.present) {
      map['origin_tier'] = Variable<String>(originTier.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExtractedDeclarationsCompanion(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('ocrExtractionId: $ocrExtractionId, ')
          ..write('sourceImageId: $sourceImageId, ')
          ..write('fieldKey: $fieldKey, ')
          ..write('extractedValue: $extractedValue, ')
          ..write('correctedValue: $correctedValue, ')
          ..write('confidence: $confidence, ')
          ..write('ocrConfidence: $ocrConfidence, ')
          ..write('fieldExtractionConfidence: $fieldExtractionConfidence, ')
          ..write('extractionStatus: $extractionStatus, ')
          ..write('scriptCode: $scriptCode, ')
          ..write('bboxJson: $bboxJson, ')
          ..write('originTier: $originTier, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InspectionSnapshotsTable extends InspectionSnapshots
    with TableInfo<$InspectionSnapshotsTable, InspectionSnapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InspectionSnapshotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionIdMeta = const VerificationMeta(
    'inspectionId',
  );
  @override
  late final GeneratedColumn<String> inspectionId = GeneratedColumn<String>(
    'inspection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES inspections (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _resolvedRuleBundleVersionMeta =
      const VerificationMeta('resolvedRuleBundleVersion');
  @override
  late final GeneratedColumn<String> resolvedRuleBundleVersion =
      GeneratedColumn<String>(
        'resolved_rule_bundle_version',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _ruleSnapshotJsonMeta = const VerificationMeta(
    'ruleSnapshotJson',
  );
  @override
  late final GeneratedColumn<String> ruleSnapshotJson = GeneratedColumn<String>(
    'rule_snapshot_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ocrSnapshotJsonMeta = const VerificationMeta(
    'ocrSnapshotJson',
  );
  @override
  late final GeneratedColumn<String> ocrSnapshotJson = GeneratedColumn<String>(
    'ocr_snapshot_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sha256HashMeta = const VerificationMeta(
    'sha256Hash',
  );
  @override
  late final GeneratedColumn<String> sha256Hash = GeneratedColumn<String>(
    'sha256_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    inspectionId,
    resolvedRuleBundleVersion,
    ruleSnapshotJson,
    ocrSnapshotJson,
    sha256Hash,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inspection_snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<InspectionSnapshot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspection_id')) {
      context.handle(
        _inspectionIdMeta,
        inspectionId.isAcceptableOrUnknown(
          data['inspection_id']!,
          _inspectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionIdMeta);
    }
    if (data.containsKey('resolved_rule_bundle_version')) {
      context.handle(
        _resolvedRuleBundleVersionMeta,
        resolvedRuleBundleVersion.isAcceptableOrUnknown(
          data['resolved_rule_bundle_version']!,
          _resolvedRuleBundleVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resolvedRuleBundleVersionMeta);
    }
    if (data.containsKey('rule_snapshot_json')) {
      context.handle(
        _ruleSnapshotJsonMeta,
        ruleSnapshotJson.isAcceptableOrUnknown(
          data['rule_snapshot_json']!,
          _ruleSnapshotJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ruleSnapshotJsonMeta);
    }
    if (data.containsKey('ocr_snapshot_json')) {
      context.handle(
        _ocrSnapshotJsonMeta,
        ocrSnapshotJson.isAcceptableOrUnknown(
          data['ocr_snapshot_json']!,
          _ocrSnapshotJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ocrSnapshotJsonMeta);
    }
    if (data.containsKey('sha256_hash')) {
      context.handle(
        _sha256HashMeta,
        sha256Hash.isAcceptableOrUnknown(data['sha256_hash']!, _sha256HashMeta),
      );
    } else if (isInserting) {
      context.missing(_sha256HashMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InspectionSnapshot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InspectionSnapshot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      inspectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspection_id'],
      )!,
      resolvedRuleBundleVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resolved_rule_bundle_version'],
      )!,
      ruleSnapshotJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rule_snapshot_json'],
      )!,
      ocrSnapshotJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ocr_snapshot_json'],
      )!,
      sha256Hash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256_hash'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $InspectionSnapshotsTable createAlias(String alias) {
    return $InspectionSnapshotsTable(attachedDatabase, alias);
  }
}

class InspectionSnapshot extends DataClass
    implements Insertable<InspectionSnapshot> {
  final String id;
  final String inspectionId;
  final String resolvedRuleBundleVersion;
  final String ruleSnapshotJson;
  final String ocrSnapshotJson;
  final String sha256Hash;
  final DateTime createdAt;
  const InspectionSnapshot({
    required this.id,
    required this.inspectionId,
    required this.resolvedRuleBundleVersion,
    required this.ruleSnapshotJson,
    required this.ocrSnapshotJson,
    required this.sha256Hash,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspection_id'] = Variable<String>(inspectionId);
    map['resolved_rule_bundle_version'] = Variable<String>(
      resolvedRuleBundleVersion,
    );
    map['rule_snapshot_json'] = Variable<String>(ruleSnapshotJson);
    map['ocr_snapshot_json'] = Variable<String>(ocrSnapshotJson);
    map['sha256_hash'] = Variable<String>(sha256Hash);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  InspectionSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return InspectionSnapshotsCompanion(
      id: Value(id),
      inspectionId: Value(inspectionId),
      resolvedRuleBundleVersion: Value(resolvedRuleBundleVersion),
      ruleSnapshotJson: Value(ruleSnapshotJson),
      ocrSnapshotJson: Value(ocrSnapshotJson),
      sha256Hash: Value(sha256Hash),
      createdAt: Value(createdAt),
    );
  }

  factory InspectionSnapshot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InspectionSnapshot(
      id: serializer.fromJson<String>(json['id']),
      inspectionId: serializer.fromJson<String>(json['inspectionId']),
      resolvedRuleBundleVersion: serializer.fromJson<String>(
        json['resolvedRuleBundleVersion'],
      ),
      ruleSnapshotJson: serializer.fromJson<String>(json['ruleSnapshotJson']),
      ocrSnapshotJson: serializer.fromJson<String>(json['ocrSnapshotJson']),
      sha256Hash: serializer.fromJson<String>(json['sha256Hash']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspectionId': serializer.toJson<String>(inspectionId),
      'resolvedRuleBundleVersion': serializer.toJson<String>(
        resolvedRuleBundleVersion,
      ),
      'ruleSnapshotJson': serializer.toJson<String>(ruleSnapshotJson),
      'ocrSnapshotJson': serializer.toJson<String>(ocrSnapshotJson),
      'sha256Hash': serializer.toJson<String>(sha256Hash),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  InspectionSnapshot copyWith({
    String? id,
    String? inspectionId,
    String? resolvedRuleBundleVersion,
    String? ruleSnapshotJson,
    String? ocrSnapshotJson,
    String? sha256Hash,
    DateTime? createdAt,
  }) => InspectionSnapshot(
    id: id ?? this.id,
    inspectionId: inspectionId ?? this.inspectionId,
    resolvedRuleBundleVersion:
        resolvedRuleBundleVersion ?? this.resolvedRuleBundleVersion,
    ruleSnapshotJson: ruleSnapshotJson ?? this.ruleSnapshotJson,
    ocrSnapshotJson: ocrSnapshotJson ?? this.ocrSnapshotJson,
    sha256Hash: sha256Hash ?? this.sha256Hash,
    createdAt: createdAt ?? this.createdAt,
  );
  InspectionSnapshot copyWithCompanion(InspectionSnapshotsCompanion data) {
    return InspectionSnapshot(
      id: data.id.present ? data.id.value : this.id,
      inspectionId: data.inspectionId.present
          ? data.inspectionId.value
          : this.inspectionId,
      resolvedRuleBundleVersion: data.resolvedRuleBundleVersion.present
          ? data.resolvedRuleBundleVersion.value
          : this.resolvedRuleBundleVersion,
      ruleSnapshotJson: data.ruleSnapshotJson.present
          ? data.ruleSnapshotJson.value
          : this.ruleSnapshotJson,
      ocrSnapshotJson: data.ocrSnapshotJson.present
          ? data.ocrSnapshotJson.value
          : this.ocrSnapshotJson,
      sha256Hash: data.sha256Hash.present
          ? data.sha256Hash.value
          : this.sha256Hash,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InspectionSnapshot(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('resolvedRuleBundleVersion: $resolvedRuleBundleVersion, ')
          ..write('ruleSnapshotJson: $ruleSnapshotJson, ')
          ..write('ocrSnapshotJson: $ocrSnapshotJson, ')
          ..write('sha256Hash: $sha256Hash, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    inspectionId,
    resolvedRuleBundleVersion,
    ruleSnapshotJson,
    ocrSnapshotJson,
    sha256Hash,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InspectionSnapshot &&
          other.id == this.id &&
          other.inspectionId == this.inspectionId &&
          other.resolvedRuleBundleVersion == this.resolvedRuleBundleVersion &&
          other.ruleSnapshotJson == this.ruleSnapshotJson &&
          other.ocrSnapshotJson == this.ocrSnapshotJson &&
          other.sha256Hash == this.sha256Hash &&
          other.createdAt == this.createdAt);
}

class InspectionSnapshotsCompanion extends UpdateCompanion<InspectionSnapshot> {
  final Value<String> id;
  final Value<String> inspectionId;
  final Value<String> resolvedRuleBundleVersion;
  final Value<String> ruleSnapshotJson;
  final Value<String> ocrSnapshotJson;
  final Value<String> sha256Hash;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const InspectionSnapshotsCompanion({
    this.id = const Value.absent(),
    this.inspectionId = const Value.absent(),
    this.resolvedRuleBundleVersion = const Value.absent(),
    this.ruleSnapshotJson = const Value.absent(),
    this.ocrSnapshotJson = const Value.absent(),
    this.sha256Hash = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InspectionSnapshotsCompanion.insert({
    required String id,
    required String inspectionId,
    required String resolvedRuleBundleVersion,
    required String ruleSnapshotJson,
    required String ocrSnapshotJson,
    required String sha256Hash,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       inspectionId = Value(inspectionId),
       resolvedRuleBundleVersion = Value(resolvedRuleBundleVersion),
       ruleSnapshotJson = Value(ruleSnapshotJson),
       ocrSnapshotJson = Value(ocrSnapshotJson),
       sha256Hash = Value(sha256Hash),
       createdAt = Value(createdAt);
  static Insertable<InspectionSnapshot> custom({
    Expression<String>? id,
    Expression<String>? inspectionId,
    Expression<String>? resolvedRuleBundleVersion,
    Expression<String>? ruleSnapshotJson,
    Expression<String>? ocrSnapshotJson,
    Expression<String>? sha256Hash,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspectionId != null) 'inspection_id': inspectionId,
      if (resolvedRuleBundleVersion != null)
        'resolved_rule_bundle_version': resolvedRuleBundleVersion,
      if (ruleSnapshotJson != null) 'rule_snapshot_json': ruleSnapshotJson,
      if (ocrSnapshotJson != null) 'ocr_snapshot_json': ocrSnapshotJson,
      if (sha256Hash != null) 'sha256_hash': sha256Hash,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InspectionSnapshotsCompanion copyWith({
    Value<String>? id,
    Value<String>? inspectionId,
    Value<String>? resolvedRuleBundleVersion,
    Value<String>? ruleSnapshotJson,
    Value<String>? ocrSnapshotJson,
    Value<String>? sha256Hash,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return InspectionSnapshotsCompanion(
      id: id ?? this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      resolvedRuleBundleVersion:
          resolvedRuleBundleVersion ?? this.resolvedRuleBundleVersion,
      ruleSnapshotJson: ruleSnapshotJson ?? this.ruleSnapshotJson,
      ocrSnapshotJson: ocrSnapshotJson ?? this.ocrSnapshotJson,
      sha256Hash: sha256Hash ?? this.sha256Hash,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspectionId.present) {
      map['inspection_id'] = Variable<String>(inspectionId.value);
    }
    if (resolvedRuleBundleVersion.present) {
      map['resolved_rule_bundle_version'] = Variable<String>(
        resolvedRuleBundleVersion.value,
      );
    }
    if (ruleSnapshotJson.present) {
      map['rule_snapshot_json'] = Variable<String>(ruleSnapshotJson.value);
    }
    if (ocrSnapshotJson.present) {
      map['ocr_snapshot_json'] = Variable<String>(ocrSnapshotJson.value);
    }
    if (sha256Hash.present) {
      map['sha256_hash'] = Variable<String>(sha256Hash.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InspectionSnapshotsCompanion(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('resolvedRuleBundleVersion: $resolvedRuleBundleVersion, ')
          ..write('ruleSnapshotJson: $ruleSnapshotJson, ')
          ..write('ocrSnapshotJson: $ocrSnapshotJson, ')
          ..write('sha256Hash: $sha256Hash, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ValidationResultsTable extends ValidationResults
    with TableInfo<$ValidationResultsTable, ValidationResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ValidationResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionIdMeta = const VerificationMeta(
    'inspectionId',
  );
  @override
  late final GeneratedColumn<String> inspectionId = GeneratedColumn<String>(
    'inspection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES inspections (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _legalRuleVersionIdMeta =
      const VerificationMeta('legalRuleVersionId');
  @override
  late final GeneratedColumn<String> legalRuleVersionId =
      GeneratedColumn<String>(
        'legal_rule_version_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES legal_rule_versions (id) ON DELETE RESTRICT',
        ),
      );
  static const VerificationMeta _declarationIdMeta = const VerificationMeta(
    'declarationId',
  );
  @override
  late final GeneratedColumn<String> declarationId = GeneratedColumn<String>(
    'declaration_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES extracted_declarations (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _explanationMeta = const VerificationMeta(
    'explanation',
  );
  @override
  late final GeneratedColumn<String> explanation = GeneratedColumn<String>(
    'explanation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceDateMeta = const VerificationMeta(
    'referenceDate',
  );
  @override
  late final GeneratedColumn<String> referenceDate = GeneratedColumn<String>(
    'reference_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _inputValuesJsonMeta = const VerificationMeta(
    'inputValuesJson',
  );
  @override
  late final GeneratedColumn<String> inputValuesJson = GeneratedColumn<String>(
    'input_values_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _evidenceRefsJsonMeta = const VerificationMeta(
    'evidenceRefsJson',
  );
  @override
  late final GeneratedColumn<String> evidenceRefsJson = GeneratedColumn<String>(
    'evidence_refs_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isReevaluationMeta = const VerificationMeta(
    'isReevaluation',
  );
  @override
  late final GeneratedColumn<bool> isReevaluation = GeneratedColumn<bool>(
    'is_reevaluation',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_reevaluation" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _evaluatedAtMeta = const VerificationMeta(
    'evaluatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> evaluatedAt = GeneratedColumn<DateTime>(
    'evaluated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    inspectionId,
    legalRuleVersionId,
    declarationId,
    status,
    explanation,
    referenceDate,
    inputValuesJson,
    evidenceRefsJson,
    isReevaluation,
    evaluatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'validation_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<ValidationResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspection_id')) {
      context.handle(
        _inspectionIdMeta,
        inspectionId.isAcceptableOrUnknown(
          data['inspection_id']!,
          _inspectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionIdMeta);
    }
    if (data.containsKey('legal_rule_version_id')) {
      context.handle(
        _legalRuleVersionIdMeta,
        legalRuleVersionId.isAcceptableOrUnknown(
          data['legal_rule_version_id']!,
          _legalRuleVersionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_legalRuleVersionIdMeta);
    }
    if (data.containsKey('declaration_id')) {
      context.handle(
        _declarationIdMeta,
        declarationId.isAcceptableOrUnknown(
          data['declaration_id']!,
          _declarationIdMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('explanation')) {
      context.handle(
        _explanationMeta,
        explanation.isAcceptableOrUnknown(
          data['explanation']!,
          _explanationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_explanationMeta);
    }
    if (data.containsKey('reference_date')) {
      context.handle(
        _referenceDateMeta,
        referenceDate.isAcceptableOrUnknown(
          data['reference_date']!,
          _referenceDateMeta,
        ),
      );
    }
    if (data.containsKey('input_values_json')) {
      context.handle(
        _inputValuesJsonMeta,
        inputValuesJson.isAcceptableOrUnknown(
          data['input_values_json']!,
          _inputValuesJsonMeta,
        ),
      );
    }
    if (data.containsKey('evidence_refs_json')) {
      context.handle(
        _evidenceRefsJsonMeta,
        evidenceRefsJson.isAcceptableOrUnknown(
          data['evidence_refs_json']!,
          _evidenceRefsJsonMeta,
        ),
      );
    }
    if (data.containsKey('is_reevaluation')) {
      context.handle(
        _isReevaluationMeta,
        isReevaluation.isAcceptableOrUnknown(
          data['is_reevaluation']!,
          _isReevaluationMeta,
        ),
      );
    }
    if (data.containsKey('evaluated_at')) {
      context.handle(
        _evaluatedAtMeta,
        evaluatedAt.isAcceptableOrUnknown(
          data['evaluated_at']!,
          _evaluatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_evaluatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ValidationResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ValidationResult(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      inspectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspection_id'],
      )!,
      legalRuleVersionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}legal_rule_version_id'],
      )!,
      declarationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}declaration_id'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      explanation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation'],
      )!,
      referenceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_date'],
      ),
      inputValuesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}input_values_json'],
      ),
      evidenceRefsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evidence_refs_json'],
      ),
      isReevaluation: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_reevaluation'],
      )!,
      evaluatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}evaluated_at'],
      )!,
    );
  }

  @override
  $ValidationResultsTable createAlias(String alias) {
    return $ValidationResultsTable(attachedDatabase, alias);
  }
}

class ValidationResult extends DataClass
    implements Insertable<ValidationResult> {
  final String id;
  final String inspectionId;
  final String legalRuleVersionId;
  final String? declarationId;
  final String status;
  final String explanation;
  final String? referenceDate;
  final String? inputValuesJson;
  final String? evidenceRefsJson;
  final bool isReevaluation;
  final DateTime evaluatedAt;
  const ValidationResult({
    required this.id,
    required this.inspectionId,
    required this.legalRuleVersionId,
    this.declarationId,
    required this.status,
    required this.explanation,
    this.referenceDate,
    this.inputValuesJson,
    this.evidenceRefsJson,
    required this.isReevaluation,
    required this.evaluatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspection_id'] = Variable<String>(inspectionId);
    map['legal_rule_version_id'] = Variable<String>(legalRuleVersionId);
    if (!nullToAbsent || declarationId != null) {
      map['declaration_id'] = Variable<String>(declarationId);
    }
    map['status'] = Variable<String>(status);
    map['explanation'] = Variable<String>(explanation);
    if (!nullToAbsent || referenceDate != null) {
      map['reference_date'] = Variable<String>(referenceDate);
    }
    if (!nullToAbsent || inputValuesJson != null) {
      map['input_values_json'] = Variable<String>(inputValuesJson);
    }
    if (!nullToAbsent || evidenceRefsJson != null) {
      map['evidence_refs_json'] = Variable<String>(evidenceRefsJson);
    }
    map['is_reevaluation'] = Variable<bool>(isReevaluation);
    map['evaluated_at'] = Variable<DateTime>(evaluatedAt);
    return map;
  }

  ValidationResultsCompanion toCompanion(bool nullToAbsent) {
    return ValidationResultsCompanion(
      id: Value(id),
      inspectionId: Value(inspectionId),
      legalRuleVersionId: Value(legalRuleVersionId),
      declarationId: declarationId == null && nullToAbsent
          ? const Value.absent()
          : Value(declarationId),
      status: Value(status),
      explanation: Value(explanation),
      referenceDate: referenceDate == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceDate),
      inputValuesJson: inputValuesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(inputValuesJson),
      evidenceRefsJson: evidenceRefsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(evidenceRefsJson),
      isReevaluation: Value(isReevaluation),
      evaluatedAt: Value(evaluatedAt),
    );
  }

  factory ValidationResult.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ValidationResult(
      id: serializer.fromJson<String>(json['id']),
      inspectionId: serializer.fromJson<String>(json['inspectionId']),
      legalRuleVersionId: serializer.fromJson<String>(
        json['legalRuleVersionId'],
      ),
      declarationId: serializer.fromJson<String?>(json['declarationId']),
      status: serializer.fromJson<String>(json['status']),
      explanation: serializer.fromJson<String>(json['explanation']),
      referenceDate: serializer.fromJson<String?>(json['referenceDate']),
      inputValuesJson: serializer.fromJson<String?>(json['inputValuesJson']),
      evidenceRefsJson: serializer.fromJson<String?>(json['evidenceRefsJson']),
      isReevaluation: serializer.fromJson<bool>(json['isReevaluation']),
      evaluatedAt: serializer.fromJson<DateTime>(json['evaluatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspectionId': serializer.toJson<String>(inspectionId),
      'legalRuleVersionId': serializer.toJson<String>(legalRuleVersionId),
      'declarationId': serializer.toJson<String?>(declarationId),
      'status': serializer.toJson<String>(status),
      'explanation': serializer.toJson<String>(explanation),
      'referenceDate': serializer.toJson<String?>(referenceDate),
      'inputValuesJson': serializer.toJson<String?>(inputValuesJson),
      'evidenceRefsJson': serializer.toJson<String?>(evidenceRefsJson),
      'isReevaluation': serializer.toJson<bool>(isReevaluation),
      'evaluatedAt': serializer.toJson<DateTime>(evaluatedAt),
    };
  }

  ValidationResult copyWith({
    String? id,
    String? inspectionId,
    String? legalRuleVersionId,
    Value<String?> declarationId = const Value.absent(),
    String? status,
    String? explanation,
    Value<String?> referenceDate = const Value.absent(),
    Value<String?> inputValuesJson = const Value.absent(),
    Value<String?> evidenceRefsJson = const Value.absent(),
    bool? isReevaluation,
    DateTime? evaluatedAt,
  }) => ValidationResult(
    id: id ?? this.id,
    inspectionId: inspectionId ?? this.inspectionId,
    legalRuleVersionId: legalRuleVersionId ?? this.legalRuleVersionId,
    declarationId: declarationId.present
        ? declarationId.value
        : this.declarationId,
    status: status ?? this.status,
    explanation: explanation ?? this.explanation,
    referenceDate: referenceDate.present
        ? referenceDate.value
        : this.referenceDate,
    inputValuesJson: inputValuesJson.present
        ? inputValuesJson.value
        : this.inputValuesJson,
    evidenceRefsJson: evidenceRefsJson.present
        ? evidenceRefsJson.value
        : this.evidenceRefsJson,
    isReevaluation: isReevaluation ?? this.isReevaluation,
    evaluatedAt: evaluatedAt ?? this.evaluatedAt,
  );
  ValidationResult copyWithCompanion(ValidationResultsCompanion data) {
    return ValidationResult(
      id: data.id.present ? data.id.value : this.id,
      inspectionId: data.inspectionId.present
          ? data.inspectionId.value
          : this.inspectionId,
      legalRuleVersionId: data.legalRuleVersionId.present
          ? data.legalRuleVersionId.value
          : this.legalRuleVersionId,
      declarationId: data.declarationId.present
          ? data.declarationId.value
          : this.declarationId,
      status: data.status.present ? data.status.value : this.status,
      explanation: data.explanation.present
          ? data.explanation.value
          : this.explanation,
      referenceDate: data.referenceDate.present
          ? data.referenceDate.value
          : this.referenceDate,
      inputValuesJson: data.inputValuesJson.present
          ? data.inputValuesJson.value
          : this.inputValuesJson,
      evidenceRefsJson: data.evidenceRefsJson.present
          ? data.evidenceRefsJson.value
          : this.evidenceRefsJson,
      isReevaluation: data.isReevaluation.present
          ? data.isReevaluation.value
          : this.isReevaluation,
      evaluatedAt: data.evaluatedAt.present
          ? data.evaluatedAt.value
          : this.evaluatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ValidationResult(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('legalRuleVersionId: $legalRuleVersionId, ')
          ..write('declarationId: $declarationId, ')
          ..write('status: $status, ')
          ..write('explanation: $explanation, ')
          ..write('referenceDate: $referenceDate, ')
          ..write('inputValuesJson: $inputValuesJson, ')
          ..write('evidenceRefsJson: $evidenceRefsJson, ')
          ..write('isReevaluation: $isReevaluation, ')
          ..write('evaluatedAt: $evaluatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    inspectionId,
    legalRuleVersionId,
    declarationId,
    status,
    explanation,
    referenceDate,
    inputValuesJson,
    evidenceRefsJson,
    isReevaluation,
    evaluatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ValidationResult &&
          other.id == this.id &&
          other.inspectionId == this.inspectionId &&
          other.legalRuleVersionId == this.legalRuleVersionId &&
          other.declarationId == this.declarationId &&
          other.status == this.status &&
          other.explanation == this.explanation &&
          other.referenceDate == this.referenceDate &&
          other.inputValuesJson == this.inputValuesJson &&
          other.evidenceRefsJson == this.evidenceRefsJson &&
          other.isReevaluation == this.isReevaluation &&
          other.evaluatedAt == this.evaluatedAt);
}

class ValidationResultsCompanion extends UpdateCompanion<ValidationResult> {
  final Value<String> id;
  final Value<String> inspectionId;
  final Value<String> legalRuleVersionId;
  final Value<String?> declarationId;
  final Value<String> status;
  final Value<String> explanation;
  final Value<String?> referenceDate;
  final Value<String?> inputValuesJson;
  final Value<String?> evidenceRefsJson;
  final Value<bool> isReevaluation;
  final Value<DateTime> evaluatedAt;
  final Value<int> rowid;
  const ValidationResultsCompanion({
    this.id = const Value.absent(),
    this.inspectionId = const Value.absent(),
    this.legalRuleVersionId = const Value.absent(),
    this.declarationId = const Value.absent(),
    this.status = const Value.absent(),
    this.explanation = const Value.absent(),
    this.referenceDate = const Value.absent(),
    this.inputValuesJson = const Value.absent(),
    this.evidenceRefsJson = const Value.absent(),
    this.isReevaluation = const Value.absent(),
    this.evaluatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ValidationResultsCompanion.insert({
    required String id,
    required String inspectionId,
    required String legalRuleVersionId,
    this.declarationId = const Value.absent(),
    required String status,
    required String explanation,
    this.referenceDate = const Value.absent(),
    this.inputValuesJson = const Value.absent(),
    this.evidenceRefsJson = const Value.absent(),
    this.isReevaluation = const Value.absent(),
    required DateTime evaluatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       inspectionId = Value(inspectionId),
       legalRuleVersionId = Value(legalRuleVersionId),
       status = Value(status),
       explanation = Value(explanation),
       evaluatedAt = Value(evaluatedAt);
  static Insertable<ValidationResult> custom({
    Expression<String>? id,
    Expression<String>? inspectionId,
    Expression<String>? legalRuleVersionId,
    Expression<String>? declarationId,
    Expression<String>? status,
    Expression<String>? explanation,
    Expression<String>? referenceDate,
    Expression<String>? inputValuesJson,
    Expression<String>? evidenceRefsJson,
    Expression<bool>? isReevaluation,
    Expression<DateTime>? evaluatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspectionId != null) 'inspection_id': inspectionId,
      if (legalRuleVersionId != null)
        'legal_rule_version_id': legalRuleVersionId,
      if (declarationId != null) 'declaration_id': declarationId,
      if (status != null) 'status': status,
      if (explanation != null) 'explanation': explanation,
      if (referenceDate != null) 'reference_date': referenceDate,
      if (inputValuesJson != null) 'input_values_json': inputValuesJson,
      if (evidenceRefsJson != null) 'evidence_refs_json': evidenceRefsJson,
      if (isReevaluation != null) 'is_reevaluation': isReevaluation,
      if (evaluatedAt != null) 'evaluated_at': evaluatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ValidationResultsCompanion copyWith({
    Value<String>? id,
    Value<String>? inspectionId,
    Value<String>? legalRuleVersionId,
    Value<String?>? declarationId,
    Value<String>? status,
    Value<String>? explanation,
    Value<String?>? referenceDate,
    Value<String?>? inputValuesJson,
    Value<String?>? evidenceRefsJson,
    Value<bool>? isReevaluation,
    Value<DateTime>? evaluatedAt,
    Value<int>? rowid,
  }) {
    return ValidationResultsCompanion(
      id: id ?? this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      legalRuleVersionId: legalRuleVersionId ?? this.legalRuleVersionId,
      declarationId: declarationId ?? this.declarationId,
      status: status ?? this.status,
      explanation: explanation ?? this.explanation,
      referenceDate: referenceDate ?? this.referenceDate,
      inputValuesJson: inputValuesJson ?? this.inputValuesJson,
      evidenceRefsJson: evidenceRefsJson ?? this.evidenceRefsJson,
      isReevaluation: isReevaluation ?? this.isReevaluation,
      evaluatedAt: evaluatedAt ?? this.evaluatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspectionId.present) {
      map['inspection_id'] = Variable<String>(inspectionId.value);
    }
    if (legalRuleVersionId.present) {
      map['legal_rule_version_id'] = Variable<String>(legalRuleVersionId.value);
    }
    if (declarationId.present) {
      map['declaration_id'] = Variable<String>(declarationId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (explanation.present) {
      map['explanation'] = Variable<String>(explanation.value);
    }
    if (referenceDate.present) {
      map['reference_date'] = Variable<String>(referenceDate.value);
    }
    if (inputValuesJson.present) {
      map['input_values_json'] = Variable<String>(inputValuesJson.value);
    }
    if (evidenceRefsJson.present) {
      map['evidence_refs_json'] = Variable<String>(evidenceRefsJson.value);
    }
    if (isReevaluation.present) {
      map['is_reevaluation'] = Variable<bool>(isReevaluation.value);
    }
    if (evaluatedAt.present) {
      map['evaluated_at'] = Variable<DateTime>(evaluatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ValidationResultsCompanion(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('legalRuleVersionId: $legalRuleVersionId, ')
          ..write('declarationId: $declarationId, ')
          ..write('status: $status, ')
          ..write('explanation: $explanation, ')
          ..write('referenceDate: $referenceDate, ')
          ..write('inputValuesJson: $inputValuesJson, ')
          ..write('evidenceRefsJson: $evidenceRefsJson, ')
          ..write('isReevaluation: $isReevaluation, ')
          ..write('evaluatedAt: $evaluatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ViolationsTable extends Violations
    with TableInfo<$ViolationsTable, Violation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ViolationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionIdMeta = const VerificationMeta(
    'inspectionId',
  );
  @override
  late final GeneratedColumn<String> inspectionId = GeneratedColumn<String>(
    'inspection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES inspections (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _validationResultIdMeta =
      const VerificationMeta('validationResultId');
  @override
  late final GeneratedColumn<String> validationResultId =
      GeneratedColumn<String>(
        'validation_result_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES validation_results (id) ON DELETE CASCADE',
        ),
      );
  static const VerificationMeta _ruleCodeMeta = const VerificationMeta(
    'ruleCode',
  );
  @override
  late final GeneratedColumn<String> ruleCode = GeneratedColumn<String>(
    'rule_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _confirmedByInspectorMeta =
      const VerificationMeta('confirmedByInspector');
  @override
  late final GeneratedColumn<bool> confirmedByInspector = GeneratedColumn<bool>(
    'confirmed_by_inspector',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("confirmed_by_inspector" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    inspectionId,
    validationResultId,
    ruleCode,
    severity,
    confirmedByInspector,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'violations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Violation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspection_id')) {
      context.handle(
        _inspectionIdMeta,
        inspectionId.isAcceptableOrUnknown(
          data['inspection_id']!,
          _inspectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionIdMeta);
    }
    if (data.containsKey('validation_result_id')) {
      context.handle(
        _validationResultIdMeta,
        validationResultId.isAcceptableOrUnknown(
          data['validation_result_id']!,
          _validationResultIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_validationResultIdMeta);
    }
    if (data.containsKey('rule_code')) {
      context.handle(
        _ruleCodeMeta,
        ruleCode.isAcceptableOrUnknown(data['rule_code']!, _ruleCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_ruleCodeMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    } else if (isInserting) {
      context.missing(_severityMeta);
    }
    if (data.containsKey('confirmed_by_inspector')) {
      context.handle(
        _confirmedByInspectorMeta,
        confirmedByInspector.isAcceptableOrUnknown(
          data['confirmed_by_inspector']!,
          _confirmedByInspectorMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Violation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Violation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      inspectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspection_id'],
      )!,
      validationResultId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}validation_result_id'],
      )!,
      ruleCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rule_code'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severity'],
      )!,
      confirmedByInspector: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}confirmed_by_inspector'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ViolationsTable createAlias(String alias) {
    return $ViolationsTable(attachedDatabase, alias);
  }
}

class Violation extends DataClass implements Insertable<Violation> {
  final String id;
  final String inspectionId;
  final String validationResultId;
  final String ruleCode;
  final String severity;
  final bool confirmedByInspector;
  final DateTime createdAt;
  const Violation({
    required this.id,
    required this.inspectionId,
    required this.validationResultId,
    required this.ruleCode,
    required this.severity,
    required this.confirmedByInspector,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspection_id'] = Variable<String>(inspectionId);
    map['validation_result_id'] = Variable<String>(validationResultId);
    map['rule_code'] = Variable<String>(ruleCode);
    map['severity'] = Variable<String>(severity);
    map['confirmed_by_inspector'] = Variable<bool>(confirmedByInspector);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ViolationsCompanion toCompanion(bool nullToAbsent) {
    return ViolationsCompanion(
      id: Value(id),
      inspectionId: Value(inspectionId),
      validationResultId: Value(validationResultId),
      ruleCode: Value(ruleCode),
      severity: Value(severity),
      confirmedByInspector: Value(confirmedByInspector),
      createdAt: Value(createdAt),
    );
  }

  factory Violation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Violation(
      id: serializer.fromJson<String>(json['id']),
      inspectionId: serializer.fromJson<String>(json['inspectionId']),
      validationResultId: serializer.fromJson<String>(
        json['validationResultId'],
      ),
      ruleCode: serializer.fromJson<String>(json['ruleCode']),
      severity: serializer.fromJson<String>(json['severity']),
      confirmedByInspector: serializer.fromJson<bool>(
        json['confirmedByInspector'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspectionId': serializer.toJson<String>(inspectionId),
      'validationResultId': serializer.toJson<String>(validationResultId),
      'ruleCode': serializer.toJson<String>(ruleCode),
      'severity': serializer.toJson<String>(severity),
      'confirmedByInspector': serializer.toJson<bool>(confirmedByInspector),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Violation copyWith({
    String? id,
    String? inspectionId,
    String? validationResultId,
    String? ruleCode,
    String? severity,
    bool? confirmedByInspector,
    DateTime? createdAt,
  }) => Violation(
    id: id ?? this.id,
    inspectionId: inspectionId ?? this.inspectionId,
    validationResultId: validationResultId ?? this.validationResultId,
    ruleCode: ruleCode ?? this.ruleCode,
    severity: severity ?? this.severity,
    confirmedByInspector: confirmedByInspector ?? this.confirmedByInspector,
    createdAt: createdAt ?? this.createdAt,
  );
  Violation copyWithCompanion(ViolationsCompanion data) {
    return Violation(
      id: data.id.present ? data.id.value : this.id,
      inspectionId: data.inspectionId.present
          ? data.inspectionId.value
          : this.inspectionId,
      validationResultId: data.validationResultId.present
          ? data.validationResultId.value
          : this.validationResultId,
      ruleCode: data.ruleCode.present ? data.ruleCode.value : this.ruleCode,
      severity: data.severity.present ? data.severity.value : this.severity,
      confirmedByInspector: data.confirmedByInspector.present
          ? data.confirmedByInspector.value
          : this.confirmedByInspector,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Violation(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('validationResultId: $validationResultId, ')
          ..write('ruleCode: $ruleCode, ')
          ..write('severity: $severity, ')
          ..write('confirmedByInspector: $confirmedByInspector, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    inspectionId,
    validationResultId,
    ruleCode,
    severity,
    confirmedByInspector,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Violation &&
          other.id == this.id &&
          other.inspectionId == this.inspectionId &&
          other.validationResultId == this.validationResultId &&
          other.ruleCode == this.ruleCode &&
          other.severity == this.severity &&
          other.confirmedByInspector == this.confirmedByInspector &&
          other.createdAt == this.createdAt);
}

class ViolationsCompanion extends UpdateCompanion<Violation> {
  final Value<String> id;
  final Value<String> inspectionId;
  final Value<String> validationResultId;
  final Value<String> ruleCode;
  final Value<String> severity;
  final Value<bool> confirmedByInspector;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ViolationsCompanion({
    this.id = const Value.absent(),
    this.inspectionId = const Value.absent(),
    this.validationResultId = const Value.absent(),
    this.ruleCode = const Value.absent(),
    this.severity = const Value.absent(),
    this.confirmedByInspector = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ViolationsCompanion.insert({
    required String id,
    required String inspectionId,
    required String validationResultId,
    required String ruleCode,
    required String severity,
    this.confirmedByInspector = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       inspectionId = Value(inspectionId),
       validationResultId = Value(validationResultId),
       ruleCode = Value(ruleCode),
       severity = Value(severity),
       createdAt = Value(createdAt);
  static Insertable<Violation> custom({
    Expression<String>? id,
    Expression<String>? inspectionId,
    Expression<String>? validationResultId,
    Expression<String>? ruleCode,
    Expression<String>? severity,
    Expression<bool>? confirmedByInspector,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspectionId != null) 'inspection_id': inspectionId,
      if (validationResultId != null)
        'validation_result_id': validationResultId,
      if (ruleCode != null) 'rule_code': ruleCode,
      if (severity != null) 'severity': severity,
      if (confirmedByInspector != null)
        'confirmed_by_inspector': confirmedByInspector,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ViolationsCompanion copyWith({
    Value<String>? id,
    Value<String>? inspectionId,
    Value<String>? validationResultId,
    Value<String>? ruleCode,
    Value<String>? severity,
    Value<bool>? confirmedByInspector,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ViolationsCompanion(
      id: id ?? this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      validationResultId: validationResultId ?? this.validationResultId,
      ruleCode: ruleCode ?? this.ruleCode,
      severity: severity ?? this.severity,
      confirmedByInspector: confirmedByInspector ?? this.confirmedByInspector,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspectionId.present) {
      map['inspection_id'] = Variable<String>(inspectionId.value);
    }
    if (validationResultId.present) {
      map['validation_result_id'] = Variable<String>(validationResultId.value);
    }
    if (ruleCode.present) {
      map['rule_code'] = Variable<String>(ruleCode.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (confirmedByInspector.present) {
      map['confirmed_by_inspector'] = Variable<bool>(
        confirmedByInspector.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ViolationsCompanion(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('validationResultId: $validationResultId, ')
          ..write('ruleCode: $ruleCode, ')
          ..write('severity: $severity, ')
          ..write('confirmedByInspector: $confirmedByInspector, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InspectorReviewsTable extends InspectorReviews
    with TableInfo<$InspectorReviewsTable, InspectorReview> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InspectorReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionIdMeta = const VerificationMeta(
    'inspectionId',
  );
  @override
  late final GeneratedColumn<String> inspectionId = GeneratedColumn<String>(
    'inspection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES inspections (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _violationIdMeta = const VerificationMeta(
    'violationId',
  );
  @override
  late final GeneratedColumn<String> violationId = GeneratedColumn<String>(
    'violation_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES violations (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _inspectorIdMeta = const VerificationMeta(
    'inspectorId',
  );
  @override
  late final GeneratedColumn<String> inspectorId = GeneratedColumn<String>(
    'inspector_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _decisionMeta = const VerificationMeta(
    'decision',
  );
  @override
  late final GeneratedColumn<String> decision = GeneratedColumn<String>(
    'decision',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _previousStatusMeta = const VerificationMeta(
    'previousStatus',
  );
  @override
  late final GeneratedColumn<String> previousStatus = GeneratedColumn<String>(
    'previous_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _newStatusMeta = const VerificationMeta(
    'newStatus',
  );
  @override
  late final GeneratedColumn<String> newStatus = GeneratedColumn<String>(
    'new_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rationaleMeta = const VerificationMeta(
    'rationale',
  );
  @override
  late final GeneratedColumn<String> rationale = GeneratedColumn<String>(
    'rationale',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reviewedAtMeta = const VerificationMeta(
    'reviewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> reviewedAt = GeneratedColumn<DateTime>(
    'reviewed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    inspectionId,
    violationId,
    inspectorId,
    decision,
    previousStatus,
    newStatus,
    rationale,
    reviewedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inspector_reviews';
  @override
  VerificationContext validateIntegrity(
    Insertable<InspectorReview> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspection_id')) {
      context.handle(
        _inspectionIdMeta,
        inspectionId.isAcceptableOrUnknown(
          data['inspection_id']!,
          _inspectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionIdMeta);
    }
    if (data.containsKey('violation_id')) {
      context.handle(
        _violationIdMeta,
        violationId.isAcceptableOrUnknown(
          data['violation_id']!,
          _violationIdMeta,
        ),
      );
    }
    if (data.containsKey('inspector_id')) {
      context.handle(
        _inspectorIdMeta,
        inspectorId.isAcceptableOrUnknown(
          data['inspector_id']!,
          _inspectorIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectorIdMeta);
    }
    if (data.containsKey('decision')) {
      context.handle(
        _decisionMeta,
        decision.isAcceptableOrUnknown(data['decision']!, _decisionMeta),
      );
    } else if (isInserting) {
      context.missing(_decisionMeta);
    }
    if (data.containsKey('previous_status')) {
      context.handle(
        _previousStatusMeta,
        previousStatus.isAcceptableOrUnknown(
          data['previous_status']!,
          _previousStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_previousStatusMeta);
    }
    if (data.containsKey('new_status')) {
      context.handle(
        _newStatusMeta,
        newStatus.isAcceptableOrUnknown(data['new_status']!, _newStatusMeta),
      );
    } else if (isInserting) {
      context.missing(_newStatusMeta);
    }
    if (data.containsKey('rationale')) {
      context.handle(
        _rationaleMeta,
        rationale.isAcceptableOrUnknown(data['rationale']!, _rationaleMeta),
      );
    } else if (isInserting) {
      context.missing(_rationaleMeta);
    }
    if (data.containsKey('reviewed_at')) {
      context.handle(
        _reviewedAtMeta,
        reviewedAt.isAcceptableOrUnknown(data['reviewed_at']!, _reviewedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_reviewedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InspectorReview map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InspectorReview(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      inspectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspection_id'],
      )!,
      violationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}violation_id'],
      ),
      inspectorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspector_id'],
      )!,
      decision: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}decision'],
      )!,
      previousStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_status'],
      )!,
      newStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_status'],
      )!,
      rationale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rationale'],
      )!,
      reviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reviewed_at'],
      )!,
    );
  }

  @override
  $InspectorReviewsTable createAlias(String alias) {
    return $InspectorReviewsTable(attachedDatabase, alias);
  }
}

class InspectorReview extends DataClass implements Insertable<InspectorReview> {
  final String id;
  final String inspectionId;
  final String? violationId;
  final String inspectorId;
  final String decision;
  final String previousStatus;
  final String newStatus;
  final String rationale;
  final DateTime reviewedAt;
  const InspectorReview({
    required this.id,
    required this.inspectionId,
    this.violationId,
    required this.inspectorId,
    required this.decision,
    required this.previousStatus,
    required this.newStatus,
    required this.rationale,
    required this.reviewedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspection_id'] = Variable<String>(inspectionId);
    if (!nullToAbsent || violationId != null) {
      map['violation_id'] = Variable<String>(violationId);
    }
    map['inspector_id'] = Variable<String>(inspectorId);
    map['decision'] = Variable<String>(decision);
    map['previous_status'] = Variable<String>(previousStatus);
    map['new_status'] = Variable<String>(newStatus);
    map['rationale'] = Variable<String>(rationale);
    map['reviewed_at'] = Variable<DateTime>(reviewedAt);
    return map;
  }

  InspectorReviewsCompanion toCompanion(bool nullToAbsent) {
    return InspectorReviewsCompanion(
      id: Value(id),
      inspectionId: Value(inspectionId),
      violationId: violationId == null && nullToAbsent
          ? const Value.absent()
          : Value(violationId),
      inspectorId: Value(inspectorId),
      decision: Value(decision),
      previousStatus: Value(previousStatus),
      newStatus: Value(newStatus),
      rationale: Value(rationale),
      reviewedAt: Value(reviewedAt),
    );
  }

  factory InspectorReview.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InspectorReview(
      id: serializer.fromJson<String>(json['id']),
      inspectionId: serializer.fromJson<String>(json['inspectionId']),
      violationId: serializer.fromJson<String?>(json['violationId']),
      inspectorId: serializer.fromJson<String>(json['inspectorId']),
      decision: serializer.fromJson<String>(json['decision']),
      previousStatus: serializer.fromJson<String>(json['previousStatus']),
      newStatus: serializer.fromJson<String>(json['newStatus']),
      rationale: serializer.fromJson<String>(json['rationale']),
      reviewedAt: serializer.fromJson<DateTime>(json['reviewedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspectionId': serializer.toJson<String>(inspectionId),
      'violationId': serializer.toJson<String?>(violationId),
      'inspectorId': serializer.toJson<String>(inspectorId),
      'decision': serializer.toJson<String>(decision),
      'previousStatus': serializer.toJson<String>(previousStatus),
      'newStatus': serializer.toJson<String>(newStatus),
      'rationale': serializer.toJson<String>(rationale),
      'reviewedAt': serializer.toJson<DateTime>(reviewedAt),
    };
  }

  InspectorReview copyWith({
    String? id,
    String? inspectionId,
    Value<String?> violationId = const Value.absent(),
    String? inspectorId,
    String? decision,
    String? previousStatus,
    String? newStatus,
    String? rationale,
    DateTime? reviewedAt,
  }) => InspectorReview(
    id: id ?? this.id,
    inspectionId: inspectionId ?? this.inspectionId,
    violationId: violationId.present ? violationId.value : this.violationId,
    inspectorId: inspectorId ?? this.inspectorId,
    decision: decision ?? this.decision,
    previousStatus: previousStatus ?? this.previousStatus,
    newStatus: newStatus ?? this.newStatus,
    rationale: rationale ?? this.rationale,
    reviewedAt: reviewedAt ?? this.reviewedAt,
  );
  InspectorReview copyWithCompanion(InspectorReviewsCompanion data) {
    return InspectorReview(
      id: data.id.present ? data.id.value : this.id,
      inspectionId: data.inspectionId.present
          ? data.inspectionId.value
          : this.inspectionId,
      violationId: data.violationId.present
          ? data.violationId.value
          : this.violationId,
      inspectorId: data.inspectorId.present
          ? data.inspectorId.value
          : this.inspectorId,
      decision: data.decision.present ? data.decision.value : this.decision,
      previousStatus: data.previousStatus.present
          ? data.previousStatus.value
          : this.previousStatus,
      newStatus: data.newStatus.present ? data.newStatus.value : this.newStatus,
      rationale: data.rationale.present ? data.rationale.value : this.rationale,
      reviewedAt: data.reviewedAt.present
          ? data.reviewedAt.value
          : this.reviewedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InspectorReview(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('violationId: $violationId, ')
          ..write('inspectorId: $inspectorId, ')
          ..write('decision: $decision, ')
          ..write('previousStatus: $previousStatus, ')
          ..write('newStatus: $newStatus, ')
          ..write('rationale: $rationale, ')
          ..write('reviewedAt: $reviewedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    inspectionId,
    violationId,
    inspectorId,
    decision,
    previousStatus,
    newStatus,
    rationale,
    reviewedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InspectorReview &&
          other.id == this.id &&
          other.inspectionId == this.inspectionId &&
          other.violationId == this.violationId &&
          other.inspectorId == this.inspectorId &&
          other.decision == this.decision &&
          other.previousStatus == this.previousStatus &&
          other.newStatus == this.newStatus &&
          other.rationale == this.rationale &&
          other.reviewedAt == this.reviewedAt);
}

class InspectorReviewsCompanion extends UpdateCompanion<InspectorReview> {
  final Value<String> id;
  final Value<String> inspectionId;
  final Value<String?> violationId;
  final Value<String> inspectorId;
  final Value<String> decision;
  final Value<String> previousStatus;
  final Value<String> newStatus;
  final Value<String> rationale;
  final Value<DateTime> reviewedAt;
  final Value<int> rowid;
  const InspectorReviewsCompanion({
    this.id = const Value.absent(),
    this.inspectionId = const Value.absent(),
    this.violationId = const Value.absent(),
    this.inspectorId = const Value.absent(),
    this.decision = const Value.absent(),
    this.previousStatus = const Value.absent(),
    this.newStatus = const Value.absent(),
    this.rationale = const Value.absent(),
    this.reviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InspectorReviewsCompanion.insert({
    required String id,
    required String inspectionId,
    this.violationId = const Value.absent(),
    required String inspectorId,
    required String decision,
    required String previousStatus,
    required String newStatus,
    required String rationale,
    required DateTime reviewedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       inspectionId = Value(inspectionId),
       inspectorId = Value(inspectorId),
       decision = Value(decision),
       previousStatus = Value(previousStatus),
       newStatus = Value(newStatus),
       rationale = Value(rationale),
       reviewedAt = Value(reviewedAt);
  static Insertable<InspectorReview> custom({
    Expression<String>? id,
    Expression<String>? inspectionId,
    Expression<String>? violationId,
    Expression<String>? inspectorId,
    Expression<String>? decision,
    Expression<String>? previousStatus,
    Expression<String>? newStatus,
    Expression<String>? rationale,
    Expression<DateTime>? reviewedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspectionId != null) 'inspection_id': inspectionId,
      if (violationId != null) 'violation_id': violationId,
      if (inspectorId != null) 'inspector_id': inspectorId,
      if (decision != null) 'decision': decision,
      if (previousStatus != null) 'previous_status': previousStatus,
      if (newStatus != null) 'new_status': newStatus,
      if (rationale != null) 'rationale': rationale,
      if (reviewedAt != null) 'reviewed_at': reviewedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InspectorReviewsCompanion copyWith({
    Value<String>? id,
    Value<String>? inspectionId,
    Value<String?>? violationId,
    Value<String>? inspectorId,
    Value<String>? decision,
    Value<String>? previousStatus,
    Value<String>? newStatus,
    Value<String>? rationale,
    Value<DateTime>? reviewedAt,
    Value<int>? rowid,
  }) {
    return InspectorReviewsCompanion(
      id: id ?? this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      violationId: violationId ?? this.violationId,
      inspectorId: inspectorId ?? this.inspectorId,
      decision: decision ?? this.decision,
      previousStatus: previousStatus ?? this.previousStatus,
      newStatus: newStatus ?? this.newStatus,
      rationale: rationale ?? this.rationale,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspectionId.present) {
      map['inspection_id'] = Variable<String>(inspectionId.value);
    }
    if (violationId.present) {
      map['violation_id'] = Variable<String>(violationId.value);
    }
    if (inspectorId.present) {
      map['inspector_id'] = Variable<String>(inspectorId.value);
    }
    if (decision.present) {
      map['decision'] = Variable<String>(decision.value);
    }
    if (previousStatus.present) {
      map['previous_status'] = Variable<String>(previousStatus.value);
    }
    if (newStatus.present) {
      map['new_status'] = Variable<String>(newStatus.value);
    }
    if (rationale.present) {
      map['rationale'] = Variable<String>(rationale.value);
    }
    if (reviewedAt.present) {
      map['reviewed_at'] = Variable<DateTime>(reviewedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InspectorReviewsCompanion(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('violationId: $violationId, ')
          ..write('inspectorId: $inspectorId, ')
          ..write('decision: $decision, ')
          ..write('previousStatus: $previousStatus, ')
          ..write('newStatus: $newStatus, ')
          ..write('rationale: $rationale, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeightVerificationsTable extends WeightVerifications
    with TableInfo<$WeightVerificationsTable, WeightVerification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeightVerificationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionIdMeta = const VerificationMeta(
    'inspectionId',
  );
  @override
  late final GeneratedColumn<String> inspectionId = GeneratedColumn<String>(
    'inspection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES inspections (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _declaredQtyValueMeta = const VerificationMeta(
    'declaredQtyValue',
  );
  @override
  late final GeneratedColumn<double> declaredQtyValue = GeneratedColumn<double>(
    'declared_qty_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _declaredQtyUnitMeta = const VerificationMeta(
    'declaredQtyUnit',
  );
  @override
  late final GeneratedColumn<String> declaredQtyUnit = GeneratedColumn<String>(
    'declared_qty_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measuredWeightValueMeta =
      const VerificationMeta('measuredWeightValue');
  @override
  late final GeneratedColumn<double> measuredWeightValue =
      GeneratedColumn<double>(
        'measured_weight_value',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _measuredUnitMeta = const VerificationMeta(
    'measuredUnit',
  );
  @override
  late final GeneratedColumn<String> measuredUnit = GeneratedColumn<String>(
    'measured_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scaleIdentifierMeta = const VerificationMeta(
    'scaleIdentifier',
  );
  @override
  late final GeneratedColumn<String> scaleIdentifier = GeneratedColumn<String>(
    'scale_identifier',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _evidenceImageRelPathMeta =
      const VerificationMeta('evidenceImageRelPath');
  @override
  late final GeneratedColumn<String> evidenceImageRelPath =
      GeneratedColumn<String>(
        'evidence_image_rel_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _measuredAtMeta = const VerificationMeta(
    'measuredAt',
  );
  @override
  late final GeneratedColumn<DateTime> measuredAt = GeneratedColumn<DateTime>(
    'measured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    inspectionId,
    declaredQtyValue,
    declaredQtyUnit,
    measuredWeightValue,
    measuredUnit,
    scaleIdentifier,
    evidenceImageRelPath,
    measuredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weight_verifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeightVerification> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspection_id')) {
      context.handle(
        _inspectionIdMeta,
        inspectionId.isAcceptableOrUnknown(
          data['inspection_id']!,
          _inspectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionIdMeta);
    }
    if (data.containsKey('declared_qty_value')) {
      context.handle(
        _declaredQtyValueMeta,
        declaredQtyValue.isAcceptableOrUnknown(
          data['declared_qty_value']!,
          _declaredQtyValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_declaredQtyValueMeta);
    }
    if (data.containsKey('declared_qty_unit')) {
      context.handle(
        _declaredQtyUnitMeta,
        declaredQtyUnit.isAcceptableOrUnknown(
          data['declared_qty_unit']!,
          _declaredQtyUnitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_declaredQtyUnitMeta);
    }
    if (data.containsKey('measured_weight_value')) {
      context.handle(
        _measuredWeightValueMeta,
        measuredWeightValue.isAcceptableOrUnknown(
          data['measured_weight_value']!,
          _measuredWeightValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measuredWeightValueMeta);
    }
    if (data.containsKey('measured_unit')) {
      context.handle(
        _measuredUnitMeta,
        measuredUnit.isAcceptableOrUnknown(
          data['measured_unit']!,
          _measuredUnitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measuredUnitMeta);
    }
    if (data.containsKey('scale_identifier')) {
      context.handle(
        _scaleIdentifierMeta,
        scaleIdentifier.isAcceptableOrUnknown(
          data['scale_identifier']!,
          _scaleIdentifierMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scaleIdentifierMeta);
    }
    if (data.containsKey('evidence_image_rel_path')) {
      context.handle(
        _evidenceImageRelPathMeta,
        evidenceImageRelPath.isAcceptableOrUnknown(
          data['evidence_image_rel_path']!,
          _evidenceImageRelPathMeta,
        ),
      );
    }
    if (data.containsKey('measured_at')) {
      context.handle(
        _measuredAtMeta,
        measuredAt.isAcceptableOrUnknown(data['measured_at']!, _measuredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_measuredAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeightVerification map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeightVerification(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      inspectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspection_id'],
      )!,
      declaredQtyValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}declared_qty_value'],
      )!,
      declaredQtyUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}declared_qty_unit'],
      )!,
      measuredWeightValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}measured_weight_value'],
      )!,
      measuredUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measured_unit'],
      )!,
      scaleIdentifier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scale_identifier'],
      )!,
      evidenceImageRelPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evidence_image_rel_path'],
      ),
      measuredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}measured_at'],
      )!,
    );
  }

  @override
  $WeightVerificationsTable createAlias(String alias) {
    return $WeightVerificationsTable(attachedDatabase, alias);
  }
}

class WeightVerification extends DataClass
    implements Insertable<WeightVerification> {
  final String id;
  final String inspectionId;
  final double declaredQtyValue;
  final String declaredQtyUnit;
  final double measuredWeightValue;
  final String measuredUnit;
  final String scaleIdentifier;
  final String? evidenceImageRelPath;
  final DateTime measuredAt;
  const WeightVerification({
    required this.id,
    required this.inspectionId,
    required this.declaredQtyValue,
    required this.declaredQtyUnit,
    required this.measuredWeightValue,
    required this.measuredUnit,
    required this.scaleIdentifier,
    this.evidenceImageRelPath,
    required this.measuredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspection_id'] = Variable<String>(inspectionId);
    map['declared_qty_value'] = Variable<double>(declaredQtyValue);
    map['declared_qty_unit'] = Variable<String>(declaredQtyUnit);
    map['measured_weight_value'] = Variable<double>(measuredWeightValue);
    map['measured_unit'] = Variable<String>(measuredUnit);
    map['scale_identifier'] = Variable<String>(scaleIdentifier);
    if (!nullToAbsent || evidenceImageRelPath != null) {
      map['evidence_image_rel_path'] = Variable<String>(evidenceImageRelPath);
    }
    map['measured_at'] = Variable<DateTime>(measuredAt);
    return map;
  }

  WeightVerificationsCompanion toCompanion(bool nullToAbsent) {
    return WeightVerificationsCompanion(
      id: Value(id),
      inspectionId: Value(inspectionId),
      declaredQtyValue: Value(declaredQtyValue),
      declaredQtyUnit: Value(declaredQtyUnit),
      measuredWeightValue: Value(measuredWeightValue),
      measuredUnit: Value(measuredUnit),
      scaleIdentifier: Value(scaleIdentifier),
      evidenceImageRelPath: evidenceImageRelPath == null && nullToAbsent
          ? const Value.absent()
          : Value(evidenceImageRelPath),
      measuredAt: Value(measuredAt),
    );
  }

  factory WeightVerification.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeightVerification(
      id: serializer.fromJson<String>(json['id']),
      inspectionId: serializer.fromJson<String>(json['inspectionId']),
      declaredQtyValue: serializer.fromJson<double>(json['declaredQtyValue']),
      declaredQtyUnit: serializer.fromJson<String>(json['declaredQtyUnit']),
      measuredWeightValue: serializer.fromJson<double>(
        json['measuredWeightValue'],
      ),
      measuredUnit: serializer.fromJson<String>(json['measuredUnit']),
      scaleIdentifier: serializer.fromJson<String>(json['scaleIdentifier']),
      evidenceImageRelPath: serializer.fromJson<String?>(
        json['evidenceImageRelPath'],
      ),
      measuredAt: serializer.fromJson<DateTime>(json['measuredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspectionId': serializer.toJson<String>(inspectionId),
      'declaredQtyValue': serializer.toJson<double>(declaredQtyValue),
      'declaredQtyUnit': serializer.toJson<String>(declaredQtyUnit),
      'measuredWeightValue': serializer.toJson<double>(measuredWeightValue),
      'measuredUnit': serializer.toJson<String>(measuredUnit),
      'scaleIdentifier': serializer.toJson<String>(scaleIdentifier),
      'evidenceImageRelPath': serializer.toJson<String?>(evidenceImageRelPath),
      'measuredAt': serializer.toJson<DateTime>(measuredAt),
    };
  }

  WeightVerification copyWith({
    String? id,
    String? inspectionId,
    double? declaredQtyValue,
    String? declaredQtyUnit,
    double? measuredWeightValue,
    String? measuredUnit,
    String? scaleIdentifier,
    Value<String?> evidenceImageRelPath = const Value.absent(),
    DateTime? measuredAt,
  }) => WeightVerification(
    id: id ?? this.id,
    inspectionId: inspectionId ?? this.inspectionId,
    declaredQtyValue: declaredQtyValue ?? this.declaredQtyValue,
    declaredQtyUnit: declaredQtyUnit ?? this.declaredQtyUnit,
    measuredWeightValue: measuredWeightValue ?? this.measuredWeightValue,
    measuredUnit: measuredUnit ?? this.measuredUnit,
    scaleIdentifier: scaleIdentifier ?? this.scaleIdentifier,
    evidenceImageRelPath: evidenceImageRelPath.present
        ? evidenceImageRelPath.value
        : this.evidenceImageRelPath,
    measuredAt: measuredAt ?? this.measuredAt,
  );
  WeightVerification copyWithCompanion(WeightVerificationsCompanion data) {
    return WeightVerification(
      id: data.id.present ? data.id.value : this.id,
      inspectionId: data.inspectionId.present
          ? data.inspectionId.value
          : this.inspectionId,
      declaredQtyValue: data.declaredQtyValue.present
          ? data.declaredQtyValue.value
          : this.declaredQtyValue,
      declaredQtyUnit: data.declaredQtyUnit.present
          ? data.declaredQtyUnit.value
          : this.declaredQtyUnit,
      measuredWeightValue: data.measuredWeightValue.present
          ? data.measuredWeightValue.value
          : this.measuredWeightValue,
      measuredUnit: data.measuredUnit.present
          ? data.measuredUnit.value
          : this.measuredUnit,
      scaleIdentifier: data.scaleIdentifier.present
          ? data.scaleIdentifier.value
          : this.scaleIdentifier,
      evidenceImageRelPath: data.evidenceImageRelPath.present
          ? data.evidenceImageRelPath.value
          : this.evidenceImageRelPath,
      measuredAt: data.measuredAt.present
          ? data.measuredAt.value
          : this.measuredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeightVerification(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('declaredQtyValue: $declaredQtyValue, ')
          ..write('declaredQtyUnit: $declaredQtyUnit, ')
          ..write('measuredWeightValue: $measuredWeightValue, ')
          ..write('measuredUnit: $measuredUnit, ')
          ..write('scaleIdentifier: $scaleIdentifier, ')
          ..write('evidenceImageRelPath: $evidenceImageRelPath, ')
          ..write('measuredAt: $measuredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    inspectionId,
    declaredQtyValue,
    declaredQtyUnit,
    measuredWeightValue,
    measuredUnit,
    scaleIdentifier,
    evidenceImageRelPath,
    measuredAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeightVerification &&
          other.id == this.id &&
          other.inspectionId == this.inspectionId &&
          other.declaredQtyValue == this.declaredQtyValue &&
          other.declaredQtyUnit == this.declaredQtyUnit &&
          other.measuredWeightValue == this.measuredWeightValue &&
          other.measuredUnit == this.measuredUnit &&
          other.scaleIdentifier == this.scaleIdentifier &&
          other.evidenceImageRelPath == this.evidenceImageRelPath &&
          other.measuredAt == this.measuredAt);
}

class WeightVerificationsCompanion extends UpdateCompanion<WeightVerification> {
  final Value<String> id;
  final Value<String> inspectionId;
  final Value<double> declaredQtyValue;
  final Value<String> declaredQtyUnit;
  final Value<double> measuredWeightValue;
  final Value<String> measuredUnit;
  final Value<String> scaleIdentifier;
  final Value<String?> evidenceImageRelPath;
  final Value<DateTime> measuredAt;
  final Value<int> rowid;
  const WeightVerificationsCompanion({
    this.id = const Value.absent(),
    this.inspectionId = const Value.absent(),
    this.declaredQtyValue = const Value.absent(),
    this.declaredQtyUnit = const Value.absent(),
    this.measuredWeightValue = const Value.absent(),
    this.measuredUnit = const Value.absent(),
    this.scaleIdentifier = const Value.absent(),
    this.evidenceImageRelPath = const Value.absent(),
    this.measuredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeightVerificationsCompanion.insert({
    required String id,
    required String inspectionId,
    required double declaredQtyValue,
    required String declaredQtyUnit,
    required double measuredWeightValue,
    required String measuredUnit,
    required String scaleIdentifier,
    this.evidenceImageRelPath = const Value.absent(),
    required DateTime measuredAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       inspectionId = Value(inspectionId),
       declaredQtyValue = Value(declaredQtyValue),
       declaredQtyUnit = Value(declaredQtyUnit),
       measuredWeightValue = Value(measuredWeightValue),
       measuredUnit = Value(measuredUnit),
       scaleIdentifier = Value(scaleIdentifier),
       measuredAt = Value(measuredAt);
  static Insertable<WeightVerification> custom({
    Expression<String>? id,
    Expression<String>? inspectionId,
    Expression<double>? declaredQtyValue,
    Expression<String>? declaredQtyUnit,
    Expression<double>? measuredWeightValue,
    Expression<String>? measuredUnit,
    Expression<String>? scaleIdentifier,
    Expression<String>? evidenceImageRelPath,
    Expression<DateTime>? measuredAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspectionId != null) 'inspection_id': inspectionId,
      if (declaredQtyValue != null) 'declared_qty_value': declaredQtyValue,
      if (declaredQtyUnit != null) 'declared_qty_unit': declaredQtyUnit,
      if (measuredWeightValue != null)
        'measured_weight_value': measuredWeightValue,
      if (measuredUnit != null) 'measured_unit': measuredUnit,
      if (scaleIdentifier != null) 'scale_identifier': scaleIdentifier,
      if (evidenceImageRelPath != null)
        'evidence_image_rel_path': evidenceImageRelPath,
      if (measuredAt != null) 'measured_at': measuredAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeightVerificationsCompanion copyWith({
    Value<String>? id,
    Value<String>? inspectionId,
    Value<double>? declaredQtyValue,
    Value<String>? declaredQtyUnit,
    Value<double>? measuredWeightValue,
    Value<String>? measuredUnit,
    Value<String>? scaleIdentifier,
    Value<String?>? evidenceImageRelPath,
    Value<DateTime>? measuredAt,
    Value<int>? rowid,
  }) {
    return WeightVerificationsCompanion(
      id: id ?? this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      declaredQtyValue: declaredQtyValue ?? this.declaredQtyValue,
      declaredQtyUnit: declaredQtyUnit ?? this.declaredQtyUnit,
      measuredWeightValue: measuredWeightValue ?? this.measuredWeightValue,
      measuredUnit: measuredUnit ?? this.measuredUnit,
      scaleIdentifier: scaleIdentifier ?? this.scaleIdentifier,
      evidenceImageRelPath: evidenceImageRelPath ?? this.evidenceImageRelPath,
      measuredAt: measuredAt ?? this.measuredAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspectionId.present) {
      map['inspection_id'] = Variable<String>(inspectionId.value);
    }
    if (declaredQtyValue.present) {
      map['declared_qty_value'] = Variable<double>(declaredQtyValue.value);
    }
    if (declaredQtyUnit.present) {
      map['declared_qty_unit'] = Variable<String>(declaredQtyUnit.value);
    }
    if (measuredWeightValue.present) {
      map['measured_weight_value'] = Variable<double>(
        measuredWeightValue.value,
      );
    }
    if (measuredUnit.present) {
      map['measured_unit'] = Variable<String>(measuredUnit.value);
    }
    if (scaleIdentifier.present) {
      map['scale_identifier'] = Variable<String>(scaleIdentifier.value);
    }
    if (evidenceImageRelPath.present) {
      map['evidence_image_rel_path'] = Variable<String>(
        evidenceImageRelPath.value,
      );
    }
    if (measuredAt.present) {
      map['measured_at'] = Variable<DateTime>(measuredAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeightVerificationsCompanion(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('declaredQtyValue: $declaredQtyValue, ')
          ..write('declaredQtyUnit: $declaredQtyUnit, ')
          ..write('measuredWeightValue: $measuredWeightValue, ')
          ..write('measuredUnit: $measuredUnit, ')
          ..write('scaleIdentifier: $scaleIdentifier, ')
          ..write('evidenceImageRelPath: $evidenceImageRelPath, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SellerLabelChecksTable extends SellerLabelChecks
    with TableInfo<$SellerLabelChecksTable, SellerLabelCheck> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SellerLabelChecksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sellerIdMeta = const VerificationMeta(
    'sellerId',
  );
  @override
  late final GeneratedColumn<String> sellerId = GeneratedColumn<String>(
    'seller_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _checkTypeMeta = const VerificationMeta(
    'checkType',
  );
  @override
  late final GeneratedColumn<String> checkType = GeneratedColumn<String>(
    'check_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productNameMeta = const VerificationMeta(
    'productName',
  );
  @override
  late final GeneratedColumn<String> productName = GeneratedColumn<String>(
    'product_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _preliminaryScoreMeta = const VerificationMeta(
    'preliminaryScore',
  );
  @override
  late final GeneratedColumn<double> preliminaryScore = GeneratedColumn<double>(
    'preliminary_score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _findingsJsonMeta = const VerificationMeta(
    'findingsJson',
  );
  @override
  late final GeneratedColumn<String> findingsJson = GeneratedColumn<String>(
    'findings_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _disclaimerAcknowledgedMeta =
      const VerificationMeta('disclaimerAcknowledged');
  @override
  late final GeneratedColumn<bool> disclaimerAcknowledged =
      GeneratedColumn<bool>(
        'disclaimer_acknowledged',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("disclaimer_acknowledged" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sellerId,
    checkType,
    productName,
    category,
    preliminaryScore,
    findingsJson,
    disclaimerAcknowledged,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'seller_label_checks';
  @override
  VerificationContext validateIntegrity(
    Insertable<SellerLabelCheck> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('seller_id')) {
      context.handle(
        _sellerIdMeta,
        sellerId.isAcceptableOrUnknown(data['seller_id']!, _sellerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sellerIdMeta);
    }
    if (data.containsKey('check_type')) {
      context.handle(
        _checkTypeMeta,
        checkType.isAcceptableOrUnknown(data['check_type']!, _checkTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_checkTypeMeta);
    }
    if (data.containsKey('product_name')) {
      context.handle(
        _productNameMeta,
        productName.isAcceptableOrUnknown(
          data['product_name']!,
          _productNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_productNameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('preliminary_score')) {
      context.handle(
        _preliminaryScoreMeta,
        preliminaryScore.isAcceptableOrUnknown(
          data['preliminary_score']!,
          _preliminaryScoreMeta,
        ),
      );
    }
    if (data.containsKey('findings_json')) {
      context.handle(
        _findingsJsonMeta,
        findingsJson.isAcceptableOrUnknown(
          data['findings_json']!,
          _findingsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_findingsJsonMeta);
    }
    if (data.containsKey('disclaimer_acknowledged')) {
      context.handle(
        _disclaimerAcknowledgedMeta,
        disclaimerAcknowledged.isAcceptableOrUnknown(
          data['disclaimer_acknowledged']!,
          _disclaimerAcknowledgedMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SellerLabelCheck map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SellerLabelCheck(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sellerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}seller_id'],
      )!,
      checkType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}check_type'],
      )!,
      productName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      preliminaryScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}preliminary_score'],
      ),
      findingsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}findings_json'],
      )!,
      disclaimerAcknowledged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}disclaimer_acknowledged'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SellerLabelChecksTable createAlias(String alias) {
    return $SellerLabelChecksTable(attachedDatabase, alias);
  }
}

class SellerLabelCheck extends DataClass
    implements Insertable<SellerLabelCheck> {
  final String id;
  final String sellerId;
  final String checkType;
  final String productName;
  final String category;
  final double? preliminaryScore;
  final String findingsJson;
  final bool disclaimerAcknowledged;
  final DateTime createdAt;
  const SellerLabelCheck({
    required this.id,
    required this.sellerId,
    required this.checkType,
    required this.productName,
    required this.category,
    this.preliminaryScore,
    required this.findingsJson,
    required this.disclaimerAcknowledged,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['seller_id'] = Variable<String>(sellerId);
    map['check_type'] = Variable<String>(checkType);
    map['product_name'] = Variable<String>(productName);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || preliminaryScore != null) {
      map['preliminary_score'] = Variable<double>(preliminaryScore);
    }
    map['findings_json'] = Variable<String>(findingsJson);
    map['disclaimer_acknowledged'] = Variable<bool>(disclaimerAcknowledged);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SellerLabelChecksCompanion toCompanion(bool nullToAbsent) {
    return SellerLabelChecksCompanion(
      id: Value(id),
      sellerId: Value(sellerId),
      checkType: Value(checkType),
      productName: Value(productName),
      category: Value(category),
      preliminaryScore: preliminaryScore == null && nullToAbsent
          ? const Value.absent()
          : Value(preliminaryScore),
      findingsJson: Value(findingsJson),
      disclaimerAcknowledged: Value(disclaimerAcknowledged),
      createdAt: Value(createdAt),
    );
  }

  factory SellerLabelCheck.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SellerLabelCheck(
      id: serializer.fromJson<String>(json['id']),
      sellerId: serializer.fromJson<String>(json['sellerId']),
      checkType: serializer.fromJson<String>(json['checkType']),
      productName: serializer.fromJson<String>(json['productName']),
      category: serializer.fromJson<String>(json['category']),
      preliminaryScore: serializer.fromJson<double?>(json['preliminaryScore']),
      findingsJson: serializer.fromJson<String>(json['findingsJson']),
      disclaimerAcknowledged: serializer.fromJson<bool>(
        json['disclaimerAcknowledged'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sellerId': serializer.toJson<String>(sellerId),
      'checkType': serializer.toJson<String>(checkType),
      'productName': serializer.toJson<String>(productName),
      'category': serializer.toJson<String>(category),
      'preliminaryScore': serializer.toJson<double?>(preliminaryScore),
      'findingsJson': serializer.toJson<String>(findingsJson),
      'disclaimerAcknowledged': serializer.toJson<bool>(disclaimerAcknowledged),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SellerLabelCheck copyWith({
    String? id,
    String? sellerId,
    String? checkType,
    String? productName,
    String? category,
    Value<double?> preliminaryScore = const Value.absent(),
    String? findingsJson,
    bool? disclaimerAcknowledged,
    DateTime? createdAt,
  }) => SellerLabelCheck(
    id: id ?? this.id,
    sellerId: sellerId ?? this.sellerId,
    checkType: checkType ?? this.checkType,
    productName: productName ?? this.productName,
    category: category ?? this.category,
    preliminaryScore: preliminaryScore.present
        ? preliminaryScore.value
        : this.preliminaryScore,
    findingsJson: findingsJson ?? this.findingsJson,
    disclaimerAcknowledged:
        disclaimerAcknowledged ?? this.disclaimerAcknowledged,
    createdAt: createdAt ?? this.createdAt,
  );
  SellerLabelCheck copyWithCompanion(SellerLabelChecksCompanion data) {
    return SellerLabelCheck(
      id: data.id.present ? data.id.value : this.id,
      sellerId: data.sellerId.present ? data.sellerId.value : this.sellerId,
      checkType: data.checkType.present ? data.checkType.value : this.checkType,
      productName: data.productName.present
          ? data.productName.value
          : this.productName,
      category: data.category.present ? data.category.value : this.category,
      preliminaryScore: data.preliminaryScore.present
          ? data.preliminaryScore.value
          : this.preliminaryScore,
      findingsJson: data.findingsJson.present
          ? data.findingsJson.value
          : this.findingsJson,
      disclaimerAcknowledged: data.disclaimerAcknowledged.present
          ? data.disclaimerAcknowledged.value
          : this.disclaimerAcknowledged,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SellerLabelCheck(')
          ..write('id: $id, ')
          ..write('sellerId: $sellerId, ')
          ..write('checkType: $checkType, ')
          ..write('productName: $productName, ')
          ..write('category: $category, ')
          ..write('preliminaryScore: $preliminaryScore, ')
          ..write('findingsJson: $findingsJson, ')
          ..write('disclaimerAcknowledged: $disclaimerAcknowledged, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sellerId,
    checkType,
    productName,
    category,
    preliminaryScore,
    findingsJson,
    disclaimerAcknowledged,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SellerLabelCheck &&
          other.id == this.id &&
          other.sellerId == this.sellerId &&
          other.checkType == this.checkType &&
          other.productName == this.productName &&
          other.category == this.category &&
          other.preliminaryScore == this.preliminaryScore &&
          other.findingsJson == this.findingsJson &&
          other.disclaimerAcknowledged == this.disclaimerAcknowledged &&
          other.createdAt == this.createdAt);
}

class SellerLabelChecksCompanion extends UpdateCompanion<SellerLabelCheck> {
  final Value<String> id;
  final Value<String> sellerId;
  final Value<String> checkType;
  final Value<String> productName;
  final Value<String> category;
  final Value<double?> preliminaryScore;
  final Value<String> findingsJson;
  final Value<bool> disclaimerAcknowledged;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const SellerLabelChecksCompanion({
    this.id = const Value.absent(),
    this.sellerId = const Value.absent(),
    this.checkType = const Value.absent(),
    this.productName = const Value.absent(),
    this.category = const Value.absent(),
    this.preliminaryScore = const Value.absent(),
    this.findingsJson = const Value.absent(),
    this.disclaimerAcknowledged = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SellerLabelChecksCompanion.insert({
    required String id,
    required String sellerId,
    required String checkType,
    required String productName,
    required String category,
    this.preliminaryScore = const Value.absent(),
    required String findingsJson,
    this.disclaimerAcknowledged = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sellerId = Value(sellerId),
       checkType = Value(checkType),
       productName = Value(productName),
       category = Value(category),
       findingsJson = Value(findingsJson),
       createdAt = Value(createdAt);
  static Insertable<SellerLabelCheck> custom({
    Expression<String>? id,
    Expression<String>? sellerId,
    Expression<String>? checkType,
    Expression<String>? productName,
    Expression<String>? category,
    Expression<double>? preliminaryScore,
    Expression<String>? findingsJson,
    Expression<bool>? disclaimerAcknowledged,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sellerId != null) 'seller_id': sellerId,
      if (checkType != null) 'check_type': checkType,
      if (productName != null) 'product_name': productName,
      if (category != null) 'category': category,
      if (preliminaryScore != null) 'preliminary_score': preliminaryScore,
      if (findingsJson != null) 'findings_json': findingsJson,
      if (disclaimerAcknowledged != null)
        'disclaimer_acknowledged': disclaimerAcknowledged,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SellerLabelChecksCompanion copyWith({
    Value<String>? id,
    Value<String>? sellerId,
    Value<String>? checkType,
    Value<String>? productName,
    Value<String>? category,
    Value<double?>? preliminaryScore,
    Value<String>? findingsJson,
    Value<bool>? disclaimerAcknowledged,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return SellerLabelChecksCompanion(
      id: id ?? this.id,
      sellerId: sellerId ?? this.sellerId,
      checkType: checkType ?? this.checkType,
      productName: productName ?? this.productName,
      category: category ?? this.category,
      preliminaryScore: preliminaryScore ?? this.preliminaryScore,
      findingsJson: findingsJson ?? this.findingsJson,
      disclaimerAcknowledged:
          disclaimerAcknowledged ?? this.disclaimerAcknowledged,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sellerId.present) {
      map['seller_id'] = Variable<String>(sellerId.value);
    }
    if (checkType.present) {
      map['check_type'] = Variable<String>(checkType.value);
    }
    if (productName.present) {
      map['product_name'] = Variable<String>(productName.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (preliminaryScore.present) {
      map['preliminary_score'] = Variable<double>(preliminaryScore.value);
    }
    if (findingsJson.present) {
      map['findings_json'] = Variable<String>(findingsJson.value);
    }
    if (disclaimerAcknowledged.present) {
      map['disclaimer_acknowledged'] = Variable<bool>(
        disclaimerAcknowledged.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SellerLabelChecksCompanion(')
          ..write('id: $id, ')
          ..write('sellerId: $sellerId, ')
          ..write('checkType: $checkType, ')
          ..write('productName: $productName, ')
          ..write('category: $category, ')
          ..write('preliminaryScore: $preliminaryScore, ')
          ..write('findingsJson: $findingsJson, ')
          ..write('disclaimerAcknowledged: $disclaimerAcknowledged, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OfflineSyncQueueTable extends OfflineSyncQueue
    with TableInfo<$OfflineSyncQueueTable, OfflineSyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OfflineSyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idempotencyKeyMeta = const VerificationMeta(
    'idempotencyKey',
  );
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
    'idempotency_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING'),
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _errorMessageMeta = const VerificationMeta(
    'errorMessage',
  );
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
    'error_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localCreatedAtMeta = const VerificationMeta(
    'localCreatedAt',
  );
  @override
  late final GeneratedColumn<String> localCreatedAt = GeneratedColumn<String>(
    'local_created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverSyncedAtMeta = const VerificationMeta(
    'serverSyncedAt',
  );
  @override
  late final GeneratedColumn<String> serverSyncedAt = GeneratedColumn<String>(
    'server_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idempotencyKey,
    userId,
    entityType,
    entityId,
    payloadJson,
    syncStatus,
    retryCount,
    errorMessage,
    localCreatedAt,
    serverSyncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'offline_sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<OfflineSyncQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
        _idempotencyKeyMeta,
        idempotencyKey.isAcceptableOrUnknown(
          data['idempotency_key']!,
          _idempotencyKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('error_message')) {
      context.handle(
        _errorMessageMeta,
        errorMessage.isAcceptableOrUnknown(
          data['error_message']!,
          _errorMessageMeta,
        ),
      );
    }
    if (data.containsKey('local_created_at')) {
      context.handle(
        _localCreatedAtMeta,
        localCreatedAt.isAcceptableOrUnknown(
          data['local_created_at']!,
          _localCreatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localCreatedAtMeta);
    }
    if (data.containsKey('server_synced_at')) {
      context.handle(
        _serverSyncedAtMeta,
        serverSyncedAt.isAcceptableOrUnknown(
          data['server_synced_at']!,
          _serverSyncedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OfflineSyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OfflineSyncQueueData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idempotencyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idempotency_key'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
      localCreatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_created_at'],
      )!,
      serverSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_synced_at'],
      ),
    );
  }

  @override
  $OfflineSyncQueueTable createAlias(String alias) {
    return $OfflineSyncQueueTable(attachedDatabase, alias);
  }
}

class OfflineSyncQueueData extends DataClass
    implements Insertable<OfflineSyncQueueData> {
  final String id;
  final String idempotencyKey;
  final String userId;
  final String entityType;
  final String entityId;
  final String payloadJson;
  final String syncStatus;
  final int retryCount;
  final String? errorMessage;
  final String localCreatedAt;
  final String? serverSyncedAt;
  const OfflineSyncQueueData({
    required this.id,
    required this.idempotencyKey,
    required this.userId,
    required this.entityType,
    required this.entityId,
    required this.payloadJson,
    required this.syncStatus,
    required this.retryCount,
    this.errorMessage,
    required this.localCreatedAt,
    this.serverSyncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['user_id'] = Variable<String>(userId);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['payload_json'] = Variable<String>(payloadJson);
    map['sync_status'] = Variable<String>(syncStatus);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    map['local_created_at'] = Variable<String>(localCreatedAt);
    if (!nullToAbsent || serverSyncedAt != null) {
      map['server_synced_at'] = Variable<String>(serverSyncedAt);
    }
    return map;
  }

  OfflineSyncQueueCompanion toCompanion(bool nullToAbsent) {
    return OfflineSyncQueueCompanion(
      id: Value(id),
      idempotencyKey: Value(idempotencyKey),
      userId: Value(userId),
      entityType: Value(entityType),
      entityId: Value(entityId),
      payloadJson: Value(payloadJson),
      syncStatus: Value(syncStatus),
      retryCount: Value(retryCount),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      localCreatedAt: Value(localCreatedAt),
      serverSyncedAt: serverSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverSyncedAt),
    );
  }

  factory OfflineSyncQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OfflineSyncQueueData(
      id: serializer.fromJson<String>(json['id']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      userId: serializer.fromJson<String>(json['userId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      localCreatedAt: serializer.fromJson<String>(json['localCreatedAt']),
      serverSyncedAt: serializer.fromJson<String?>(json['serverSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'userId': serializer.toJson<String>(userId),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'retryCount': serializer.toJson<int>(retryCount),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'localCreatedAt': serializer.toJson<String>(localCreatedAt),
      'serverSyncedAt': serializer.toJson<String?>(serverSyncedAt),
    };
  }

  OfflineSyncQueueData copyWith({
    String? id,
    String? idempotencyKey,
    String? userId,
    String? entityType,
    String? entityId,
    String? payloadJson,
    String? syncStatus,
    int? retryCount,
    Value<String?> errorMessage = const Value.absent(),
    String? localCreatedAt,
    Value<String?> serverSyncedAt = const Value.absent(),
  }) => OfflineSyncQueueData(
    id: id ?? this.id,
    idempotencyKey: idempotencyKey ?? this.idempotencyKey,
    userId: userId ?? this.userId,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    payloadJson: payloadJson ?? this.payloadJson,
    syncStatus: syncStatus ?? this.syncStatus,
    retryCount: retryCount ?? this.retryCount,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
    localCreatedAt: localCreatedAt ?? this.localCreatedAt,
    serverSyncedAt: serverSyncedAt.present
        ? serverSyncedAt.value
        : this.serverSyncedAt,
  );
  OfflineSyncQueueData copyWithCompanion(OfflineSyncQueueCompanion data) {
    return OfflineSyncQueueData(
      id: data.id.present ? data.id.value : this.id,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      userId: data.userId.present ? data.userId.value : this.userId,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      localCreatedAt: data.localCreatedAt.present
          ? data.localCreatedAt.value
          : this.localCreatedAt,
      serverSyncedAt: data.serverSyncedAt.present
          ? data.serverSyncedAt.value
          : this.serverSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OfflineSyncQueueData(')
          ..write('id: $id, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('userId: $userId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('retryCount: $retryCount, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('localCreatedAt: $localCreatedAt, ')
          ..write('serverSyncedAt: $serverSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idempotencyKey,
    userId,
    entityType,
    entityId,
    payloadJson,
    syncStatus,
    retryCount,
    errorMessage,
    localCreatedAt,
    serverSyncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OfflineSyncQueueData &&
          other.id == this.id &&
          other.idempotencyKey == this.idempotencyKey &&
          other.userId == this.userId &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.payloadJson == this.payloadJson &&
          other.syncStatus == this.syncStatus &&
          other.retryCount == this.retryCount &&
          other.errorMessage == this.errorMessage &&
          other.localCreatedAt == this.localCreatedAt &&
          other.serverSyncedAt == this.serverSyncedAt);
}

class OfflineSyncQueueCompanion extends UpdateCompanion<OfflineSyncQueueData> {
  final Value<String> id;
  final Value<String> idempotencyKey;
  final Value<String> userId;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> payloadJson;
  final Value<String> syncStatus;
  final Value<int> retryCount;
  final Value<String?> errorMessage;
  final Value<String> localCreatedAt;
  final Value<String?> serverSyncedAt;
  final Value<int> rowid;
  const OfflineSyncQueueCompanion({
    this.id = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.userId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.localCreatedAt = const Value.absent(),
    this.serverSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OfflineSyncQueueCompanion.insert({
    required String id,
    required String idempotencyKey,
    required String userId,
    required String entityType,
    required String entityId,
    required String payloadJson,
    this.syncStatus = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.errorMessage = const Value.absent(),
    required String localCreatedAt,
    this.serverSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       idempotencyKey = Value(idempotencyKey),
       userId = Value(userId),
       entityType = Value(entityType),
       entityId = Value(entityId),
       payloadJson = Value(payloadJson),
       localCreatedAt = Value(localCreatedAt);
  static Insertable<OfflineSyncQueueData> custom({
    Expression<String>? id,
    Expression<String>? idempotencyKey,
    Expression<String>? userId,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? payloadJson,
    Expression<String>? syncStatus,
    Expression<int>? retryCount,
    Expression<String>? errorMessage,
    Expression<String>? localCreatedAt,
    Expression<String>? serverSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (userId != null) 'user_id': userId,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (retryCount != null) 'retry_count': retryCount,
      if (errorMessage != null) 'error_message': errorMessage,
      if (localCreatedAt != null) 'local_created_at': localCreatedAt,
      if (serverSyncedAt != null) 'server_synced_at': serverSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OfflineSyncQueueCompanion copyWith({
    Value<String>? id,
    Value<String>? idempotencyKey,
    Value<String>? userId,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? payloadJson,
    Value<String>? syncStatus,
    Value<int>? retryCount,
    Value<String?>? errorMessage,
    Value<String>? localCreatedAt,
    Value<String?>? serverSyncedAt,
    Value<int>? rowid,
  }) {
    return OfflineSyncQueueCompanion(
      id: id ?? this.id,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      userId: userId ?? this.userId,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      payloadJson: payloadJson ?? this.payloadJson,
      syncStatus: syncStatus ?? this.syncStatus,
      retryCount: retryCount ?? this.retryCount,
      errorMessage: errorMessage ?? this.errorMessage,
      localCreatedAt: localCreatedAt ?? this.localCreatedAt,
      serverSyncedAt: serverSyncedAt ?? this.serverSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (localCreatedAt.present) {
      map['local_created_at'] = Variable<String>(localCreatedAt.value);
    }
    if (serverSyncedAt.present) {
      map['server_synced_at'] = Variable<String>(serverSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OfflineSyncQueueCompanion(')
          ..write('id: $id, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('userId: $userId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('retryCount: $retryCount, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('localCreatedAt: $localCreatedAt, ')
          ..write('serverSyncedAt: $serverSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actorIdMeta = const VerificationMeta(
    'actorId',
  );
  @override
  late final GeneratedColumn<String> actorId = GeneratedColumn<String>(
    'actor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _actorRoleMeta = const VerificationMeta(
    'actorRole',
  );
  @override
  late final GeneratedColumn<String> actorRole = GeneratedColumn<String>(
    'actor_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _previousStateJsonMeta = const VerificationMeta(
    'previousStateJson',
  );
  @override
  late final GeneratedColumn<String> previousStateJson =
      GeneratedColumn<String>(
        'previous_state_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _newStateJsonMeta = const VerificationMeta(
    'newStateJson',
  );
  @override
  late final GeneratedColumn<String> newStateJson = GeneratedColumn<String>(
    'new_state_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    actorId,
    actorRole,
    entityType,
    entityId,
    action,
    previousStateJson,
    newStateJson,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('actor_id')) {
      context.handle(
        _actorIdMeta,
        actorId.isAcceptableOrUnknown(data['actor_id']!, _actorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_actorIdMeta);
    }
    if (data.containsKey('actor_role')) {
      context.handle(
        _actorRoleMeta,
        actorRole.isAcceptableOrUnknown(data['actor_role']!, _actorRoleMeta),
      );
    } else if (isInserting) {
      context.missing(_actorRoleMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('previous_state_json')) {
      context.handle(
        _previousStateJsonMeta,
        previousStateJson.isAcceptableOrUnknown(
          data['previous_state_json']!,
          _previousStateJsonMeta,
        ),
      );
    }
    if (data.containsKey('new_state_json')) {
      context.handle(
        _newStateJsonMeta,
        newStateJson.isAcceptableOrUnknown(
          data['new_state_json']!,
          _newStateJsonMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      actorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_id'],
      )!,
      actorRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_role'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      previousStateJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_state_json'],
      ),
      newStateJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_state_json'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final String id;
  final String actorId;
  final String actorRole;
  final String entityType;
  final String entityId;
  final String action;
  final String? previousStateJson;
  final String? newStateJson;
  final String? note;
  final DateTime createdAt;
  const AuditLog({
    required this.id,
    required this.actorId,
    required this.actorRole,
    required this.entityType,
    required this.entityId,
    required this.action,
    this.previousStateJson,
    this.newStateJson,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['actor_id'] = Variable<String>(actorId);
    map['actor_role'] = Variable<String>(actorRole);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['action'] = Variable<String>(action);
    if (!nullToAbsent || previousStateJson != null) {
      map['previous_state_json'] = Variable<String>(previousStateJson);
    }
    if (!nullToAbsent || newStateJson != null) {
      map['new_state_json'] = Variable<String>(newStateJson);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      actorId: Value(actorId),
      actorRole: Value(actorRole),
      entityType: Value(entityType),
      entityId: Value(entityId),
      action: Value(action),
      previousStateJson: previousStateJson == null && nullToAbsent
          ? const Value.absent()
          : Value(previousStateJson),
      newStateJson: newStateJson == null && nullToAbsent
          ? const Value.absent()
          : Value(newStateJson),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory AuditLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<String>(json['id']),
      actorId: serializer.fromJson<String>(json['actorId']),
      actorRole: serializer.fromJson<String>(json['actorRole']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      action: serializer.fromJson<String>(json['action']),
      previousStateJson: serializer.fromJson<String?>(
        json['previousStateJson'],
      ),
      newStateJson: serializer.fromJson<String?>(json['newStateJson']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'actorId': serializer.toJson<String>(actorId),
      'actorRole': serializer.toJson<String>(actorRole),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'action': serializer.toJson<String>(action),
      'previousStateJson': serializer.toJson<String?>(previousStateJson),
      'newStateJson': serializer.toJson<String?>(newStateJson),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AuditLog copyWith({
    String? id,
    String? actorId,
    String? actorRole,
    String? entityType,
    String? entityId,
    String? action,
    Value<String?> previousStateJson = const Value.absent(),
    Value<String?> newStateJson = const Value.absent(),
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
  }) => AuditLog(
    id: id ?? this.id,
    actorId: actorId ?? this.actorId,
    actorRole: actorRole ?? this.actorRole,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    action: action ?? this.action,
    previousStateJson: previousStateJson.present
        ? previousStateJson.value
        : this.previousStateJson,
    newStateJson: newStateJson.present ? newStateJson.value : this.newStateJson,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      actorId: data.actorId.present ? data.actorId.value : this.actorId,
      actorRole: data.actorRole.present ? data.actorRole.value : this.actorRole,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      action: data.action.present ? data.action.value : this.action,
      previousStateJson: data.previousStateJson.present
          ? data.previousStateJson.value
          : this.previousStateJson,
      newStateJson: data.newStateJson.present
          ? data.newStateJson.value
          : this.newStateJson,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('actorId: $actorId, ')
          ..write('actorRole: $actorRole, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('previousStateJson: $previousStateJson, ')
          ..write('newStateJson: $newStateJson, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    actorId,
    actorRole,
    entityType,
    entityId,
    action,
    previousStateJson,
    newStateJson,
    note,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.actorId == this.actorId &&
          other.actorRole == this.actorRole &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.action == this.action &&
          other.previousStateJson == this.previousStateJson &&
          other.newStateJson == this.newStateJson &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<String> id;
  final Value<String> actorId;
  final Value<String> actorRole;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> action;
  final Value<String?> previousStateJson;
  final Value<String?> newStateJson;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.actorId = const Value.absent(),
    this.actorRole = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.action = const Value.absent(),
    this.previousStateJson = const Value.absent(),
    this.newStateJson = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    required String id,
    required String actorId,
    required String actorRole,
    required String entityType,
    required String entityId,
    required String action,
    this.previousStateJson = const Value.absent(),
    this.newStateJson = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       actorId = Value(actorId),
       actorRole = Value(actorRole),
       entityType = Value(entityType),
       entityId = Value(entityId),
       action = Value(action),
       createdAt = Value(createdAt);
  static Insertable<AuditLog> custom({
    Expression<String>? id,
    Expression<String>? actorId,
    Expression<String>? actorRole,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? action,
    Expression<String>? previousStateJson,
    Expression<String>? newStateJson,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (actorId != null) 'actor_id': actorId,
      if (actorRole != null) 'actor_role': actorRole,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (action != null) 'action': action,
      if (previousStateJson != null) 'previous_state_json': previousStateJson,
      if (newStateJson != null) 'new_state_json': newStateJson,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? actorId,
    Value<String>? actorRole,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? action,
    Value<String?>? previousStateJson,
    Value<String?>? newStateJson,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      actorId: actorId ?? this.actorId,
      actorRole: actorRole ?? this.actorRole,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      action: action ?? this.action,
      previousStateJson: previousStateJson ?? this.previousStateJson,
      newStateJson: newStateJson ?? this.newStateJson,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (actorId.present) {
      map['actor_id'] = Variable<String>(actorId.value);
    }
    if (actorRole.present) {
      map['actor_role'] = Variable<String>(actorRole.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (previousStateJson.present) {
      map['previous_state_json'] = Variable<String>(previousStateJson.value);
    }
    if (newStateJson.present) {
      map['new_state_json'] = Variable<String>(newStateJson.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('actorId: $actorId, ')
          ..write('actorRole: $actorRole, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('previousStateJson: $previousStateJson, ')
          ..write('newStateJson: $newStateJson, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReportRecordsTable extends ReportRecords
    with TableInfo<$ReportRecordsTable, ReportRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectionIdMeta = const VerificationMeta(
    'inspectionId',
  );
  @override
  late final GeneratedColumn<String> inspectionId = GeneratedColumn<String>(
    'inspection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES inspections (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _snapshotIdMeta = const VerificationMeta(
    'snapshotId',
  );
  @override
  late final GeneratedColumn<String> snapshotId = GeneratedColumn<String>(
    'snapshot_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES inspection_snapshots (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _generatedByMeta = const VerificationMeta(
    'generatedBy',
  );
  @override
  late final GeneratedColumn<String> generatedBy = GeneratedColumn<String>(
    'generated_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _localPdfPathMeta = const VerificationMeta(
    'localPdfPath',
  );
  @override
  late final GeneratedColumn<String> localPdfPath = GeneratedColumn<String>(
    'local_pdf_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _snapshotSha256Meta = const VerificationMeta(
    'snapshotSha256',
  );
  @override
  late final GeneratedColumn<String> snapshotSha256 = GeneratedColumn<String>(
    'snapshot_sha256',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pdfSha256Meta = const VerificationMeta(
    'pdfSha256',
  );
  @override
  late final GeneratedColumn<String> pdfSha256 = GeneratedColumn<String>(
    'pdf_sha256',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fileSizeBytesMeta = const VerificationMeta(
    'fileSizeBytes',
  );
  @override
  late final GeneratedColumn<int> fileSizeBytes = GeneratedColumn<int>(
    'file_size_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reportStatusMeta = const VerificationMeta(
    'reportStatus',
  );
  @override
  late final GeneratedColumn<String> reportStatus = GeneratedColumn<String>(
    'report_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('FINALIZED'),
  );
  static const VerificationMeta _generatedAtMeta = const VerificationMeta(
    'generatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> generatedAt = GeneratedColumn<DateTime>(
    'generated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    inspectionId,
    snapshotId,
    generatedBy,
    localPdfPath,
    snapshotSha256,
    pdfSha256,
    fileSizeBytes,
    reportStatus,
    generatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'report_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReportRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('inspection_id')) {
      context.handle(
        _inspectionIdMeta,
        inspectionId.isAcceptableOrUnknown(
          data['inspection_id']!,
          _inspectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectionIdMeta);
    }
    if (data.containsKey('snapshot_id')) {
      context.handle(
        _snapshotIdMeta,
        snapshotId.isAcceptableOrUnknown(data['snapshot_id']!, _snapshotIdMeta),
      );
    }
    if (data.containsKey('generated_by')) {
      context.handle(
        _generatedByMeta,
        generatedBy.isAcceptableOrUnknown(
          data['generated_by']!,
          _generatedByMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_generatedByMeta);
    }
    if (data.containsKey('local_pdf_path')) {
      context.handle(
        _localPdfPathMeta,
        localPdfPath.isAcceptableOrUnknown(
          data['local_pdf_path']!,
          _localPdfPathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localPdfPathMeta);
    }
    if (data.containsKey('snapshot_sha256')) {
      context.handle(
        _snapshotSha256Meta,
        snapshotSha256.isAcceptableOrUnknown(
          data['snapshot_sha256']!,
          _snapshotSha256Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_snapshotSha256Meta);
    }
    if (data.containsKey('pdf_sha256')) {
      context.handle(
        _pdfSha256Meta,
        pdfSha256.isAcceptableOrUnknown(data['pdf_sha256']!, _pdfSha256Meta),
      );
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
        _fileSizeBytesMeta,
        fileSizeBytes.isAcceptableOrUnknown(
          data['file_size_bytes']!,
          _fileSizeBytesMeta,
        ),
      );
    }
    if (data.containsKey('report_status')) {
      context.handle(
        _reportStatusMeta,
        reportStatus.isAcceptableOrUnknown(
          data['report_status']!,
          _reportStatusMeta,
        ),
      );
    }
    if (data.containsKey('generated_at')) {
      context.handle(
        _generatedAtMeta,
        generatedAt.isAcceptableOrUnknown(
          data['generated_at']!,
          _generatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_generatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReportRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReportRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      inspectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspection_id'],
      )!,
      snapshotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_id'],
      ),
      generatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}generated_by'],
      )!,
      localPdfPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_pdf_path'],
      )!,
      snapshotSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_sha256'],
      )!,
      pdfSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pdf_sha256'],
      ),
      fileSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size_bytes'],
      ),
      reportStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}report_status'],
      )!,
      generatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}generated_at'],
      )!,
    );
  }

  @override
  $ReportRecordsTable createAlias(String alias) {
    return $ReportRecordsTable(attachedDatabase, alias);
  }
}

class ReportRecord extends DataClass implements Insertable<ReportRecord> {
  final String id;
  final String inspectionId;
  final String? snapshotId;
  final String generatedBy;
  final String localPdfPath;
  final String snapshotSha256;
  final String? pdfSha256;
  final int? fileSizeBytes;
  final String reportStatus;
  final DateTime generatedAt;
  const ReportRecord({
    required this.id,
    required this.inspectionId,
    this.snapshotId,
    required this.generatedBy,
    required this.localPdfPath,
    required this.snapshotSha256,
    this.pdfSha256,
    this.fileSizeBytes,
    required this.reportStatus,
    required this.generatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['inspection_id'] = Variable<String>(inspectionId);
    if (!nullToAbsent || snapshotId != null) {
      map['snapshot_id'] = Variable<String>(snapshotId);
    }
    map['generated_by'] = Variable<String>(generatedBy);
    map['local_pdf_path'] = Variable<String>(localPdfPath);
    map['snapshot_sha256'] = Variable<String>(snapshotSha256);
    if (!nullToAbsent || pdfSha256 != null) {
      map['pdf_sha256'] = Variable<String>(pdfSha256);
    }
    if (!nullToAbsent || fileSizeBytes != null) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes);
    }
    map['report_status'] = Variable<String>(reportStatus);
    map['generated_at'] = Variable<DateTime>(generatedAt);
    return map;
  }

  ReportRecordsCompanion toCompanion(bool nullToAbsent) {
    return ReportRecordsCompanion(
      id: Value(id),
      inspectionId: Value(inspectionId),
      snapshotId: snapshotId == null && nullToAbsent
          ? const Value.absent()
          : Value(snapshotId),
      generatedBy: Value(generatedBy),
      localPdfPath: Value(localPdfPath),
      snapshotSha256: Value(snapshotSha256),
      pdfSha256: pdfSha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(pdfSha256),
      fileSizeBytes: fileSizeBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(fileSizeBytes),
      reportStatus: Value(reportStatus),
      generatedAt: Value(generatedAt),
    );
  }

  factory ReportRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReportRecord(
      id: serializer.fromJson<String>(json['id']),
      inspectionId: serializer.fromJson<String>(json['inspectionId']),
      snapshotId: serializer.fromJson<String?>(json['snapshotId']),
      generatedBy: serializer.fromJson<String>(json['generatedBy']),
      localPdfPath: serializer.fromJson<String>(json['localPdfPath']),
      snapshotSha256: serializer.fromJson<String>(json['snapshotSha256']),
      pdfSha256: serializer.fromJson<String?>(json['pdfSha256']),
      fileSizeBytes: serializer.fromJson<int?>(json['fileSizeBytes']),
      reportStatus: serializer.fromJson<String>(json['reportStatus']),
      generatedAt: serializer.fromJson<DateTime>(json['generatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'inspectionId': serializer.toJson<String>(inspectionId),
      'snapshotId': serializer.toJson<String?>(snapshotId),
      'generatedBy': serializer.toJson<String>(generatedBy),
      'localPdfPath': serializer.toJson<String>(localPdfPath),
      'snapshotSha256': serializer.toJson<String>(snapshotSha256),
      'pdfSha256': serializer.toJson<String?>(pdfSha256),
      'fileSizeBytes': serializer.toJson<int?>(fileSizeBytes),
      'reportStatus': serializer.toJson<String>(reportStatus),
      'generatedAt': serializer.toJson<DateTime>(generatedAt),
    };
  }

  ReportRecord copyWith({
    String? id,
    String? inspectionId,
    Value<String?> snapshotId = const Value.absent(),
    String? generatedBy,
    String? localPdfPath,
    String? snapshotSha256,
    Value<String?> pdfSha256 = const Value.absent(),
    Value<int?> fileSizeBytes = const Value.absent(),
    String? reportStatus,
    DateTime? generatedAt,
  }) => ReportRecord(
    id: id ?? this.id,
    inspectionId: inspectionId ?? this.inspectionId,
    snapshotId: snapshotId.present ? snapshotId.value : this.snapshotId,
    generatedBy: generatedBy ?? this.generatedBy,
    localPdfPath: localPdfPath ?? this.localPdfPath,
    snapshotSha256: snapshotSha256 ?? this.snapshotSha256,
    pdfSha256: pdfSha256.present ? pdfSha256.value : this.pdfSha256,
    fileSizeBytes: fileSizeBytes.present
        ? fileSizeBytes.value
        : this.fileSizeBytes,
    reportStatus: reportStatus ?? this.reportStatus,
    generatedAt: generatedAt ?? this.generatedAt,
  );
  ReportRecord copyWithCompanion(ReportRecordsCompanion data) {
    return ReportRecord(
      id: data.id.present ? data.id.value : this.id,
      inspectionId: data.inspectionId.present
          ? data.inspectionId.value
          : this.inspectionId,
      snapshotId: data.snapshotId.present
          ? data.snapshotId.value
          : this.snapshotId,
      generatedBy: data.generatedBy.present
          ? data.generatedBy.value
          : this.generatedBy,
      localPdfPath: data.localPdfPath.present
          ? data.localPdfPath.value
          : this.localPdfPath,
      snapshotSha256: data.snapshotSha256.present
          ? data.snapshotSha256.value
          : this.snapshotSha256,
      pdfSha256: data.pdfSha256.present ? data.pdfSha256.value : this.pdfSha256,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      reportStatus: data.reportStatus.present
          ? data.reportStatus.value
          : this.reportStatus,
      generatedAt: data.generatedAt.present
          ? data.generatedAt.value
          : this.generatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReportRecord(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('snapshotId: $snapshotId, ')
          ..write('generatedBy: $generatedBy, ')
          ..write('localPdfPath: $localPdfPath, ')
          ..write('snapshotSha256: $snapshotSha256, ')
          ..write('pdfSha256: $pdfSha256, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('reportStatus: $reportStatus, ')
          ..write('generatedAt: $generatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    inspectionId,
    snapshotId,
    generatedBy,
    localPdfPath,
    snapshotSha256,
    pdfSha256,
    fileSizeBytes,
    reportStatus,
    generatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReportRecord &&
          other.id == this.id &&
          other.inspectionId == this.inspectionId &&
          other.snapshotId == this.snapshotId &&
          other.generatedBy == this.generatedBy &&
          other.localPdfPath == this.localPdfPath &&
          other.snapshotSha256 == this.snapshotSha256 &&
          other.pdfSha256 == this.pdfSha256 &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.reportStatus == this.reportStatus &&
          other.generatedAt == this.generatedAt);
}

class ReportRecordsCompanion extends UpdateCompanion<ReportRecord> {
  final Value<String> id;
  final Value<String> inspectionId;
  final Value<String?> snapshotId;
  final Value<String> generatedBy;
  final Value<String> localPdfPath;
  final Value<String> snapshotSha256;
  final Value<String?> pdfSha256;
  final Value<int?> fileSizeBytes;
  final Value<String> reportStatus;
  final Value<DateTime> generatedAt;
  final Value<int> rowid;
  const ReportRecordsCompanion({
    this.id = const Value.absent(),
    this.inspectionId = const Value.absent(),
    this.snapshotId = const Value.absent(),
    this.generatedBy = const Value.absent(),
    this.localPdfPath = const Value.absent(),
    this.snapshotSha256 = const Value.absent(),
    this.pdfSha256 = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.reportStatus = const Value.absent(),
    this.generatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReportRecordsCompanion.insert({
    required String id,
    required String inspectionId,
    this.snapshotId = const Value.absent(),
    required String generatedBy,
    required String localPdfPath,
    required String snapshotSha256,
    this.pdfSha256 = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.reportStatus = const Value.absent(),
    required DateTime generatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       inspectionId = Value(inspectionId),
       generatedBy = Value(generatedBy),
       localPdfPath = Value(localPdfPath),
       snapshotSha256 = Value(snapshotSha256),
       generatedAt = Value(generatedAt);
  static Insertable<ReportRecord> custom({
    Expression<String>? id,
    Expression<String>? inspectionId,
    Expression<String>? snapshotId,
    Expression<String>? generatedBy,
    Expression<String>? localPdfPath,
    Expression<String>? snapshotSha256,
    Expression<String>? pdfSha256,
    Expression<int>? fileSizeBytes,
    Expression<String>? reportStatus,
    Expression<DateTime>? generatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (inspectionId != null) 'inspection_id': inspectionId,
      if (snapshotId != null) 'snapshot_id': snapshotId,
      if (generatedBy != null) 'generated_by': generatedBy,
      if (localPdfPath != null) 'local_pdf_path': localPdfPath,
      if (snapshotSha256 != null) 'snapshot_sha256': snapshotSha256,
      if (pdfSha256 != null) 'pdf_sha256': pdfSha256,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (reportStatus != null) 'report_status': reportStatus,
      if (generatedAt != null) 'generated_at': generatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReportRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? inspectionId,
    Value<String?>? snapshotId,
    Value<String>? generatedBy,
    Value<String>? localPdfPath,
    Value<String>? snapshotSha256,
    Value<String?>? pdfSha256,
    Value<int?>? fileSizeBytes,
    Value<String>? reportStatus,
    Value<DateTime>? generatedAt,
    Value<int>? rowid,
  }) {
    return ReportRecordsCompanion(
      id: id ?? this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      snapshotId: snapshotId ?? this.snapshotId,
      generatedBy: generatedBy ?? this.generatedBy,
      localPdfPath: localPdfPath ?? this.localPdfPath,
      snapshotSha256: snapshotSha256 ?? this.snapshotSha256,
      pdfSha256: pdfSha256 ?? this.pdfSha256,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      reportStatus: reportStatus ?? this.reportStatus,
      generatedAt: generatedAt ?? this.generatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (inspectionId.present) {
      map['inspection_id'] = Variable<String>(inspectionId.value);
    }
    if (snapshotId.present) {
      map['snapshot_id'] = Variable<String>(snapshotId.value);
    }
    if (generatedBy.present) {
      map['generated_by'] = Variable<String>(generatedBy.value);
    }
    if (localPdfPath.present) {
      map['local_pdf_path'] = Variable<String>(localPdfPath.value);
    }
    if (snapshotSha256.present) {
      map['snapshot_sha256'] = Variable<String>(snapshotSha256.value);
    }
    if (pdfSha256.present) {
      map['pdf_sha256'] = Variable<String>(pdfSha256.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes.value);
    }
    if (reportStatus.present) {
      map['report_status'] = Variable<String>(reportStatus.value);
    }
    if (generatedAt.present) {
      map['generated_at'] = Variable<DateTime>(generatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReportRecordsCompanion(')
          ..write('id: $id, ')
          ..write('inspectionId: $inspectionId, ')
          ..write('snapshotId: $snapshotId, ')
          ..write('generatedBy: $generatedBy, ')
          ..write('localPdfPath: $localPdfPath, ')
          ..write('snapshotSha256: $snapshotSha256, ')
          ..write('pdfSha256: $pdfSha256, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('reportStatus: $reportStatus, ')
          ..write('generatedAt: $generatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTable users = $UsersTable(this);
  late final $LocalRolesTable localRoles = $LocalRolesTable(this);
  late final $ManufacturersTable manufacturers = $ManufacturersTable(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $PackagesTable packages = $PackagesTable(this);
  late final $LegalRuleSourcesTable legalRuleSources = $LegalRuleSourcesTable(
    this,
  );
  late final $LegalRulesTable legalRules = $LegalRulesTable(this);
  late final $LegalRuleVersionsTable legalRuleVersions =
      $LegalRuleVersionsTable(this);
  late final $ComplaintsTable complaints = $ComplaintsTable(this);
  late final $ComplaintStatusHistoryTable complaintStatusHistory =
      $ComplaintStatusHistoryTable(this);
  late final $InspectionsTable inspections = $InspectionsTable(this);
  late final $InspectionImagesTable inspectionImages = $InspectionImagesTable(
    this,
  );
  late final $OcrExtractionsTable ocrExtractions = $OcrExtractionsTable(this);
  late final $ExtractedDeclarationsTable extractedDeclarations =
      $ExtractedDeclarationsTable(this);
  late final $InspectionSnapshotsTable inspectionSnapshots =
      $InspectionSnapshotsTable(this);
  late final $ValidationResultsTable validationResults =
      $ValidationResultsTable(this);
  late final $ViolationsTable violations = $ViolationsTable(this);
  late final $InspectorReviewsTable inspectorReviews = $InspectorReviewsTable(
    this,
  );
  late final $WeightVerificationsTable weightVerifications =
      $WeightVerificationsTable(this);
  late final $SellerLabelChecksTable sellerLabelChecks =
      $SellerLabelChecksTable(this);
  late final $OfflineSyncQueueTable offlineSyncQueue = $OfflineSyncQueueTable(
    this,
  );
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  late final $ReportRecordsTable reportRecords = $ReportRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    users,
    localRoles,
    manufacturers,
    products,
    packages,
    legalRuleSources,
    legalRules,
    legalRuleVersions,
    complaints,
    complaintStatusHistory,
    inspections,
    inspectionImages,
    ocrExtractions,
    extractedDeclarations,
    inspectionSnapshots,
    validationResults,
    violations,
    inspectorReviews,
    weightVerifications,
    sellerLabelChecks,
    offlineSyncQueue,
    auditLogs,
    reportRecords,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'users',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('local_roles', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'manufacturers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('products', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'products',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('packages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'legal_rules',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('legal_rule_versions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'legal_rule_sources',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('legal_rule_versions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'users',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('complaints', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'products',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('complaints', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'complaints',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('complaint_status_history', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'packages',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('inspections', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'complaints',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('inspections', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'inspections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('inspection_images', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'inspection_images',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('ocr_extractions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'inspections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('extracted_declarations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'ocr_extractions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('extracted_declarations', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'inspection_images',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('extracted_declarations', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'inspections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('inspection_snapshots', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'inspections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('validation_results', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'extracted_declarations',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('validation_results', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'inspections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('violations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'validation_results',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('violations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'inspections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('inspector_reviews', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'violations',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('inspector_reviews', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'inspections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('weight_verifications', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'users',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('offline_sync_queue', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'inspections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('report_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'inspection_snapshots',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('report_records', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$UsersTableCreateCompanionBuilder = UsersCompanion Function({
  required String id,
  Value<String?> email,
  Value<String?> phone,
  required String fullName,
  Value<String?> pinHash,
  Value<String> preferredLanguage,
  Value<bool> isDemoUser,
  Value<bool> isActive,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$UsersTableUpdateCompanionBuilder = UsersCompanion Function({
  Value<String> id,
  Value<String?> email,
  Value<String?> phone,
  Value<String> fullName,
  Value<String?> pinHash,
  Value<String> preferredLanguage,
  Value<bool> isDemoUser,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$UsersTableReferences
    extends BaseReferences<_$AppDatabase, $UsersTable, User> {
  $$UsersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LocalRolesTable, List<LocalRole>>
  _localRolesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.localRoles,
    aliasName: 'users__id__local_roles__user_id',
  );

  $$LocalRolesTableProcessedTableManager get localRolesRefs {
    final manager = $$LocalRolesTableTableManager(
      $_db,
      $_db.localRoles,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_localRolesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ComplaintsTable, List<Complaint>>
  _customerComplaintsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.complaints,
    aliasName: 'users__id__complaints__customer_id',
  );

  $$ComplaintsTableProcessedTableManager get customerComplaints {
    final manager = $$ComplaintsTableTableManager(
      $_db,
      $_db.complaints,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_customerComplaintsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ComplaintsTable, List<Complaint>>
  _assignedComplaintsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.complaints,
    aliasName: 'users__id__complaints__assigned_inspector_id',
  );

  $$ComplaintsTableProcessedTableManager get assignedComplaints {
    final manager = $$ComplaintsTableTableManager($_db, $_db.complaints).filter(
      (f) => f.assignedInspectorId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_assignedComplaintsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ComplaintStatusHistoryTable,
    List<ComplaintStatusHistoryData>
  >
  _complaintStatusHistoryRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.complaintStatusHistory,
        aliasName: 'users__id__complaint_status_history__changed_by',
      );

  $$ComplaintStatusHistoryTableProcessedTableManager
  get complaintStatusHistoryRefs {
    final manager = $$ComplaintStatusHistoryTableTableManager(
      $_db,
      $_db.complaintStatusHistory,
    ).filter((f) => f.changedBy.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _complaintStatusHistoryRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InspectionsTable, List<Inspection>>
  _inspectionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.inspections,
    aliasName: 'users__id__inspections__inspector_id',
  );

  $$InspectionsTableProcessedTableManager get inspectionsRefs {
    final manager = $$InspectionsTableTableManager(
      $_db,
      $_db.inspections,
    ).filter((f) => f.inspectorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_inspectionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InspectorReviewsTable, List<InspectorReview>>
  _inspectorReviewsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.inspectorReviews,
    aliasName: 'users__id__inspector_reviews__inspector_id',
  );

  $$InspectorReviewsTableProcessedTableManager get inspectorReviewsRefs {
    final manager = $$InspectorReviewsTableTableManager(
      $_db,
      $_db.inspectorReviews,
    ).filter((f) => f.inspectorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inspectorReviewsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SellerLabelChecksTable, List<SellerLabelCheck>>
  _sellerLabelChecksRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.sellerLabelChecks,
        aliasName: 'users__id__seller_label_checks__seller_id',
      );

  $$SellerLabelChecksTableProcessedTableManager get sellerLabelChecksRefs {
    final manager = $$SellerLabelChecksTableTableManager(
      $_db,
      $_db.sellerLabelChecks,
    ).filter((f) => f.sellerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _sellerLabelChecksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OfflineSyncQueueTable, List<OfflineSyncQueueData>>
  _offlineSyncQueueRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.offlineSyncQueue,
    aliasName: 'users__id__offline_sync_queue__user_id',
  );

  $$OfflineSyncQueueTableProcessedTableManager get offlineSyncQueueRefs {
    final manager = $$OfflineSyncQueueTableTableManager(
      $_db,
      $_db.offlineSyncQueue,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _offlineSyncQueueRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AuditLogsTable, List<AuditLog>>
  _auditLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.auditLogs,
    aliasName: 'users__id__audit_logs__actor_id',
  );

  $$AuditLogsTableProcessedTableManager get auditLogsRefs {
    final manager = $$AuditLogsTableTableManager(
      $_db,
      $_db.auditLogs,
    ).filter((f) => f.actorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_auditLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReportRecordsTable, List<ReportRecord>>
  _reportRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reportRecords,
    aliasName: 'users__id__report_records__generated_by',
  );

  $$ReportRecordsTableProcessedTableManager get reportRecordsRefs {
    final manager = $$ReportRecordsTableTableManager(
      $_db,
      $_db.reportRecords,
    ).filter((f) => f.generatedBy.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_reportRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredLanguage => $composableBuilder(
    column: $table.preferredLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDemoUser => $composableBuilder(
    column: $table.isDemoUser,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> localRolesRefs(
    Expression<bool> Function($$LocalRolesTableFilterComposer f) f,
  ) {
    final $$LocalRolesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.localRoles,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalRolesTableFilterComposer(
            $db: $db,
            $table: $db.localRoles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> customerComplaints(
    Expression<bool> Function($$ComplaintsTableFilterComposer f) f,
  ) {
    final $$ComplaintsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableFilterComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> assignedComplaints(
    Expression<bool> Function($$ComplaintsTableFilterComposer f) f,
  ) {
    final $$ComplaintsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.assignedInspectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableFilterComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> complaintStatusHistoryRefs(
    Expression<bool> Function($$ComplaintStatusHistoryTableFilterComposer f) f,
  ) {
    final $$ComplaintStatusHistoryTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.complaintStatusHistory,
          getReferencedColumn: (t) => t.changedBy,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComplaintStatusHistoryTableFilterComposer(
                $db: $db,
                $table: $db.complaintStatusHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> inspectionsRefs(
    Expression<bool> Function($$InspectionsTableFilterComposer f) f,
  ) {
    final $$InspectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.inspectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableFilterComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> inspectorReviewsRefs(
    Expression<bool> Function($$InspectorReviewsTableFilterComposer f) f,
  ) {
    final $$InspectorReviewsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspectorReviews,
      getReferencedColumn: (t) => t.inspectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectorReviewsTableFilterComposer(
            $db: $db,
            $table: $db.inspectorReviews,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sellerLabelChecksRefs(
    Expression<bool> Function($$SellerLabelChecksTableFilterComposer f) f,
  ) {
    final $$SellerLabelChecksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sellerLabelChecks,
      getReferencedColumn: (t) => t.sellerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SellerLabelChecksTableFilterComposer(
            $db: $db,
            $table: $db.sellerLabelChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> offlineSyncQueueRefs(
    Expression<bool> Function($$OfflineSyncQueueTableFilterComposer f) f,
  ) {
    final $$OfflineSyncQueueTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.offlineSyncQueue,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OfflineSyncQueueTableFilterComposer(
            $db: $db,
            $table: $db.offlineSyncQueue,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> auditLogsRefs(
    Expression<bool> Function($$AuditLogsTableFilterComposer f) f,
  ) {
    final $$AuditLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.auditLogs,
      getReferencedColumn: (t) => t.actorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AuditLogsTableFilterComposer(
            $db: $db,
            $table: $db.auditLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reportRecordsRefs(
    Expression<bool> Function($$ReportRecordsTableFilterComposer f) f,
  ) {
    final $$ReportRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reportRecords,
      getReferencedColumn: (t) => t.generatedBy,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportRecordsTableFilterComposer(
            $db: $db,
            $table: $db.reportRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsersTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredLanguage => $composableBuilder(
    column: $table.preferredLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDemoUser => $composableBuilder(
    column: $table.isDemoUser,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<String> get preferredLanguage => $composableBuilder(
    column: $table.preferredLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDemoUser => $composableBuilder(
    column: $table.isDemoUser,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> localRolesRefs<T extends Object>(
    Expression<T> Function($$LocalRolesTableAnnotationComposer a) f,
  ) {
    final $$LocalRolesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.localRoles,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalRolesTableAnnotationComposer(
            $db: $db,
            $table: $db.localRoles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> customerComplaints<T extends Object>(
    Expression<T> Function($$ComplaintsTableAnnotationComposer a) f,
  ) {
    final $$ComplaintsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableAnnotationComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> assignedComplaints<T extends Object>(
    Expression<T> Function($$ComplaintsTableAnnotationComposer a) f,
  ) {
    final $$ComplaintsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.assignedInspectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableAnnotationComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> complaintStatusHistoryRefs<T extends Object>(
    Expression<T> Function($$ComplaintStatusHistoryTableAnnotationComposer a) f,
  ) {
    final $$ComplaintStatusHistoryTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.complaintStatusHistory,
          getReferencedColumn: (t) => t.changedBy,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComplaintStatusHistoryTableAnnotationComposer(
                $db: $db,
                $table: $db.complaintStatusHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> inspectionsRefs<T extends Object>(
    Expression<T> Function($$InspectionsTableAnnotationComposer a) f,
  ) {
    final $$InspectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.inspectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> inspectorReviewsRefs<T extends Object>(
    Expression<T> Function($$InspectorReviewsTableAnnotationComposer a) f,
  ) {
    final $$InspectorReviewsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspectorReviews,
      getReferencedColumn: (t) => t.inspectorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectorReviewsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspectorReviews,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sellerLabelChecksRefs<T extends Object>(
    Expression<T> Function($$SellerLabelChecksTableAnnotationComposer a) f,
  ) {
    final $$SellerLabelChecksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.sellerLabelChecks,
          getReferencedColumn: (t) => t.sellerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SellerLabelChecksTableAnnotationComposer(
                $db: $db,
                $table: $db.sellerLabelChecks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> offlineSyncQueueRefs<T extends Object>(
    Expression<T> Function($$OfflineSyncQueueTableAnnotationComposer a) f,
  ) {
    final $$OfflineSyncQueueTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.offlineSyncQueue,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OfflineSyncQueueTableAnnotationComposer(
            $db: $db,
            $table: $db.offlineSyncQueue,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> auditLogsRefs<T extends Object>(
    Expression<T> Function($$AuditLogsTableAnnotationComposer a) f,
  ) {
    final $$AuditLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.auditLogs,
      getReferencedColumn: (t) => t.actorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AuditLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.auditLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reportRecordsRefs<T extends Object>(
    Expression<T> Function($$ReportRecordsTableAnnotationComposer a) f,
  ) {
    final $$ReportRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reportRecords,
      getReferencedColumn: (t) => t.generatedBy,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.reportRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTable,
          User,
          $$UsersTableFilterComposer,
          $$UsersTableOrderingComposer,
          $$UsersTableAnnotationComposer,
          $$UsersTableCreateCompanionBuilder,
          $$UsersTableUpdateCompanionBuilder,
          (User, $$UsersTableReferences),
          User,
          PrefetchHooks Function({
            bool localRolesRefs,
            bool customerComplaints,
            bool assignedComplaints,
            bool complaintStatusHistoryRefs,
            bool inspectionsRefs,
            bool inspectorReviewsRefs,
            bool sellerLabelChecksRefs,
            bool offlineSyncQueueRefs,
            bool auditLogsRefs,
            bool reportRecordsRefs,
          })
        > {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<String> preferredLanguage = const Value.absent(),
                Value<bool> isDemoUser = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                email: email,
                phone: phone,
                fullName: fullName,
                pinHash: pinHash,
                preferredLanguage: preferredLanguage,
                isDemoUser: isDemoUser,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> email = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                required String fullName,
                Value<String?> pinHash = const Value.absent(),
                Value<String> preferredLanguage = const Value.absent(),
                Value<bool> isDemoUser = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                email: email,
                phone: phone,
                fullName: fullName,
                pinHash: pinHash,
                preferredLanguage: preferredLanguage,
                isDemoUser: isDemoUser,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UsersTable, User>(table),
                  $$UsersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                localRolesRefs = false,
                customerComplaints = false,
                assignedComplaints = false,
                complaintStatusHistoryRefs = false,
                inspectionsRefs = false,
                inspectorReviewsRefs = false,
                sellerLabelChecksRefs = false,
                offlineSyncQueueRefs = false,
                auditLogsRefs = false,
                reportRecordsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (localRolesRefs) db.localRoles,
                    if (customerComplaints) db.complaints,
                    if (assignedComplaints) db.complaints,
                    if (complaintStatusHistoryRefs) db.complaintStatusHistory,
                    if (inspectionsRefs) db.inspections,
                    if (inspectorReviewsRefs) db.inspectorReviews,
                    if (sellerLabelChecksRefs) db.sellerLabelChecks,
                    if (offlineSyncQueueRefs) db.offlineSyncQueue,
                    if (auditLogsRefs) db.auditLogs,
                    if (reportRecordsRefs) db.reportRecords,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (localRolesRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          LocalRole,
                          $LocalRolesTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._localRolesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).localRolesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (customerComplaints)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Complaint,
                          $ComplaintsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._customerComplaintsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).customerComplaints,
                          currentColumn: 'id',
                          referencedColumn: 'customer_id',
                          typedResults: items,
                        ),
                      if (assignedComplaints)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Complaint,
                          $ComplaintsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._assignedComplaintsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).assignedComplaints,
                          currentColumn: 'id',
                          referencedColumn: 'assigned_inspector_id',
                          typedResults: items,
                        ),
                      if (complaintStatusHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          ComplaintStatusHistoryData,
                          $ComplaintStatusHistoryTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._complaintStatusHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).complaintStatusHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'changed_by',
                          typedResults: items,
                        ),
                      if (inspectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Inspection,
                          $InspectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._inspectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'inspector_id',
                          typedResults: items,
                        ),
                      if (inspectorReviewsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          InspectorReview,
                          $InspectorReviewsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._inspectorReviewsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectorReviewsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'inspector_id',
                          typedResults: items,
                        ),
                      if (sellerLabelChecksRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          SellerLabelCheck,
                          $SellerLabelChecksTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._sellerLabelChecksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).sellerLabelChecksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'seller_id',
                          typedResults: items,
                        ),
                      if (offlineSyncQueueRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          OfflineSyncQueueData,
                          $OfflineSyncQueueTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._offlineSyncQueueRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).offlineSyncQueueRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (auditLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          AuditLog,
                          $AuditLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._auditLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).auditLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'actor_id',
                          typedResults: items,
                        ),
                      if (reportRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          ReportRecord,
                          $ReportRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._reportRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).reportRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'generated_by',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTable,
      User,
      $$UsersTableFilterComposer,
      $$UsersTableOrderingComposer,
      $$UsersTableAnnotationComposer,
      $$UsersTableCreateCompanionBuilder,
      $$UsersTableUpdateCompanionBuilder,
      (User, $$UsersTableReferences),
      User,
      PrefetchHooks Function({
        bool localRolesRefs,
        bool customerComplaints,
        bool assignedComplaints,
        bool complaintStatusHistoryRefs,
        bool inspectionsRefs,
        bool inspectorReviewsRefs,
        bool sellerLabelChecksRefs,
        bool offlineSyncQueueRefs,
        bool auditLogsRefs,
        bool reportRecordsRefs,
      })
    >;
typedef $$LocalRolesTableCreateCompanionBuilder = LocalRolesCompanion Function({
  required String id,
  required String userId,
  required String roleCode,
  Value<String> accessMode,
  Value<String?> inspectorBadgeId,
  required DateTime assignedAt,
  Value<int> rowid,
});
typedef $$LocalRolesTableUpdateCompanionBuilder = LocalRolesCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> roleCode,
  Value<String> accessMode,
  Value<String?> inspectorBadgeId,
  Value<DateTime> assignedAt,
  Value<int> rowid,
});

final class $$LocalRolesTableReferences
    extends BaseReferences<_$AppDatabase, $LocalRolesTable, LocalRole> {
  $$LocalRolesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('local_roles__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LocalRolesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalRolesTable> {
  $$LocalRolesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roleCode => $composableBuilder(
    column: $table.roleCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accessMode => $composableBuilder(
    column: $table.accessMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inspectorBadgeId => $composableBuilder(
    column: $table.inspectorBadgeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get assignedAt => $composableBuilder(
    column: $table.assignedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalRolesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalRolesTable> {
  $$LocalRolesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roleCode => $composableBuilder(
    column: $table.roleCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accessMode => $composableBuilder(
    column: $table.accessMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inspectorBadgeId => $composableBuilder(
    column: $table.inspectorBadgeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get assignedAt => $composableBuilder(
    column: $table.assignedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalRolesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalRolesTable> {
  $$LocalRolesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get roleCode =>
      $composableBuilder(column: $table.roleCode, builder: (column) => column);

  GeneratedColumn<String> get accessMode => $composableBuilder(
    column: $table.accessMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get inspectorBadgeId => $composableBuilder(
    column: $table.inspectorBadgeId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get assignedAt => $composableBuilder(
    column: $table.assignedAt,
    builder: (column) => column,
  );

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalRolesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalRolesTable,
          LocalRole,
          $$LocalRolesTableFilterComposer,
          $$LocalRolesTableOrderingComposer,
          $$LocalRolesTableAnnotationComposer,
          $$LocalRolesTableCreateCompanionBuilder,
          $$LocalRolesTableUpdateCompanionBuilder,
          (LocalRole, $$LocalRolesTableReferences),
          LocalRole,
          PrefetchHooks Function({bool userId})
        > {
  $$LocalRolesTableTableManager(_$AppDatabase db, $LocalRolesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalRolesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalRolesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalRolesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> roleCode = const Value.absent(),
                Value<String> accessMode = const Value.absent(),
                Value<String?> inspectorBadgeId = const Value.absent(),
                Value<DateTime> assignedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalRolesCompanion(
                id: id,
                userId: userId,
                roleCode: roleCode,
                accessMode: accessMode,
                inspectorBadgeId: inspectorBadgeId,
                assignedAt: assignedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String roleCode,
                Value<String> accessMode = const Value.absent(),
                Value<String?> inspectorBadgeId = const Value.absent(),
                required DateTime assignedAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalRolesCompanion.insert(
                id: id,
                userId: userId,
                roleCode: roleCode,
                accessMode: accessMode,
                inspectorBadgeId: inspectorBadgeId,
                assignedAt: assignedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalRolesTable, LocalRole>(table),
                  $$LocalRolesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$LocalRolesTableReferences
                            ._userIdTable(db),
                        referencedColumn: $$LocalRolesTableReferences
                            ._userIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LocalRolesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalRolesTable,
      LocalRole,
      $$LocalRolesTableFilterComposer,
      $$LocalRolesTableOrderingComposer,
      $$LocalRolesTableAnnotationComposer,
      $$LocalRolesTableCreateCompanionBuilder,
      $$LocalRolesTableUpdateCompanionBuilder,
      (LocalRole, $$LocalRolesTableReferences),
      LocalRole,
      PrefetchHooks Function({bool userId})
    >;
typedef $$ManufacturersTableCreateCompanionBuilder =
    ManufacturersCompanion Function({
      required String id,
      required String legalName,
      required String addressText,
      Value<String?> pinCode,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ManufacturersTableUpdateCompanionBuilder =
    ManufacturersCompanion Function({
      Value<String> id,
      Value<String> legalName,
      Value<String> addressText,
      Value<String?> pinCode,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ManufacturersTableReferences
    extends BaseReferences<_$AppDatabase, $ManufacturersTable, Manufacturer> {
  $$ManufacturersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ProductsTable, List<Product>> _productsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.products,
    aliasName: 'manufacturers__id__products__manufacturer_id',
  );

  $$ProductsTableProcessedTableManager get productsRefs {
    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.manufacturerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_productsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ManufacturersTableFilterComposer
    extends Composer<_$AppDatabase, $ManufacturersTable> {
  $$ManufacturersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get legalName => $composableBuilder(
    column: $table.legalName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressText => $composableBuilder(
    column: $table.addressText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinCode => $composableBuilder(
    column: $table.pinCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> productsRefs(
    Expression<bool> Function($$ProductsTableFilterComposer f) f,
  ) {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.manufacturerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ManufacturersTableOrderingComposer
    extends Composer<_$AppDatabase, $ManufacturersTable> {
  $$ManufacturersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get legalName => $composableBuilder(
    column: $table.legalName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressText => $composableBuilder(
    column: $table.addressText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinCode => $composableBuilder(
    column: $table.pinCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ManufacturersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ManufacturersTable> {
  $$ManufacturersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get legalName =>
      $composableBuilder(column: $table.legalName, builder: (column) => column);

  GeneratedColumn<String> get addressText => $composableBuilder(
    column: $table.addressText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pinCode =>
      $composableBuilder(column: $table.pinCode, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> productsRefs<T extends Object>(
    Expression<T> Function($$ProductsTableAnnotationComposer a) f,
  ) {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.manufacturerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ManufacturersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ManufacturersTable,
          Manufacturer,
          $$ManufacturersTableFilterComposer,
          $$ManufacturersTableOrderingComposer,
          $$ManufacturersTableAnnotationComposer,
          $$ManufacturersTableCreateCompanionBuilder,
          $$ManufacturersTableUpdateCompanionBuilder,
          (Manufacturer, $$ManufacturersTableReferences),
          Manufacturer,
          PrefetchHooks Function({bool productsRefs})
        > {
  $$ManufacturersTableTableManager(_$AppDatabase db, $ManufacturersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ManufacturersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ManufacturersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ManufacturersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> legalName = const Value.absent(),
                Value<String> addressText = const Value.absent(),
                Value<String?> pinCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ManufacturersCompanion(
                id: id,
                legalName: legalName,
                addressText: addressText,
                pinCode: pinCode,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String legalName,
                required String addressText,
                Value<String?> pinCode = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ManufacturersCompanion.insert(
                id: id,
                legalName: legalName,
                addressText: addressText,
                pinCode: pinCode,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ManufacturersTable, Manufacturer>(table),
                  $$ManufacturersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (productsRefs) db.products],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (productsRefs)
                    await $_getPrefetchedDataByColumns<
                      Manufacturer,
                      $ManufacturersTable,
                      Product,
                      $ProductsTable
                    >(
                      currentTable: table,
                      referencedTable: $$ManufacturersTableReferences
                          ._productsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ManufacturersTableReferences(
                            db,
                            table,
                            p0,
                          ).productsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'manufacturer_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ManufacturersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ManufacturersTable,
      Manufacturer,
      $$ManufacturersTableFilterComposer,
      $$ManufacturersTableOrderingComposer,
      $$ManufacturersTableAnnotationComposer,
      $$ManufacturersTableCreateCompanionBuilder,
      $$ManufacturersTableUpdateCompanionBuilder,
      (Manufacturer, $$ManufacturersTableReferences),
      Manufacturer,
      PrefetchHooks Function({bool productsRefs})
    >;
typedef $$ProductsTableCreateCompanionBuilder = ProductsCompanion Function({
  required String id,
  Value<String?> manufacturerId,
  Value<String?> gtinBarcode,
  required String productName,
  required String brandName,
  required String category,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$ProductsTableUpdateCompanionBuilder = ProductsCompanion Function({
  Value<String> id,
  Value<String?> manufacturerId,
  Value<String?> gtinBarcode,
  Value<String> productName,
  Value<String> brandName,
  Value<String> category,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$ProductsTableReferences
    extends BaseReferences<_$AppDatabase, $ProductsTable, Product> {
  $$ProductsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ManufacturersTable _manufacturerIdTable(_$AppDatabase db) => db
      .manufacturers
      .createAlias('products__manufacturer_id__manufacturers__id');

  $$ManufacturersTableProcessedTableManager? get manufacturerId {
    final $_column = $_itemColumn<String>('manufacturer_id');
    if ($_column == null) return null;
    final manager = $$ManufacturersTableTableManager(
      $_db,
      $_db.manufacturers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_manufacturerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PackagesTable, List<Package>> _packagesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.packages,
    aliasName: 'products__id__packages__product_id',
  );

  $$PackagesTableProcessedTableManager get packagesRefs {
    final manager = $$PackagesTableTableManager(
      $_db,
      $_db.packages,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_packagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ComplaintsTable, List<Complaint>>
  _complaintsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.complaints,
    aliasName: 'products__id__complaints__product_id',
  );

  $$ComplaintsTableProcessedTableManager get complaintsRefs {
    final manager = $$ComplaintsTableTableManager(
      $_db,
      $_db.complaints,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_complaintsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProductsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gtinBarcode => $composableBuilder(
    column: $table.gtinBarcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandName => $composableBuilder(
    column: $table.brandName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ManufacturersTableFilterComposer get manufacturerId {
    final $$ManufacturersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.manufacturerId,
      referencedTable: $db.manufacturers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ManufacturersTableFilterComposer(
            $db: $db,
            $table: $db.manufacturers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> packagesRefs(
    Expression<bool> Function($$PackagesTableFilterComposer f) f,
  ) {
    final $$PackagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.packages,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PackagesTableFilterComposer(
            $db: $db,
            $table: $db.packages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> complaintsRefs(
    Expression<bool> Function($$ComplaintsTableFilterComposer f) f,
  ) {
    final $$ComplaintsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableFilterComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gtinBarcode => $composableBuilder(
    column: $table.gtinBarcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandName => $composableBuilder(
    column: $table.brandName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ManufacturersTableOrderingComposer get manufacturerId {
    final $$ManufacturersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.manufacturerId,
      referencedTable: $db.manufacturers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ManufacturersTableOrderingComposer(
            $db: $db,
            $table: $db.manufacturers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get gtinBarcode => $composableBuilder(
    column: $table.gtinBarcode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get brandName =>
      $composableBuilder(column: $table.brandName, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ManufacturersTableAnnotationComposer get manufacturerId {
    final $$ManufacturersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.manufacturerId,
      referencedTable: $db.manufacturers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ManufacturersTableAnnotationComposer(
            $db: $db,
            $table: $db.manufacturers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> packagesRefs<T extends Object>(
    Expression<T> Function($$PackagesTableAnnotationComposer a) f,
  ) {
    final $$PackagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.packages,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PackagesTableAnnotationComposer(
            $db: $db,
            $table: $db.packages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> complaintsRefs<T extends Object>(
    Expression<T> Function($$ComplaintsTableAnnotationComposer a) f,
  ) {
    final $$ComplaintsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableAnnotationComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductsTable,
          Product,
          $$ProductsTableFilterComposer,
          $$ProductsTableOrderingComposer,
          $$ProductsTableAnnotationComposer,
          $$ProductsTableCreateCompanionBuilder,
          $$ProductsTableUpdateCompanionBuilder,
          (Product, $$ProductsTableReferences),
          Product,
          PrefetchHooks Function({
            bool manufacturerId,
            bool packagesRefs,
            bool complaintsRefs,
          })
        > {
  $$ProductsTableTableManager(_$AppDatabase db, $ProductsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> manufacturerId = const Value.absent(),
                Value<String?> gtinBarcode = const Value.absent(),
                Value<String> productName = const Value.absent(),
                Value<String> brandName = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductsCompanion(
                id: id,
                manufacturerId: manufacturerId,
                gtinBarcode: gtinBarcode,
                productName: productName,
                brandName: brandName,
                category: category,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> manufacturerId = const Value.absent(),
                Value<String?> gtinBarcode = const Value.absent(),
                required String productName,
                required String brandName,
                required String category,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ProductsCompanion.insert(
                id: id,
                manufacturerId: manufacturerId,
                gtinBarcode: gtinBarcode,
                productName: productName,
                brandName: brandName,
                category: category,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductsTable, Product>(table),
                  $$ProductsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                manufacturerId = false,
                packagesRefs = false,
                complaintsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (packagesRefs) db.packages,
                    if (complaintsRefs) db.complaints,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (manufacturerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.manufacturerId,
                            referencedTable: $$ProductsTableReferences
                                ._manufacturerIdTable(db),
                            referencedColumn: $$ProductsTableReferences
                                ._manufacturerIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (packagesRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          Package,
                          $PackagesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._packagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).packagesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (complaintsRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          Complaint,
                          $ComplaintsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._complaintsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).complaintsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductsTable,
      Product,
      $$ProductsTableFilterComposer,
      $$ProductsTableOrderingComposer,
      $$ProductsTableAnnotationComposer,
      $$ProductsTableCreateCompanionBuilder,
      $$ProductsTableUpdateCompanionBuilder,
      (Product, $$ProductsTableReferences),
      Product,
      PrefetchHooks Function({
        bool manufacturerId,
        bool packagesRefs,
        bool complaintsRefs,
      })
    >;
typedef $$PackagesTableCreateCompanionBuilder = PackagesCompanion Function({
  required String id,
  required String productId,
  required String packageType,
  required double declaredQtyValue,
  required String declaredQtyUnit,
  Value<double?> declaredMrp,
  Value<String> saleChannel,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$PackagesTableUpdateCompanionBuilder = PackagesCompanion Function({
  Value<String> id,
  Value<String> productId,
  Value<String> packageType,
  Value<double> declaredQtyValue,
  Value<String> declaredQtyUnit,
  Value<double?> declaredMrp,
  Value<String> saleChannel,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$PackagesTableReferences
    extends BaseReferences<_$AppDatabase, $PackagesTable, Package> {
  $$PackagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('packages__product_id__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<String>('product_id')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$InspectionsTable, List<Inspection>>
  _inspectionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.inspections,
    aliasName: 'packages__id__inspections__package_id',
  );

  $$InspectionsTableProcessedTableManager get inspectionsRefs {
    final manager = $$InspectionsTableTableManager(
      $_db,
      $_db.inspections,
    ).filter((f) => f.packageId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_inspectionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PackagesTableFilterComposer
    extends Composer<_$AppDatabase, $PackagesTable> {
  $$PackagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packageType => $composableBuilder(
    column: $table.packageType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get declaredQtyValue => $composableBuilder(
    column: $table.declaredQtyValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get declaredQtyUnit => $composableBuilder(
    column: $table.declaredQtyUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get declaredMrp => $composableBuilder(
    column: $table.declaredMrp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get saleChannel => $composableBuilder(
    column: $table.saleChannel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> inspectionsRefs(
    Expression<bool> Function($$InspectionsTableFilterComposer f) f,
  ) {
    final $$InspectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.packageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableFilterComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PackagesTableOrderingComposer
    extends Composer<_$AppDatabase, $PackagesTable> {
  $$PackagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packageType => $composableBuilder(
    column: $table.packageType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get declaredQtyValue => $composableBuilder(
    column: $table.declaredQtyValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get declaredQtyUnit => $composableBuilder(
    column: $table.declaredQtyUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get declaredMrp => $composableBuilder(
    column: $table.declaredMrp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get saleChannel => $composableBuilder(
    column: $table.saleChannel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PackagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PackagesTable> {
  $$PackagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get packageType => $composableBuilder(
    column: $table.packageType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get declaredQtyValue => $composableBuilder(
    column: $table.declaredQtyValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get declaredQtyUnit => $composableBuilder(
    column: $table.declaredQtyUnit,
    builder: (column) => column,
  );

  GeneratedColumn<double> get declaredMrp => $composableBuilder(
    column: $table.declaredMrp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get saleChannel => $composableBuilder(
    column: $table.saleChannel,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> inspectionsRefs<T extends Object>(
    Expression<T> Function($$InspectionsTableAnnotationComposer a) f,
  ) {
    final $$InspectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.packageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PackagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PackagesTable,
          Package,
          $$PackagesTableFilterComposer,
          $$PackagesTableOrderingComposer,
          $$PackagesTableAnnotationComposer,
          $$PackagesTableCreateCompanionBuilder,
          $$PackagesTableUpdateCompanionBuilder,
          (Package, $$PackagesTableReferences),
          Package,
          PrefetchHooks Function({bool productId, bool inspectionsRefs})
        > {
  $$PackagesTableTableManager(_$AppDatabase db, $PackagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PackagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PackagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PackagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> productId = const Value.absent(),
                Value<String> packageType = const Value.absent(),
                Value<double> declaredQtyValue = const Value.absent(),
                Value<String> declaredQtyUnit = const Value.absent(),
                Value<double?> declaredMrp = const Value.absent(),
                Value<String> saleChannel = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PackagesCompanion(
                id: id,
                productId: productId,
                packageType: packageType,
                declaredQtyValue: declaredQtyValue,
                declaredQtyUnit: declaredQtyUnit,
                declaredMrp: declaredMrp,
                saleChannel: saleChannel,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String productId,
                required String packageType,
                required double declaredQtyValue,
                required String declaredQtyUnit,
                Value<double?> declaredMrp = const Value.absent(),
                Value<String> saleChannel = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => PackagesCompanion.insert(
                id: id,
                productId: productId,
                packageType: packageType,
                declaredQtyValue: declaredQtyValue,
                declaredQtyUnit: declaredQtyUnit,
                declaredMrp: declaredMrp,
                saleChannel: saleChannel,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PackagesTable, Package>(table),
                  $$PackagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({productId = false, inspectionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (inspectionsRefs) db.inspections,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$PackagesTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$PackagesTableReferences
                                ._productIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (inspectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Package,
                          $PackagesTable,
                          Inspection,
                          $InspectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PackagesTableReferences
                              ._inspectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PackagesTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'package_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PackagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PackagesTable,
      Package,
      $$PackagesTableFilterComposer,
      $$PackagesTableOrderingComposer,
      $$PackagesTableAnnotationComposer,
      $$PackagesTableCreateCompanionBuilder,
      $$PackagesTableUpdateCompanionBuilder,
      (Package, $$PackagesTableReferences),
      Package,
      PrefetchHooks Function({bool productId, bool inspectionsRefs})
    >;
typedef $$LegalRuleSourcesTableCreateCompanionBuilder =
    LegalRuleSourcesCompanion Function({
      required String id,
      required String sourceTitle,
      required String authority,
      Value<String?> gazetteNotificationNo,
      required String officialUrl,
      Value<String?> publishedDate,
      required DateTime retrievedAt,
      Value<int> rowid,
    });
typedef $$LegalRuleSourcesTableUpdateCompanionBuilder =
    LegalRuleSourcesCompanion Function({
      Value<String> id,
      Value<String> sourceTitle,
      Value<String> authority,
      Value<String?> gazetteNotificationNo,
      Value<String> officialUrl,
      Value<String?> publishedDate,
      Value<DateTime> retrievedAt,
      Value<int> rowid,
    });

final class $$LegalRuleSourcesTableReferences
    extends
        BaseReferences<_$AppDatabase, $LegalRuleSourcesTable, LegalRuleSource> {
  $$LegalRuleSourcesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$LegalRuleVersionsTable, List<LegalRuleVersion>>
  _legalRuleVersionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.legalRuleVersions,
        aliasName: 'legal_rule_sources__id__legal_rule_versions__source_id',
      );

  $$LegalRuleVersionsTableProcessedTableManager get legalRuleVersionsRefs {
    final manager = $$LegalRuleVersionsTableTableManager(
      $_db,
      $_db.legalRuleVersions,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _legalRuleVersionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LegalRuleSourcesTableFilterComposer
    extends Composer<_$AppDatabase, $LegalRuleSourcesTable> {
  $$LegalRuleSourcesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTitle => $composableBuilder(
    column: $table.sourceTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authority => $composableBuilder(
    column: $table.authority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gazetteNotificationNo => $composableBuilder(
    column: $table.gazetteNotificationNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get officialUrl => $composableBuilder(
    column: $table.officialUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get publishedDate => $composableBuilder(
    column: $table.publishedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get retrievedAt => $composableBuilder(
    column: $table.retrievedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> legalRuleVersionsRefs(
    Expression<bool> Function($$LegalRuleVersionsTableFilterComposer f) f,
  ) {
    final $$LegalRuleVersionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.legalRuleVersions,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LegalRuleVersionsTableFilterComposer(
            $db: $db,
            $table: $db.legalRuleVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LegalRuleSourcesTableOrderingComposer
    extends Composer<_$AppDatabase, $LegalRuleSourcesTable> {
  $$LegalRuleSourcesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTitle => $composableBuilder(
    column: $table.sourceTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authority => $composableBuilder(
    column: $table.authority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gazetteNotificationNo => $composableBuilder(
    column: $table.gazetteNotificationNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get officialUrl => $composableBuilder(
    column: $table.officialUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get publishedDate => $composableBuilder(
    column: $table.publishedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get retrievedAt => $composableBuilder(
    column: $table.retrievedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LegalRuleSourcesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LegalRuleSourcesTable> {
  $$LegalRuleSourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourceTitle => $composableBuilder(
    column: $table.sourceTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get authority =>
      $composableBuilder(column: $table.authority, builder: (column) => column);

  GeneratedColumn<String> get gazetteNotificationNo => $composableBuilder(
    column: $table.gazetteNotificationNo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get officialUrl => $composableBuilder(
    column: $table.officialUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get publishedDate => $composableBuilder(
    column: $table.publishedDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get retrievedAt => $composableBuilder(
    column: $table.retrievedAt,
    builder: (column) => column,
  );

  Expression<T> legalRuleVersionsRefs<T extends Object>(
    Expression<T> Function($$LegalRuleVersionsTableAnnotationComposer a) f,
  ) {
    final $$LegalRuleVersionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.legalRuleVersions,
          getReferencedColumn: (t) => t.sourceId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LegalRuleVersionsTableAnnotationComposer(
                $db: $db,
                $table: $db.legalRuleVersions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LegalRuleSourcesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LegalRuleSourcesTable,
          LegalRuleSource,
          $$LegalRuleSourcesTableFilterComposer,
          $$LegalRuleSourcesTableOrderingComposer,
          $$LegalRuleSourcesTableAnnotationComposer,
          $$LegalRuleSourcesTableCreateCompanionBuilder,
          $$LegalRuleSourcesTableUpdateCompanionBuilder,
          (LegalRuleSource, $$LegalRuleSourcesTableReferences),
          LegalRuleSource,
          PrefetchHooks Function({bool legalRuleVersionsRefs})
        > {
  $$LegalRuleSourcesTableTableManager(
    _$AppDatabase db,
    $LegalRuleSourcesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LegalRuleSourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LegalRuleSourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LegalRuleSourcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sourceTitle = const Value.absent(),
                Value<String> authority = const Value.absent(),
                Value<String?> gazetteNotificationNo = const Value.absent(),
                Value<String> officialUrl = const Value.absent(),
                Value<String?> publishedDate = const Value.absent(),
                Value<DateTime> retrievedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LegalRuleSourcesCompanion(
                id: id,
                sourceTitle: sourceTitle,
                authority: authority,
                gazetteNotificationNo: gazetteNotificationNo,
                officialUrl: officialUrl,
                publishedDate: publishedDate,
                retrievedAt: retrievedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sourceTitle,
                required String authority,
                Value<String?> gazetteNotificationNo = const Value.absent(),
                required String officialUrl,
                Value<String?> publishedDate = const Value.absent(),
                required DateTime retrievedAt,
                Value<int> rowid = const Value.absent(),
              }) => LegalRuleSourcesCompanion.insert(
                id: id,
                sourceTitle: sourceTitle,
                authority: authority,
                gazetteNotificationNo: gazetteNotificationNo,
                officialUrl: officialUrl,
                publishedDate: publishedDate,
                retrievedAt: retrievedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LegalRuleSourcesTable, LegalRuleSource>(table),
                  $$LegalRuleSourcesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({legalRuleVersionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (legalRuleVersionsRefs) db.legalRuleVersions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (legalRuleVersionsRefs)
                    await $_getPrefetchedDataByColumns<
                      LegalRuleSource,
                      $LegalRuleSourcesTable,
                      LegalRuleVersion,
                      $LegalRuleVersionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$LegalRuleSourcesTableReferences
                          ._legalRuleVersionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$LegalRuleSourcesTableReferences(
                            db,
                            table,
                            p0,
                          ).legalRuleVersionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'source_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$LegalRuleSourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LegalRuleSourcesTable,
      LegalRuleSource,
      $$LegalRuleSourcesTableFilterComposer,
      $$LegalRuleSourcesTableOrderingComposer,
      $$LegalRuleSourcesTableAnnotationComposer,
      $$LegalRuleSourcesTableCreateCompanionBuilder,
      $$LegalRuleSourcesTableUpdateCompanionBuilder,
      (LegalRuleSource, $$LegalRuleSourcesTableReferences),
      LegalRuleSource,
      PrefetchHooks Function({bool legalRuleVersionsRefs})
    >;
typedef $$LegalRulesTableCreateCompanionBuilder = LegalRulesCompanion Function({
  required String id,
  required String ruleCode,
  required String actOrRuleName,
  required String clauseReference,
  required String requiredDeclarationField,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$LegalRulesTableUpdateCompanionBuilder = LegalRulesCompanion Function({
  Value<String> id,
  Value<String> ruleCode,
  Value<String> actOrRuleName,
  Value<String> clauseReference,
  Value<String> requiredDeclarationField,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$LegalRulesTableReferences
    extends BaseReferences<_$AppDatabase, $LegalRulesTable, LegalRule> {
  $$LegalRulesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LegalRuleVersionsTable, List<LegalRuleVersion>>
  _legalRuleVersionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.legalRuleVersions,
        aliasName: 'legal_rules__id__legal_rule_versions__legal_rule_id',
      );

  $$LegalRuleVersionsTableProcessedTableManager get legalRuleVersionsRefs {
    final manager = $$LegalRuleVersionsTableTableManager(
      $_db,
      $_db.legalRuleVersions,
    ).filter((f) => f.legalRuleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _legalRuleVersionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LegalRulesTableFilterComposer
    extends Composer<_$AppDatabase, $LegalRulesTable> {
  $$LegalRulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ruleCode => $composableBuilder(
    column: $table.ruleCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actOrRuleName => $composableBuilder(
    column: $table.actOrRuleName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clauseReference => $composableBuilder(
    column: $table.clauseReference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requiredDeclarationField => $composableBuilder(
    column: $table.requiredDeclarationField,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> legalRuleVersionsRefs(
    Expression<bool> Function($$LegalRuleVersionsTableFilterComposer f) f,
  ) {
    final $$LegalRuleVersionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.legalRuleVersions,
      getReferencedColumn: (t) => t.legalRuleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LegalRuleVersionsTableFilterComposer(
            $db: $db,
            $table: $db.legalRuleVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LegalRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $LegalRulesTable> {
  $$LegalRulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ruleCode => $composableBuilder(
    column: $table.ruleCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actOrRuleName => $composableBuilder(
    column: $table.actOrRuleName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clauseReference => $composableBuilder(
    column: $table.clauseReference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requiredDeclarationField => $composableBuilder(
    column: $table.requiredDeclarationField,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LegalRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LegalRulesTable> {
  $$LegalRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ruleCode =>
      $composableBuilder(column: $table.ruleCode, builder: (column) => column);

  GeneratedColumn<String> get actOrRuleName => $composableBuilder(
    column: $table.actOrRuleName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clauseReference => $composableBuilder(
    column: $table.clauseReference,
    builder: (column) => column,
  );

  GeneratedColumn<String> get requiredDeclarationField => $composableBuilder(
    column: $table.requiredDeclarationField,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> legalRuleVersionsRefs<T extends Object>(
    Expression<T> Function($$LegalRuleVersionsTableAnnotationComposer a) f,
  ) {
    final $$LegalRuleVersionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.legalRuleVersions,
          getReferencedColumn: (t) => t.legalRuleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LegalRuleVersionsTableAnnotationComposer(
                $db: $db,
                $table: $db.legalRuleVersions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LegalRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LegalRulesTable,
          LegalRule,
          $$LegalRulesTableFilterComposer,
          $$LegalRulesTableOrderingComposer,
          $$LegalRulesTableAnnotationComposer,
          $$LegalRulesTableCreateCompanionBuilder,
          $$LegalRulesTableUpdateCompanionBuilder,
          (LegalRule, $$LegalRulesTableReferences),
          LegalRule,
          PrefetchHooks Function({bool legalRuleVersionsRefs})
        > {
  $$LegalRulesTableTableManager(_$AppDatabase db, $LegalRulesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LegalRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LegalRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LegalRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> ruleCode = const Value.absent(),
                Value<String> actOrRuleName = const Value.absent(),
                Value<String> clauseReference = const Value.absent(),
                Value<String> requiredDeclarationField = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LegalRulesCompanion(
                id: id,
                ruleCode: ruleCode,
                actOrRuleName: actOrRuleName,
                clauseReference: clauseReference,
                requiredDeclarationField: requiredDeclarationField,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String ruleCode,
                required String actOrRuleName,
                required String clauseReference,
                required String requiredDeclarationField,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => LegalRulesCompanion.insert(
                id: id,
                ruleCode: ruleCode,
                actOrRuleName: actOrRuleName,
                clauseReference: clauseReference,
                requiredDeclarationField: requiredDeclarationField,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LegalRulesTable, LegalRule>(table),
                  $$LegalRulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({legalRuleVersionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (legalRuleVersionsRefs) db.legalRuleVersions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (legalRuleVersionsRefs)
                    await $_getPrefetchedDataByColumns<
                      LegalRule,
                      $LegalRulesTable,
                      LegalRuleVersion,
                      $LegalRuleVersionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$LegalRulesTableReferences
                          ._legalRuleVersionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$LegalRulesTableReferences(
                            db,
                            table,
                            p0,
                          ).legalRuleVersionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'legal_rule_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$LegalRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LegalRulesTable,
      LegalRule,
      $$LegalRulesTableFilterComposer,
      $$LegalRulesTableOrderingComposer,
      $$LegalRulesTableAnnotationComposer,
      $$LegalRulesTableCreateCompanionBuilder,
      $$LegalRulesTableUpdateCompanionBuilder,
      (LegalRule, $$LegalRulesTableReferences),
      LegalRule,
      PrefetchHooks Function({bool legalRuleVersionsRefs})
    >;
typedef $$LegalRuleVersionsTableCreateCompanionBuilder =
    LegalRuleVersionsCompanion Function({
      required String id,
      required String legalRuleId,
      Value<String?> sourceId,
      required String versionTag,
      required String requirementText,
      Value<String> applicabilityConditionsJson,
      Value<String> exemptionsJson,
      required String effectiveFrom,
      Value<String?> effectiveTo,
      required String verificationStatus,
      Value<String> approvalStatus,
      required String sha256Hash,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$LegalRuleVersionsTableUpdateCompanionBuilder =
    LegalRuleVersionsCompanion Function({
      Value<String> id,
      Value<String> legalRuleId,
      Value<String?> sourceId,
      Value<String> versionTag,
      Value<String> requirementText,
      Value<String> applicabilityConditionsJson,
      Value<String> exemptionsJson,
      Value<String> effectiveFrom,
      Value<String?> effectiveTo,
      Value<String> verificationStatus,
      Value<String> approvalStatus,
      Value<String> sha256Hash,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$LegalRuleVersionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LegalRuleVersionsTable,
          LegalRuleVersion
        > {
  $$LegalRuleVersionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LegalRulesTable _legalRuleIdTable(_$AppDatabase db) => db.legalRules
      .createAlias('legal_rule_versions__legal_rule_id__legal_rules__id');

  $$LegalRulesTableProcessedTableManager get legalRuleId {
    final $_column = $_itemColumn<String>('legal_rule_id')!;

    final manager = $$LegalRulesTableTableManager(
      $_db,
      $_db.legalRules,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_legalRuleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LegalRuleSourcesTable _sourceIdTable(_$AppDatabase db) => db
      .legalRuleSources
      .createAlias('legal_rule_versions__source_id__legal_rule_sources__id');

  $$LegalRuleSourcesTableProcessedTableManager? get sourceId {
    final $_column = $_itemColumn<String>('source_id');
    if ($_column == null) return null;
    final manager = $$LegalRuleSourcesTableTableManager(
      $_db,
      $_db.legalRuleSources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ValidationResultsTable, List<ValidationResult>>
  _validationResultsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.validationResults,
    aliasName:
        'legal_rule_versions__id__validation_results__legal_rule_version_id',
  );

  $$ValidationResultsTableProcessedTableManager get validationResultsRefs {
    final manager =
        $$ValidationResultsTableTableManager(
          $_db,
          $_db.validationResults,
        ).filter(
          (f) => f.legalRuleVersionId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _validationResultsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LegalRuleVersionsTableFilterComposer
    extends Composer<_$AppDatabase, $LegalRuleVersionsTable> {
  $$LegalRuleVersionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get versionTag => $composableBuilder(
    column: $table.versionTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requirementText => $composableBuilder(
    column: $table.requirementText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get applicabilityConditionsJson => $composableBuilder(
    column: $table.applicabilityConditionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exemptionsJson => $composableBuilder(
    column: $table.exemptionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get effectiveTo => $composableBuilder(
    column: $table.effectiveTo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get approvalStatus => $composableBuilder(
    column: $table.approvalStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256Hash => $composableBuilder(
    column: $table.sha256Hash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$LegalRulesTableFilterComposer get legalRuleId {
    final $$LegalRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.legalRuleId,
      referencedTable: $db.legalRules,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LegalRulesTableFilterComposer(
            $db: $db,
            $table: $db.legalRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LegalRuleSourcesTableFilterComposer get sourceId {
    final $$LegalRuleSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.legalRuleSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LegalRuleSourcesTableFilterComposer(
            $db: $db,
            $table: $db.legalRuleSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> validationResultsRefs(
    Expression<bool> Function($$ValidationResultsTableFilterComposer f) f,
  ) {
    final $$ValidationResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.validationResults,
      getReferencedColumn: (t) => t.legalRuleVersionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ValidationResultsTableFilterComposer(
            $db: $db,
            $table: $db.validationResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LegalRuleVersionsTableOrderingComposer
    extends Composer<_$AppDatabase, $LegalRuleVersionsTable> {
  $$LegalRuleVersionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get versionTag => $composableBuilder(
    column: $table.versionTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requirementText => $composableBuilder(
    column: $table.requirementText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get applicabilityConditionsJson => $composableBuilder(
    column: $table.applicabilityConditionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exemptionsJson => $composableBuilder(
    column: $table.exemptionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get effectiveTo => $composableBuilder(
    column: $table.effectiveTo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get approvalStatus => $composableBuilder(
    column: $table.approvalStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256Hash => $composableBuilder(
    column: $table.sha256Hash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$LegalRulesTableOrderingComposer get legalRuleId {
    final $$LegalRulesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.legalRuleId,
      referencedTable: $db.legalRules,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LegalRulesTableOrderingComposer(
            $db: $db,
            $table: $db.legalRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LegalRuleSourcesTableOrderingComposer get sourceId {
    final $$LegalRuleSourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.legalRuleSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LegalRuleSourcesTableOrderingComposer(
            $db: $db,
            $table: $db.legalRuleSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LegalRuleVersionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LegalRuleVersionsTable> {
  $$LegalRuleVersionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get versionTag => $composableBuilder(
    column: $table.versionTag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get requirementText => $composableBuilder(
    column: $table.requirementText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get applicabilityConditionsJson => $composableBuilder(
    column: $table.applicabilityConditionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exemptionsJson => $composableBuilder(
    column: $table.exemptionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => column,
  );

  GeneratedColumn<String> get effectiveTo => $composableBuilder(
    column: $table.effectiveTo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get approvalStatus => $composableBuilder(
    column: $table.approvalStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sha256Hash => $composableBuilder(
    column: $table.sha256Hash,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$LegalRulesTableAnnotationComposer get legalRuleId {
    final $$LegalRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.legalRuleId,
      referencedTable: $db.legalRules,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LegalRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.legalRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LegalRuleSourcesTableAnnotationComposer get sourceId {
    final $$LegalRuleSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.legalRuleSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LegalRuleSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.legalRuleSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> validationResultsRefs<T extends Object>(
    Expression<T> Function($$ValidationResultsTableAnnotationComposer a) f,
  ) {
    final $$ValidationResultsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.validationResults,
          getReferencedColumn: (t) => t.legalRuleVersionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ValidationResultsTableAnnotationComposer(
                $db: $db,
                $table: $db.validationResults,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LegalRuleVersionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LegalRuleVersionsTable,
          LegalRuleVersion,
          $$LegalRuleVersionsTableFilterComposer,
          $$LegalRuleVersionsTableOrderingComposer,
          $$LegalRuleVersionsTableAnnotationComposer,
          $$LegalRuleVersionsTableCreateCompanionBuilder,
          $$LegalRuleVersionsTableUpdateCompanionBuilder,
          (LegalRuleVersion, $$LegalRuleVersionsTableReferences),
          LegalRuleVersion,
          PrefetchHooks Function({
            bool legalRuleId,
            bool sourceId,
            bool validationResultsRefs,
          })
        > {
  $$LegalRuleVersionsTableTableManager(
    _$AppDatabase db,
    $LegalRuleVersionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LegalRuleVersionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LegalRuleVersionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LegalRuleVersionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> legalRuleId = const Value.absent(),
                Value<String?> sourceId = const Value.absent(),
                Value<String> versionTag = const Value.absent(),
                Value<String> requirementText = const Value.absent(),
                Value<String> applicabilityConditionsJson =
                    const Value.absent(),
                Value<String> exemptionsJson = const Value.absent(),
                Value<String> effectiveFrom = const Value.absent(),
                Value<String?> effectiveTo = const Value.absent(),
                Value<String> verificationStatus = const Value.absent(),
                Value<String> approvalStatus = const Value.absent(),
                Value<String> sha256Hash = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LegalRuleVersionsCompanion(
                id: id,
                legalRuleId: legalRuleId,
                sourceId: sourceId,
                versionTag: versionTag,
                requirementText: requirementText,
                applicabilityConditionsJson: applicabilityConditionsJson,
                exemptionsJson: exemptionsJson,
                effectiveFrom: effectiveFrom,
                effectiveTo: effectiveTo,
                verificationStatus: verificationStatus,
                approvalStatus: approvalStatus,
                sha256Hash: sha256Hash,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String legalRuleId,
                Value<String?> sourceId = const Value.absent(),
                required String versionTag,
                required String requirementText,
                Value<String> applicabilityConditionsJson =
                    const Value.absent(),
                Value<String> exemptionsJson = const Value.absent(),
                required String effectiveFrom,
                Value<String?> effectiveTo = const Value.absent(),
                required String verificationStatus,
                Value<String> approvalStatus = const Value.absent(),
                required String sha256Hash,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => LegalRuleVersionsCompanion.insert(
                id: id,
                legalRuleId: legalRuleId,
                sourceId: sourceId,
                versionTag: versionTag,
                requirementText: requirementText,
                applicabilityConditionsJson: applicabilityConditionsJson,
                exemptionsJson: exemptionsJson,
                effectiveFrom: effectiveFrom,
                effectiveTo: effectiveTo,
                verificationStatus: verificationStatus,
                approvalStatus: approvalStatus,
                sha256Hash: sha256Hash,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LegalRuleVersionsTable, LegalRuleVersion>(table),
                  $$LegalRuleVersionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                legalRuleId = false,
                sourceId = false,
                validationResultsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (validationResultsRefs) db.validationResults,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (legalRuleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.legalRuleId,
                            referencedTable: $$LegalRuleVersionsTableReferences
                                ._legalRuleIdTable(db),
                            referencedColumn: $$LegalRuleVersionsTableReferences
                                ._legalRuleIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (sourceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sourceId,
                            referencedTable: $$LegalRuleVersionsTableReferences
                                ._sourceIdTable(db),
                            referencedColumn: $$LegalRuleVersionsTableReferences
                                ._sourceIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (validationResultsRefs)
                        await $_getPrefetchedDataByColumns<
                          LegalRuleVersion,
                          $LegalRuleVersionsTable,
                          ValidationResult,
                          $ValidationResultsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LegalRuleVersionsTableReferences
                              ._validationResultsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LegalRuleVersionsTableReferences(
                                db,
                                table,
                                p0,
                              ).validationResultsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'legal_rule_version_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LegalRuleVersionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LegalRuleVersionsTable,
      LegalRuleVersion,
      $$LegalRuleVersionsTableFilterComposer,
      $$LegalRuleVersionsTableOrderingComposer,
      $$LegalRuleVersionsTableAnnotationComposer,
      $$LegalRuleVersionsTableCreateCompanionBuilder,
      $$LegalRuleVersionsTableUpdateCompanionBuilder,
      (LegalRuleVersion, $$LegalRuleVersionsTableReferences),
      LegalRuleVersion,
      PrefetchHooks Function({
        bool legalRuleId,
        bool sourceId,
        bool validationResultsRefs,
      })
    >;
typedef $$ComplaintsTableCreateCompanionBuilder = ComplaintsCompanion Function({
  required String id,
  required String complaintCode,
  required String customerId,
  Value<String?> assignedInspectorId,
  Value<String?> productId,
  required String productName,
  required String category,
  required String storeLocation,
  Value<double?> geoLat,
  Value<double?> geoLng,
  required String reason,
  required String description,
  Value<String> priority,
  Value<String> currentStatus,
  Value<String?> evidenceImageRelPath,
  Value<String> syncState,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$ComplaintsTableUpdateCompanionBuilder = ComplaintsCompanion Function({
  Value<String> id,
  Value<String> complaintCode,
  Value<String> customerId,
  Value<String?> assignedInspectorId,
  Value<String?> productId,
  Value<String> productName,
  Value<String> category,
  Value<String> storeLocation,
  Value<double?> geoLat,
  Value<double?> geoLng,
  Value<String> reason,
  Value<String> description,
  Value<String> priority,
  Value<String> currentStatus,
  Value<String?> evidenceImageRelPath,
  Value<String> syncState,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$ComplaintsTableReferences
    extends BaseReferences<_$AppDatabase, $ComplaintsTable, Complaint> {
  $$ComplaintsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _customerIdTable(_$AppDatabase db) =>
      db.users.createAlias('complaints__customer_id__users__id');

  $$UsersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<String>('customer_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _assignedInspectorIdTable(_$AppDatabase db) =>
      db.users.createAlias('complaints__assigned_inspector_id__users__id');

  $$UsersTableProcessedTableManager? get assignedInspectorId {
    final $_column = $_itemColumn<String>('assigned_inspector_id');
    if ($_column == null) return null;
    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_assignedInspectorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('complaints__product_id__products__id');

  $$ProductsTableProcessedTableManager? get productId {
    final $_column = $_itemColumn<String>('product_id');
    if ($_column == null) return null;
    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ComplaintStatusHistoryTable,
    List<ComplaintStatusHistoryData>
  >
  _complaintStatusHistoryRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.complaintStatusHistory,
        aliasName: 'complaints__id__complaint_status_history__complaint_id',
      );

  $$ComplaintStatusHistoryTableProcessedTableManager
  get complaintStatusHistoryRefs {
    final manager = $$ComplaintStatusHistoryTableTableManager(
      $_db,
      $_db.complaintStatusHistory,
    ).filter((f) => f.complaintId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _complaintStatusHistoryRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InspectionsTable, List<Inspection>>
  _inspectionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.inspections,
    aliasName: 'complaints__id__inspections__source_complaint_id',
  );

  $$InspectionsTableProcessedTableManager get inspectionsRefs {
    final manager = $$InspectionsTableTableManager($_db, $_db.inspections)
        .filter(
          (f) => f.sourceComplaintId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_inspectionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ComplaintsTableFilterComposer
    extends Composer<_$AppDatabase, $ComplaintsTable> {
  $$ComplaintsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get complaintCode => $composableBuilder(
    column: $table.complaintCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storeLocation => $composableBuilder(
    column: $table.storeLocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get geoLat => $composableBuilder(
    column: $table.geoLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get geoLng => $composableBuilder(
    column: $table.geoLng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currentStatus => $composableBuilder(
    column: $table.currentStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get evidenceImageRelPath => $composableBuilder(
    column: $table.evidenceImageRelPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncState => $composableBuilder(
    column: $table.syncState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get customerId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get assignedInspectorId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assignedInspectorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> complaintStatusHistoryRefs(
    Expression<bool> Function($$ComplaintStatusHistoryTableFilterComposer f) f,
  ) {
    final $$ComplaintStatusHistoryTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.complaintStatusHistory,
          getReferencedColumn: (t) => t.complaintId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComplaintStatusHistoryTableFilterComposer(
                $db: $db,
                $table: $db.complaintStatusHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> inspectionsRefs(
    Expression<bool> Function($$InspectionsTableFilterComposer f) f,
  ) {
    final $$InspectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.sourceComplaintId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableFilterComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ComplaintsTableOrderingComposer
    extends Composer<_$AppDatabase, $ComplaintsTable> {
  $$ComplaintsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get complaintCode => $composableBuilder(
    column: $table.complaintCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storeLocation => $composableBuilder(
    column: $table.storeLocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get geoLat => $composableBuilder(
    column: $table.geoLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get geoLng => $composableBuilder(
    column: $table.geoLng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currentStatus => $composableBuilder(
    column: $table.currentStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evidenceImageRelPath => $composableBuilder(
    column: $table.evidenceImageRelPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncState => $composableBuilder(
    column: $table.syncState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get customerId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get assignedInspectorId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assignedInspectorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComplaintsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComplaintsTable> {
  $$ComplaintsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get complaintCode => $composableBuilder(
    column: $table.complaintCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get storeLocation => $composableBuilder(
    column: $table.storeLocation,
    builder: (column) => column,
  );

  GeneratedColumn<double> get geoLat =>
      $composableBuilder(column: $table.geoLat, builder: (column) => column);

  GeneratedColumn<double> get geoLng =>
      $composableBuilder(column: $table.geoLng, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get currentStatus => $composableBuilder(
    column: $table.currentStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get evidenceImageRelPath => $composableBuilder(
    column: $table.evidenceImageRelPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncState =>
      $composableBuilder(column: $table.syncState, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get customerId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get assignedInspectorId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assignedInspectorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> complaintStatusHistoryRefs<T extends Object>(
    Expression<T> Function($$ComplaintStatusHistoryTableAnnotationComposer a) f,
  ) {
    final $$ComplaintStatusHistoryTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.complaintStatusHistory,
          getReferencedColumn: (t) => t.complaintId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComplaintStatusHistoryTableAnnotationComposer(
                $db: $db,
                $table: $db.complaintStatusHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> inspectionsRefs<T extends Object>(
    Expression<T> Function($$InspectionsTableAnnotationComposer a) f,
  ) {
    final $$InspectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.sourceComplaintId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ComplaintsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComplaintsTable,
          Complaint,
          $$ComplaintsTableFilterComposer,
          $$ComplaintsTableOrderingComposer,
          $$ComplaintsTableAnnotationComposer,
          $$ComplaintsTableCreateCompanionBuilder,
          $$ComplaintsTableUpdateCompanionBuilder,
          (Complaint, $$ComplaintsTableReferences),
          Complaint,
          PrefetchHooks Function({
            bool customerId,
            bool assignedInspectorId,
            bool productId,
            bool complaintStatusHistoryRefs,
            bool inspectionsRefs,
          })
        > {
  $$ComplaintsTableTableManager(_$AppDatabase db, $ComplaintsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComplaintsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ComplaintsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ComplaintsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> complaintCode = const Value.absent(),
                Value<String> customerId = const Value.absent(),
                Value<String?> assignedInspectorId = const Value.absent(),
                Value<String?> productId = const Value.absent(),
                Value<String> productName = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> storeLocation = const Value.absent(),
                Value<double?> geoLat = const Value.absent(),
                Value<double?> geoLng = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String> currentStatus = const Value.absent(),
                Value<String?> evidenceImageRelPath = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ComplaintsCompanion(
                id: id,
                complaintCode: complaintCode,
                customerId: customerId,
                assignedInspectorId: assignedInspectorId,
                productId: productId,
                productName: productName,
                category: category,
                storeLocation: storeLocation,
                geoLat: geoLat,
                geoLng: geoLng,
                reason: reason,
                description: description,
                priority: priority,
                currentStatus: currentStatus,
                evidenceImageRelPath: evidenceImageRelPath,
                syncState: syncState,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String complaintCode,
                required String customerId,
                Value<String?> assignedInspectorId = const Value.absent(),
                Value<String?> productId = const Value.absent(),
                required String productName,
                required String category,
                required String storeLocation,
                Value<double?> geoLat = const Value.absent(),
                Value<double?> geoLng = const Value.absent(),
                required String reason,
                required String description,
                Value<String> priority = const Value.absent(),
                Value<String> currentStatus = const Value.absent(),
                Value<String?> evidenceImageRelPath = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ComplaintsCompanion.insert(
                id: id,
                complaintCode: complaintCode,
                customerId: customerId,
                assignedInspectorId: assignedInspectorId,
                productId: productId,
                productName: productName,
                category: category,
                storeLocation: storeLocation,
                geoLat: geoLat,
                geoLng: geoLng,
                reason: reason,
                description: description,
                priority: priority,
                currentStatus: currentStatus,
                evidenceImageRelPath: evidenceImageRelPath,
                syncState: syncState,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ComplaintsTable, Complaint>(table),
                  $$ComplaintsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                customerId = false,
                assignedInspectorId = false,
                productId = false,
                complaintStatusHistoryRefs = false,
                inspectionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (complaintStatusHistoryRefs) db.complaintStatusHistory,
                    if (inspectionsRefs) db.inspections,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (customerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.customerId,
                            referencedTable: $$ComplaintsTableReferences
                                ._customerIdTable(db),
                            referencedColumn: $$ComplaintsTableReferences
                                ._customerIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (assignedInspectorId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.assignedInspectorId,
                            referencedTable: $$ComplaintsTableReferences
                                ._assignedInspectorIdTable(db),
                            referencedColumn: $$ComplaintsTableReferences
                                ._assignedInspectorIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$ComplaintsTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$ComplaintsTableReferences
                                ._productIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (complaintStatusHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          Complaint,
                          $ComplaintsTable,
                          ComplaintStatusHistoryData,
                          $ComplaintStatusHistoryTable
                        >(
                          currentTable: table,
                          referencedTable: $$ComplaintsTableReferences
                              ._complaintStatusHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ComplaintsTableReferences(
                                db,
                                table,
                                p0,
                              ).complaintStatusHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'complaint_id',
                          typedResults: items,
                        ),
                      if (inspectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Complaint,
                          $ComplaintsTable,
                          Inspection,
                          $InspectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ComplaintsTableReferences
                              ._inspectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ComplaintsTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'source_complaint_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ComplaintsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComplaintsTable,
      Complaint,
      $$ComplaintsTableFilterComposer,
      $$ComplaintsTableOrderingComposer,
      $$ComplaintsTableAnnotationComposer,
      $$ComplaintsTableCreateCompanionBuilder,
      $$ComplaintsTableUpdateCompanionBuilder,
      (Complaint, $$ComplaintsTableReferences),
      Complaint,
      PrefetchHooks Function({
        bool customerId,
        bool assignedInspectorId,
        bool productId,
        bool complaintStatusHistoryRefs,
        bool inspectionsRefs,
      })
    >;
typedef $$ComplaintStatusHistoryTableCreateCompanionBuilder =
    ComplaintStatusHistoryCompanion Function({
      required String id,
      required String complaintId,
      Value<String?> previousStatus,
      required String newStatus,
      required String changedBy,
      Value<String?> note,
      required DateTime changedAt,
      Value<int> rowid,
    });
typedef $$ComplaintStatusHistoryTableUpdateCompanionBuilder =
    ComplaintStatusHistoryCompanion Function({
      Value<String> id,
      Value<String> complaintId,
      Value<String?> previousStatus,
      Value<String> newStatus,
      Value<String> changedBy,
      Value<String?> note,
      Value<DateTime> changedAt,
      Value<int> rowid,
    });

final class $$ComplaintStatusHistoryTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ComplaintStatusHistoryTable,
          ComplaintStatusHistoryData
        > {
  $$ComplaintStatusHistoryTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ComplaintsTable _complaintIdTable(_$AppDatabase db) => db.complaints
      .createAlias('complaint_status_history__complaint_id__complaints__id');

  $$ComplaintsTableProcessedTableManager get complaintId {
    final $_column = $_itemColumn<String>('complaint_id')!;

    final manager = $$ComplaintsTableTableManager(
      $_db,
      $_db.complaints,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_complaintIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _changedByTable(_$AppDatabase db) =>
      db.users.createAlias('complaint_status_history__changed_by__users__id');

  $$UsersTableProcessedTableManager get changedBy {
    final $_column = $_itemColumn<String>('changed_by')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_changedByTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ComplaintStatusHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $ComplaintStatusHistoryTable> {
  $$ComplaintStatusHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get previousStatus => $composableBuilder(
    column: $table.previousStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newStatus => $composableBuilder(
    column: $table.newStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ComplaintsTableFilterComposer get complaintId {
    final $$ComplaintsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.complaintId,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableFilterComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get changedBy {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.changedBy,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComplaintStatusHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $ComplaintStatusHistoryTable> {
  $$ComplaintStatusHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get previousStatus => $composableBuilder(
    column: $table.previousStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newStatus => $composableBuilder(
    column: $table.newStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ComplaintsTableOrderingComposer get complaintId {
    final $$ComplaintsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.complaintId,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableOrderingComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get changedBy {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.changedBy,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComplaintStatusHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComplaintStatusHistoryTable> {
  $$ComplaintStatusHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get previousStatus => $composableBuilder(
    column: $table.previousStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get newStatus =>
      $composableBuilder(column: $table.newStatus, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  $$ComplaintsTableAnnotationComposer get complaintId {
    final $$ComplaintsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.complaintId,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableAnnotationComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get changedBy {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.changedBy,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComplaintStatusHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComplaintStatusHistoryTable,
          ComplaintStatusHistoryData,
          $$ComplaintStatusHistoryTableFilterComposer,
          $$ComplaintStatusHistoryTableOrderingComposer,
          $$ComplaintStatusHistoryTableAnnotationComposer,
          $$ComplaintStatusHistoryTableCreateCompanionBuilder,
          $$ComplaintStatusHistoryTableUpdateCompanionBuilder,
          (ComplaintStatusHistoryData, $$ComplaintStatusHistoryTableReferences),
          ComplaintStatusHistoryData,
          PrefetchHooks Function({bool complaintId, bool changedBy})
        > {
  $$ComplaintStatusHistoryTableTableManager(
    _$AppDatabase db,
    $ComplaintStatusHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComplaintStatusHistoryTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ComplaintStatusHistoryTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ComplaintStatusHistoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> complaintId = const Value.absent(),
                Value<String?> previousStatus = const Value.absent(),
                Value<String> newStatus = const Value.absent(),
                Value<String> changedBy = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> changedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ComplaintStatusHistoryCompanion(
                id: id,
                complaintId: complaintId,
                previousStatus: previousStatus,
                newStatus: newStatus,
                changedBy: changedBy,
                note: note,
                changedAt: changedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String complaintId,
                Value<String?> previousStatus = const Value.absent(),
                required String newStatus,
                required String changedBy,
                Value<String?> note = const Value.absent(),
                required DateTime changedAt,
                Value<int> rowid = const Value.absent(),
              }) => ComplaintStatusHistoryCompanion.insert(
                id: id,
                complaintId: complaintId,
                previousStatus: previousStatus,
                newStatus: newStatus,
                changedBy: changedBy,
                note: note,
                changedAt: changedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ComplaintStatusHistoryTable,
                    ComplaintStatusHistoryData
                  >(table),
                  $$ComplaintStatusHistoryTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({complaintId = false, changedBy = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (complaintId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.complaintId,
                        referencedTable: $$ComplaintStatusHistoryTableReferences
                            ._complaintIdTable(db),
                        referencedColumn:
                            $$ComplaintStatusHistoryTableReferences
                                ._complaintIdTable(db)
                                .id,
                      ) as T;
                    }
                    if (changedBy) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.changedBy,
                        referencedTable: $$ComplaintStatusHistoryTableReferences
                            ._changedByTable(db),
                        referencedColumn:
                            $$ComplaintStatusHistoryTableReferences
                                ._changedByTable(db)
                                .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ComplaintStatusHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComplaintStatusHistoryTable,
      ComplaintStatusHistoryData,
      $$ComplaintStatusHistoryTableFilterComposer,
      $$ComplaintStatusHistoryTableOrderingComposer,
      $$ComplaintStatusHistoryTableAnnotationComposer,
      $$ComplaintStatusHistoryTableCreateCompanionBuilder,
      $$ComplaintStatusHistoryTableUpdateCompanionBuilder,
      (ComplaintStatusHistoryData, $$ComplaintStatusHistoryTableReferences),
      ComplaintStatusHistoryData,
      PrefetchHooks Function({bool complaintId, bool changedBy})
    >;
typedef $$InspectionsTableCreateCompanionBuilder =
    InspectionsCompanion Function({
      required String id,
      required String inspectionCode,
      required String inspectorId,
      Value<String?> packageId,
      Value<String?> sourceComplaintId,
      required String offlineClientUuid,
      required String productName,
      required String category,
      required String packageType,
      Value<String> saleChannel,
      required String referenceDate,
      Value<String> overallStatus,
      Value<double?> riskScore,
      Value<String> syncState,
      required DateTime createdAt,
      Value<DateTime?> finalizedAt,
      Value<int> rowid,
    });
typedef $$InspectionsTableUpdateCompanionBuilder =
    InspectionsCompanion Function({
      Value<String> id,
      Value<String> inspectionCode,
      Value<String> inspectorId,
      Value<String?> packageId,
      Value<String?> sourceComplaintId,
      Value<String> offlineClientUuid,
      Value<String> productName,
      Value<String> category,
      Value<String> packageType,
      Value<String> saleChannel,
      Value<String> referenceDate,
      Value<String> overallStatus,
      Value<double?> riskScore,
      Value<String> syncState,
      Value<DateTime> createdAt,
      Value<DateTime?> finalizedAt,
      Value<int> rowid,
    });

final class $$InspectionsTableReferences
    extends BaseReferences<_$AppDatabase, $InspectionsTable, Inspection> {
  $$InspectionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _inspectorIdTable(_$AppDatabase db) =>
      db.users.createAlias('inspections__inspector_id__users__id');

  $$UsersTableProcessedTableManager get inspectorId {
    final $_column = $_itemColumn<String>('inspector_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PackagesTable _packageIdTable(_$AppDatabase db) =>
      db.packages.createAlias('inspections__package_id__packages__id');

  $$PackagesTableProcessedTableManager? get packageId {
    final $_column = $_itemColumn<String>('package_id');
    if ($_column == null) return null;
    final manager = $$PackagesTableTableManager(
      $_db,
      $_db.packages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_packageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ComplaintsTable _sourceComplaintIdTable(_$AppDatabase db) => db
      .complaints
      .createAlias('inspections__source_complaint_id__complaints__id');

  $$ComplaintsTableProcessedTableManager? get sourceComplaintId {
    final $_column = $_itemColumn<String>('source_complaint_id');
    if ($_column == null) return null;
    final manager = $$ComplaintsTableTableManager(
      $_db,
      $_db.complaints,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceComplaintIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$InspectionImagesTable, List<InspectionImage>>
  _inspectionImagesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.inspectionImages,
    aliasName: 'inspections__id__inspection_images__inspection_id',
  );

  $$InspectionImagesTableProcessedTableManager get inspectionImagesRefs {
    final manager = $$InspectionImagesTableTableManager(
      $_db,
      $_db.inspectionImages,
    ).filter((f) => f.inspectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inspectionImagesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ExtractedDeclarationsTable,
    List<ExtractedDeclaration>
  >
  _extractedDeclarationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.extractedDeclarations,
        aliasName: 'inspections__id__extracted_declarations__inspection_id',
      );

  $$ExtractedDeclarationsTableProcessedTableManager
  get extractedDeclarationsRefs {
    final manager = $$ExtractedDeclarationsTableTableManager(
      $_db,
      $_db.extractedDeclarations,
    ).filter((f) => f.inspectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _extractedDeclarationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $InspectionSnapshotsTable,
    List<InspectionSnapshot>
  >
  _inspectionSnapshotsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inspectionSnapshots,
        aliasName: 'inspections__id__inspection_snapshots__inspection_id',
      );

  $$InspectionSnapshotsTableProcessedTableManager get inspectionSnapshotsRefs {
    final manager = $$InspectionSnapshotsTableTableManager(
      $_db,
      $_db.inspectionSnapshots,
    ).filter((f) => f.inspectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inspectionSnapshotsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ValidationResultsTable, List<ValidationResult>>
  _validationResultsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.validationResults,
        aliasName: 'inspections__id__validation_results__inspection_id',
      );

  $$ValidationResultsTableProcessedTableManager get validationResultsRefs {
    final manager = $$ValidationResultsTableTableManager(
      $_db,
      $_db.validationResults,
    ).filter((f) => f.inspectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _validationResultsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ViolationsTable, List<Violation>>
  _violationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.violations,
    aliasName: 'inspections__id__violations__inspection_id',
  );

  $$ViolationsTableProcessedTableManager get violationsRefs {
    final manager = $$ViolationsTableTableManager(
      $_db,
      $_db.violations,
    ).filter((f) => f.inspectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_violationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InspectorReviewsTable, List<InspectorReview>>
  _inspectorReviewsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.inspectorReviews,
    aliasName: 'inspections__id__inspector_reviews__inspection_id',
  );

  $$InspectorReviewsTableProcessedTableManager get inspectorReviewsRefs {
    final manager = $$InspectorReviewsTableTableManager(
      $_db,
      $_db.inspectorReviews,
    ).filter((f) => f.inspectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inspectorReviewsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $WeightVerificationsTable,
    List<WeightVerification>
  >
  _weightVerificationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.weightVerifications,
        aliasName: 'inspections__id__weight_verifications__inspection_id',
      );

  $$WeightVerificationsTableProcessedTableManager get weightVerificationsRefs {
    final manager = $$WeightVerificationsTableTableManager(
      $_db,
      $_db.weightVerifications,
    ).filter((f) => f.inspectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _weightVerificationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReportRecordsTable, List<ReportRecord>>
  _reportRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reportRecords,
    aliasName: 'inspections__id__report_records__inspection_id',
  );

  $$ReportRecordsTableProcessedTableManager get reportRecordsRefs {
    final manager = $$ReportRecordsTableTableManager(
      $_db,
      $_db.reportRecords,
    ).filter((f) => f.inspectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_reportRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InspectionsTableFilterComposer
    extends Composer<_$AppDatabase, $InspectionsTable> {
  $$InspectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inspectionCode => $composableBuilder(
    column: $table.inspectionCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get offlineClientUuid => $composableBuilder(
    column: $table.offlineClientUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packageType => $composableBuilder(
    column: $table.packageType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get saleChannel => $composableBuilder(
    column: $table.saleChannel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceDate => $composableBuilder(
    column: $table.referenceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get overallStatus => $composableBuilder(
    column: $table.overallStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get riskScore => $composableBuilder(
    column: $table.riskScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncState => $composableBuilder(
    column: $table.syncState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get finalizedAt => $composableBuilder(
    column: $table.finalizedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get inspectorId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PackagesTableFilterComposer get packageId {
    final $$PackagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.packageId,
      referencedTable: $db.packages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PackagesTableFilterComposer(
            $db: $db,
            $table: $db.packages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ComplaintsTableFilterComposer get sourceComplaintId {
    final $$ComplaintsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceComplaintId,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableFilterComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> inspectionImagesRefs(
    Expression<bool> Function($$InspectionImagesTableFilterComposer f) f,
  ) {
    final $$InspectionImagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspectionImages,
      getReferencedColumn: (t) => t.inspectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionImagesTableFilterComposer(
            $db: $db,
            $table: $db.inspectionImages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> extractedDeclarationsRefs(
    Expression<bool> Function($$ExtractedDeclarationsTableFilterComposer f) f,
  ) {
    final $$ExtractedDeclarationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.extractedDeclarations,
          getReferencedColumn: (t) => t.inspectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExtractedDeclarationsTableFilterComposer(
                $db: $db,
                $table: $db.extractedDeclarations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> inspectionSnapshotsRefs(
    Expression<bool> Function($$InspectionSnapshotsTableFilterComposer f) f,
  ) {
    final $$InspectionSnapshotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspectionSnapshots,
      getReferencedColumn: (t) => t.inspectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionSnapshotsTableFilterComposer(
            $db: $db,
            $table: $db.inspectionSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> validationResultsRefs(
    Expression<bool> Function($$ValidationResultsTableFilterComposer f) f,
  ) {
    final $$ValidationResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.validationResults,
      getReferencedColumn: (t) => t.inspectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ValidationResultsTableFilterComposer(
            $db: $db,
            $table: $db.validationResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> violationsRefs(
    Expression<bool> Function($$ViolationsTableFilterComposer f) f,
  ) {
    final $$ViolationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.violations,
      getReferencedColumn: (t) => t.inspectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ViolationsTableFilterComposer(
            $db: $db,
            $table: $db.violations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> inspectorReviewsRefs(
    Expression<bool> Function($$InspectorReviewsTableFilterComposer f) f,
  ) {
    final $$InspectorReviewsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspectorReviews,
      getReferencedColumn: (t) => t.inspectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectorReviewsTableFilterComposer(
            $db: $db,
            $table: $db.inspectorReviews,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> weightVerificationsRefs(
    Expression<bool> Function($$WeightVerificationsTableFilterComposer f) f,
  ) {
    final $$WeightVerificationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.weightVerifications,
      getReferencedColumn: (t) => t.inspectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeightVerificationsTableFilterComposer(
            $db: $db,
            $table: $db.weightVerifications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reportRecordsRefs(
    Expression<bool> Function($$ReportRecordsTableFilterComposer f) f,
  ) {
    final $$ReportRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reportRecords,
      getReferencedColumn: (t) => t.inspectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportRecordsTableFilterComposer(
            $db: $db,
            $table: $db.reportRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InspectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $InspectionsTable> {
  $$InspectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inspectionCode => $composableBuilder(
    column: $table.inspectionCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get offlineClientUuid => $composableBuilder(
    column: $table.offlineClientUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packageType => $composableBuilder(
    column: $table.packageType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get saleChannel => $composableBuilder(
    column: $table.saleChannel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceDate => $composableBuilder(
    column: $table.referenceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get overallStatus => $composableBuilder(
    column: $table.overallStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get riskScore => $composableBuilder(
    column: $table.riskScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncState => $composableBuilder(
    column: $table.syncState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get finalizedAt => $composableBuilder(
    column: $table.finalizedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get inspectorId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PackagesTableOrderingComposer get packageId {
    final $$PackagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.packageId,
      referencedTable: $db.packages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PackagesTableOrderingComposer(
            $db: $db,
            $table: $db.packages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ComplaintsTableOrderingComposer get sourceComplaintId {
    final $$ComplaintsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceComplaintId,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableOrderingComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InspectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InspectionsTable> {
  $$InspectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get inspectionCode => $composableBuilder(
    column: $table.inspectionCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get offlineClientUuid => $composableBuilder(
    column: $table.offlineClientUuid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get packageType => $composableBuilder(
    column: $table.packageType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get saleChannel => $composableBuilder(
    column: $table.saleChannel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceDate => $composableBuilder(
    column: $table.referenceDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get overallStatus => $composableBuilder(
    column: $table.overallStatus,
    builder: (column) => column,
  );

  GeneratedColumn<double> get riskScore =>
      $composableBuilder(column: $table.riskScore, builder: (column) => column);

  GeneratedColumn<String> get syncState =>
      $composableBuilder(column: $table.syncState, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get finalizedAt => $composableBuilder(
    column: $table.finalizedAt,
    builder: (column) => column,
  );

  $$UsersTableAnnotationComposer get inspectorId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PackagesTableAnnotationComposer get packageId {
    final $$PackagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.packageId,
      referencedTable: $db.packages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PackagesTableAnnotationComposer(
            $db: $db,
            $table: $db.packages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ComplaintsTableAnnotationComposer get sourceComplaintId {
    final $$ComplaintsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceComplaintId,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableAnnotationComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> inspectionImagesRefs<T extends Object>(
    Expression<T> Function($$InspectionImagesTableAnnotationComposer a) f,
  ) {
    final $$InspectionImagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspectionImages,
      getReferencedColumn: (t) => t.inspectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionImagesTableAnnotationComposer(
            $db: $db,
            $table: $db.inspectionImages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> extractedDeclarationsRefs<T extends Object>(
    Expression<T> Function($$ExtractedDeclarationsTableAnnotationComposer a) f,
  ) {
    final $$ExtractedDeclarationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.extractedDeclarations,
          getReferencedColumn: (t) => t.inspectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExtractedDeclarationsTableAnnotationComposer(
                $db: $db,
                $table: $db.extractedDeclarations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> inspectionSnapshotsRefs<T extends Object>(
    Expression<T> Function($$InspectionSnapshotsTableAnnotationComposer a) f,
  ) {
    final $$InspectionSnapshotsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inspectionSnapshots,
          getReferencedColumn: (t) => t.inspectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionSnapshotsTableAnnotationComposer(
                $db: $db,
                $table: $db.inspectionSnapshots,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> validationResultsRefs<T extends Object>(
    Expression<T> Function($$ValidationResultsTableAnnotationComposer a) f,
  ) {
    final $$ValidationResultsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.validationResults,
          getReferencedColumn: (t) => t.inspectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ValidationResultsTableAnnotationComposer(
                $db: $db,
                $table: $db.validationResults,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> violationsRefs<T extends Object>(
    Expression<T> Function($$ViolationsTableAnnotationComposer a) f,
  ) {
    final $$ViolationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.violations,
      getReferencedColumn: (t) => t.inspectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ViolationsTableAnnotationComposer(
            $db: $db,
            $table: $db.violations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> inspectorReviewsRefs<T extends Object>(
    Expression<T> Function($$InspectorReviewsTableAnnotationComposer a) f,
  ) {
    final $$InspectorReviewsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspectorReviews,
      getReferencedColumn: (t) => t.inspectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectorReviewsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspectorReviews,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> weightVerificationsRefs<T extends Object>(
    Expression<T> Function($$WeightVerificationsTableAnnotationComposer a) f,
  ) {
    final $$WeightVerificationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.weightVerifications,
          getReferencedColumn: (t) => t.inspectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeightVerificationsTableAnnotationComposer(
                $db: $db,
                $table: $db.weightVerifications,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> reportRecordsRefs<T extends Object>(
    Expression<T> Function($$ReportRecordsTableAnnotationComposer a) f,
  ) {
    final $$ReportRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reportRecords,
      getReferencedColumn: (t) => t.inspectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.reportRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InspectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InspectionsTable,
          Inspection,
          $$InspectionsTableFilterComposer,
          $$InspectionsTableOrderingComposer,
          $$InspectionsTableAnnotationComposer,
          $$InspectionsTableCreateCompanionBuilder,
          $$InspectionsTableUpdateCompanionBuilder,
          (Inspection, $$InspectionsTableReferences),
          Inspection,
          PrefetchHooks Function({
            bool inspectorId,
            bool packageId,
            bool sourceComplaintId,
            bool inspectionImagesRefs,
            bool extractedDeclarationsRefs,
            bool inspectionSnapshotsRefs,
            bool validationResultsRefs,
            bool violationsRefs,
            bool inspectorReviewsRefs,
            bool weightVerificationsRefs,
            bool reportRecordsRefs,
          })
        > {
  $$InspectionsTableTableManager(_$AppDatabase db, $InspectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InspectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InspectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InspectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> inspectionCode = const Value.absent(),
                Value<String> inspectorId = const Value.absent(),
                Value<String?> packageId = const Value.absent(),
                Value<String?> sourceComplaintId = const Value.absent(),
                Value<String> offlineClientUuid = const Value.absent(),
                Value<String> productName = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> packageType = const Value.absent(),
                Value<String> saleChannel = const Value.absent(),
                Value<String> referenceDate = const Value.absent(),
                Value<String> overallStatus = const Value.absent(),
                Value<double?> riskScore = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> finalizedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InspectionsCompanion(
                id: id,
                inspectionCode: inspectionCode,
                inspectorId: inspectorId,
                packageId: packageId,
                sourceComplaintId: sourceComplaintId,
                offlineClientUuid: offlineClientUuid,
                productName: productName,
                category: category,
                packageType: packageType,
                saleChannel: saleChannel,
                referenceDate: referenceDate,
                overallStatus: overallStatus,
                riskScore: riskScore,
                syncState: syncState,
                createdAt: createdAt,
                finalizedAt: finalizedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String inspectionCode,
                required String inspectorId,
                Value<String?> packageId = const Value.absent(),
                Value<String?> sourceComplaintId = const Value.absent(),
                required String offlineClientUuid,
                required String productName,
                required String category,
                required String packageType,
                Value<String> saleChannel = const Value.absent(),
                required String referenceDate,
                Value<String> overallStatus = const Value.absent(),
                Value<double?> riskScore = const Value.absent(),
                Value<String> syncState = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> finalizedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InspectionsCompanion.insert(
                id: id,
                inspectionCode: inspectionCode,
                inspectorId: inspectorId,
                packageId: packageId,
                sourceComplaintId: sourceComplaintId,
                offlineClientUuid: offlineClientUuid,
                productName: productName,
                category: category,
                packageType: packageType,
                saleChannel: saleChannel,
                referenceDate: referenceDate,
                overallStatus: overallStatus,
                riskScore: riskScore,
                syncState: syncState,
                createdAt: createdAt,
                finalizedAt: finalizedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InspectionsTable, Inspection>(table),
                  $$InspectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                inspectorId = false,
                packageId = false,
                sourceComplaintId = false,
                inspectionImagesRefs = false,
                extractedDeclarationsRefs = false,
                inspectionSnapshotsRefs = false,
                validationResultsRefs = false,
                violationsRefs = false,
                inspectorReviewsRefs = false,
                weightVerificationsRefs = false,
                reportRecordsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (inspectionImagesRefs) db.inspectionImages,
                    if (extractedDeclarationsRefs) db.extractedDeclarations,
                    if (inspectionSnapshotsRefs) db.inspectionSnapshots,
                    if (validationResultsRefs) db.validationResults,
                    if (violationsRefs) db.violations,
                    if (inspectorReviewsRefs) db.inspectorReviews,
                    if (weightVerificationsRefs) db.weightVerifications,
                    if (reportRecordsRefs) db.reportRecords,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (inspectorId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.inspectorId,
                            referencedTable: $$InspectionsTableReferences
                                ._inspectorIdTable(db),
                            referencedColumn: $$InspectionsTableReferences
                                ._inspectorIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (packageId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.packageId,
                            referencedTable: $$InspectionsTableReferences
                                ._packageIdTable(db),
                            referencedColumn: $$InspectionsTableReferences
                                ._packageIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (sourceComplaintId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sourceComplaintId,
                            referencedTable: $$InspectionsTableReferences
                                ._sourceComplaintIdTable(db),
                            referencedColumn: $$InspectionsTableReferences
                                ._sourceComplaintIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (inspectionImagesRefs)
                        await $_getPrefetchedDataByColumns<
                          Inspection,
                          $InspectionsTable,
                          InspectionImage,
                          $InspectionImagesTable
                        >(
                          currentTable: table,
                          referencedTable: $$InspectionsTableReferences
                              ._inspectionImagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InspectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectionImagesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'inspection_id',
                          typedResults: items,
                        ),
                      if (extractedDeclarationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Inspection,
                          $InspectionsTable,
                          ExtractedDeclaration,
                          $ExtractedDeclarationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InspectionsTableReferences
                              ._extractedDeclarationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InspectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).extractedDeclarationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'inspection_id',
                          typedResults: items,
                        ),
                      if (inspectionSnapshotsRefs)
                        await $_getPrefetchedDataByColumns<
                          Inspection,
                          $InspectionsTable,
                          InspectionSnapshot,
                          $InspectionSnapshotsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InspectionsTableReferences
                              ._inspectionSnapshotsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InspectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectionSnapshotsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'inspection_id',
                          typedResults: items,
                        ),
                      if (validationResultsRefs)
                        await $_getPrefetchedDataByColumns<
                          Inspection,
                          $InspectionsTable,
                          ValidationResult,
                          $ValidationResultsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InspectionsTableReferences
                              ._validationResultsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InspectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).validationResultsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'inspection_id',
                          typedResults: items,
                        ),
                      if (violationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Inspection,
                          $InspectionsTable,
                          Violation,
                          $ViolationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InspectionsTableReferences
                              ._violationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InspectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).violationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'inspection_id',
                          typedResults: items,
                        ),
                      if (inspectorReviewsRefs)
                        await $_getPrefetchedDataByColumns<
                          Inspection,
                          $InspectionsTable,
                          InspectorReview,
                          $InspectorReviewsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InspectionsTableReferences
                              ._inspectorReviewsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InspectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectorReviewsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'inspection_id',
                          typedResults: items,
                        ),
                      if (weightVerificationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Inspection,
                          $InspectionsTable,
                          WeightVerification,
                          $WeightVerificationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InspectionsTableReferences
                              ._weightVerificationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InspectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).weightVerificationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'inspection_id',
                          typedResults: items,
                        ),
                      if (reportRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Inspection,
                          $InspectionsTable,
                          ReportRecord,
                          $ReportRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InspectionsTableReferences
                              ._reportRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InspectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).reportRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'inspection_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$InspectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InspectionsTable,
      Inspection,
      $$InspectionsTableFilterComposer,
      $$InspectionsTableOrderingComposer,
      $$InspectionsTableAnnotationComposer,
      $$InspectionsTableCreateCompanionBuilder,
      $$InspectionsTableUpdateCompanionBuilder,
      (Inspection, $$InspectionsTableReferences),
      Inspection,
      PrefetchHooks Function({
        bool inspectorId,
        bool packageId,
        bool sourceComplaintId,
        bool inspectionImagesRefs,
        bool extractedDeclarationsRefs,
        bool inspectionSnapshotsRefs,
        bool validationResultsRefs,
        bool violationsRefs,
        bool inspectorReviewsRefs,
        bool weightVerificationsRefs,
        bool reportRecordsRefs,
      })
    >;
typedef $$InspectionImagesTableCreateCompanionBuilder =
    InspectionImagesCompanion Function({
      required String id,
      required String inspectionId,
      required String panelType,
      required String localFilePath,
      required int fileSizeBytes,
      required String iqaStatus,
      Value<double?> blurScore,
      Value<double?> glarePct,
      Value<double?> luminanceMean,
      required DateTime capturedAt,
      Value<int> rowid,
    });
typedef $$InspectionImagesTableUpdateCompanionBuilder =
    InspectionImagesCompanion Function({
      Value<String> id,
      Value<String> inspectionId,
      Value<String> panelType,
      Value<String> localFilePath,
      Value<int> fileSizeBytes,
      Value<String> iqaStatus,
      Value<double?> blurScore,
      Value<double?> glarePct,
      Value<double?> luminanceMean,
      Value<DateTime> capturedAt,
      Value<int> rowid,
    });

final class $$InspectionImagesTableReferences
    extends
        BaseReferences<_$AppDatabase, $InspectionImagesTable, InspectionImage> {
  $$InspectionImagesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InspectionsTable _inspectionIdTable(_$AppDatabase db) => db
      .inspections
      .createAlias('inspection_images__inspection_id__inspections__id');

  $$InspectionsTableProcessedTableManager get inspectionId {
    final $_column = $_itemColumn<String>('inspection_id')!;

    final manager = $$InspectionsTableTableManager(
      $_db,
      $_db.inspections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$OcrExtractionsTable, List<OcrExtraction>>
  _ocrExtractionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.ocrExtractions,
    aliasName: 'inspection_images__id__ocr_extractions__inspection_image_id',
  );

  $$OcrExtractionsTableProcessedTableManager get ocrExtractionsRefs {
    final manager = $$OcrExtractionsTableTableManager($_db, $_db.ocrExtractions)
        .filter(
          (f) => f.inspectionImageId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_ocrExtractionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ExtractedDeclarationsTable,
    List<ExtractedDeclaration>
  >
  _extractedDeclarationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.extractedDeclarations,
        aliasName:
            'inspection_images__id__extracted_declarations__source_image_id',
      );

  $$ExtractedDeclarationsTableProcessedTableManager
  get extractedDeclarationsRefs {
    final manager = $$ExtractedDeclarationsTableTableManager(
      $_db,
      $_db.extractedDeclarations,
    ).filter((f) => f.sourceImageId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _extractedDeclarationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InspectionImagesTableFilterComposer
    extends Composer<_$AppDatabase, $InspectionImagesTable> {
  $$InspectionImagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get panelType => $composableBuilder(
    column: $table.panelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iqaStatus => $composableBuilder(
    column: $table.iqaStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get blurScore => $composableBuilder(
    column: $table.blurScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get glarePct => $composableBuilder(
    column: $table.glarePct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get luminanceMean => $composableBuilder(
    column: $table.luminanceMean,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InspectionsTableFilterComposer get inspectionId {
    final $$InspectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableFilterComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> ocrExtractionsRefs(
    Expression<bool> Function($$OcrExtractionsTableFilterComposer f) f,
  ) {
    final $$OcrExtractionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ocrExtractions,
      getReferencedColumn: (t) => t.inspectionImageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OcrExtractionsTableFilterComposer(
            $db: $db,
            $table: $db.ocrExtractions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> extractedDeclarationsRefs(
    Expression<bool> Function($$ExtractedDeclarationsTableFilterComposer f) f,
  ) {
    final $$ExtractedDeclarationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.extractedDeclarations,
          getReferencedColumn: (t) => t.sourceImageId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExtractedDeclarationsTableFilterComposer(
                $db: $db,
                $table: $db.extractedDeclarations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$InspectionImagesTableOrderingComposer
    extends Composer<_$AppDatabase, $InspectionImagesTable> {
  $$InspectionImagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get panelType => $composableBuilder(
    column: $table.panelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iqaStatus => $composableBuilder(
    column: $table.iqaStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get blurScore => $composableBuilder(
    column: $table.blurScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get glarePct => $composableBuilder(
    column: $table.glarePct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get luminanceMean => $composableBuilder(
    column: $table.luminanceMean,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InspectionsTableOrderingComposer get inspectionId {
    final $$InspectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableOrderingComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InspectionImagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $InspectionImagesTable> {
  $$InspectionImagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get panelType =>
      $composableBuilder(column: $table.panelType, builder: (column) => column);

  GeneratedColumn<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iqaStatus =>
      $composableBuilder(column: $table.iqaStatus, builder: (column) => column);

  GeneratedColumn<double> get blurScore =>
      $composableBuilder(column: $table.blurScore, builder: (column) => column);

  GeneratedColumn<double> get glarePct =>
      $composableBuilder(column: $table.glarePct, builder: (column) => column);

  GeneratedColumn<double> get luminanceMean => $composableBuilder(
    column: $table.luminanceMean,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => column,
  );

  $$InspectionsTableAnnotationComposer get inspectionId {
    final $$InspectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> ocrExtractionsRefs<T extends Object>(
    Expression<T> Function($$OcrExtractionsTableAnnotationComposer a) f,
  ) {
    final $$OcrExtractionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ocrExtractions,
      getReferencedColumn: (t) => t.inspectionImageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OcrExtractionsTableAnnotationComposer(
            $db: $db,
            $table: $db.ocrExtractions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> extractedDeclarationsRefs<T extends Object>(
    Expression<T> Function($$ExtractedDeclarationsTableAnnotationComposer a) f,
  ) {
    final $$ExtractedDeclarationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.extractedDeclarations,
          getReferencedColumn: (t) => t.sourceImageId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExtractedDeclarationsTableAnnotationComposer(
                $db: $db,
                $table: $db.extractedDeclarations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$InspectionImagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InspectionImagesTable,
          InspectionImage,
          $$InspectionImagesTableFilterComposer,
          $$InspectionImagesTableOrderingComposer,
          $$InspectionImagesTableAnnotationComposer,
          $$InspectionImagesTableCreateCompanionBuilder,
          $$InspectionImagesTableUpdateCompanionBuilder,
          (InspectionImage, $$InspectionImagesTableReferences),
          InspectionImage,
          PrefetchHooks Function({
            bool inspectionId,
            bool ocrExtractionsRefs,
            bool extractedDeclarationsRefs,
          })
        > {
  $$InspectionImagesTableTableManager(
    _$AppDatabase db,
    $InspectionImagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InspectionImagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InspectionImagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InspectionImagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> inspectionId = const Value.absent(),
                Value<String> panelType = const Value.absent(),
                Value<String> localFilePath = const Value.absent(),
                Value<int> fileSizeBytes = const Value.absent(),
                Value<String> iqaStatus = const Value.absent(),
                Value<double?> blurScore = const Value.absent(),
                Value<double?> glarePct = const Value.absent(),
                Value<double?> luminanceMean = const Value.absent(),
                Value<DateTime> capturedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InspectionImagesCompanion(
                id: id,
                inspectionId: inspectionId,
                panelType: panelType,
                localFilePath: localFilePath,
                fileSizeBytes: fileSizeBytes,
                iqaStatus: iqaStatus,
                blurScore: blurScore,
                glarePct: glarePct,
                luminanceMean: luminanceMean,
                capturedAt: capturedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String inspectionId,
                required String panelType,
                required String localFilePath,
                required int fileSizeBytes,
                required String iqaStatus,
                Value<double?> blurScore = const Value.absent(),
                Value<double?> glarePct = const Value.absent(),
                Value<double?> luminanceMean = const Value.absent(),
                required DateTime capturedAt,
                Value<int> rowid = const Value.absent(),
              }) => InspectionImagesCompanion.insert(
                id: id,
                inspectionId: inspectionId,
                panelType: panelType,
                localFilePath: localFilePath,
                fileSizeBytes: fileSizeBytes,
                iqaStatus: iqaStatus,
                blurScore: blurScore,
                glarePct: glarePct,
                luminanceMean: luminanceMean,
                capturedAt: capturedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InspectionImagesTable, InspectionImage>(table),
                  $$InspectionImagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                inspectionId = false,
                ocrExtractionsRefs = false,
                extractedDeclarationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (ocrExtractionsRefs) db.ocrExtractions,
                    if (extractedDeclarationsRefs) db.extractedDeclarations,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (inspectionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.inspectionId,
                            referencedTable: $$InspectionImagesTableReferences
                                ._inspectionIdTable(db),
                            referencedColumn: $$InspectionImagesTableReferences
                                ._inspectionIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (ocrExtractionsRefs)
                        await $_getPrefetchedDataByColumns<
                          InspectionImage,
                          $InspectionImagesTable,
                          OcrExtraction,
                          $OcrExtractionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InspectionImagesTableReferences
                              ._ocrExtractionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InspectionImagesTableReferences(
                                db,
                                table,
                                p0,
                              ).ocrExtractionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'inspection_image_id',
                          typedResults: items,
                        ),
                      if (extractedDeclarationsRefs)
                        await $_getPrefetchedDataByColumns<
                          InspectionImage,
                          $InspectionImagesTable,
                          ExtractedDeclaration,
                          $ExtractedDeclarationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InspectionImagesTableReferences
                              ._extractedDeclarationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InspectionImagesTableReferences(
                                db,
                                table,
                                p0,
                              ).extractedDeclarationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'source_image_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$InspectionImagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InspectionImagesTable,
      InspectionImage,
      $$InspectionImagesTableFilterComposer,
      $$InspectionImagesTableOrderingComposer,
      $$InspectionImagesTableAnnotationComposer,
      $$InspectionImagesTableCreateCompanionBuilder,
      $$InspectionImagesTableUpdateCompanionBuilder,
      (InspectionImage, $$InspectionImagesTableReferences),
      InspectionImage,
      PrefetchHooks Function({
        bool inspectionId,
        bool ocrExtractionsRefs,
        bool extractedDeclarationsRefs,
      })
    >;
typedef $$OcrExtractionsTableCreateCompanionBuilder =
    OcrExtractionsCompanion Function({
      required String id,
      required String inspectionImageId,
      required String engineName,
      required String rawPayloadJson,
      Value<double?> meanConfidence,
      Value<int?> processingMs,
      required DateTime extractedAt,
      Value<int> rowid,
    });
typedef $$OcrExtractionsTableUpdateCompanionBuilder =
    OcrExtractionsCompanion Function({
      Value<String> id,
      Value<String> inspectionImageId,
      Value<String> engineName,
      Value<String> rawPayloadJson,
      Value<double?> meanConfidence,
      Value<int?> processingMs,
      Value<DateTime> extractedAt,
      Value<int> rowid,
    });

final class $$OcrExtractionsTableReferences
    extends BaseReferences<_$AppDatabase, $OcrExtractionsTable, OcrExtraction> {
  $$OcrExtractionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InspectionImagesTable _inspectionImageIdTable(_$AppDatabase db) =>
      db.inspectionImages.createAlias(
        'ocr_extractions__inspection_image_id__inspection_images__id',
      );

  $$InspectionImagesTableProcessedTableManager get inspectionImageId {
    final $_column = $_itemColumn<String>('inspection_image_id')!;

    final manager = $$InspectionImagesTableTableManager(
      $_db,
      $_db.inspectionImages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectionImageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ExtractedDeclarationsTable,
    List<ExtractedDeclaration>
  >
  _extractedDeclarationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.extractedDeclarations,
        aliasName:
            'ocr_extractions__id__extracted_declarations__ocr_extraction_id',
      );

  $$ExtractedDeclarationsTableProcessedTableManager
  get extractedDeclarationsRefs {
    final manager =
        $$ExtractedDeclarationsTableTableManager(
          $_db,
          $_db.extractedDeclarations,
        ).filter(
          (f) => f.ocrExtractionId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _extractedDeclarationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OcrExtractionsTableFilterComposer
    extends Composer<_$AppDatabase, $OcrExtractionsTable> {
  $$OcrExtractionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get engineName => $composableBuilder(
    column: $table.engineName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawPayloadJson => $composableBuilder(
    column: $table.rawPayloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get meanConfidence => $composableBuilder(
    column: $table.meanConfidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get processingMs => $composableBuilder(
    column: $table.processingMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get extractedAt => $composableBuilder(
    column: $table.extractedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InspectionImagesTableFilterComposer get inspectionImageId {
    final $$InspectionImagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionImageId,
      referencedTable: $db.inspectionImages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionImagesTableFilterComposer(
            $db: $db,
            $table: $db.inspectionImages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> extractedDeclarationsRefs(
    Expression<bool> Function($$ExtractedDeclarationsTableFilterComposer f) f,
  ) {
    final $$ExtractedDeclarationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.extractedDeclarations,
          getReferencedColumn: (t) => t.ocrExtractionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExtractedDeclarationsTableFilterComposer(
                $db: $db,
                $table: $db.extractedDeclarations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$OcrExtractionsTableOrderingComposer
    extends Composer<_$AppDatabase, $OcrExtractionsTable> {
  $$OcrExtractionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get engineName => $composableBuilder(
    column: $table.engineName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawPayloadJson => $composableBuilder(
    column: $table.rawPayloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get meanConfidence => $composableBuilder(
    column: $table.meanConfidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get processingMs => $composableBuilder(
    column: $table.processingMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get extractedAt => $composableBuilder(
    column: $table.extractedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InspectionImagesTableOrderingComposer get inspectionImageId {
    final $$InspectionImagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionImageId,
      referencedTable: $db.inspectionImages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionImagesTableOrderingComposer(
            $db: $db,
            $table: $db.inspectionImages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OcrExtractionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OcrExtractionsTable> {
  $$OcrExtractionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get engineName => $composableBuilder(
    column: $table.engineName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rawPayloadJson => $composableBuilder(
    column: $table.rawPayloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get meanConfidence => $composableBuilder(
    column: $table.meanConfidence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get processingMs => $composableBuilder(
    column: $table.processingMs,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get extractedAt => $composableBuilder(
    column: $table.extractedAt,
    builder: (column) => column,
  );

  $$InspectionImagesTableAnnotationComposer get inspectionImageId {
    final $$InspectionImagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionImageId,
      referencedTable: $db.inspectionImages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionImagesTableAnnotationComposer(
            $db: $db,
            $table: $db.inspectionImages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> extractedDeclarationsRefs<T extends Object>(
    Expression<T> Function($$ExtractedDeclarationsTableAnnotationComposer a) f,
  ) {
    final $$ExtractedDeclarationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.extractedDeclarations,
          getReferencedColumn: (t) => t.ocrExtractionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExtractedDeclarationsTableAnnotationComposer(
                $db: $db,
                $table: $db.extractedDeclarations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$OcrExtractionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OcrExtractionsTable,
          OcrExtraction,
          $$OcrExtractionsTableFilterComposer,
          $$OcrExtractionsTableOrderingComposer,
          $$OcrExtractionsTableAnnotationComposer,
          $$OcrExtractionsTableCreateCompanionBuilder,
          $$OcrExtractionsTableUpdateCompanionBuilder,
          (OcrExtraction, $$OcrExtractionsTableReferences),
          OcrExtraction,
          PrefetchHooks Function({
            bool inspectionImageId,
            bool extractedDeclarationsRefs,
          })
        > {
  $$OcrExtractionsTableTableManager(
    _$AppDatabase db,
    $OcrExtractionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OcrExtractionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OcrExtractionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OcrExtractionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> inspectionImageId = const Value.absent(),
                Value<String> engineName = const Value.absent(),
                Value<String> rawPayloadJson = const Value.absent(),
                Value<double?> meanConfidence = const Value.absent(),
                Value<int?> processingMs = const Value.absent(),
                Value<DateTime> extractedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OcrExtractionsCompanion(
                id: id,
                inspectionImageId: inspectionImageId,
                engineName: engineName,
                rawPayloadJson: rawPayloadJson,
                meanConfidence: meanConfidence,
                processingMs: processingMs,
                extractedAt: extractedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String inspectionImageId,
                required String engineName,
                required String rawPayloadJson,
                Value<double?> meanConfidence = const Value.absent(),
                Value<int?> processingMs = const Value.absent(),
                required DateTime extractedAt,
                Value<int> rowid = const Value.absent(),
              }) => OcrExtractionsCompanion.insert(
                id: id,
                inspectionImageId: inspectionImageId,
                engineName: engineName,
                rawPayloadJson: rawPayloadJson,
                meanConfidence: meanConfidence,
                processingMs: processingMs,
                extractedAt: extractedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OcrExtractionsTable, OcrExtraction>(table),
                  $$OcrExtractionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({inspectionImageId = false, extractedDeclarationsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (extractedDeclarationsRefs) db.extractedDeclarations,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (inspectionImageId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.inspectionImageId,
                            referencedTable: $$OcrExtractionsTableReferences
                                ._inspectionImageIdTable(db),
                            referencedColumn: $$OcrExtractionsTableReferences
                                ._inspectionImageIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (extractedDeclarationsRefs)
                        await $_getPrefetchedDataByColumns<
                          OcrExtraction,
                          $OcrExtractionsTable,
                          ExtractedDeclaration,
                          $ExtractedDeclarationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OcrExtractionsTableReferences
                              ._extractedDeclarationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OcrExtractionsTableReferences(
                                db,
                                table,
                                p0,
                              ).extractedDeclarationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'ocr_extraction_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$OcrExtractionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OcrExtractionsTable,
      OcrExtraction,
      $$OcrExtractionsTableFilterComposer,
      $$OcrExtractionsTableOrderingComposer,
      $$OcrExtractionsTableAnnotationComposer,
      $$OcrExtractionsTableCreateCompanionBuilder,
      $$OcrExtractionsTableUpdateCompanionBuilder,
      (OcrExtraction, $$OcrExtractionsTableReferences),
      OcrExtraction,
      PrefetchHooks Function({
        bool inspectionImageId,
        bool extractedDeclarationsRefs,
      })
    >;
typedef $$ExtractedDeclarationsTableCreateCompanionBuilder =
    ExtractedDeclarationsCompanion Function({
      required String id,
      required String inspectionId,
      Value<String?> ocrExtractionId,
      Value<String?> sourceImageId,
      required String fieldKey,
      required String extractedValue,
      Value<String?> correctedValue,
      required double confidence,
      Value<double?> ocrConfidence,
      Value<double?> fieldExtractionConfidence,
      Value<String> extractionStatus,
      Value<String?> scriptCode,
      required String bboxJson,
      Value<String> originTier,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ExtractedDeclarationsTableUpdateCompanionBuilder =
    ExtractedDeclarationsCompanion Function({
      Value<String> id,
      Value<String> inspectionId,
      Value<String?> ocrExtractionId,
      Value<String?> sourceImageId,
      Value<String> fieldKey,
      Value<String> extractedValue,
      Value<String?> correctedValue,
      Value<double> confidence,
      Value<double?> ocrConfidence,
      Value<double?> fieldExtractionConfidence,
      Value<String> extractionStatus,
      Value<String?> scriptCode,
      Value<String> bboxJson,
      Value<String> originTier,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$ExtractedDeclarationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ExtractedDeclarationsTable,
          ExtractedDeclaration
        > {
  $$ExtractedDeclarationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InspectionsTable _inspectionIdTable(_$AppDatabase db) => db
      .inspections
      .createAlias('extracted_declarations__inspection_id__inspections__id');

  $$InspectionsTableProcessedTableManager get inspectionId {
    final $_column = $_itemColumn<String>('inspection_id')!;

    final manager = $$InspectionsTableTableManager(
      $_db,
      $_db.inspections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $OcrExtractionsTable _ocrExtractionIdTable(_$AppDatabase db) =>
      db.ocrExtractions.createAlias(
        'extracted_declarations__ocr_extraction_id__ocr_extractions__id',
      );

  $$OcrExtractionsTableProcessedTableManager? get ocrExtractionId {
    final $_column = $_itemColumn<String>('ocr_extraction_id');
    if ($_column == null) return null;
    final manager = $$OcrExtractionsTableTableManager(
      $_db,
      $_db.ocrExtractions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ocrExtractionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $InspectionImagesTable _sourceImageIdTable(_$AppDatabase db) =>
      db.inspectionImages.createAlias(
        'extracted_declarations__source_image_id__inspection_images__id',
      );

  $$InspectionImagesTableProcessedTableManager? get sourceImageId {
    final $_column = $_itemColumn<String>('source_image_id');
    if ($_column == null) return null;
    final manager = $$InspectionImagesTableTableManager(
      $_db,
      $_db.inspectionImages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceImageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ValidationResultsTable, List<ValidationResult>>
  _validationResultsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.validationResults,
        aliasName:
            'extracted_declarations__id__validation_results__declaration_id',
      );

  $$ValidationResultsTableProcessedTableManager get validationResultsRefs {
    final manager = $$ValidationResultsTableTableManager(
      $_db,
      $_db.validationResults,
    ).filter((f) => f.declarationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _validationResultsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExtractedDeclarationsTableFilterComposer
    extends Composer<_$AppDatabase, $ExtractedDeclarationsTable> {
  $$ExtractedDeclarationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldKey => $composableBuilder(
    column: $table.fieldKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extractedValue => $composableBuilder(
    column: $table.extractedValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get correctedValue => $composableBuilder(
    column: $table.correctedValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ocrConfidence => $composableBuilder(
    column: $table.ocrConfidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fieldExtractionConfidence => $composableBuilder(
    column: $table.fieldExtractionConfidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extractionStatus => $composableBuilder(
    column: $table.extractionStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scriptCode => $composableBuilder(
    column: $table.scriptCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bboxJson => $composableBuilder(
    column: $table.bboxJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originTier => $composableBuilder(
    column: $table.originTier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InspectionsTableFilterComposer get inspectionId {
    final $$InspectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableFilterComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OcrExtractionsTableFilterComposer get ocrExtractionId {
    final $$OcrExtractionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ocrExtractionId,
      referencedTable: $db.ocrExtractions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OcrExtractionsTableFilterComposer(
            $db: $db,
            $table: $db.ocrExtractions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InspectionImagesTableFilterComposer get sourceImageId {
    final $$InspectionImagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceImageId,
      referencedTable: $db.inspectionImages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionImagesTableFilterComposer(
            $db: $db,
            $table: $db.inspectionImages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> validationResultsRefs(
    Expression<bool> Function($$ValidationResultsTableFilterComposer f) f,
  ) {
    final $$ValidationResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.validationResults,
      getReferencedColumn: (t) => t.declarationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ValidationResultsTableFilterComposer(
            $db: $db,
            $table: $db.validationResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExtractedDeclarationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExtractedDeclarationsTable> {
  $$ExtractedDeclarationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldKey => $composableBuilder(
    column: $table.fieldKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extractedValue => $composableBuilder(
    column: $table.extractedValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get correctedValue => $composableBuilder(
    column: $table.correctedValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ocrConfidence => $composableBuilder(
    column: $table.ocrConfidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fieldExtractionConfidence => $composableBuilder(
    column: $table.fieldExtractionConfidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extractionStatus => $composableBuilder(
    column: $table.extractionStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scriptCode => $composableBuilder(
    column: $table.scriptCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bboxJson => $composableBuilder(
    column: $table.bboxJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originTier => $composableBuilder(
    column: $table.originTier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InspectionsTableOrderingComposer get inspectionId {
    final $$InspectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableOrderingComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OcrExtractionsTableOrderingComposer get ocrExtractionId {
    final $$OcrExtractionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ocrExtractionId,
      referencedTable: $db.ocrExtractions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OcrExtractionsTableOrderingComposer(
            $db: $db,
            $table: $db.ocrExtractions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InspectionImagesTableOrderingComposer get sourceImageId {
    final $$InspectionImagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceImageId,
      referencedTable: $db.inspectionImages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionImagesTableOrderingComposer(
            $db: $db,
            $table: $db.inspectionImages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExtractedDeclarationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExtractedDeclarationsTable> {
  $$ExtractedDeclarationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fieldKey =>
      $composableBuilder(column: $table.fieldKey, builder: (column) => column);

  GeneratedColumn<String> get extractedValue => $composableBuilder(
    column: $table.extractedValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get correctedValue => $composableBuilder(
    column: $table.correctedValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ocrConfidence => $composableBuilder(
    column: $table.ocrConfidence,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fieldExtractionConfidence => $composableBuilder(
    column: $table.fieldExtractionConfidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get extractionStatus => $composableBuilder(
    column: $table.extractionStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scriptCode => $composableBuilder(
    column: $table.scriptCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bboxJson =>
      $composableBuilder(column: $table.bboxJson, builder: (column) => column);

  GeneratedColumn<String> get originTier => $composableBuilder(
    column: $table.originTier,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$InspectionsTableAnnotationComposer get inspectionId {
    final $$InspectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OcrExtractionsTableAnnotationComposer get ocrExtractionId {
    final $$OcrExtractionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ocrExtractionId,
      referencedTable: $db.ocrExtractions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OcrExtractionsTableAnnotationComposer(
            $db: $db,
            $table: $db.ocrExtractions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InspectionImagesTableAnnotationComposer get sourceImageId {
    final $$InspectionImagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceImageId,
      referencedTable: $db.inspectionImages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionImagesTableAnnotationComposer(
            $db: $db,
            $table: $db.inspectionImages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> validationResultsRefs<T extends Object>(
    Expression<T> Function($$ValidationResultsTableAnnotationComposer a) f,
  ) {
    final $$ValidationResultsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.validationResults,
          getReferencedColumn: (t) => t.declarationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ValidationResultsTableAnnotationComposer(
                $db: $db,
                $table: $db.validationResults,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ExtractedDeclarationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExtractedDeclarationsTable,
          ExtractedDeclaration,
          $$ExtractedDeclarationsTableFilterComposer,
          $$ExtractedDeclarationsTableOrderingComposer,
          $$ExtractedDeclarationsTableAnnotationComposer,
          $$ExtractedDeclarationsTableCreateCompanionBuilder,
          $$ExtractedDeclarationsTableUpdateCompanionBuilder,
          (ExtractedDeclaration, $$ExtractedDeclarationsTableReferences),
          ExtractedDeclaration,
          PrefetchHooks Function({
            bool inspectionId,
            bool ocrExtractionId,
            bool sourceImageId,
            bool validationResultsRefs,
          })
        > {
  $$ExtractedDeclarationsTableTableManager(
    _$AppDatabase db,
    $ExtractedDeclarationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExtractedDeclarationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ExtractedDeclarationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ExtractedDeclarationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> inspectionId = const Value.absent(),
                Value<String?> ocrExtractionId = const Value.absent(),
                Value<String?> sourceImageId = const Value.absent(),
                Value<String> fieldKey = const Value.absent(),
                Value<String> extractedValue = const Value.absent(),
                Value<String?> correctedValue = const Value.absent(),
                Value<double> confidence = const Value.absent(),
                Value<double?> ocrConfidence = const Value.absent(),
                Value<double?> fieldExtractionConfidence = const Value.absent(),
                Value<String> extractionStatus = const Value.absent(),
                Value<String?> scriptCode = const Value.absent(),
                Value<String> bboxJson = const Value.absent(),
                Value<String> originTier = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExtractedDeclarationsCompanion(
                id: id,
                inspectionId: inspectionId,
                ocrExtractionId: ocrExtractionId,
                sourceImageId: sourceImageId,
                fieldKey: fieldKey,
                extractedValue: extractedValue,
                correctedValue: correctedValue,
                confidence: confidence,
                ocrConfidence: ocrConfidence,
                fieldExtractionConfidence: fieldExtractionConfidence,
                extractionStatus: extractionStatus,
                scriptCode: scriptCode,
                bboxJson: bboxJson,
                originTier: originTier,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String inspectionId,
                Value<String?> ocrExtractionId = const Value.absent(),
                Value<String?> sourceImageId = const Value.absent(),
                required String fieldKey,
                required String extractedValue,
                Value<String?> correctedValue = const Value.absent(),
                required double confidence,
                Value<double?> ocrConfidence = const Value.absent(),
                Value<double?> fieldExtractionConfidence = const Value.absent(),
                Value<String> extractionStatus = const Value.absent(),
                Value<String?> scriptCode = const Value.absent(),
                required String bboxJson,
                Value<String> originTier = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ExtractedDeclarationsCompanion.insert(
                id: id,
                inspectionId: inspectionId,
                ocrExtractionId: ocrExtractionId,
                sourceImageId: sourceImageId,
                fieldKey: fieldKey,
                extractedValue: extractedValue,
                correctedValue: correctedValue,
                confidence: confidence,
                ocrConfidence: ocrConfidence,
                fieldExtractionConfidence: fieldExtractionConfidence,
                extractionStatus: extractionStatus,
                scriptCode: scriptCode,
                bboxJson: bboxJson,
                originTier: originTier,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ExtractedDeclarationsTable,
                    ExtractedDeclaration
                  >(table),
                  $$ExtractedDeclarationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                inspectionId = false,
                ocrExtractionId = false,
                sourceImageId = false,
                validationResultsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (validationResultsRefs) db.validationResults,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (inspectionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.inspectionId,
                            referencedTable:
                                $$ExtractedDeclarationsTableReferences
                                    ._inspectionIdTable(db),
                            referencedColumn:
                                $$ExtractedDeclarationsTableReferences
                                    ._inspectionIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (ocrExtractionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.ocrExtractionId,
                            referencedTable:
                                $$ExtractedDeclarationsTableReferences
                                    ._ocrExtractionIdTable(db),
                            referencedColumn:
                                $$ExtractedDeclarationsTableReferences
                                    ._ocrExtractionIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (sourceImageId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sourceImageId,
                            referencedTable:
                                $$ExtractedDeclarationsTableReferences
                                    ._sourceImageIdTable(db),
                            referencedColumn:
                                $$ExtractedDeclarationsTableReferences
                                    ._sourceImageIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (validationResultsRefs)
                        await $_getPrefetchedDataByColumns<
                          ExtractedDeclaration,
                          $ExtractedDeclarationsTable,
                          ValidationResult,
                          $ValidationResultsTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$ExtractedDeclarationsTableReferences
                                  ._validationResultsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExtractedDeclarationsTableReferences(
                                db,
                                table,
                                p0,
                              ).validationResultsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'declaration_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExtractedDeclarationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExtractedDeclarationsTable,
      ExtractedDeclaration,
      $$ExtractedDeclarationsTableFilterComposer,
      $$ExtractedDeclarationsTableOrderingComposer,
      $$ExtractedDeclarationsTableAnnotationComposer,
      $$ExtractedDeclarationsTableCreateCompanionBuilder,
      $$ExtractedDeclarationsTableUpdateCompanionBuilder,
      (ExtractedDeclaration, $$ExtractedDeclarationsTableReferences),
      ExtractedDeclaration,
      PrefetchHooks Function({
        bool inspectionId,
        bool ocrExtractionId,
        bool sourceImageId,
        bool validationResultsRefs,
      })
    >;
typedef $$InspectionSnapshotsTableCreateCompanionBuilder =
    InspectionSnapshotsCompanion Function({
      required String id,
      required String inspectionId,
      required String resolvedRuleBundleVersion,
      required String ruleSnapshotJson,
      required String ocrSnapshotJson,
      required String sha256Hash,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$InspectionSnapshotsTableUpdateCompanionBuilder =
    InspectionSnapshotsCompanion Function({
      Value<String> id,
      Value<String> inspectionId,
      Value<String> resolvedRuleBundleVersion,
      Value<String> ruleSnapshotJson,
      Value<String> ocrSnapshotJson,
      Value<String> sha256Hash,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$InspectionSnapshotsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InspectionSnapshotsTable,
          InspectionSnapshot
        > {
  $$InspectionSnapshotsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InspectionsTable _inspectionIdTable(_$AppDatabase db) => db
      .inspections
      .createAlias('inspection_snapshots__inspection_id__inspections__id');

  $$InspectionsTableProcessedTableManager get inspectionId {
    final $_column = $_itemColumn<String>('inspection_id')!;

    final manager = $$InspectionsTableTableManager(
      $_db,
      $_db.inspections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ReportRecordsTable, List<ReportRecord>>
  _reportRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reportRecords,
    aliasName: 'inspection_snapshots__id__report_records__snapshot_id',
  );

  $$ReportRecordsTableProcessedTableManager get reportRecordsRefs {
    final manager = $$ReportRecordsTableTableManager(
      $_db,
      $_db.reportRecords,
    ).filter((f) => f.snapshotId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_reportRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InspectionSnapshotsTableFilterComposer
    extends Composer<_$AppDatabase, $InspectionSnapshotsTable> {
  $$InspectionSnapshotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resolvedRuleBundleVersion => $composableBuilder(
    column: $table.resolvedRuleBundleVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ruleSnapshotJson => $composableBuilder(
    column: $table.ruleSnapshotJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ocrSnapshotJson => $composableBuilder(
    column: $table.ocrSnapshotJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256Hash => $composableBuilder(
    column: $table.sha256Hash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InspectionsTableFilterComposer get inspectionId {
    final $$InspectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableFilterComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> reportRecordsRefs(
    Expression<bool> Function($$ReportRecordsTableFilterComposer f) f,
  ) {
    final $$ReportRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reportRecords,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportRecordsTableFilterComposer(
            $db: $db,
            $table: $db.reportRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InspectionSnapshotsTableOrderingComposer
    extends Composer<_$AppDatabase, $InspectionSnapshotsTable> {
  $$InspectionSnapshotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resolvedRuleBundleVersion => $composableBuilder(
    column: $table.resolvedRuleBundleVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ruleSnapshotJson => $composableBuilder(
    column: $table.ruleSnapshotJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ocrSnapshotJson => $composableBuilder(
    column: $table.ocrSnapshotJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256Hash => $composableBuilder(
    column: $table.sha256Hash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InspectionsTableOrderingComposer get inspectionId {
    final $$InspectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableOrderingComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InspectionSnapshotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InspectionSnapshotsTable> {
  $$InspectionSnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get resolvedRuleBundleVersion => $composableBuilder(
    column: $table.resolvedRuleBundleVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ruleSnapshotJson => $composableBuilder(
    column: $table.ruleSnapshotJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ocrSnapshotJson => $composableBuilder(
    column: $table.ocrSnapshotJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sha256Hash => $composableBuilder(
    column: $table.sha256Hash,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$InspectionsTableAnnotationComposer get inspectionId {
    final $$InspectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> reportRecordsRefs<T extends Object>(
    Expression<T> Function($$ReportRecordsTableAnnotationComposer a) f,
  ) {
    final $$ReportRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reportRecords,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.reportRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InspectionSnapshotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InspectionSnapshotsTable,
          InspectionSnapshot,
          $$InspectionSnapshotsTableFilterComposer,
          $$InspectionSnapshotsTableOrderingComposer,
          $$InspectionSnapshotsTableAnnotationComposer,
          $$InspectionSnapshotsTableCreateCompanionBuilder,
          $$InspectionSnapshotsTableUpdateCompanionBuilder,
          (InspectionSnapshot, $$InspectionSnapshotsTableReferences),
          InspectionSnapshot,
          PrefetchHooks Function({bool inspectionId, bool reportRecordsRefs})
        > {
  $$InspectionSnapshotsTableTableManager(
    _$AppDatabase db,
    $InspectionSnapshotsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InspectionSnapshotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InspectionSnapshotsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InspectionSnapshotsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> inspectionId = const Value.absent(),
                Value<String> resolvedRuleBundleVersion = const Value.absent(),
                Value<String> ruleSnapshotJson = const Value.absent(),
                Value<String> ocrSnapshotJson = const Value.absent(),
                Value<String> sha256Hash = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InspectionSnapshotsCompanion(
                id: id,
                inspectionId: inspectionId,
                resolvedRuleBundleVersion: resolvedRuleBundleVersion,
                ruleSnapshotJson: ruleSnapshotJson,
                ocrSnapshotJson: ocrSnapshotJson,
                sha256Hash: sha256Hash,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String inspectionId,
                required String resolvedRuleBundleVersion,
                required String ruleSnapshotJson,
                required String ocrSnapshotJson,
                required String sha256Hash,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => InspectionSnapshotsCompanion.insert(
                id: id,
                inspectionId: inspectionId,
                resolvedRuleBundleVersion: resolvedRuleBundleVersion,
                ruleSnapshotJson: ruleSnapshotJson,
                ocrSnapshotJson: ocrSnapshotJson,
                sha256Hash: sha256Hash,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InspectionSnapshotsTable, InspectionSnapshot>(
                    table,
                  ),
                  $$InspectionSnapshotsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({inspectionId = false, reportRecordsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (reportRecordsRefs) db.reportRecords,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (inspectionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.inspectionId,
                            referencedTable:
                                $$InspectionSnapshotsTableReferences
                                    ._inspectionIdTable(db),
                            referencedColumn:
                                $$InspectionSnapshotsTableReferences
                                    ._inspectionIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (reportRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          InspectionSnapshot,
                          $InspectionSnapshotsTable,
                          ReportRecord,
                          $ReportRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InspectionSnapshotsTableReferences
                              ._reportRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InspectionSnapshotsTableReferences(
                                db,
                                table,
                                p0,
                              ).reportRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'snapshot_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$InspectionSnapshotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InspectionSnapshotsTable,
      InspectionSnapshot,
      $$InspectionSnapshotsTableFilterComposer,
      $$InspectionSnapshotsTableOrderingComposer,
      $$InspectionSnapshotsTableAnnotationComposer,
      $$InspectionSnapshotsTableCreateCompanionBuilder,
      $$InspectionSnapshotsTableUpdateCompanionBuilder,
      (InspectionSnapshot, $$InspectionSnapshotsTableReferences),
      InspectionSnapshot,
      PrefetchHooks Function({bool inspectionId, bool reportRecordsRefs})
    >;
typedef $$ValidationResultsTableCreateCompanionBuilder =
    ValidationResultsCompanion Function({
      required String id,
      required String inspectionId,
      required String legalRuleVersionId,
      Value<String?> declarationId,
      required String status,
      required String explanation,
      Value<String?> referenceDate,
      Value<String?> inputValuesJson,
      Value<String?> evidenceRefsJson,
      Value<bool> isReevaluation,
      required DateTime evaluatedAt,
      Value<int> rowid,
    });
typedef $$ValidationResultsTableUpdateCompanionBuilder =
    ValidationResultsCompanion Function({
      Value<String> id,
      Value<String> inspectionId,
      Value<String> legalRuleVersionId,
      Value<String?> declarationId,
      Value<String> status,
      Value<String> explanation,
      Value<String?> referenceDate,
      Value<String?> inputValuesJson,
      Value<String?> evidenceRefsJson,
      Value<bool> isReevaluation,
      Value<DateTime> evaluatedAt,
      Value<int> rowid,
    });

final class $$ValidationResultsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ValidationResultsTable,
          ValidationResult
        > {
  $$ValidationResultsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InspectionsTable _inspectionIdTable(_$AppDatabase db) => db
      .inspections
      .createAlias('validation_results__inspection_id__inspections__id');

  $$InspectionsTableProcessedTableManager get inspectionId {
    final $_column = $_itemColumn<String>('inspection_id')!;

    final manager = $$InspectionsTableTableManager(
      $_db,
      $_db.inspections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LegalRuleVersionsTable _legalRuleVersionIdTable(_$AppDatabase db) =>
      db.legalRuleVersions.createAlias(
        'validation_results__legal_rule_version_id__legal_rule_versions__id',
      );

  $$LegalRuleVersionsTableProcessedTableManager get legalRuleVersionId {
    final $_column = $_itemColumn<String>('legal_rule_version_id')!;

    final manager = $$LegalRuleVersionsTableTableManager(
      $_db,
      $_db.legalRuleVersions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_legalRuleVersionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExtractedDeclarationsTable _declarationIdTable(_$AppDatabase db) =>
      db.extractedDeclarations.createAlias(
        'validation_results__declaration_id__extracted_declarations__id',
      );

  $$ExtractedDeclarationsTableProcessedTableManager? get declarationId {
    final $_column = $_itemColumn<String>('declaration_id');
    if ($_column == null) return null;
    final manager = $$ExtractedDeclarationsTableTableManager(
      $_db,
      $_db.extractedDeclarations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_declarationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ViolationsTable, List<Violation>>
  _violationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.violations,
    aliasName: 'validation_results__id__violations__validation_result_id',
  );

  $$ViolationsTableProcessedTableManager get violationsRefs {
    final manager = $$ViolationsTableTableManager($_db, $_db.violations).filter(
      (f) => f.validationResultId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_violationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ValidationResultsTableFilterComposer
    extends Composer<_$AppDatabase, $ValidationResultsTable> {
  $$ValidationResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceDate => $composableBuilder(
    column: $table.referenceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inputValuesJson => $composableBuilder(
    column: $table.inputValuesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get evidenceRefsJson => $composableBuilder(
    column: $table.evidenceRefsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReevaluation => $composableBuilder(
    column: $table.isReevaluation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get evaluatedAt => $composableBuilder(
    column: $table.evaluatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InspectionsTableFilterComposer get inspectionId {
    final $$InspectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableFilterComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LegalRuleVersionsTableFilterComposer get legalRuleVersionId {
    final $$LegalRuleVersionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.legalRuleVersionId,
      referencedTable: $db.legalRuleVersions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LegalRuleVersionsTableFilterComposer(
            $db: $db,
            $table: $db.legalRuleVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExtractedDeclarationsTableFilterComposer get declarationId {
    final $$ExtractedDeclarationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.declarationId,
          referencedTable: $db.extractedDeclarations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExtractedDeclarationsTableFilterComposer(
                $db: $db,
                $table: $db.extractedDeclarations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<bool> violationsRefs(
    Expression<bool> Function($$ViolationsTableFilterComposer f) f,
  ) {
    final $$ViolationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.violations,
      getReferencedColumn: (t) => t.validationResultId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ViolationsTableFilterComposer(
            $db: $db,
            $table: $db.violations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ValidationResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $ValidationResultsTable> {
  $$ValidationResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceDate => $composableBuilder(
    column: $table.referenceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inputValuesJson => $composableBuilder(
    column: $table.inputValuesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evidenceRefsJson => $composableBuilder(
    column: $table.evidenceRefsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReevaluation => $composableBuilder(
    column: $table.isReevaluation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get evaluatedAt => $composableBuilder(
    column: $table.evaluatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InspectionsTableOrderingComposer get inspectionId {
    final $$InspectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableOrderingComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LegalRuleVersionsTableOrderingComposer get legalRuleVersionId {
    final $$LegalRuleVersionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.legalRuleVersionId,
      referencedTable: $db.legalRuleVersions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LegalRuleVersionsTableOrderingComposer(
            $db: $db,
            $table: $db.legalRuleVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExtractedDeclarationsTableOrderingComposer get declarationId {
    final $$ExtractedDeclarationsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.declarationId,
          referencedTable: $db.extractedDeclarations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExtractedDeclarationsTableOrderingComposer(
                $db: $db,
                $table: $db.extractedDeclarations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ValidationResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ValidationResultsTable> {
  $$ValidationResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceDate => $composableBuilder(
    column: $table.referenceDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get inputValuesJson => $composableBuilder(
    column: $table.inputValuesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get evidenceRefsJson => $composableBuilder(
    column: $table.evidenceRefsJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isReevaluation => $composableBuilder(
    column: $table.isReevaluation,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get evaluatedAt => $composableBuilder(
    column: $table.evaluatedAt,
    builder: (column) => column,
  );

  $$InspectionsTableAnnotationComposer get inspectionId {
    final $$InspectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LegalRuleVersionsTableAnnotationComposer get legalRuleVersionId {
    final $$LegalRuleVersionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.legalRuleVersionId,
          referencedTable: $db.legalRuleVersions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LegalRuleVersionsTableAnnotationComposer(
                $db: $db,
                $table: $db.legalRuleVersions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$ExtractedDeclarationsTableAnnotationComposer get declarationId {
    final $$ExtractedDeclarationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.declarationId,
          referencedTable: $db.extractedDeclarations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExtractedDeclarationsTableAnnotationComposer(
                $db: $db,
                $table: $db.extractedDeclarations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> violationsRefs<T extends Object>(
    Expression<T> Function($$ViolationsTableAnnotationComposer a) f,
  ) {
    final $$ViolationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.violations,
      getReferencedColumn: (t) => t.validationResultId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ViolationsTableAnnotationComposer(
            $db: $db,
            $table: $db.violations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ValidationResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ValidationResultsTable,
          ValidationResult,
          $$ValidationResultsTableFilterComposer,
          $$ValidationResultsTableOrderingComposer,
          $$ValidationResultsTableAnnotationComposer,
          $$ValidationResultsTableCreateCompanionBuilder,
          $$ValidationResultsTableUpdateCompanionBuilder,
          (ValidationResult, $$ValidationResultsTableReferences),
          ValidationResult,
          PrefetchHooks Function({
            bool inspectionId,
            bool legalRuleVersionId,
            bool declarationId,
            bool violationsRefs,
          })
        > {
  $$ValidationResultsTableTableManager(
    _$AppDatabase db,
    $ValidationResultsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ValidationResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ValidationResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ValidationResultsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> inspectionId = const Value.absent(),
                Value<String> legalRuleVersionId = const Value.absent(),
                Value<String?> declarationId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> explanation = const Value.absent(),
                Value<String?> referenceDate = const Value.absent(),
                Value<String?> inputValuesJson = const Value.absent(),
                Value<String?> evidenceRefsJson = const Value.absent(),
                Value<bool> isReevaluation = const Value.absent(),
                Value<DateTime> evaluatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ValidationResultsCompanion(
                id: id,
                inspectionId: inspectionId,
                legalRuleVersionId: legalRuleVersionId,
                declarationId: declarationId,
                status: status,
                explanation: explanation,
                referenceDate: referenceDate,
                inputValuesJson: inputValuesJson,
                evidenceRefsJson: evidenceRefsJson,
                isReevaluation: isReevaluation,
                evaluatedAt: evaluatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String inspectionId,
                required String legalRuleVersionId,
                Value<String?> declarationId = const Value.absent(),
                required String status,
                required String explanation,
                Value<String?> referenceDate = const Value.absent(),
                Value<String?> inputValuesJson = const Value.absent(),
                Value<String?> evidenceRefsJson = const Value.absent(),
                Value<bool> isReevaluation = const Value.absent(),
                required DateTime evaluatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ValidationResultsCompanion.insert(
                id: id,
                inspectionId: inspectionId,
                legalRuleVersionId: legalRuleVersionId,
                declarationId: declarationId,
                status: status,
                explanation: explanation,
                referenceDate: referenceDate,
                inputValuesJson: inputValuesJson,
                evidenceRefsJson: evidenceRefsJson,
                isReevaluation: isReevaluation,
                evaluatedAt: evaluatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ValidationResultsTable, ValidationResult>(table),
                  $$ValidationResultsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                inspectionId = false,
                legalRuleVersionId = false,
                declarationId = false,
                violationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (violationsRefs) db.violations],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (inspectionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.inspectionId,
                            referencedTable: $$ValidationResultsTableReferences
                                ._inspectionIdTable(db),
                            referencedColumn: $$ValidationResultsTableReferences
                                ._inspectionIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (legalRuleVersionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.legalRuleVersionId,
                            referencedTable: $$ValidationResultsTableReferences
                                ._legalRuleVersionIdTable(db),
                            referencedColumn: $$ValidationResultsTableReferences
                                ._legalRuleVersionIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (declarationId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.declarationId,
                            referencedTable: $$ValidationResultsTableReferences
                                ._declarationIdTable(db),
                            referencedColumn: $$ValidationResultsTableReferences
                                ._declarationIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (violationsRefs)
                        await $_getPrefetchedDataByColumns<
                          ValidationResult,
                          $ValidationResultsTable,
                          Violation,
                          $ViolationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ValidationResultsTableReferences
                              ._violationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ValidationResultsTableReferences(
                                db,
                                table,
                                p0,
                              ).violationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'validation_result_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ValidationResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ValidationResultsTable,
      ValidationResult,
      $$ValidationResultsTableFilterComposer,
      $$ValidationResultsTableOrderingComposer,
      $$ValidationResultsTableAnnotationComposer,
      $$ValidationResultsTableCreateCompanionBuilder,
      $$ValidationResultsTableUpdateCompanionBuilder,
      (ValidationResult, $$ValidationResultsTableReferences),
      ValidationResult,
      PrefetchHooks Function({
        bool inspectionId,
        bool legalRuleVersionId,
        bool declarationId,
        bool violationsRefs,
      })
    >;
typedef $$ViolationsTableCreateCompanionBuilder = ViolationsCompanion Function({
  required String id,
  required String inspectionId,
  required String validationResultId,
  required String ruleCode,
  required String severity,
  Value<bool> confirmedByInspector,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$ViolationsTableUpdateCompanionBuilder = ViolationsCompanion Function({
  Value<String> id,
  Value<String> inspectionId,
  Value<String> validationResultId,
  Value<String> ruleCode,
  Value<String> severity,
  Value<bool> confirmedByInspector,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$ViolationsTableReferences
    extends BaseReferences<_$AppDatabase, $ViolationsTable, Violation> {
  $$ViolationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $InspectionsTable _inspectionIdTable(_$AppDatabase db) =>
      db.inspections.createAlias('violations__inspection_id__inspections__id');

  $$InspectionsTableProcessedTableManager get inspectionId {
    final $_column = $_itemColumn<String>('inspection_id')!;

    final manager = $$InspectionsTableTableManager(
      $_db,
      $_db.inspections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ValidationResultsTable _validationResultIdTable(_$AppDatabase db) =>
      db.validationResults.createAlias(
        'violations__validation_result_id__validation_results__id',
      );

  $$ValidationResultsTableProcessedTableManager get validationResultId {
    final $_column = $_itemColumn<String>('validation_result_id')!;

    final manager = $$ValidationResultsTableTableManager(
      $_db,
      $_db.validationResults,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_validationResultIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$InspectorReviewsTable, List<InspectorReview>>
  _inspectorReviewsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.inspectorReviews,
    aliasName: 'violations__id__inspector_reviews__violation_id',
  );

  $$InspectorReviewsTableProcessedTableManager get inspectorReviewsRefs {
    final manager = $$InspectorReviewsTableTableManager(
      $_db,
      $_db.inspectorReviews,
    ).filter((f) => f.violationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inspectorReviewsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ViolationsTableFilterComposer
    extends Composer<_$AppDatabase, $ViolationsTable> {
  $$ViolationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ruleCode => $composableBuilder(
    column: $table.ruleCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get confirmedByInspector => $composableBuilder(
    column: $table.confirmedByInspector,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InspectionsTableFilterComposer get inspectionId {
    final $$InspectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableFilterComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ValidationResultsTableFilterComposer get validationResultId {
    final $$ValidationResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.validationResultId,
      referencedTable: $db.validationResults,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ValidationResultsTableFilterComposer(
            $db: $db,
            $table: $db.validationResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> inspectorReviewsRefs(
    Expression<bool> Function($$InspectorReviewsTableFilterComposer f) f,
  ) {
    final $$InspectorReviewsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspectorReviews,
      getReferencedColumn: (t) => t.violationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectorReviewsTableFilterComposer(
            $db: $db,
            $table: $db.inspectorReviews,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ViolationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ViolationsTable> {
  $$ViolationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ruleCode => $composableBuilder(
    column: $table.ruleCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get confirmedByInspector => $composableBuilder(
    column: $table.confirmedByInspector,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InspectionsTableOrderingComposer get inspectionId {
    final $$InspectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableOrderingComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ValidationResultsTableOrderingComposer get validationResultId {
    final $$ValidationResultsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.validationResultId,
      referencedTable: $db.validationResults,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ValidationResultsTableOrderingComposer(
            $db: $db,
            $table: $db.validationResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ViolationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ViolationsTable> {
  $$ViolationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ruleCode =>
      $composableBuilder(column: $table.ruleCode, builder: (column) => column);

  GeneratedColumn<String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<bool> get confirmedByInspector => $composableBuilder(
    column: $table.confirmedByInspector,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$InspectionsTableAnnotationComposer get inspectionId {
    final $$InspectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ValidationResultsTableAnnotationComposer get validationResultId {
    final $$ValidationResultsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.validationResultId,
          referencedTable: $db.validationResults,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ValidationResultsTableAnnotationComposer(
                $db: $db,
                $table: $db.validationResults,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> inspectorReviewsRefs<T extends Object>(
    Expression<T> Function($$InspectorReviewsTableAnnotationComposer a) f,
  ) {
    final $$InspectorReviewsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspectorReviews,
      getReferencedColumn: (t) => t.violationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectorReviewsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspectorReviews,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ViolationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ViolationsTable,
          Violation,
          $$ViolationsTableFilterComposer,
          $$ViolationsTableOrderingComposer,
          $$ViolationsTableAnnotationComposer,
          $$ViolationsTableCreateCompanionBuilder,
          $$ViolationsTableUpdateCompanionBuilder,
          (Violation, $$ViolationsTableReferences),
          Violation,
          PrefetchHooks Function({
            bool inspectionId,
            bool validationResultId,
            bool inspectorReviewsRefs,
          })
        > {
  $$ViolationsTableTableManager(_$AppDatabase db, $ViolationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ViolationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ViolationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ViolationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> inspectionId = const Value.absent(),
                Value<String> validationResultId = const Value.absent(),
                Value<String> ruleCode = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<bool> confirmedByInspector = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ViolationsCompanion(
                id: id,
                inspectionId: inspectionId,
                validationResultId: validationResultId,
                ruleCode: ruleCode,
                severity: severity,
                confirmedByInspector: confirmedByInspector,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String inspectionId,
                required String validationResultId,
                required String ruleCode,
                required String severity,
                Value<bool> confirmedByInspector = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ViolationsCompanion.insert(
                id: id,
                inspectionId: inspectionId,
                validationResultId: validationResultId,
                ruleCode: ruleCode,
                severity: severity,
                confirmedByInspector: confirmedByInspector,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ViolationsTable, Violation>(table),
                  $$ViolationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                inspectionId = false,
                validationResultId = false,
                inspectorReviewsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (inspectorReviewsRefs) db.inspectorReviews,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (inspectionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.inspectionId,
                            referencedTable: $$ViolationsTableReferences
                                ._inspectionIdTable(db),
                            referencedColumn: $$ViolationsTableReferences
                                ._inspectionIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (validationResultId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.validationResultId,
                            referencedTable: $$ViolationsTableReferences
                                ._validationResultIdTable(db),
                            referencedColumn: $$ViolationsTableReferences
                                ._validationResultIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (inspectorReviewsRefs)
                        await $_getPrefetchedDataByColumns<
                          Violation,
                          $ViolationsTable,
                          InspectorReview,
                          $InspectorReviewsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ViolationsTableReferences
                              ._inspectorReviewsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ViolationsTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectorReviewsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'violation_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ViolationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ViolationsTable,
      Violation,
      $$ViolationsTableFilterComposer,
      $$ViolationsTableOrderingComposer,
      $$ViolationsTableAnnotationComposer,
      $$ViolationsTableCreateCompanionBuilder,
      $$ViolationsTableUpdateCompanionBuilder,
      (Violation, $$ViolationsTableReferences),
      Violation,
      PrefetchHooks Function({
        bool inspectionId,
        bool validationResultId,
        bool inspectorReviewsRefs,
      })
    >;
typedef $$InspectorReviewsTableCreateCompanionBuilder =
    InspectorReviewsCompanion Function({
      required String id,
      required String inspectionId,
      Value<String?> violationId,
      required String inspectorId,
      required String decision,
      required String previousStatus,
      required String newStatus,
      required String rationale,
      required DateTime reviewedAt,
      Value<int> rowid,
    });
typedef $$InspectorReviewsTableUpdateCompanionBuilder =
    InspectorReviewsCompanion Function({
      Value<String> id,
      Value<String> inspectionId,
      Value<String?> violationId,
      Value<String> inspectorId,
      Value<String> decision,
      Value<String> previousStatus,
      Value<String> newStatus,
      Value<String> rationale,
      Value<DateTime> reviewedAt,
      Value<int> rowid,
    });

final class $$InspectorReviewsTableReferences
    extends
        BaseReferences<_$AppDatabase, $InspectorReviewsTable, InspectorReview> {
  $$InspectorReviewsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InspectionsTable _inspectionIdTable(_$AppDatabase db) => db
      .inspections
      .createAlias('inspector_reviews__inspection_id__inspections__id');

  $$InspectionsTableProcessedTableManager get inspectionId {
    final $_column = $_itemColumn<String>('inspection_id')!;

    final manager = $$InspectionsTableTableManager(
      $_db,
      $_db.inspections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ViolationsTable _violationIdTable(_$AppDatabase db) => db.violations
      .createAlias('inspector_reviews__violation_id__violations__id');

  $$ViolationsTableProcessedTableManager? get violationId {
    final $_column = $_itemColumn<String>('violation_id');
    if ($_column == null) return null;
    final manager = $$ViolationsTableTableManager(
      $_db,
      $_db.violations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_violationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _inspectorIdTable(_$AppDatabase db) =>
      db.users.createAlias('inspector_reviews__inspector_id__users__id');

  $$UsersTableProcessedTableManager get inspectorId {
    final $_column = $_itemColumn<String>('inspector_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InspectorReviewsTableFilterComposer
    extends Composer<_$AppDatabase, $InspectorReviewsTable> {
  $$InspectorReviewsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get decision => $composableBuilder(
    column: $table.decision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get previousStatus => $composableBuilder(
    column: $table.previousStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newStatus => $composableBuilder(
    column: $table.newStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rationale => $composableBuilder(
    column: $table.rationale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InspectionsTableFilterComposer get inspectionId {
    final $$InspectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableFilterComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ViolationsTableFilterComposer get violationId {
    final $$ViolationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.violationId,
      referencedTable: $db.violations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ViolationsTableFilterComposer(
            $db: $db,
            $table: $db.violations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get inspectorId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InspectorReviewsTableOrderingComposer
    extends Composer<_$AppDatabase, $InspectorReviewsTable> {
  $$InspectorReviewsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get decision => $composableBuilder(
    column: $table.decision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get previousStatus => $composableBuilder(
    column: $table.previousStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newStatus => $composableBuilder(
    column: $table.newStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rationale => $composableBuilder(
    column: $table.rationale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InspectionsTableOrderingComposer get inspectionId {
    final $$InspectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableOrderingComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ViolationsTableOrderingComposer get violationId {
    final $$ViolationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.violationId,
      referencedTable: $db.violations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ViolationsTableOrderingComposer(
            $db: $db,
            $table: $db.violations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get inspectorId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InspectorReviewsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InspectorReviewsTable> {
  $$InspectorReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get decision =>
      $composableBuilder(column: $table.decision, builder: (column) => column);

  GeneratedColumn<String> get previousStatus => $composableBuilder(
    column: $table.previousStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get newStatus =>
      $composableBuilder(column: $table.newStatus, builder: (column) => column);

  GeneratedColumn<String> get rationale =>
      $composableBuilder(column: $table.rationale, builder: (column) => column);

  GeneratedColumn<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => column,
  );

  $$InspectionsTableAnnotationComposer get inspectionId {
    final $$InspectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ViolationsTableAnnotationComposer get violationId {
    final $$ViolationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.violationId,
      referencedTable: $db.violations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ViolationsTableAnnotationComposer(
            $db: $db,
            $table: $db.violations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get inspectorId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InspectorReviewsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InspectorReviewsTable,
          InspectorReview,
          $$InspectorReviewsTableFilterComposer,
          $$InspectorReviewsTableOrderingComposer,
          $$InspectorReviewsTableAnnotationComposer,
          $$InspectorReviewsTableCreateCompanionBuilder,
          $$InspectorReviewsTableUpdateCompanionBuilder,
          (InspectorReview, $$InspectorReviewsTableReferences),
          InspectorReview,
          PrefetchHooks Function({
            bool inspectionId,
            bool violationId,
            bool inspectorId,
          })
        > {
  $$InspectorReviewsTableTableManager(
    _$AppDatabase db,
    $InspectorReviewsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InspectorReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InspectorReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InspectorReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> inspectionId = const Value.absent(),
                Value<String?> violationId = const Value.absent(),
                Value<String> inspectorId = const Value.absent(),
                Value<String> decision = const Value.absent(),
                Value<String> previousStatus = const Value.absent(),
                Value<String> newStatus = const Value.absent(),
                Value<String> rationale = const Value.absent(),
                Value<DateTime> reviewedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InspectorReviewsCompanion(
                id: id,
                inspectionId: inspectionId,
                violationId: violationId,
                inspectorId: inspectorId,
                decision: decision,
                previousStatus: previousStatus,
                newStatus: newStatus,
                rationale: rationale,
                reviewedAt: reviewedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String inspectionId,
                Value<String?> violationId = const Value.absent(),
                required String inspectorId,
                required String decision,
                required String previousStatus,
                required String newStatus,
                required String rationale,
                required DateTime reviewedAt,
                Value<int> rowid = const Value.absent(),
              }) => InspectorReviewsCompanion.insert(
                id: id,
                inspectionId: inspectionId,
                violationId: violationId,
                inspectorId: inspectorId,
                decision: decision,
                previousStatus: previousStatus,
                newStatus: newStatus,
                rationale: rationale,
                reviewedAt: reviewedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InspectorReviewsTable, InspectorReview>(table),
                  $$InspectorReviewsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                inspectionId = false,
                violationId = false,
                inspectorId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (inspectionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.inspectionId,
                            referencedTable: $$InspectorReviewsTableReferences
                                ._inspectionIdTable(db),
                            referencedColumn: $$InspectorReviewsTableReferences
                                ._inspectionIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (violationId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.violationId,
                            referencedTable: $$InspectorReviewsTableReferences
                                ._violationIdTable(db),
                            referencedColumn: $$InspectorReviewsTableReferences
                                ._violationIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (inspectorId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.inspectorId,
                            referencedTable: $$InspectorReviewsTableReferences
                                ._inspectorIdTable(db),
                            referencedColumn: $$InspectorReviewsTableReferences
                                ._inspectorIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$InspectorReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InspectorReviewsTable,
      InspectorReview,
      $$InspectorReviewsTableFilterComposer,
      $$InspectorReviewsTableOrderingComposer,
      $$InspectorReviewsTableAnnotationComposer,
      $$InspectorReviewsTableCreateCompanionBuilder,
      $$InspectorReviewsTableUpdateCompanionBuilder,
      (InspectorReview, $$InspectorReviewsTableReferences),
      InspectorReview,
      PrefetchHooks Function({
        bool inspectionId,
        bool violationId,
        bool inspectorId,
      })
    >;
typedef $$WeightVerificationsTableCreateCompanionBuilder =
    WeightVerificationsCompanion Function({
      required String id,
      required String inspectionId,
      required double declaredQtyValue,
      required String declaredQtyUnit,
      required double measuredWeightValue,
      required String measuredUnit,
      required String scaleIdentifier,
      Value<String?> evidenceImageRelPath,
      required DateTime measuredAt,
      Value<int> rowid,
    });
typedef $$WeightVerificationsTableUpdateCompanionBuilder =
    WeightVerificationsCompanion Function({
      Value<String> id,
      Value<String> inspectionId,
      Value<double> declaredQtyValue,
      Value<String> declaredQtyUnit,
      Value<double> measuredWeightValue,
      Value<String> measuredUnit,
      Value<String> scaleIdentifier,
      Value<String?> evidenceImageRelPath,
      Value<DateTime> measuredAt,
      Value<int> rowid,
    });

final class $$WeightVerificationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $WeightVerificationsTable,
          WeightVerification
        > {
  $$WeightVerificationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InspectionsTable _inspectionIdTable(_$AppDatabase db) => db
      .inspections
      .createAlias('weight_verifications__inspection_id__inspections__id');

  $$InspectionsTableProcessedTableManager get inspectionId {
    final $_column = $_itemColumn<String>('inspection_id')!;

    final manager = $$InspectionsTableTableManager(
      $_db,
      $_db.inspections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WeightVerificationsTableFilterComposer
    extends Composer<_$AppDatabase, $WeightVerificationsTable> {
  $$WeightVerificationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get declaredQtyValue => $composableBuilder(
    column: $table.declaredQtyValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get declaredQtyUnit => $composableBuilder(
    column: $table.declaredQtyUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get measuredWeightValue => $composableBuilder(
    column: $table.measuredWeightValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get measuredUnit => $composableBuilder(
    column: $table.measuredUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scaleIdentifier => $composableBuilder(
    column: $table.scaleIdentifier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get evidenceImageRelPath => $composableBuilder(
    column: $table.evidenceImageRelPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InspectionsTableFilterComposer get inspectionId {
    final $$InspectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableFilterComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeightVerificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $WeightVerificationsTable> {
  $$WeightVerificationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get declaredQtyValue => $composableBuilder(
    column: $table.declaredQtyValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get declaredQtyUnit => $composableBuilder(
    column: $table.declaredQtyUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get measuredWeightValue => $composableBuilder(
    column: $table.measuredWeightValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measuredUnit => $composableBuilder(
    column: $table.measuredUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scaleIdentifier => $composableBuilder(
    column: $table.scaleIdentifier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evidenceImageRelPath => $composableBuilder(
    column: $table.evidenceImageRelPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InspectionsTableOrderingComposer get inspectionId {
    final $$InspectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableOrderingComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeightVerificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeightVerificationsTable> {
  $$WeightVerificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get declaredQtyValue => $composableBuilder(
    column: $table.declaredQtyValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get declaredQtyUnit => $composableBuilder(
    column: $table.declaredQtyUnit,
    builder: (column) => column,
  );

  GeneratedColumn<double> get measuredWeightValue => $composableBuilder(
    column: $table.measuredWeightValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get measuredUnit => $composableBuilder(
    column: $table.measuredUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scaleIdentifier => $composableBuilder(
    column: $table.scaleIdentifier,
    builder: (column) => column,
  );

  GeneratedColumn<String> get evidenceImageRelPath => $composableBuilder(
    column: $table.evidenceImageRelPath,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => column,
  );

  $$InspectionsTableAnnotationComposer get inspectionId {
    final $$InspectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeightVerificationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeightVerificationsTable,
          WeightVerification,
          $$WeightVerificationsTableFilterComposer,
          $$WeightVerificationsTableOrderingComposer,
          $$WeightVerificationsTableAnnotationComposer,
          $$WeightVerificationsTableCreateCompanionBuilder,
          $$WeightVerificationsTableUpdateCompanionBuilder,
          (WeightVerification, $$WeightVerificationsTableReferences),
          WeightVerification,
          PrefetchHooks Function({bool inspectionId})
        > {
  $$WeightVerificationsTableTableManager(
    _$AppDatabase db,
    $WeightVerificationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeightVerificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeightVerificationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$WeightVerificationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> inspectionId = const Value.absent(),
                Value<double> declaredQtyValue = const Value.absent(),
                Value<String> declaredQtyUnit = const Value.absent(),
                Value<double> measuredWeightValue = const Value.absent(),
                Value<String> measuredUnit = const Value.absent(),
                Value<String> scaleIdentifier = const Value.absent(),
                Value<String?> evidenceImageRelPath = const Value.absent(),
                Value<DateTime> measuredAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeightVerificationsCompanion(
                id: id,
                inspectionId: inspectionId,
                declaredQtyValue: declaredQtyValue,
                declaredQtyUnit: declaredQtyUnit,
                measuredWeightValue: measuredWeightValue,
                measuredUnit: measuredUnit,
                scaleIdentifier: scaleIdentifier,
                evidenceImageRelPath: evidenceImageRelPath,
                measuredAt: measuredAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String inspectionId,
                required double declaredQtyValue,
                required String declaredQtyUnit,
                required double measuredWeightValue,
                required String measuredUnit,
                required String scaleIdentifier,
                Value<String?> evidenceImageRelPath = const Value.absent(),
                required DateTime measuredAt,
                Value<int> rowid = const Value.absent(),
              }) => WeightVerificationsCompanion.insert(
                id: id,
                inspectionId: inspectionId,
                declaredQtyValue: declaredQtyValue,
                declaredQtyUnit: declaredQtyUnit,
                measuredWeightValue: measuredWeightValue,
                measuredUnit: measuredUnit,
                scaleIdentifier: scaleIdentifier,
                evidenceImageRelPath: evidenceImageRelPath,
                measuredAt: measuredAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeightVerificationsTable, WeightVerification>(
                    table,
                  ),
                  $$WeightVerificationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({inspectionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (inspectionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.inspectionId,
                        referencedTable: $$WeightVerificationsTableReferences
                            ._inspectionIdTable(db),
                        referencedColumn: $$WeightVerificationsTableReferences
                            ._inspectionIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$WeightVerificationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeightVerificationsTable,
      WeightVerification,
      $$WeightVerificationsTableFilterComposer,
      $$WeightVerificationsTableOrderingComposer,
      $$WeightVerificationsTableAnnotationComposer,
      $$WeightVerificationsTableCreateCompanionBuilder,
      $$WeightVerificationsTableUpdateCompanionBuilder,
      (WeightVerification, $$WeightVerificationsTableReferences),
      WeightVerification,
      PrefetchHooks Function({bool inspectionId})
    >;
typedef $$SellerLabelChecksTableCreateCompanionBuilder =
    SellerLabelChecksCompanion Function({
      required String id,
      required String sellerId,
      required String checkType,
      required String productName,
      required String category,
      Value<double?> preliminaryScore,
      required String findingsJson,
      Value<bool> disclaimerAcknowledged,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$SellerLabelChecksTableUpdateCompanionBuilder =
    SellerLabelChecksCompanion Function({
      Value<String> id,
      Value<String> sellerId,
      Value<String> checkType,
      Value<String> productName,
      Value<String> category,
      Value<double?> preliminaryScore,
      Value<String> findingsJson,
      Value<bool> disclaimerAcknowledged,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$SellerLabelChecksTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SellerLabelChecksTable,
          SellerLabelCheck
        > {
  $$SellerLabelChecksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $UsersTable _sellerIdTable(_$AppDatabase db) =>
      db.users.createAlias('seller_label_checks__seller_id__users__id');

  $$UsersTableProcessedTableManager get sellerId {
    final $_column = $_itemColumn<String>('seller_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sellerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SellerLabelChecksTableFilterComposer
    extends Composer<_$AppDatabase, $SellerLabelChecksTable> {
  $$SellerLabelChecksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checkType => $composableBuilder(
    column: $table.checkType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get preliminaryScore => $composableBuilder(
    column: $table.preliminaryScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get findingsJson => $composableBuilder(
    column: $table.findingsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get disclaimerAcknowledged => $composableBuilder(
    column: $table.disclaimerAcknowledged,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get sellerId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sellerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SellerLabelChecksTableOrderingComposer
    extends Composer<_$AppDatabase, $SellerLabelChecksTable> {
  $$SellerLabelChecksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checkType => $composableBuilder(
    column: $table.checkType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get preliminaryScore => $composableBuilder(
    column: $table.preliminaryScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get findingsJson => $composableBuilder(
    column: $table.findingsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get disclaimerAcknowledged => $composableBuilder(
    column: $table.disclaimerAcknowledged,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get sellerId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sellerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SellerLabelChecksTableAnnotationComposer
    extends Composer<_$AppDatabase, $SellerLabelChecksTable> {
  $$SellerLabelChecksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get checkType =>
      $composableBuilder(column: $table.checkType, builder: (column) => column);

  GeneratedColumn<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get preliminaryScore => $composableBuilder(
    column: $table.preliminaryScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get findingsJson => $composableBuilder(
    column: $table.findingsJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get disclaimerAcknowledged => $composableBuilder(
    column: $table.disclaimerAcknowledged,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get sellerId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sellerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SellerLabelChecksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SellerLabelChecksTable,
          SellerLabelCheck,
          $$SellerLabelChecksTableFilterComposer,
          $$SellerLabelChecksTableOrderingComposer,
          $$SellerLabelChecksTableAnnotationComposer,
          $$SellerLabelChecksTableCreateCompanionBuilder,
          $$SellerLabelChecksTableUpdateCompanionBuilder,
          (SellerLabelCheck, $$SellerLabelChecksTableReferences),
          SellerLabelCheck,
          PrefetchHooks Function({bool sellerId})
        > {
  $$SellerLabelChecksTableTableManager(
    _$AppDatabase db,
    $SellerLabelChecksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SellerLabelChecksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SellerLabelChecksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SellerLabelChecksTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sellerId = const Value.absent(),
                Value<String> checkType = const Value.absent(),
                Value<String> productName = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<double?> preliminaryScore = const Value.absent(),
                Value<String> findingsJson = const Value.absent(),
                Value<bool> disclaimerAcknowledged = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SellerLabelChecksCompanion(
                id: id,
                sellerId: sellerId,
                checkType: checkType,
                productName: productName,
                category: category,
                preliminaryScore: preliminaryScore,
                findingsJson: findingsJson,
                disclaimerAcknowledged: disclaimerAcknowledged,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sellerId,
                required String checkType,
                required String productName,
                required String category,
                Value<double?> preliminaryScore = const Value.absent(),
                required String findingsJson,
                Value<bool> disclaimerAcknowledged = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => SellerLabelChecksCompanion.insert(
                id: id,
                sellerId: sellerId,
                checkType: checkType,
                productName: productName,
                category: category,
                preliminaryScore: preliminaryScore,
                findingsJson: findingsJson,
                disclaimerAcknowledged: disclaimerAcknowledged,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SellerLabelChecksTable, SellerLabelCheck>(table),
                  $$SellerLabelChecksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sellerId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sellerId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sellerId,
                        referencedTable: $$SellerLabelChecksTableReferences
                            ._sellerIdTable(db),
                        referencedColumn: $$SellerLabelChecksTableReferences
                            ._sellerIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SellerLabelChecksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SellerLabelChecksTable,
      SellerLabelCheck,
      $$SellerLabelChecksTableFilterComposer,
      $$SellerLabelChecksTableOrderingComposer,
      $$SellerLabelChecksTableAnnotationComposer,
      $$SellerLabelChecksTableCreateCompanionBuilder,
      $$SellerLabelChecksTableUpdateCompanionBuilder,
      (SellerLabelCheck, $$SellerLabelChecksTableReferences),
      SellerLabelCheck,
      PrefetchHooks Function({bool sellerId})
    >;
typedef $$OfflineSyncQueueTableCreateCompanionBuilder =
    OfflineSyncQueueCompanion Function({
      required String id,
      required String idempotencyKey,
      required String userId,
      required String entityType,
      required String entityId,
      required String payloadJson,
      Value<String> syncStatus,
      Value<int> retryCount,
      Value<String?> errorMessage,
      required String localCreatedAt,
      Value<String?> serverSyncedAt,
      Value<int> rowid,
    });
typedef $$OfflineSyncQueueTableUpdateCompanionBuilder =
    OfflineSyncQueueCompanion Function({
      Value<String> id,
      Value<String> idempotencyKey,
      Value<String> userId,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> payloadJson,
      Value<String> syncStatus,
      Value<int> retryCount,
      Value<String?> errorMessage,
      Value<String> localCreatedAt,
      Value<String?> serverSyncedAt,
      Value<int> rowid,
    });

final class $$OfflineSyncQueueTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $OfflineSyncQueueTable,
          OfflineSyncQueueData
        > {
  $$OfflineSyncQueueTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('offline_sync_queue__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$OfflineSyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $OfflineSyncQueueTable> {
  $$OfflineSyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localCreatedAt => $composableBuilder(
    column: $table.localCreatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serverSyncedAt => $composableBuilder(
    column: $table.serverSyncedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OfflineSyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $OfflineSyncQueueTable> {
  $$OfflineSyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localCreatedAt => $composableBuilder(
    column: $table.localCreatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serverSyncedAt => $composableBuilder(
    column: $table.serverSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OfflineSyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $OfflineSyncQueueTable> {
  $$OfflineSyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localCreatedAt => $composableBuilder(
    column: $table.localCreatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get serverSyncedAt => $composableBuilder(
    column: $table.serverSyncedAt,
    builder: (column) => column,
  );

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OfflineSyncQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OfflineSyncQueueTable,
          OfflineSyncQueueData,
          $$OfflineSyncQueueTableFilterComposer,
          $$OfflineSyncQueueTableOrderingComposer,
          $$OfflineSyncQueueTableAnnotationComposer,
          $$OfflineSyncQueueTableCreateCompanionBuilder,
          $$OfflineSyncQueueTableUpdateCompanionBuilder,
          (OfflineSyncQueueData, $$OfflineSyncQueueTableReferences),
          OfflineSyncQueueData,
          PrefetchHooks Function({bool userId})
        > {
  $$OfflineSyncQueueTableTableManager(
    _$AppDatabase db,
    $OfflineSyncQueueTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OfflineSyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OfflineSyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OfflineSyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> idempotencyKey = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<String> localCreatedAt = const Value.absent(),
                Value<String?> serverSyncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OfflineSyncQueueCompanion(
                id: id,
                idempotencyKey: idempotencyKey,
                userId: userId,
                entityType: entityType,
                entityId: entityId,
                payloadJson: payloadJson,
                syncStatus: syncStatus,
                retryCount: retryCount,
                errorMessage: errorMessage,
                localCreatedAt: localCreatedAt,
                serverSyncedAt: serverSyncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String idempotencyKey,
                required String userId,
                required String entityType,
                required String entityId,
                required String payloadJson,
                Value<String> syncStatus = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                required String localCreatedAt,
                Value<String?> serverSyncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OfflineSyncQueueCompanion.insert(
                id: id,
                idempotencyKey: idempotencyKey,
                userId: userId,
                entityType: entityType,
                entityId: entityId,
                payloadJson: payloadJson,
                syncStatus: syncStatus,
                retryCount: retryCount,
                errorMessage: errorMessage,
                localCreatedAt: localCreatedAt,
                serverSyncedAt: serverSyncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OfflineSyncQueueTable, OfflineSyncQueueData>(
                    table,
                  ),
                  $$OfflineSyncQueueTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$OfflineSyncQueueTableReferences
                            ._userIdTable(db),
                        referencedColumn: $$OfflineSyncQueueTableReferences
                            ._userIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$OfflineSyncQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OfflineSyncQueueTable,
      OfflineSyncQueueData,
      $$OfflineSyncQueueTableFilterComposer,
      $$OfflineSyncQueueTableOrderingComposer,
      $$OfflineSyncQueueTableAnnotationComposer,
      $$OfflineSyncQueueTableCreateCompanionBuilder,
      $$OfflineSyncQueueTableUpdateCompanionBuilder,
      (OfflineSyncQueueData, $$OfflineSyncQueueTableReferences),
      OfflineSyncQueueData,
      PrefetchHooks Function({bool userId})
    >;
typedef $$AuditLogsTableCreateCompanionBuilder = AuditLogsCompanion Function({
  required String id,
  required String actorId,
  required String actorRole,
  required String entityType,
  required String entityId,
  required String action,
  Value<String?> previousStateJson,
  Value<String?> newStateJson,
  Value<String?> note,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$AuditLogsTableUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<String> id,
  Value<String> actorId,
  Value<String> actorRole,
  Value<String> entityType,
  Value<String> entityId,
  Value<String> action,
  Value<String?> previousStateJson,
  Value<String?> newStateJson,
  Value<String?> note,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$AuditLogsTableReferences
    extends BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog> {
  $$AuditLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _actorIdTable(_$AppDatabase db) =>
      db.users.createAlias('audit_logs__actor_id__users__id');

  $$UsersTableProcessedTableManager get actorId {
    final $_column = $_itemColumn<String>('actor_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_actorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorRole => $composableBuilder(
    column: $table.actorRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get previousStateJson => $composableBuilder(
    column: $table.previousStateJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newStateJson => $composableBuilder(
    column: $table.newStateJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get actorId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorRole => $composableBuilder(
    column: $table.actorRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get previousStateJson => $composableBuilder(
    column: $table.previousStateJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newStateJson => $composableBuilder(
    column: $table.newStateJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get actorId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get actorRole =>
      $composableBuilder(column: $table.actorRole, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get previousStateJson => $composableBuilder(
    column: $table.previousStateJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get newStateJson => $composableBuilder(
    column: $table.newStateJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get actorId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actorId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AuditLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogsTable,
          AuditLog,
          $$AuditLogsTableFilterComposer,
          $$AuditLogsTableOrderingComposer,
          $$AuditLogsTableAnnotationComposer,
          $$AuditLogsTableCreateCompanionBuilder,
          $$AuditLogsTableUpdateCompanionBuilder,
          (AuditLog, $$AuditLogsTableReferences),
          AuditLog,
          PrefetchHooks Function({bool actorId})
        > {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> actorId = const Value.absent(),
                Value<String> actorRole = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String?> previousStateJson = const Value.absent(),
                Value<String?> newStateJson = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion(
                id: id,
                actorId: actorId,
                actorRole: actorRole,
                entityType: entityType,
                entityId: entityId,
                action: action,
                previousStateJson: previousStateJson,
                newStateJson: newStateJson,
                note: note,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String actorId,
                required String actorRole,
                required String entityType,
                required String entityId,
                required String action,
                Value<String?> previousStateJson = const Value.absent(),
                Value<String?> newStateJson = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion.insert(
                id: id,
                actorId: actorId,
                actorRole: actorRole,
                entityType: entityType,
                entityId: entityId,
                action: action,
                previousStateJson: previousStateJson,
                newStateJson: newStateJson,
                note: note,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AuditLogsTable, AuditLog>(table),
                  $$AuditLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({actorId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (actorId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.actorId,
                        referencedTable: $$AuditLogsTableReferences
                            ._actorIdTable(db),
                        referencedColumn: $$AuditLogsTableReferences
                            ._actorIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AuditLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogsTable,
      AuditLog,
      $$AuditLogsTableFilterComposer,
      $$AuditLogsTableOrderingComposer,
      $$AuditLogsTableAnnotationComposer,
      $$AuditLogsTableCreateCompanionBuilder,
      $$AuditLogsTableUpdateCompanionBuilder,
      (AuditLog, $$AuditLogsTableReferences),
      AuditLog,
      PrefetchHooks Function({bool actorId})
    >;
typedef $$ReportRecordsTableCreateCompanionBuilder =
    ReportRecordsCompanion Function({
      required String id,
      required String inspectionId,
      Value<String?> snapshotId,
      required String generatedBy,
      required String localPdfPath,
      required String snapshotSha256,
      Value<String?> pdfSha256,
      Value<int?> fileSizeBytes,
      Value<String> reportStatus,
      required DateTime generatedAt,
      Value<int> rowid,
    });
typedef $$ReportRecordsTableUpdateCompanionBuilder =
    ReportRecordsCompanion Function({
      Value<String> id,
      Value<String> inspectionId,
      Value<String?> snapshotId,
      Value<String> generatedBy,
      Value<String> localPdfPath,
      Value<String> snapshotSha256,
      Value<String?> pdfSha256,
      Value<int?> fileSizeBytes,
      Value<String> reportStatus,
      Value<DateTime> generatedAt,
      Value<int> rowid,
    });

final class $$ReportRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $ReportRecordsTable, ReportRecord> {
  $$ReportRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InspectionsTable _inspectionIdTable(_$AppDatabase db) => db
      .inspections
      .createAlias('report_records__inspection_id__inspections__id');

  $$InspectionsTableProcessedTableManager get inspectionId {
    final $_column = $_itemColumn<String>('inspection_id')!;

    final manager = $$InspectionsTableTableManager(
      $_db,
      $_db.inspections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inspectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $InspectionSnapshotsTable _snapshotIdTable(_$AppDatabase db) => db
      .inspectionSnapshots
      .createAlias('report_records__snapshot_id__inspection_snapshots__id');

  $$InspectionSnapshotsTableProcessedTableManager? get snapshotId {
    final $_column = $_itemColumn<String>('snapshot_id');
    if ($_column == null) return null;
    final manager = $$InspectionSnapshotsTableTableManager(
      $_db,
      $_db.inspectionSnapshots,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_snapshotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _generatedByTable(_$AppDatabase db) =>
      db.users.createAlias('report_records__generated_by__users__id');

  $$UsersTableProcessedTableManager get generatedBy {
    final $_column = $_itemColumn<String>('generated_by')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_generatedByTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReportRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $ReportRecordsTable> {
  $$ReportRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPdfPath => $composableBuilder(
    column: $table.localPdfPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshotSha256 => $composableBuilder(
    column: $table.snapshotSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pdfSha256 => $composableBuilder(
    column: $table.pdfSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reportStatus => $composableBuilder(
    column: $table.reportStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InspectionsTableFilterComposer get inspectionId {
    final $$InspectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableFilterComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InspectionSnapshotsTableFilterComposer get snapshotId {
    final $$InspectionSnapshotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.snapshotId,
      referencedTable: $db.inspectionSnapshots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionSnapshotsTableFilterComposer(
            $db: $db,
            $table: $db.inspectionSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get generatedBy {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.generatedBy,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReportRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportRecordsTable> {
  $$ReportRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPdfPath => $composableBuilder(
    column: $table.localPdfPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotSha256 => $composableBuilder(
    column: $table.snapshotSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pdfSha256 => $composableBuilder(
    column: $table.pdfSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reportStatus => $composableBuilder(
    column: $table.reportStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InspectionsTableOrderingComposer get inspectionId {
    final $$InspectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableOrderingComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InspectionSnapshotsTableOrderingComposer get snapshotId {
    final $$InspectionSnapshotsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.snapshotId,
          referencedTable: $db.inspectionSnapshots,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionSnapshotsTableOrderingComposer(
                $db: $db,
                $table: $db.inspectionSnapshots,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$UsersTableOrderingComposer get generatedBy {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.generatedBy,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReportRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportRecordsTable> {
  $$ReportRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localPdfPath => $composableBuilder(
    column: $table.localPdfPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get snapshotSha256 => $composableBuilder(
    column: $table.snapshotSha256,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pdfSha256 =>
      $composableBuilder(column: $table.pdfSha256, builder: (column) => column);

  GeneratedColumn<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reportStatus => $composableBuilder(
    column: $table.reportStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => column,
  );

  $$InspectionsTableAnnotationComposer get inspectionId {
    final $$InspectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inspectionId,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InspectionSnapshotsTableAnnotationComposer get snapshotId {
    final $$InspectionSnapshotsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.snapshotId,
          referencedTable: $db.inspectionSnapshots,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InspectionSnapshotsTableAnnotationComposer(
                $db: $db,
                $table: $db.inspectionSnapshots,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$UsersTableAnnotationComposer get generatedBy {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.generatedBy,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReportRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportRecordsTable,
          ReportRecord,
          $$ReportRecordsTableFilterComposer,
          $$ReportRecordsTableOrderingComposer,
          $$ReportRecordsTableAnnotationComposer,
          $$ReportRecordsTableCreateCompanionBuilder,
          $$ReportRecordsTableUpdateCompanionBuilder,
          (ReportRecord, $$ReportRecordsTableReferences),
          ReportRecord,
          PrefetchHooks Function({
            bool inspectionId,
            bool snapshotId,
            bool generatedBy,
          })
        > {
  $$ReportRecordsTableTableManager(_$AppDatabase db, $ReportRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReportRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> inspectionId = const Value.absent(),
                Value<String?> snapshotId = const Value.absent(),
                Value<String> generatedBy = const Value.absent(),
                Value<String> localPdfPath = const Value.absent(),
                Value<String> snapshotSha256 = const Value.absent(),
                Value<String?> pdfSha256 = const Value.absent(),
                Value<int?> fileSizeBytes = const Value.absent(),
                Value<String> reportStatus = const Value.absent(),
                Value<DateTime> generatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReportRecordsCompanion(
                id: id,
                inspectionId: inspectionId,
                snapshotId: snapshotId,
                generatedBy: generatedBy,
                localPdfPath: localPdfPath,
                snapshotSha256: snapshotSha256,
                pdfSha256: pdfSha256,
                fileSizeBytes: fileSizeBytes,
                reportStatus: reportStatus,
                generatedAt: generatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String inspectionId,
                Value<String?> snapshotId = const Value.absent(),
                required String generatedBy,
                required String localPdfPath,
                required String snapshotSha256,
                Value<String?> pdfSha256 = const Value.absent(),
                Value<int?> fileSizeBytes = const Value.absent(),
                Value<String> reportStatus = const Value.absent(),
                required DateTime generatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ReportRecordsCompanion.insert(
                id: id,
                inspectionId: inspectionId,
                snapshotId: snapshotId,
                generatedBy: generatedBy,
                localPdfPath: localPdfPath,
                snapshotSha256: snapshotSha256,
                pdfSha256: pdfSha256,
                fileSizeBytes: fileSizeBytes,
                reportStatus: reportStatus,
                generatedAt: generatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReportRecordsTable, ReportRecord>(table),
                  $$ReportRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                inspectionId = false,
                snapshotId = false,
                generatedBy = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (inspectionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.inspectionId,
                            referencedTable: $$ReportRecordsTableReferences
                                ._inspectionIdTable(db),
                            referencedColumn: $$ReportRecordsTableReferences
                                ._inspectionIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (snapshotId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.snapshotId,
                            referencedTable: $$ReportRecordsTableReferences
                                ._snapshotIdTable(db),
                            referencedColumn: $$ReportRecordsTableReferences
                                ._snapshotIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (generatedBy) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.generatedBy,
                            referencedTable: $$ReportRecordsTableReferences
                                ._generatedByTable(db),
                            referencedColumn: $$ReportRecordsTableReferences
                                ._generatedByTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$ReportRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportRecordsTable,
      ReportRecord,
      $$ReportRecordsTableFilterComposer,
      $$ReportRecordsTableOrderingComposer,
      $$ReportRecordsTableAnnotationComposer,
      $$ReportRecordsTableCreateCompanionBuilder,
      $$ReportRecordsTableUpdateCompanionBuilder,
      (ReportRecord, $$ReportRecordsTableReferences),
      ReportRecord,
      PrefetchHooks Function({
        bool inspectionId,
        bool snapshotId,
        bool generatedBy,
      })
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$LocalRolesTableTableManager get localRoles =>
      $$LocalRolesTableTableManager(_db, _db.localRoles);
  $$ManufacturersTableTableManager get manufacturers =>
      $$ManufacturersTableTableManager(_db, _db.manufacturers);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$PackagesTableTableManager get packages =>
      $$PackagesTableTableManager(_db, _db.packages);
  $$LegalRuleSourcesTableTableManager get legalRuleSources =>
      $$LegalRuleSourcesTableTableManager(_db, _db.legalRuleSources);
  $$LegalRulesTableTableManager get legalRules =>
      $$LegalRulesTableTableManager(_db, _db.legalRules);
  $$LegalRuleVersionsTableTableManager get legalRuleVersions =>
      $$LegalRuleVersionsTableTableManager(_db, _db.legalRuleVersions);
  $$ComplaintsTableTableManager get complaints =>
      $$ComplaintsTableTableManager(_db, _db.complaints);
  $$ComplaintStatusHistoryTableTableManager get complaintStatusHistory =>
      $$ComplaintStatusHistoryTableTableManager(
        _db,
        _db.complaintStatusHistory,
      );
  $$InspectionsTableTableManager get inspections =>
      $$InspectionsTableTableManager(_db, _db.inspections);
  $$InspectionImagesTableTableManager get inspectionImages =>
      $$InspectionImagesTableTableManager(_db, _db.inspectionImages);
  $$OcrExtractionsTableTableManager get ocrExtractions =>
      $$OcrExtractionsTableTableManager(_db, _db.ocrExtractions);
  $$ExtractedDeclarationsTableTableManager get extractedDeclarations =>
      $$ExtractedDeclarationsTableTableManager(_db, _db.extractedDeclarations);
  $$InspectionSnapshotsTableTableManager get inspectionSnapshots =>
      $$InspectionSnapshotsTableTableManager(_db, _db.inspectionSnapshots);
  $$ValidationResultsTableTableManager get validationResults =>
      $$ValidationResultsTableTableManager(_db, _db.validationResults);
  $$ViolationsTableTableManager get violations =>
      $$ViolationsTableTableManager(_db, _db.violations);
  $$InspectorReviewsTableTableManager get inspectorReviews =>
      $$InspectorReviewsTableTableManager(_db, _db.inspectorReviews);
  $$WeightVerificationsTableTableManager get weightVerifications =>
      $$WeightVerificationsTableTableManager(_db, _db.weightVerifications);
  $$SellerLabelChecksTableTableManager get sellerLabelChecks =>
      $$SellerLabelChecksTableTableManager(_db, _db.sellerLabelChecks);
  $$OfflineSyncQueueTableTableManager get offlineSyncQueue =>
      $$OfflineSyncQueueTableTableManager(_db, _db.offlineSyncQueue);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
  $$ReportRecordsTableTableManager get reportRecords =>
      $$ReportRecordsTableTableManager(_db, _db.reportRecords);
}
