// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diagnostic_database.dart';

// ignore_for_file: type=lint
class $DiagnosticSessionsTable extends DiagnosticSessions
    with TableInfo<$DiagnosticSessionsTable, DiagnosticSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiagnosticSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _applicationIdMeta = const VerificationMeta(
    'applicationId',
  );
  @override
  late final GeneratedColumn<String> applicationId = GeneratedColumn<String>(
    'application_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _installationIdMeta = const VerificationMeta(
    'installationId',
  );
  @override
  late final GeneratedColumn<String> installationId = GeneratedColumn<String>(
    'installation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMsMeta = const VerificationMeta(
    'startedAtMs',
  );
  @override
  late final GeneratedColumn<int> startedAtMs = GeneratedColumn<int>(
    'started_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMsMeta = const VerificationMeta(
    'endedAtMs',
  );
  @override
  late final GeneratedColumn<int> endedAtMs = GeneratedColumn<int>(
    'ended_at_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _appVersionMeta = const VerificationMeta(
    'appVersion',
  );
  @override
  late final GeneratedColumn<String> appVersion = GeneratedColumn<String>(
    'app_version',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _buildNumberMeta = const VerificationMeta(
    'buildNumber',
  );
  @override
  late final GeneratedColumn<String> buildNumber = GeneratedColumn<String>(
    'build_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _platformMeta = const VerificationMeta(
    'platform',
  );
  @override
  late final GeneratedColumn<String> platform = GeneratedColumn<String>(
    'platform',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  @override
  List<GeneratedColumn> get $columns => [
    sessionId,
    applicationId,
    installationId,
    startedAtMs,
    endedAtMs,
    userId,
    appVersion,
    buildNumber,
    platform,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diagnostic_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiagnosticSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('application_id')) {
      context.handle(
        _applicationIdMeta,
        applicationId.isAcceptableOrUnknown(
          data['application_id']!,
          _applicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_applicationIdMeta);
    }
    if (data.containsKey('installation_id')) {
      context.handle(
        _installationIdMeta,
        installationId.isAcceptableOrUnknown(
          data['installation_id']!,
          _installationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_installationIdMeta);
    }
    if (data.containsKey('started_at_ms')) {
      context.handle(
        _startedAtMsMeta,
        startedAtMs.isAcceptableOrUnknown(
          data['started_at_ms']!,
          _startedAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startedAtMsMeta);
    }
    if (data.containsKey('ended_at_ms')) {
      context.handle(
        _endedAtMsMeta,
        endedAtMs.isAcceptableOrUnknown(data['ended_at_ms']!, _endedAtMsMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('app_version')) {
      context.handle(
        _appVersionMeta,
        appVersion.isAcceptableOrUnknown(data['app_version']!, _appVersionMeta),
      );
    }
    if (data.containsKey('build_number')) {
      context.handle(
        _buildNumberMeta,
        buildNumber.isAcceptableOrUnknown(
          data['build_number']!,
          _buildNumberMeta,
        ),
      );
    }
    if (data.containsKey('platform')) {
      context.handle(
        _platformMeta,
        platform.isAcceptableOrUnknown(data['platform']!, _platformMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sessionId};
  @override
  DiagnosticSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiagnosticSessionRow(
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      applicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}application_id'],
      )!,
      installationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}installation_id'],
      )!,
      startedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at_ms'],
      )!,
      endedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ended_at_ms'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      appVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}app_version'],
      ),
      buildNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}build_number'],
      ),
      platform: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}platform'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $DiagnosticSessionsTable createAlias(String alias) {
    return $DiagnosticSessionsTable(attachedDatabase, alias);
  }
}

class DiagnosticSessionRow extends DataClass
    implements Insertable<DiagnosticSessionRow> {
  final String sessionId;
  final String applicationId;
  final String installationId;
  final int startedAtMs;
  final int? endedAtMs;
  final String? userId;
  final String? appVersion;
  final String? buildNumber;
  final String? platform;
  final bool isActive;
  const DiagnosticSessionRow({
    required this.sessionId,
    required this.applicationId,
    required this.installationId,
    required this.startedAtMs,
    this.endedAtMs,
    this.userId,
    this.appVersion,
    this.buildNumber,
    this.platform,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['session_id'] = Variable<String>(sessionId);
    map['application_id'] = Variable<String>(applicationId);
    map['installation_id'] = Variable<String>(installationId);
    map['started_at_ms'] = Variable<int>(startedAtMs);
    if (!nullToAbsent || endedAtMs != null) {
      map['ended_at_ms'] = Variable<int>(endedAtMs);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    if (!nullToAbsent || appVersion != null) {
      map['app_version'] = Variable<String>(appVersion);
    }
    if (!nullToAbsent || buildNumber != null) {
      map['build_number'] = Variable<String>(buildNumber);
    }
    if (!nullToAbsent || platform != null) {
      map['platform'] = Variable<String>(platform);
    }
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  DiagnosticSessionsCompanion toCompanion(bool nullToAbsent) {
    return DiagnosticSessionsCompanion(
      sessionId: Value(sessionId),
      applicationId: Value(applicationId),
      installationId: Value(installationId),
      startedAtMs: Value(startedAtMs),
      endedAtMs: endedAtMs == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAtMs),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      appVersion: appVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(appVersion),
      buildNumber: buildNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(buildNumber),
      platform: platform == null && nullToAbsent
          ? const Value.absent()
          : Value(platform),
      isActive: Value(isActive),
    );
  }

  factory DiagnosticSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiagnosticSessionRow(
      sessionId: serializer.fromJson<String>(json['sessionId']),
      applicationId: serializer.fromJson<String>(json['applicationId']),
      installationId: serializer.fromJson<String>(json['installationId']),
      startedAtMs: serializer.fromJson<int>(json['startedAtMs']),
      endedAtMs: serializer.fromJson<int?>(json['endedAtMs']),
      userId: serializer.fromJson<String?>(json['userId']),
      appVersion: serializer.fromJson<String?>(json['appVersion']),
      buildNumber: serializer.fromJson<String?>(json['buildNumber']),
      platform: serializer.fromJson<String?>(json['platform']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sessionId': serializer.toJson<String>(sessionId),
      'applicationId': serializer.toJson<String>(applicationId),
      'installationId': serializer.toJson<String>(installationId),
      'startedAtMs': serializer.toJson<int>(startedAtMs),
      'endedAtMs': serializer.toJson<int?>(endedAtMs),
      'userId': serializer.toJson<String?>(userId),
      'appVersion': serializer.toJson<String?>(appVersion),
      'buildNumber': serializer.toJson<String?>(buildNumber),
      'platform': serializer.toJson<String?>(platform),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  DiagnosticSessionRow copyWith({
    String? sessionId,
    String? applicationId,
    String? installationId,
    int? startedAtMs,
    Value<int?> endedAtMs = const Value.absent(),
    Value<String?> userId = const Value.absent(),
    Value<String?> appVersion = const Value.absent(),
    Value<String?> buildNumber = const Value.absent(),
    Value<String?> platform = const Value.absent(),
    bool? isActive,
  }) => DiagnosticSessionRow(
    sessionId: sessionId ?? this.sessionId,
    applicationId: applicationId ?? this.applicationId,
    installationId: installationId ?? this.installationId,
    startedAtMs: startedAtMs ?? this.startedAtMs,
    endedAtMs: endedAtMs.present ? endedAtMs.value : this.endedAtMs,
    userId: userId.present ? userId.value : this.userId,
    appVersion: appVersion.present ? appVersion.value : this.appVersion,
    buildNumber: buildNumber.present ? buildNumber.value : this.buildNumber,
    platform: platform.present ? platform.value : this.platform,
    isActive: isActive ?? this.isActive,
  );
  DiagnosticSessionRow copyWithCompanion(DiagnosticSessionsCompanion data) {
    return DiagnosticSessionRow(
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      applicationId: data.applicationId.present
          ? data.applicationId.value
          : this.applicationId,
      installationId: data.installationId.present
          ? data.installationId.value
          : this.installationId,
      startedAtMs: data.startedAtMs.present
          ? data.startedAtMs.value
          : this.startedAtMs,
      endedAtMs: data.endedAtMs.present ? data.endedAtMs.value : this.endedAtMs,
      userId: data.userId.present ? data.userId.value : this.userId,
      appVersion: data.appVersion.present
          ? data.appVersion.value
          : this.appVersion,
      buildNumber: data.buildNumber.present
          ? data.buildNumber.value
          : this.buildNumber,
      platform: data.platform.present ? data.platform.value : this.platform,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticSessionRow(')
          ..write('sessionId: $sessionId, ')
          ..write('applicationId: $applicationId, ')
          ..write('installationId: $installationId, ')
          ..write('startedAtMs: $startedAtMs, ')
          ..write('endedAtMs: $endedAtMs, ')
          ..write('userId: $userId, ')
          ..write('appVersion: $appVersion, ')
          ..write('buildNumber: $buildNumber, ')
          ..write('platform: $platform, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    sessionId,
    applicationId,
    installationId,
    startedAtMs,
    endedAtMs,
    userId,
    appVersion,
    buildNumber,
    platform,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiagnosticSessionRow &&
          other.sessionId == this.sessionId &&
          other.applicationId == this.applicationId &&
          other.installationId == this.installationId &&
          other.startedAtMs == this.startedAtMs &&
          other.endedAtMs == this.endedAtMs &&
          other.userId == this.userId &&
          other.appVersion == this.appVersion &&
          other.buildNumber == this.buildNumber &&
          other.platform == this.platform &&
          other.isActive == this.isActive);
}

class DiagnosticSessionsCompanion
    extends UpdateCompanion<DiagnosticSessionRow> {
  final Value<String> sessionId;
  final Value<String> applicationId;
  final Value<String> installationId;
  final Value<int> startedAtMs;
  final Value<int?> endedAtMs;
  final Value<String?> userId;
  final Value<String?> appVersion;
  final Value<String?> buildNumber;
  final Value<String?> platform;
  final Value<bool> isActive;
  final Value<int> rowid;
  const DiagnosticSessionsCompanion({
    this.sessionId = const Value.absent(),
    this.applicationId = const Value.absent(),
    this.installationId = const Value.absent(),
    this.startedAtMs = const Value.absent(),
    this.endedAtMs = const Value.absent(),
    this.userId = const Value.absent(),
    this.appVersion = const Value.absent(),
    this.buildNumber = const Value.absent(),
    this.platform = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiagnosticSessionsCompanion.insert({
    required String sessionId,
    required String applicationId,
    required String installationId,
    required int startedAtMs,
    this.endedAtMs = const Value.absent(),
    this.userId = const Value.absent(),
    this.appVersion = const Value.absent(),
    this.buildNumber = const Value.absent(),
    this.platform = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : sessionId = Value(sessionId),
       applicationId = Value(applicationId),
       installationId = Value(installationId),
       startedAtMs = Value(startedAtMs);
  static Insertable<DiagnosticSessionRow> custom({
    Expression<String>? sessionId,
    Expression<String>? applicationId,
    Expression<String>? installationId,
    Expression<int>? startedAtMs,
    Expression<int>? endedAtMs,
    Expression<String>? userId,
    Expression<String>? appVersion,
    Expression<String>? buildNumber,
    Expression<String>? platform,
    Expression<bool>? isActive,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sessionId != null) 'session_id': sessionId,
      if (applicationId != null) 'application_id': applicationId,
      if (installationId != null) 'installation_id': installationId,
      if (startedAtMs != null) 'started_at_ms': startedAtMs,
      if (endedAtMs != null) 'ended_at_ms': endedAtMs,
      if (userId != null) 'user_id': userId,
      if (appVersion != null) 'app_version': appVersion,
      if (buildNumber != null) 'build_number': buildNumber,
      if (platform != null) 'platform': platform,
      if (isActive != null) 'is_active': isActive,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiagnosticSessionsCompanion copyWith({
    Value<String>? sessionId,
    Value<String>? applicationId,
    Value<String>? installationId,
    Value<int>? startedAtMs,
    Value<int?>? endedAtMs,
    Value<String?>? userId,
    Value<String?>? appVersion,
    Value<String?>? buildNumber,
    Value<String?>? platform,
    Value<bool>? isActive,
    Value<int>? rowid,
  }) {
    return DiagnosticSessionsCompanion(
      sessionId: sessionId ?? this.sessionId,
      applicationId: applicationId ?? this.applicationId,
      installationId: installationId ?? this.installationId,
      startedAtMs: startedAtMs ?? this.startedAtMs,
      endedAtMs: endedAtMs ?? this.endedAtMs,
      userId: userId ?? this.userId,
      appVersion: appVersion ?? this.appVersion,
      buildNumber: buildNumber ?? this.buildNumber,
      platform: platform ?? this.platform,
      isActive: isActive ?? this.isActive,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (applicationId.present) {
      map['application_id'] = Variable<String>(applicationId.value);
    }
    if (installationId.present) {
      map['installation_id'] = Variable<String>(installationId.value);
    }
    if (startedAtMs.present) {
      map['started_at_ms'] = Variable<int>(startedAtMs.value);
    }
    if (endedAtMs.present) {
      map['ended_at_ms'] = Variable<int>(endedAtMs.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (appVersion.present) {
      map['app_version'] = Variable<String>(appVersion.value);
    }
    if (buildNumber.present) {
      map['build_number'] = Variable<String>(buildNumber.value);
    }
    if (platform.present) {
      map['platform'] = Variable<String>(platform.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticSessionsCompanion(')
          ..write('sessionId: $sessionId, ')
          ..write('applicationId: $applicationId, ')
          ..write('installationId: $installationId, ')
          ..write('startedAtMs: $startedAtMs, ')
          ..write('endedAtMs: $endedAtMs, ')
          ..write('userId: $userId, ')
          ..write('appVersion: $appVersion, ')
          ..write('buildNumber: $buildNumber, ')
          ..write('platform: $platform, ')
          ..write('isActive: $isActive, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DiagnosticEventsTable extends DiagnosticEvents
    with TableInfo<$DiagnosticEventsTable, DiagnosticEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiagnosticEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES diagnostic_sessions (session_id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMsMeta = const VerificationMeta(
    'timestampMs',
  );
  @override
  late final GeneratedColumn<int> timestampMs = GeneratedColumn<int>(
    'timestamp_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _platformMeta = const VerificationMeta(
    'platform',
  );
  @override
  late final GeneratedColumn<String> platform = GeneratedColumn<String>(
    'platform',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isRecordingMeta = const VerificationMeta(
    'isRecording',
  );
  @override
  late final GeneratedColumn<bool> isRecording = GeneratedColumn<bool>(
    'is_recording',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_recording" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _incidentCorrelationIdMeta =
      const VerificationMeta('incidentCorrelationId');
  @override
  late final GeneratedColumn<String> incidentCorrelationId =
      GeneratedColumn<String>(
        'incident_correlation_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _attributesJsonMeta = const VerificationMeta(
    'attributesJson',
  );
  @override
  late final GeneratedColumn<String> attributesJson = GeneratedColumn<String>(
    'attributes_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    eventId,
    sessionId,
    eventType,
    timestampMs,
    platform,
    route,
    isRecording,
    incidentCorrelationId,
    attributesJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diagnostic_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiagnosticEventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('timestamp_ms')) {
      context.handle(
        _timestampMsMeta,
        timestampMs.isAcceptableOrUnknown(
          data['timestamp_ms']!,
          _timestampMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampMsMeta);
    }
    if (data.containsKey('platform')) {
      context.handle(
        _platformMeta,
        platform.isAcceptableOrUnknown(data['platform']!, _platformMeta),
      );
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    if (data.containsKey('is_recording')) {
      context.handle(
        _isRecordingMeta,
        isRecording.isAcceptableOrUnknown(
          data['is_recording']!,
          _isRecordingMeta,
        ),
      );
    }
    if (data.containsKey('incident_correlation_id')) {
      context.handle(
        _incidentCorrelationIdMeta,
        incidentCorrelationId.isAcceptableOrUnknown(
          data['incident_correlation_id']!,
          _incidentCorrelationIdMeta,
        ),
      );
    }
    if (data.containsKey('attributes_json')) {
      context.handle(
        _attributesJsonMeta,
        attributesJson.isAcceptableOrUnknown(
          data['attributes_json']!,
          _attributesJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {eventId};
  @override
  DiagnosticEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiagnosticEventRow(
      eventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      timestampMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp_ms'],
      )!,
      platform: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}platform'],
      ),
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      ),
      isRecording: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_recording'],
      )!,
      incidentCorrelationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}incident_correlation_id'],
      ),
      attributesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attributes_json'],
      )!,
    );
  }

  @override
  $DiagnosticEventsTable createAlias(String alias) {
    return $DiagnosticEventsTable(attachedDatabase, alias);
  }
}

class DiagnosticEventRow extends DataClass
    implements Insertable<DiagnosticEventRow> {
  final String eventId;
  final String sessionId;
  final String eventType;
  final int timestampMs;
  final String? platform;
  final String? route;
  final bool isRecording;
  final String? incidentCorrelationId;
  final String attributesJson;
  const DiagnosticEventRow({
    required this.eventId,
    required this.sessionId,
    required this.eventType,
    required this.timestampMs,
    this.platform,
    this.route,
    required this.isRecording,
    this.incidentCorrelationId,
    required this.attributesJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['event_id'] = Variable<String>(eventId);
    map['session_id'] = Variable<String>(sessionId);
    map['event_type'] = Variable<String>(eventType);
    map['timestamp_ms'] = Variable<int>(timestampMs);
    if (!nullToAbsent || platform != null) {
      map['platform'] = Variable<String>(platform);
    }
    if (!nullToAbsent || route != null) {
      map['route'] = Variable<String>(route);
    }
    map['is_recording'] = Variable<bool>(isRecording);
    if (!nullToAbsent || incidentCorrelationId != null) {
      map['incident_correlation_id'] = Variable<String>(incidentCorrelationId);
    }
    map['attributes_json'] = Variable<String>(attributesJson);
    return map;
  }

  DiagnosticEventsCompanion toCompanion(bool nullToAbsent) {
    return DiagnosticEventsCompanion(
      eventId: Value(eventId),
      sessionId: Value(sessionId),
      eventType: Value(eventType),
      timestampMs: Value(timestampMs),
      platform: platform == null && nullToAbsent
          ? const Value.absent()
          : Value(platform),
      route: route == null && nullToAbsent
          ? const Value.absent()
          : Value(route),
      isRecording: Value(isRecording),
      incidentCorrelationId: incidentCorrelationId == null && nullToAbsent
          ? const Value.absent()
          : Value(incidentCorrelationId),
      attributesJson: Value(attributesJson),
    );
  }

  factory DiagnosticEventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiagnosticEventRow(
      eventId: serializer.fromJson<String>(json['eventId']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      timestampMs: serializer.fromJson<int>(json['timestampMs']),
      platform: serializer.fromJson<String?>(json['platform']),
      route: serializer.fromJson<String?>(json['route']),
      isRecording: serializer.fromJson<bool>(json['isRecording']),
      incidentCorrelationId: serializer.fromJson<String?>(
        json['incidentCorrelationId'],
      ),
      attributesJson: serializer.fromJson<String>(json['attributesJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'eventId': serializer.toJson<String>(eventId),
      'sessionId': serializer.toJson<String>(sessionId),
      'eventType': serializer.toJson<String>(eventType),
      'timestampMs': serializer.toJson<int>(timestampMs),
      'platform': serializer.toJson<String?>(platform),
      'route': serializer.toJson<String?>(route),
      'isRecording': serializer.toJson<bool>(isRecording),
      'incidentCorrelationId': serializer.toJson<String?>(
        incidentCorrelationId,
      ),
      'attributesJson': serializer.toJson<String>(attributesJson),
    };
  }

  DiagnosticEventRow copyWith({
    String? eventId,
    String? sessionId,
    String? eventType,
    int? timestampMs,
    Value<String?> platform = const Value.absent(),
    Value<String?> route = const Value.absent(),
    bool? isRecording,
    Value<String?> incidentCorrelationId = const Value.absent(),
    String? attributesJson,
  }) => DiagnosticEventRow(
    eventId: eventId ?? this.eventId,
    sessionId: sessionId ?? this.sessionId,
    eventType: eventType ?? this.eventType,
    timestampMs: timestampMs ?? this.timestampMs,
    platform: platform.present ? platform.value : this.platform,
    route: route.present ? route.value : this.route,
    isRecording: isRecording ?? this.isRecording,
    incidentCorrelationId: incidentCorrelationId.present
        ? incidentCorrelationId.value
        : this.incidentCorrelationId,
    attributesJson: attributesJson ?? this.attributesJson,
  );
  DiagnosticEventRow copyWithCompanion(DiagnosticEventsCompanion data) {
    return DiagnosticEventRow(
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      timestampMs: data.timestampMs.present
          ? data.timestampMs.value
          : this.timestampMs,
      platform: data.platform.present ? data.platform.value : this.platform,
      route: data.route.present ? data.route.value : this.route,
      isRecording: data.isRecording.present
          ? data.isRecording.value
          : this.isRecording,
      incidentCorrelationId: data.incidentCorrelationId.present
          ? data.incidentCorrelationId.value
          : this.incidentCorrelationId,
      attributesJson: data.attributesJson.present
          ? data.attributesJson.value
          : this.attributesJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticEventRow(')
          ..write('eventId: $eventId, ')
          ..write('sessionId: $sessionId, ')
          ..write('eventType: $eventType, ')
          ..write('timestampMs: $timestampMs, ')
          ..write('platform: $platform, ')
          ..write('route: $route, ')
          ..write('isRecording: $isRecording, ')
          ..write('incidentCorrelationId: $incidentCorrelationId, ')
          ..write('attributesJson: $attributesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    eventId,
    sessionId,
    eventType,
    timestampMs,
    platform,
    route,
    isRecording,
    incidentCorrelationId,
    attributesJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiagnosticEventRow &&
          other.eventId == this.eventId &&
          other.sessionId == this.sessionId &&
          other.eventType == this.eventType &&
          other.timestampMs == this.timestampMs &&
          other.platform == this.platform &&
          other.route == this.route &&
          other.isRecording == this.isRecording &&
          other.incidentCorrelationId == this.incidentCorrelationId &&
          other.attributesJson == this.attributesJson);
}

class DiagnosticEventsCompanion extends UpdateCompanion<DiagnosticEventRow> {
  final Value<String> eventId;
  final Value<String> sessionId;
  final Value<String> eventType;
  final Value<int> timestampMs;
  final Value<String?> platform;
  final Value<String?> route;
  final Value<bool> isRecording;
  final Value<String?> incidentCorrelationId;
  final Value<String> attributesJson;
  final Value<int> rowid;
  const DiagnosticEventsCompanion({
    this.eventId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.timestampMs = const Value.absent(),
    this.platform = const Value.absent(),
    this.route = const Value.absent(),
    this.isRecording = const Value.absent(),
    this.incidentCorrelationId = const Value.absent(),
    this.attributesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiagnosticEventsCompanion.insert({
    required String eventId,
    required String sessionId,
    required String eventType,
    required int timestampMs,
    this.platform = const Value.absent(),
    this.route = const Value.absent(),
    this.isRecording = const Value.absent(),
    this.incidentCorrelationId = const Value.absent(),
    this.attributesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : eventId = Value(eventId),
       sessionId = Value(sessionId),
       eventType = Value(eventType),
       timestampMs = Value(timestampMs);
  static Insertable<DiagnosticEventRow> custom({
    Expression<String>? eventId,
    Expression<String>? sessionId,
    Expression<String>? eventType,
    Expression<int>? timestampMs,
    Expression<String>? platform,
    Expression<String>? route,
    Expression<bool>? isRecording,
    Expression<String>? incidentCorrelationId,
    Expression<String>? attributesJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (eventId != null) 'event_id': eventId,
      if (sessionId != null) 'session_id': sessionId,
      if (eventType != null) 'event_type': eventType,
      if (timestampMs != null) 'timestamp_ms': timestampMs,
      if (platform != null) 'platform': platform,
      if (route != null) 'route': route,
      if (isRecording != null) 'is_recording': isRecording,
      if (incidentCorrelationId != null)
        'incident_correlation_id': incidentCorrelationId,
      if (attributesJson != null) 'attributes_json': attributesJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiagnosticEventsCompanion copyWith({
    Value<String>? eventId,
    Value<String>? sessionId,
    Value<String>? eventType,
    Value<int>? timestampMs,
    Value<String?>? platform,
    Value<String?>? route,
    Value<bool>? isRecording,
    Value<String?>? incidentCorrelationId,
    Value<String>? attributesJson,
    Value<int>? rowid,
  }) {
    return DiagnosticEventsCompanion(
      eventId: eventId ?? this.eventId,
      sessionId: sessionId ?? this.sessionId,
      eventType: eventType ?? this.eventType,
      timestampMs: timestampMs ?? this.timestampMs,
      platform: platform ?? this.platform,
      route: route ?? this.route,
      isRecording: isRecording ?? this.isRecording,
      incidentCorrelationId:
          incidentCorrelationId ?? this.incidentCorrelationId,
      attributesJson: attributesJson ?? this.attributesJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (timestampMs.present) {
      map['timestamp_ms'] = Variable<int>(timestampMs.value);
    }
    if (platform.present) {
      map['platform'] = Variable<String>(platform.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (isRecording.present) {
      map['is_recording'] = Variable<bool>(isRecording.value);
    }
    if (incidentCorrelationId.present) {
      map['incident_correlation_id'] = Variable<String>(
        incidentCorrelationId.value,
      );
    }
    if (attributesJson.present) {
      map['attributes_json'] = Variable<String>(attributesJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticEventsCompanion(')
          ..write('eventId: $eventId, ')
          ..write('sessionId: $sessionId, ')
          ..write('eventType: $eventType, ')
          ..write('timestampMs: $timestampMs, ')
          ..write('platform: $platform, ')
          ..write('route: $route, ')
          ..write('isRecording: $isRecording, ')
          ..write('incidentCorrelationId: $incidentCorrelationId, ')
          ..write('attributesJson: $attributesJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DeviceSnapshotsTable extends DeviceSnapshots
    with TableInfo<$DeviceSnapshotsTable, DeviceSnapshotRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeviceSnapshotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _snapshotIdMeta = const VerificationMeta(
    'snapshotId',
  );
  @override
  late final GeneratedColumn<String> snapshotId = GeneratedColumn<String>(
    'snapshot_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _capturedAtMsMeta = const VerificationMeta(
    'capturedAtMs',
  );
  @override
  late final GeneratedColumn<int> capturedAtMs = GeneratedColumn<int>(
    'captured_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _installationIdMeta = const VerificationMeta(
    'installationId',
  );
  @override
  late final GeneratedColumn<String> installationId = GeneratedColumn<String>(
    'installation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _platformMeta = const VerificationMeta(
    'platform',
  );
  @override
  late final GeneratedColumn<String> platform = GeneratedColumn<String>(
    'platform',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _osNameMeta = const VerificationMeta('osName');
  @override
  late final GeneratedColumn<String> osName = GeneratedColumn<String>(
    'os_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _osVersionMeta = const VerificationMeta(
    'osVersion',
  );
  @override
  late final GeneratedColumn<String> osVersion = GeneratedColumn<String>(
    'os_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  @override
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelIdentifierMeta = const VerificationMeta(
    'modelIdentifier',
  );
  @override
  late final GeneratedColumn<String> modelIdentifier = GeneratedColumn<String>(
    'model_identifier',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceNameMeta = const VerificationMeta(
    'deviceName',
  );
  @override
  late final GeneratedColumn<String> deviceName = GeneratedColumn<String>(
    'device_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sdkVersionMeta = const VerificationMeta(
    'sdkVersion',
  );
  @override
  late final GeneratedColumn<int> sdkVersion = GeneratedColumn<int>(
    'sdk_version',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _appVersionMeta = const VerificationMeta(
    'appVersion',
  );
  @override
  late final GeneratedColumn<String> appVersion = GeneratedColumn<String>(
    'app_version',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _buildNumberMeta = const VerificationMeta(
    'buildNumber',
  );
  @override
  late final GeneratedColumn<String> buildNumber = GeneratedColumn<String>(
    'build_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _packageIdentifierMeta = const VerificationMeta(
    'packageIdentifier',
  );
  @override
  late final GeneratedColumn<String> packageIdentifier =
      GeneratedColumn<String>(
        'package_identifier',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _architectureMeta = const VerificationMeta(
    'architecture',
  );
  @override
  late final GeneratedColumn<String> architecture = GeneratedColumn<String>(
    'architecture',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _screenWidthPxMeta = const VerificationMeta(
    'screenWidthPx',
  );
  @override
  late final GeneratedColumn<int> screenWidthPx = GeneratedColumn<int>(
    'screen_width_px',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _screenHeightPxMeta = const VerificationMeta(
    'screenHeightPx',
  );
  @override
  late final GeneratedColumn<int> screenHeightPx = GeneratedColumn<int>(
    'screen_height_px',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _screenDensityMeta = const VerificationMeta(
    'screenDensity',
  );
  @override
  late final GeneratedColumn<double> screenDensity = GeneratedColumn<double>(
    'screen_density',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localeMeta = const VerificationMeta('locale');
  @override
  late final GeneratedColumn<String> locale = GeneratedColumn<String>(
    'locale',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timeZoneMeta = const VerificationMeta(
    'timeZone',
  );
  @override
  late final GeneratedColumn<String> timeZone = GeneratedColumn<String>(
    'time_zone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isPhysicalDeviceMeta = const VerificationMeta(
    'isPhysicalDevice',
  );
  @override
  late final GeneratedColumn<bool> isPhysicalDevice = GeneratedColumn<bool>(
    'is_physical_device',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_physical_device" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _batteryLevelMeta = const VerificationMeta(
    'batteryLevel',
  );
  @override
  late final GeneratedColumn<int> batteryLevel = GeneratedColumn<int>(
    'battery_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _availableStorageBytesMeta =
      const VerificationMeta('availableStorageBytes');
  @override
  late final GeneratedColumn<int> availableStorageBytes = GeneratedColumn<int>(
    'available_storage_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _availableMemoryBytesMeta =
      const VerificationMeta('availableMemoryBytes');
  @override
  late final GeneratedColumn<int> availableMemoryBytes = GeneratedColumn<int>(
    'available_memory_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalMemoryBytesMeta = const VerificationMeta(
    'totalMemoryBytes',
  );
  @override
  late final GeneratedColumn<int> totalMemoryBytes = GeneratedColumn<int>(
    'total_memory_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    snapshotId,
    capturedAtMs,
    installationId,
    platform,
    osName,
    osVersion,
    manufacturer,
    model,
    modelIdentifier,
    deviceName,
    sdkVersion,
    appVersion,
    buildNumber,
    packageIdentifier,
    architecture,
    screenWidthPx,
    screenHeightPx,
    screenDensity,
    locale,
    timeZone,
    isPhysicalDevice,
    batteryLevel,
    availableStorageBytes,
    availableMemoryBytes,
    totalMemoryBytes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'device_snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<DeviceSnapshotRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('snapshot_id')) {
      context.handle(
        _snapshotIdMeta,
        snapshotId.isAcceptableOrUnknown(data['snapshot_id']!, _snapshotIdMeta),
      );
    } else if (isInserting) {
      context.missing(_snapshotIdMeta);
    }
    if (data.containsKey('captured_at_ms')) {
      context.handle(
        _capturedAtMsMeta,
        capturedAtMs.isAcceptableOrUnknown(
          data['captured_at_ms']!,
          _capturedAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_capturedAtMsMeta);
    }
    if (data.containsKey('installation_id')) {
      context.handle(
        _installationIdMeta,
        installationId.isAcceptableOrUnknown(
          data['installation_id']!,
          _installationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_installationIdMeta);
    }
    if (data.containsKey('platform')) {
      context.handle(
        _platformMeta,
        platform.isAcceptableOrUnknown(data['platform']!, _platformMeta),
      );
    } else if (isInserting) {
      context.missing(_platformMeta);
    }
    if (data.containsKey('os_name')) {
      context.handle(
        _osNameMeta,
        osName.isAcceptableOrUnknown(data['os_name']!, _osNameMeta),
      );
    } else if (isInserting) {
      context.missing(_osNameMeta);
    }
    if (data.containsKey('os_version')) {
      context.handle(
        _osVersionMeta,
        osVersion.isAcceptableOrUnknown(data['os_version']!, _osVersionMeta),
      );
    } else if (isInserting) {
      context.missing(_osVersionMeta);
    }
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manufacturerMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    } else if (isInserting) {
      context.missing(_modelMeta);
    }
    if (data.containsKey('model_identifier')) {
      context.handle(
        _modelIdentifierMeta,
        modelIdentifier.isAcceptableOrUnknown(
          data['model_identifier']!,
          _modelIdentifierMeta,
        ),
      );
    }
    if (data.containsKey('device_name')) {
      context.handle(
        _deviceNameMeta,
        deviceName.isAcceptableOrUnknown(data['device_name']!, _deviceNameMeta),
      );
    }
    if (data.containsKey('sdk_version')) {
      context.handle(
        _sdkVersionMeta,
        sdkVersion.isAcceptableOrUnknown(data['sdk_version']!, _sdkVersionMeta),
      );
    }
    if (data.containsKey('app_version')) {
      context.handle(
        _appVersionMeta,
        appVersion.isAcceptableOrUnknown(data['app_version']!, _appVersionMeta),
      );
    }
    if (data.containsKey('build_number')) {
      context.handle(
        _buildNumberMeta,
        buildNumber.isAcceptableOrUnknown(
          data['build_number']!,
          _buildNumberMeta,
        ),
      );
    }
    if (data.containsKey('package_identifier')) {
      context.handle(
        _packageIdentifierMeta,
        packageIdentifier.isAcceptableOrUnknown(
          data['package_identifier']!,
          _packageIdentifierMeta,
        ),
      );
    }
    if (data.containsKey('architecture')) {
      context.handle(
        _architectureMeta,
        architecture.isAcceptableOrUnknown(
          data['architecture']!,
          _architectureMeta,
        ),
      );
    }
    if (data.containsKey('screen_width_px')) {
      context.handle(
        _screenWidthPxMeta,
        screenWidthPx.isAcceptableOrUnknown(
          data['screen_width_px']!,
          _screenWidthPxMeta,
        ),
      );
    }
    if (data.containsKey('screen_height_px')) {
      context.handle(
        _screenHeightPxMeta,
        screenHeightPx.isAcceptableOrUnknown(
          data['screen_height_px']!,
          _screenHeightPxMeta,
        ),
      );
    }
    if (data.containsKey('screen_density')) {
      context.handle(
        _screenDensityMeta,
        screenDensity.isAcceptableOrUnknown(
          data['screen_density']!,
          _screenDensityMeta,
        ),
      );
    }
    if (data.containsKey('locale')) {
      context.handle(
        _localeMeta,
        locale.isAcceptableOrUnknown(data['locale']!, _localeMeta),
      );
    }
    if (data.containsKey('time_zone')) {
      context.handle(
        _timeZoneMeta,
        timeZone.isAcceptableOrUnknown(data['time_zone']!, _timeZoneMeta),
      );
    }
    if (data.containsKey('is_physical_device')) {
      context.handle(
        _isPhysicalDeviceMeta,
        isPhysicalDevice.isAcceptableOrUnknown(
          data['is_physical_device']!,
          _isPhysicalDeviceMeta,
        ),
      );
    }
    if (data.containsKey('battery_level')) {
      context.handle(
        _batteryLevelMeta,
        batteryLevel.isAcceptableOrUnknown(
          data['battery_level']!,
          _batteryLevelMeta,
        ),
      );
    }
    if (data.containsKey('available_storage_bytes')) {
      context.handle(
        _availableStorageBytesMeta,
        availableStorageBytes.isAcceptableOrUnknown(
          data['available_storage_bytes']!,
          _availableStorageBytesMeta,
        ),
      );
    }
    if (data.containsKey('available_memory_bytes')) {
      context.handle(
        _availableMemoryBytesMeta,
        availableMemoryBytes.isAcceptableOrUnknown(
          data['available_memory_bytes']!,
          _availableMemoryBytesMeta,
        ),
      );
    }
    if (data.containsKey('total_memory_bytes')) {
      context.handle(
        _totalMemoryBytesMeta,
        totalMemoryBytes.isAcceptableOrUnknown(
          data['total_memory_bytes']!,
          _totalMemoryBytesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {snapshotId};
  @override
  DeviceSnapshotRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeviceSnapshotRow(
      snapshotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_id'],
      )!,
      capturedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}captured_at_ms'],
      )!,
      installationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}installation_id'],
      )!,
      platform: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}platform'],
      )!,
      osName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}os_name'],
      )!,
      osVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}os_version'],
      )!,
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      )!,
      modelIdentifier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_identifier'],
      ),
      deviceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_name'],
      ),
      sdkVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sdk_version'],
      ),
      appVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}app_version'],
      ),
      buildNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}build_number'],
      ),
      packageIdentifier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_identifier'],
      ),
      architecture: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}architecture'],
      ),
      screenWidthPx: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}screen_width_px'],
      ),
      screenHeightPx: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}screen_height_px'],
      ),
      screenDensity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}screen_density'],
      ),
      locale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale'],
      ),
      timeZone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time_zone'],
      ),
      isPhysicalDevice: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_physical_device'],
      )!,
      batteryLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery_level'],
      ),
      availableStorageBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}available_storage_bytes'],
      ),
      availableMemoryBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}available_memory_bytes'],
      ),
      totalMemoryBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_memory_bytes'],
      ),
    );
  }

  @override
  $DeviceSnapshotsTable createAlias(String alias) {
    return $DeviceSnapshotsTable(attachedDatabase, alias);
  }
}

class DeviceSnapshotRow extends DataClass
    implements Insertable<DeviceSnapshotRow> {
  final String snapshotId;
  final int capturedAtMs;
  final String installationId;
  final String platform;
  final String osName;
  final String osVersion;
  final String manufacturer;
  final String model;
  final String? modelIdentifier;
  final String? deviceName;
  final int? sdkVersion;
  final String? appVersion;
  final String? buildNumber;
  final String? packageIdentifier;
  final String? architecture;
  final int? screenWidthPx;
  final int? screenHeightPx;
  final double? screenDensity;
  final String? locale;
  final String? timeZone;
  final bool isPhysicalDevice;
  final int? batteryLevel;
  final int? availableStorageBytes;
  final int? availableMemoryBytes;
  final int? totalMemoryBytes;
  const DeviceSnapshotRow({
    required this.snapshotId,
    required this.capturedAtMs,
    required this.installationId,
    required this.platform,
    required this.osName,
    required this.osVersion,
    required this.manufacturer,
    required this.model,
    this.modelIdentifier,
    this.deviceName,
    this.sdkVersion,
    this.appVersion,
    this.buildNumber,
    this.packageIdentifier,
    this.architecture,
    this.screenWidthPx,
    this.screenHeightPx,
    this.screenDensity,
    this.locale,
    this.timeZone,
    required this.isPhysicalDevice,
    this.batteryLevel,
    this.availableStorageBytes,
    this.availableMemoryBytes,
    this.totalMemoryBytes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['snapshot_id'] = Variable<String>(snapshotId);
    map['captured_at_ms'] = Variable<int>(capturedAtMs);
    map['installation_id'] = Variable<String>(installationId);
    map['platform'] = Variable<String>(platform);
    map['os_name'] = Variable<String>(osName);
    map['os_version'] = Variable<String>(osVersion);
    map['manufacturer'] = Variable<String>(manufacturer);
    map['model'] = Variable<String>(model);
    if (!nullToAbsent || modelIdentifier != null) {
      map['model_identifier'] = Variable<String>(modelIdentifier);
    }
    if (!nullToAbsent || deviceName != null) {
      map['device_name'] = Variable<String>(deviceName);
    }
    if (!nullToAbsent || sdkVersion != null) {
      map['sdk_version'] = Variable<int>(sdkVersion);
    }
    if (!nullToAbsent || appVersion != null) {
      map['app_version'] = Variable<String>(appVersion);
    }
    if (!nullToAbsent || buildNumber != null) {
      map['build_number'] = Variable<String>(buildNumber);
    }
    if (!nullToAbsent || packageIdentifier != null) {
      map['package_identifier'] = Variable<String>(packageIdentifier);
    }
    if (!nullToAbsent || architecture != null) {
      map['architecture'] = Variable<String>(architecture);
    }
    if (!nullToAbsent || screenWidthPx != null) {
      map['screen_width_px'] = Variable<int>(screenWidthPx);
    }
    if (!nullToAbsent || screenHeightPx != null) {
      map['screen_height_px'] = Variable<int>(screenHeightPx);
    }
    if (!nullToAbsent || screenDensity != null) {
      map['screen_density'] = Variable<double>(screenDensity);
    }
    if (!nullToAbsent || locale != null) {
      map['locale'] = Variable<String>(locale);
    }
    if (!nullToAbsent || timeZone != null) {
      map['time_zone'] = Variable<String>(timeZone);
    }
    map['is_physical_device'] = Variable<bool>(isPhysicalDevice);
    if (!nullToAbsent || batteryLevel != null) {
      map['battery_level'] = Variable<int>(batteryLevel);
    }
    if (!nullToAbsent || availableStorageBytes != null) {
      map['available_storage_bytes'] = Variable<int>(availableStorageBytes);
    }
    if (!nullToAbsent || availableMemoryBytes != null) {
      map['available_memory_bytes'] = Variable<int>(availableMemoryBytes);
    }
    if (!nullToAbsent || totalMemoryBytes != null) {
      map['total_memory_bytes'] = Variable<int>(totalMemoryBytes);
    }
    return map;
  }

  DeviceSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return DeviceSnapshotsCompanion(
      snapshotId: Value(snapshotId),
      capturedAtMs: Value(capturedAtMs),
      installationId: Value(installationId),
      platform: Value(platform),
      osName: Value(osName),
      osVersion: Value(osVersion),
      manufacturer: Value(manufacturer),
      model: Value(model),
      modelIdentifier: modelIdentifier == null && nullToAbsent
          ? const Value.absent()
          : Value(modelIdentifier),
      deviceName: deviceName == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceName),
      sdkVersion: sdkVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(sdkVersion),
      appVersion: appVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(appVersion),
      buildNumber: buildNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(buildNumber),
      packageIdentifier: packageIdentifier == null && nullToAbsent
          ? const Value.absent()
          : Value(packageIdentifier),
      architecture: architecture == null && nullToAbsent
          ? const Value.absent()
          : Value(architecture),
      screenWidthPx: screenWidthPx == null && nullToAbsent
          ? const Value.absent()
          : Value(screenWidthPx),
      screenHeightPx: screenHeightPx == null && nullToAbsent
          ? const Value.absent()
          : Value(screenHeightPx),
      screenDensity: screenDensity == null && nullToAbsent
          ? const Value.absent()
          : Value(screenDensity),
      locale: locale == null && nullToAbsent
          ? const Value.absent()
          : Value(locale),
      timeZone: timeZone == null && nullToAbsent
          ? const Value.absent()
          : Value(timeZone),
      isPhysicalDevice: Value(isPhysicalDevice),
      batteryLevel: batteryLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryLevel),
      availableStorageBytes: availableStorageBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(availableStorageBytes),
      availableMemoryBytes: availableMemoryBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(availableMemoryBytes),
      totalMemoryBytes: totalMemoryBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(totalMemoryBytes),
    );
  }

  factory DeviceSnapshotRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeviceSnapshotRow(
      snapshotId: serializer.fromJson<String>(json['snapshotId']),
      capturedAtMs: serializer.fromJson<int>(json['capturedAtMs']),
      installationId: serializer.fromJson<String>(json['installationId']),
      platform: serializer.fromJson<String>(json['platform']),
      osName: serializer.fromJson<String>(json['osName']),
      osVersion: serializer.fromJson<String>(json['osVersion']),
      manufacturer: serializer.fromJson<String>(json['manufacturer']),
      model: serializer.fromJson<String>(json['model']),
      modelIdentifier: serializer.fromJson<String?>(json['modelIdentifier']),
      deviceName: serializer.fromJson<String?>(json['deviceName']),
      sdkVersion: serializer.fromJson<int?>(json['sdkVersion']),
      appVersion: serializer.fromJson<String?>(json['appVersion']),
      buildNumber: serializer.fromJson<String?>(json['buildNumber']),
      packageIdentifier: serializer.fromJson<String?>(
        json['packageIdentifier'],
      ),
      architecture: serializer.fromJson<String?>(json['architecture']),
      screenWidthPx: serializer.fromJson<int?>(json['screenWidthPx']),
      screenHeightPx: serializer.fromJson<int?>(json['screenHeightPx']),
      screenDensity: serializer.fromJson<double?>(json['screenDensity']),
      locale: serializer.fromJson<String?>(json['locale']),
      timeZone: serializer.fromJson<String?>(json['timeZone']),
      isPhysicalDevice: serializer.fromJson<bool>(json['isPhysicalDevice']),
      batteryLevel: serializer.fromJson<int?>(json['batteryLevel']),
      availableStorageBytes: serializer.fromJson<int?>(
        json['availableStorageBytes'],
      ),
      availableMemoryBytes: serializer.fromJson<int?>(
        json['availableMemoryBytes'],
      ),
      totalMemoryBytes: serializer.fromJson<int?>(json['totalMemoryBytes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'snapshotId': serializer.toJson<String>(snapshotId),
      'capturedAtMs': serializer.toJson<int>(capturedAtMs),
      'installationId': serializer.toJson<String>(installationId),
      'platform': serializer.toJson<String>(platform),
      'osName': serializer.toJson<String>(osName),
      'osVersion': serializer.toJson<String>(osVersion),
      'manufacturer': serializer.toJson<String>(manufacturer),
      'model': serializer.toJson<String>(model),
      'modelIdentifier': serializer.toJson<String?>(modelIdentifier),
      'deviceName': serializer.toJson<String?>(deviceName),
      'sdkVersion': serializer.toJson<int?>(sdkVersion),
      'appVersion': serializer.toJson<String?>(appVersion),
      'buildNumber': serializer.toJson<String?>(buildNumber),
      'packageIdentifier': serializer.toJson<String?>(packageIdentifier),
      'architecture': serializer.toJson<String?>(architecture),
      'screenWidthPx': serializer.toJson<int?>(screenWidthPx),
      'screenHeightPx': serializer.toJson<int?>(screenHeightPx),
      'screenDensity': serializer.toJson<double?>(screenDensity),
      'locale': serializer.toJson<String?>(locale),
      'timeZone': serializer.toJson<String?>(timeZone),
      'isPhysicalDevice': serializer.toJson<bool>(isPhysicalDevice),
      'batteryLevel': serializer.toJson<int?>(batteryLevel),
      'availableStorageBytes': serializer.toJson<int?>(availableStorageBytes),
      'availableMemoryBytes': serializer.toJson<int?>(availableMemoryBytes),
      'totalMemoryBytes': serializer.toJson<int?>(totalMemoryBytes),
    };
  }

  DeviceSnapshotRow copyWith({
    String? snapshotId,
    int? capturedAtMs,
    String? installationId,
    String? platform,
    String? osName,
    String? osVersion,
    String? manufacturer,
    String? model,
    Value<String?> modelIdentifier = const Value.absent(),
    Value<String?> deviceName = const Value.absent(),
    Value<int?> sdkVersion = const Value.absent(),
    Value<String?> appVersion = const Value.absent(),
    Value<String?> buildNumber = const Value.absent(),
    Value<String?> packageIdentifier = const Value.absent(),
    Value<String?> architecture = const Value.absent(),
    Value<int?> screenWidthPx = const Value.absent(),
    Value<int?> screenHeightPx = const Value.absent(),
    Value<double?> screenDensity = const Value.absent(),
    Value<String?> locale = const Value.absent(),
    Value<String?> timeZone = const Value.absent(),
    bool? isPhysicalDevice,
    Value<int?> batteryLevel = const Value.absent(),
    Value<int?> availableStorageBytes = const Value.absent(),
    Value<int?> availableMemoryBytes = const Value.absent(),
    Value<int?> totalMemoryBytes = const Value.absent(),
  }) => DeviceSnapshotRow(
    snapshotId: snapshotId ?? this.snapshotId,
    capturedAtMs: capturedAtMs ?? this.capturedAtMs,
    installationId: installationId ?? this.installationId,
    platform: platform ?? this.platform,
    osName: osName ?? this.osName,
    osVersion: osVersion ?? this.osVersion,
    manufacturer: manufacturer ?? this.manufacturer,
    model: model ?? this.model,
    modelIdentifier: modelIdentifier.present
        ? modelIdentifier.value
        : this.modelIdentifier,
    deviceName: deviceName.present ? deviceName.value : this.deviceName,
    sdkVersion: sdkVersion.present ? sdkVersion.value : this.sdkVersion,
    appVersion: appVersion.present ? appVersion.value : this.appVersion,
    buildNumber: buildNumber.present ? buildNumber.value : this.buildNumber,
    packageIdentifier: packageIdentifier.present
        ? packageIdentifier.value
        : this.packageIdentifier,
    architecture: architecture.present ? architecture.value : this.architecture,
    screenWidthPx: screenWidthPx.present
        ? screenWidthPx.value
        : this.screenWidthPx,
    screenHeightPx: screenHeightPx.present
        ? screenHeightPx.value
        : this.screenHeightPx,
    screenDensity: screenDensity.present
        ? screenDensity.value
        : this.screenDensity,
    locale: locale.present ? locale.value : this.locale,
    timeZone: timeZone.present ? timeZone.value : this.timeZone,
    isPhysicalDevice: isPhysicalDevice ?? this.isPhysicalDevice,
    batteryLevel: batteryLevel.present ? batteryLevel.value : this.batteryLevel,
    availableStorageBytes: availableStorageBytes.present
        ? availableStorageBytes.value
        : this.availableStorageBytes,
    availableMemoryBytes: availableMemoryBytes.present
        ? availableMemoryBytes.value
        : this.availableMemoryBytes,
    totalMemoryBytes: totalMemoryBytes.present
        ? totalMemoryBytes.value
        : this.totalMemoryBytes,
  );
  DeviceSnapshotRow copyWithCompanion(DeviceSnapshotsCompanion data) {
    return DeviceSnapshotRow(
      snapshotId: data.snapshotId.present
          ? data.snapshotId.value
          : this.snapshotId,
      capturedAtMs: data.capturedAtMs.present
          ? data.capturedAtMs.value
          : this.capturedAtMs,
      installationId: data.installationId.present
          ? data.installationId.value
          : this.installationId,
      platform: data.platform.present ? data.platform.value : this.platform,
      osName: data.osName.present ? data.osName.value : this.osName,
      osVersion: data.osVersion.present ? data.osVersion.value : this.osVersion,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      model: data.model.present ? data.model.value : this.model,
      modelIdentifier: data.modelIdentifier.present
          ? data.modelIdentifier.value
          : this.modelIdentifier,
      deviceName: data.deviceName.present
          ? data.deviceName.value
          : this.deviceName,
      sdkVersion: data.sdkVersion.present
          ? data.sdkVersion.value
          : this.sdkVersion,
      appVersion: data.appVersion.present
          ? data.appVersion.value
          : this.appVersion,
      buildNumber: data.buildNumber.present
          ? data.buildNumber.value
          : this.buildNumber,
      packageIdentifier: data.packageIdentifier.present
          ? data.packageIdentifier.value
          : this.packageIdentifier,
      architecture: data.architecture.present
          ? data.architecture.value
          : this.architecture,
      screenWidthPx: data.screenWidthPx.present
          ? data.screenWidthPx.value
          : this.screenWidthPx,
      screenHeightPx: data.screenHeightPx.present
          ? data.screenHeightPx.value
          : this.screenHeightPx,
      screenDensity: data.screenDensity.present
          ? data.screenDensity.value
          : this.screenDensity,
      locale: data.locale.present ? data.locale.value : this.locale,
      timeZone: data.timeZone.present ? data.timeZone.value : this.timeZone,
      isPhysicalDevice: data.isPhysicalDevice.present
          ? data.isPhysicalDevice.value
          : this.isPhysicalDevice,
      batteryLevel: data.batteryLevel.present
          ? data.batteryLevel.value
          : this.batteryLevel,
      availableStorageBytes: data.availableStorageBytes.present
          ? data.availableStorageBytes.value
          : this.availableStorageBytes,
      availableMemoryBytes: data.availableMemoryBytes.present
          ? data.availableMemoryBytes.value
          : this.availableMemoryBytes,
      totalMemoryBytes: data.totalMemoryBytes.present
          ? data.totalMemoryBytes.value
          : this.totalMemoryBytes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeviceSnapshotRow(')
          ..write('snapshotId: $snapshotId, ')
          ..write('capturedAtMs: $capturedAtMs, ')
          ..write('installationId: $installationId, ')
          ..write('platform: $platform, ')
          ..write('osName: $osName, ')
          ..write('osVersion: $osVersion, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('model: $model, ')
          ..write('modelIdentifier: $modelIdentifier, ')
          ..write('deviceName: $deviceName, ')
          ..write('sdkVersion: $sdkVersion, ')
          ..write('appVersion: $appVersion, ')
          ..write('buildNumber: $buildNumber, ')
          ..write('packageIdentifier: $packageIdentifier, ')
          ..write('architecture: $architecture, ')
          ..write('screenWidthPx: $screenWidthPx, ')
          ..write('screenHeightPx: $screenHeightPx, ')
          ..write('screenDensity: $screenDensity, ')
          ..write('locale: $locale, ')
          ..write('timeZone: $timeZone, ')
          ..write('isPhysicalDevice: $isPhysicalDevice, ')
          ..write('batteryLevel: $batteryLevel, ')
          ..write('availableStorageBytes: $availableStorageBytes, ')
          ..write('availableMemoryBytes: $availableMemoryBytes, ')
          ..write('totalMemoryBytes: $totalMemoryBytes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    snapshotId,
    capturedAtMs,
    installationId,
    platform,
    osName,
    osVersion,
    manufacturer,
    model,
    modelIdentifier,
    deviceName,
    sdkVersion,
    appVersion,
    buildNumber,
    packageIdentifier,
    architecture,
    screenWidthPx,
    screenHeightPx,
    screenDensity,
    locale,
    timeZone,
    isPhysicalDevice,
    batteryLevel,
    availableStorageBytes,
    availableMemoryBytes,
    totalMemoryBytes,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeviceSnapshotRow &&
          other.snapshotId == this.snapshotId &&
          other.capturedAtMs == this.capturedAtMs &&
          other.installationId == this.installationId &&
          other.platform == this.platform &&
          other.osName == this.osName &&
          other.osVersion == this.osVersion &&
          other.manufacturer == this.manufacturer &&
          other.model == this.model &&
          other.modelIdentifier == this.modelIdentifier &&
          other.deviceName == this.deviceName &&
          other.sdkVersion == this.sdkVersion &&
          other.appVersion == this.appVersion &&
          other.buildNumber == this.buildNumber &&
          other.packageIdentifier == this.packageIdentifier &&
          other.architecture == this.architecture &&
          other.screenWidthPx == this.screenWidthPx &&
          other.screenHeightPx == this.screenHeightPx &&
          other.screenDensity == this.screenDensity &&
          other.locale == this.locale &&
          other.timeZone == this.timeZone &&
          other.isPhysicalDevice == this.isPhysicalDevice &&
          other.batteryLevel == this.batteryLevel &&
          other.availableStorageBytes == this.availableStorageBytes &&
          other.availableMemoryBytes == this.availableMemoryBytes &&
          other.totalMemoryBytes == this.totalMemoryBytes);
}

class DeviceSnapshotsCompanion extends UpdateCompanion<DeviceSnapshotRow> {
  final Value<String> snapshotId;
  final Value<int> capturedAtMs;
  final Value<String> installationId;
  final Value<String> platform;
  final Value<String> osName;
  final Value<String> osVersion;
  final Value<String> manufacturer;
  final Value<String> model;
  final Value<String?> modelIdentifier;
  final Value<String?> deviceName;
  final Value<int?> sdkVersion;
  final Value<String?> appVersion;
  final Value<String?> buildNumber;
  final Value<String?> packageIdentifier;
  final Value<String?> architecture;
  final Value<int?> screenWidthPx;
  final Value<int?> screenHeightPx;
  final Value<double?> screenDensity;
  final Value<String?> locale;
  final Value<String?> timeZone;
  final Value<bool> isPhysicalDevice;
  final Value<int?> batteryLevel;
  final Value<int?> availableStorageBytes;
  final Value<int?> availableMemoryBytes;
  final Value<int?> totalMemoryBytes;
  final Value<int> rowid;
  const DeviceSnapshotsCompanion({
    this.snapshotId = const Value.absent(),
    this.capturedAtMs = const Value.absent(),
    this.installationId = const Value.absent(),
    this.platform = const Value.absent(),
    this.osName = const Value.absent(),
    this.osVersion = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.model = const Value.absent(),
    this.modelIdentifier = const Value.absent(),
    this.deviceName = const Value.absent(),
    this.sdkVersion = const Value.absent(),
    this.appVersion = const Value.absent(),
    this.buildNumber = const Value.absent(),
    this.packageIdentifier = const Value.absent(),
    this.architecture = const Value.absent(),
    this.screenWidthPx = const Value.absent(),
    this.screenHeightPx = const Value.absent(),
    this.screenDensity = const Value.absent(),
    this.locale = const Value.absent(),
    this.timeZone = const Value.absent(),
    this.isPhysicalDevice = const Value.absent(),
    this.batteryLevel = const Value.absent(),
    this.availableStorageBytes = const Value.absent(),
    this.availableMemoryBytes = const Value.absent(),
    this.totalMemoryBytes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeviceSnapshotsCompanion.insert({
    required String snapshotId,
    required int capturedAtMs,
    required String installationId,
    required String platform,
    required String osName,
    required String osVersion,
    required String manufacturer,
    required String model,
    this.modelIdentifier = const Value.absent(),
    this.deviceName = const Value.absent(),
    this.sdkVersion = const Value.absent(),
    this.appVersion = const Value.absent(),
    this.buildNumber = const Value.absent(),
    this.packageIdentifier = const Value.absent(),
    this.architecture = const Value.absent(),
    this.screenWidthPx = const Value.absent(),
    this.screenHeightPx = const Value.absent(),
    this.screenDensity = const Value.absent(),
    this.locale = const Value.absent(),
    this.timeZone = const Value.absent(),
    this.isPhysicalDevice = const Value.absent(),
    this.batteryLevel = const Value.absent(),
    this.availableStorageBytes = const Value.absent(),
    this.availableMemoryBytes = const Value.absent(),
    this.totalMemoryBytes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : snapshotId = Value(snapshotId),
       capturedAtMs = Value(capturedAtMs),
       installationId = Value(installationId),
       platform = Value(platform),
       osName = Value(osName),
       osVersion = Value(osVersion),
       manufacturer = Value(manufacturer),
       model = Value(model);
  static Insertable<DeviceSnapshotRow> custom({
    Expression<String>? snapshotId,
    Expression<int>? capturedAtMs,
    Expression<String>? installationId,
    Expression<String>? platform,
    Expression<String>? osName,
    Expression<String>? osVersion,
    Expression<String>? manufacturer,
    Expression<String>? model,
    Expression<String>? modelIdentifier,
    Expression<String>? deviceName,
    Expression<int>? sdkVersion,
    Expression<String>? appVersion,
    Expression<String>? buildNumber,
    Expression<String>? packageIdentifier,
    Expression<String>? architecture,
    Expression<int>? screenWidthPx,
    Expression<int>? screenHeightPx,
    Expression<double>? screenDensity,
    Expression<String>? locale,
    Expression<String>? timeZone,
    Expression<bool>? isPhysicalDevice,
    Expression<int>? batteryLevel,
    Expression<int>? availableStorageBytes,
    Expression<int>? availableMemoryBytes,
    Expression<int>? totalMemoryBytes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (snapshotId != null) 'snapshot_id': snapshotId,
      if (capturedAtMs != null) 'captured_at_ms': capturedAtMs,
      if (installationId != null) 'installation_id': installationId,
      if (platform != null) 'platform': platform,
      if (osName != null) 'os_name': osName,
      if (osVersion != null) 'os_version': osVersion,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (model != null) 'model': model,
      if (modelIdentifier != null) 'model_identifier': modelIdentifier,
      if (deviceName != null) 'device_name': deviceName,
      if (sdkVersion != null) 'sdk_version': sdkVersion,
      if (appVersion != null) 'app_version': appVersion,
      if (buildNumber != null) 'build_number': buildNumber,
      if (packageIdentifier != null) 'package_identifier': packageIdentifier,
      if (architecture != null) 'architecture': architecture,
      if (screenWidthPx != null) 'screen_width_px': screenWidthPx,
      if (screenHeightPx != null) 'screen_height_px': screenHeightPx,
      if (screenDensity != null) 'screen_density': screenDensity,
      if (locale != null) 'locale': locale,
      if (timeZone != null) 'time_zone': timeZone,
      if (isPhysicalDevice != null) 'is_physical_device': isPhysicalDevice,
      if (batteryLevel != null) 'battery_level': batteryLevel,
      if (availableStorageBytes != null)
        'available_storage_bytes': availableStorageBytes,
      if (availableMemoryBytes != null)
        'available_memory_bytes': availableMemoryBytes,
      if (totalMemoryBytes != null) 'total_memory_bytes': totalMemoryBytes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeviceSnapshotsCompanion copyWith({
    Value<String>? snapshotId,
    Value<int>? capturedAtMs,
    Value<String>? installationId,
    Value<String>? platform,
    Value<String>? osName,
    Value<String>? osVersion,
    Value<String>? manufacturer,
    Value<String>? model,
    Value<String?>? modelIdentifier,
    Value<String?>? deviceName,
    Value<int?>? sdkVersion,
    Value<String?>? appVersion,
    Value<String?>? buildNumber,
    Value<String?>? packageIdentifier,
    Value<String?>? architecture,
    Value<int?>? screenWidthPx,
    Value<int?>? screenHeightPx,
    Value<double?>? screenDensity,
    Value<String?>? locale,
    Value<String?>? timeZone,
    Value<bool>? isPhysicalDevice,
    Value<int?>? batteryLevel,
    Value<int?>? availableStorageBytes,
    Value<int?>? availableMemoryBytes,
    Value<int?>? totalMemoryBytes,
    Value<int>? rowid,
  }) {
    return DeviceSnapshotsCompanion(
      snapshotId: snapshotId ?? this.snapshotId,
      capturedAtMs: capturedAtMs ?? this.capturedAtMs,
      installationId: installationId ?? this.installationId,
      platform: platform ?? this.platform,
      osName: osName ?? this.osName,
      osVersion: osVersion ?? this.osVersion,
      manufacturer: manufacturer ?? this.manufacturer,
      model: model ?? this.model,
      modelIdentifier: modelIdentifier ?? this.modelIdentifier,
      deviceName: deviceName ?? this.deviceName,
      sdkVersion: sdkVersion ?? this.sdkVersion,
      appVersion: appVersion ?? this.appVersion,
      buildNumber: buildNumber ?? this.buildNumber,
      packageIdentifier: packageIdentifier ?? this.packageIdentifier,
      architecture: architecture ?? this.architecture,
      screenWidthPx: screenWidthPx ?? this.screenWidthPx,
      screenHeightPx: screenHeightPx ?? this.screenHeightPx,
      screenDensity: screenDensity ?? this.screenDensity,
      locale: locale ?? this.locale,
      timeZone: timeZone ?? this.timeZone,
      isPhysicalDevice: isPhysicalDevice ?? this.isPhysicalDevice,
      batteryLevel: batteryLevel ?? this.batteryLevel,
      availableStorageBytes:
          availableStorageBytes ?? this.availableStorageBytes,
      availableMemoryBytes: availableMemoryBytes ?? this.availableMemoryBytes,
      totalMemoryBytes: totalMemoryBytes ?? this.totalMemoryBytes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (snapshotId.present) {
      map['snapshot_id'] = Variable<String>(snapshotId.value);
    }
    if (capturedAtMs.present) {
      map['captured_at_ms'] = Variable<int>(capturedAtMs.value);
    }
    if (installationId.present) {
      map['installation_id'] = Variable<String>(installationId.value);
    }
    if (platform.present) {
      map['platform'] = Variable<String>(platform.value);
    }
    if (osName.present) {
      map['os_name'] = Variable<String>(osName.value);
    }
    if (osVersion.present) {
      map['os_version'] = Variable<String>(osVersion.value);
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (modelIdentifier.present) {
      map['model_identifier'] = Variable<String>(modelIdentifier.value);
    }
    if (deviceName.present) {
      map['device_name'] = Variable<String>(deviceName.value);
    }
    if (sdkVersion.present) {
      map['sdk_version'] = Variable<int>(sdkVersion.value);
    }
    if (appVersion.present) {
      map['app_version'] = Variable<String>(appVersion.value);
    }
    if (buildNumber.present) {
      map['build_number'] = Variable<String>(buildNumber.value);
    }
    if (packageIdentifier.present) {
      map['package_identifier'] = Variable<String>(packageIdentifier.value);
    }
    if (architecture.present) {
      map['architecture'] = Variable<String>(architecture.value);
    }
    if (screenWidthPx.present) {
      map['screen_width_px'] = Variable<int>(screenWidthPx.value);
    }
    if (screenHeightPx.present) {
      map['screen_height_px'] = Variable<int>(screenHeightPx.value);
    }
    if (screenDensity.present) {
      map['screen_density'] = Variable<double>(screenDensity.value);
    }
    if (locale.present) {
      map['locale'] = Variable<String>(locale.value);
    }
    if (timeZone.present) {
      map['time_zone'] = Variable<String>(timeZone.value);
    }
    if (isPhysicalDevice.present) {
      map['is_physical_device'] = Variable<bool>(isPhysicalDevice.value);
    }
    if (batteryLevel.present) {
      map['battery_level'] = Variable<int>(batteryLevel.value);
    }
    if (availableStorageBytes.present) {
      map['available_storage_bytes'] = Variable<int>(
        availableStorageBytes.value,
      );
    }
    if (availableMemoryBytes.present) {
      map['available_memory_bytes'] = Variable<int>(availableMemoryBytes.value);
    }
    if (totalMemoryBytes.present) {
      map['total_memory_bytes'] = Variable<int>(totalMemoryBytes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeviceSnapshotsCompanion(')
          ..write('snapshotId: $snapshotId, ')
          ..write('capturedAtMs: $capturedAtMs, ')
          ..write('installationId: $installationId, ')
          ..write('platform: $platform, ')
          ..write('osName: $osName, ')
          ..write('osVersion: $osVersion, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('model: $model, ')
          ..write('modelIdentifier: $modelIdentifier, ')
          ..write('deviceName: $deviceName, ')
          ..write('sdkVersion: $sdkVersion, ')
          ..write('appVersion: $appVersion, ')
          ..write('buildNumber: $buildNumber, ')
          ..write('packageIdentifier: $packageIdentifier, ')
          ..write('architecture: $architecture, ')
          ..write('screenWidthPx: $screenWidthPx, ')
          ..write('screenHeightPx: $screenHeightPx, ')
          ..write('screenDensity: $screenDensity, ')
          ..write('locale: $locale, ')
          ..write('timeZone: $timeZone, ')
          ..write('isPhysicalDevice: $isPhysicalDevice, ')
          ..write('batteryLevel: $batteryLevel, ')
          ..write('availableStorageBytes: $availableStorageBytes, ')
          ..write('availableMemoryBytes: $availableMemoryBytes, ')
          ..write('totalMemoryBytes: $totalMemoryBytes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NetworkLogsTable extends NetworkLogs
    with TableInfo<$NetworkLogsTable, NetworkLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NetworkLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _logIdMeta = const VerificationMeta('logId');
  @override
  late final GeneratedColumn<String> logId = GeneratedColumn<String>(
    'log_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES diagnostic_sessions (session_id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timestampMsMeta = const VerificationMeta(
    'timestampMs',
  );
  @override
  late final GeneratedColumn<int> timestampMs = GeneratedColumn<int>(
    'timestamp_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _connectionTypeMeta = const VerificationMeta(
    'connectionType',
  );
  @override
  late final GeneratedColumn<String> connectionType = GeneratedColumn<String>(
    'connection_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isConnectedMeta = const VerificationMeta(
    'isConnected',
  );
  @override
  late final GeneratedColumn<bool> isConnected = GeneratedColumn<bool>(
    'is_connected',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_connected" IN (0, 1))',
    ),
  );
  static const VerificationMeta _hasInternetReachabilityMeta =
      const VerificationMeta('hasInternetReachability');
  @override
  late final GeneratedColumn<bool> hasInternetReachability =
      GeneratedColumn<bool>(
        'has_internet_reachability',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_internet_reachability" IN (0, 1))',
        ),
      );
  static const VerificationMeta _availableTransportsJsonMeta =
      const VerificationMeta('availableTransportsJson');
  @override
  late final GeneratedColumn<String> availableTransportsJson =
      GeneratedColumn<String>(
        'available_transports_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _reachabilityLatencyMsMeta =
      const VerificationMeta('reachabilityLatencyMs');
  @override
  late final GeneratedColumn<int> reachabilityLatencyMs = GeneratedColumn<int>(
    'reachability_latency_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    logId,
    sessionId,
    timestampMs,
    eventType,
    connectionType,
    isConnected,
    hasInternetReachability,
    availableTransportsJson,
    reachabilityLatencyMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'network_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<NetworkLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('log_id')) {
      context.handle(
        _logIdMeta,
        logId.isAcceptableOrUnknown(data['log_id']!, _logIdMeta),
      );
    } else if (isInserting) {
      context.missing(_logIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('timestamp_ms')) {
      context.handle(
        _timestampMsMeta,
        timestampMs.isAcceptableOrUnknown(
          data['timestamp_ms']!,
          _timestampMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampMsMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('connection_type')) {
      context.handle(
        _connectionTypeMeta,
        connectionType.isAcceptableOrUnknown(
          data['connection_type']!,
          _connectionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_connectionTypeMeta);
    }
    if (data.containsKey('is_connected')) {
      context.handle(
        _isConnectedMeta,
        isConnected.isAcceptableOrUnknown(
          data['is_connected']!,
          _isConnectedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isConnectedMeta);
    }
    if (data.containsKey('has_internet_reachability')) {
      context.handle(
        _hasInternetReachabilityMeta,
        hasInternetReachability.isAcceptableOrUnknown(
          data['has_internet_reachability']!,
          _hasInternetReachabilityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hasInternetReachabilityMeta);
    }
    if (data.containsKey('available_transports_json')) {
      context.handle(
        _availableTransportsJsonMeta,
        availableTransportsJson.isAcceptableOrUnknown(
          data['available_transports_json']!,
          _availableTransportsJsonMeta,
        ),
      );
    }
    if (data.containsKey('reachability_latency_ms')) {
      context.handle(
        _reachabilityLatencyMsMeta,
        reachabilityLatencyMs.isAcceptableOrUnknown(
          data['reachability_latency_ms']!,
          _reachabilityLatencyMsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {logId};
  @override
  NetworkLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NetworkLogRow(
      logId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      timestampMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp_ms'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      connectionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}connection_type'],
      )!,
      isConnected: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_connected'],
      )!,
      hasInternetReachability: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_internet_reachability'],
      )!,
      availableTransportsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}available_transports_json'],
      )!,
      reachabilityLatencyMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reachability_latency_ms'],
      ),
    );
  }

  @override
  $NetworkLogsTable createAlias(String alias) {
    return $NetworkLogsTable(attachedDatabase, alias);
  }
}

class NetworkLogRow extends DataClass implements Insertable<NetworkLogRow> {
  final String logId;
  final String sessionId;
  final int timestampMs;
  final String eventType;
  final String connectionType;
  final bool isConnected;
  final bool hasInternetReachability;
  final String availableTransportsJson;
  final int? reachabilityLatencyMs;
  const NetworkLogRow({
    required this.logId,
    required this.sessionId,
    required this.timestampMs,
    required this.eventType,
    required this.connectionType,
    required this.isConnected,
    required this.hasInternetReachability,
    required this.availableTransportsJson,
    this.reachabilityLatencyMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['log_id'] = Variable<String>(logId);
    map['session_id'] = Variable<String>(sessionId);
    map['timestamp_ms'] = Variable<int>(timestampMs);
    map['event_type'] = Variable<String>(eventType);
    map['connection_type'] = Variable<String>(connectionType);
    map['is_connected'] = Variable<bool>(isConnected);
    map['has_internet_reachability'] = Variable<bool>(hasInternetReachability);
    map['available_transports_json'] = Variable<String>(
      availableTransportsJson,
    );
    if (!nullToAbsent || reachabilityLatencyMs != null) {
      map['reachability_latency_ms'] = Variable<int>(reachabilityLatencyMs);
    }
    return map;
  }

  NetworkLogsCompanion toCompanion(bool nullToAbsent) {
    return NetworkLogsCompanion(
      logId: Value(logId),
      sessionId: Value(sessionId),
      timestampMs: Value(timestampMs),
      eventType: Value(eventType),
      connectionType: Value(connectionType),
      isConnected: Value(isConnected),
      hasInternetReachability: Value(hasInternetReachability),
      availableTransportsJson: Value(availableTransportsJson),
      reachabilityLatencyMs: reachabilityLatencyMs == null && nullToAbsent
          ? const Value.absent()
          : Value(reachabilityLatencyMs),
    );
  }

  factory NetworkLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NetworkLogRow(
      logId: serializer.fromJson<String>(json['logId']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      timestampMs: serializer.fromJson<int>(json['timestampMs']),
      eventType: serializer.fromJson<String>(json['eventType']),
      connectionType: serializer.fromJson<String>(json['connectionType']),
      isConnected: serializer.fromJson<bool>(json['isConnected']),
      hasInternetReachability: serializer.fromJson<bool>(
        json['hasInternetReachability'],
      ),
      availableTransportsJson: serializer.fromJson<String>(
        json['availableTransportsJson'],
      ),
      reachabilityLatencyMs: serializer.fromJson<int?>(
        json['reachabilityLatencyMs'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'logId': serializer.toJson<String>(logId),
      'sessionId': serializer.toJson<String>(sessionId),
      'timestampMs': serializer.toJson<int>(timestampMs),
      'eventType': serializer.toJson<String>(eventType),
      'connectionType': serializer.toJson<String>(connectionType),
      'isConnected': serializer.toJson<bool>(isConnected),
      'hasInternetReachability': serializer.toJson<bool>(
        hasInternetReachability,
      ),
      'availableTransportsJson': serializer.toJson<String>(
        availableTransportsJson,
      ),
      'reachabilityLatencyMs': serializer.toJson<int?>(reachabilityLatencyMs),
    };
  }

  NetworkLogRow copyWith({
    String? logId,
    String? sessionId,
    int? timestampMs,
    String? eventType,
    String? connectionType,
    bool? isConnected,
    bool? hasInternetReachability,
    String? availableTransportsJson,
    Value<int?> reachabilityLatencyMs = const Value.absent(),
  }) => NetworkLogRow(
    logId: logId ?? this.logId,
    sessionId: sessionId ?? this.sessionId,
    timestampMs: timestampMs ?? this.timestampMs,
    eventType: eventType ?? this.eventType,
    connectionType: connectionType ?? this.connectionType,
    isConnected: isConnected ?? this.isConnected,
    hasInternetReachability:
        hasInternetReachability ?? this.hasInternetReachability,
    availableTransportsJson:
        availableTransportsJson ?? this.availableTransportsJson,
    reachabilityLatencyMs: reachabilityLatencyMs.present
        ? reachabilityLatencyMs.value
        : this.reachabilityLatencyMs,
  );
  NetworkLogRow copyWithCompanion(NetworkLogsCompanion data) {
    return NetworkLogRow(
      logId: data.logId.present ? data.logId.value : this.logId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      timestampMs: data.timestampMs.present
          ? data.timestampMs.value
          : this.timestampMs,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      connectionType: data.connectionType.present
          ? data.connectionType.value
          : this.connectionType,
      isConnected: data.isConnected.present
          ? data.isConnected.value
          : this.isConnected,
      hasInternetReachability: data.hasInternetReachability.present
          ? data.hasInternetReachability.value
          : this.hasInternetReachability,
      availableTransportsJson: data.availableTransportsJson.present
          ? data.availableTransportsJson.value
          : this.availableTransportsJson,
      reachabilityLatencyMs: data.reachabilityLatencyMs.present
          ? data.reachabilityLatencyMs.value
          : this.reachabilityLatencyMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NetworkLogRow(')
          ..write('logId: $logId, ')
          ..write('sessionId: $sessionId, ')
          ..write('timestampMs: $timestampMs, ')
          ..write('eventType: $eventType, ')
          ..write('connectionType: $connectionType, ')
          ..write('isConnected: $isConnected, ')
          ..write('hasInternetReachability: $hasInternetReachability, ')
          ..write('availableTransportsJson: $availableTransportsJson, ')
          ..write('reachabilityLatencyMs: $reachabilityLatencyMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    logId,
    sessionId,
    timestampMs,
    eventType,
    connectionType,
    isConnected,
    hasInternetReachability,
    availableTransportsJson,
    reachabilityLatencyMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NetworkLogRow &&
          other.logId == this.logId &&
          other.sessionId == this.sessionId &&
          other.timestampMs == this.timestampMs &&
          other.eventType == this.eventType &&
          other.connectionType == this.connectionType &&
          other.isConnected == this.isConnected &&
          other.hasInternetReachability == this.hasInternetReachability &&
          other.availableTransportsJson == this.availableTransportsJson &&
          other.reachabilityLatencyMs == this.reachabilityLatencyMs);
}

class NetworkLogsCompanion extends UpdateCompanion<NetworkLogRow> {
  final Value<String> logId;
  final Value<String> sessionId;
  final Value<int> timestampMs;
  final Value<String> eventType;
  final Value<String> connectionType;
  final Value<bool> isConnected;
  final Value<bool> hasInternetReachability;
  final Value<String> availableTransportsJson;
  final Value<int?> reachabilityLatencyMs;
  final Value<int> rowid;
  const NetworkLogsCompanion({
    this.logId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.timestampMs = const Value.absent(),
    this.eventType = const Value.absent(),
    this.connectionType = const Value.absent(),
    this.isConnected = const Value.absent(),
    this.hasInternetReachability = const Value.absent(),
    this.availableTransportsJson = const Value.absent(),
    this.reachabilityLatencyMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NetworkLogsCompanion.insert({
    required String logId,
    required String sessionId,
    required int timestampMs,
    required String eventType,
    required String connectionType,
    required bool isConnected,
    required bool hasInternetReachability,
    this.availableTransportsJson = const Value.absent(),
    this.reachabilityLatencyMs = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : logId = Value(logId),
       sessionId = Value(sessionId),
       timestampMs = Value(timestampMs),
       eventType = Value(eventType),
       connectionType = Value(connectionType),
       isConnected = Value(isConnected),
       hasInternetReachability = Value(hasInternetReachability);
  static Insertable<NetworkLogRow> custom({
    Expression<String>? logId,
    Expression<String>? sessionId,
    Expression<int>? timestampMs,
    Expression<String>? eventType,
    Expression<String>? connectionType,
    Expression<bool>? isConnected,
    Expression<bool>? hasInternetReachability,
    Expression<String>? availableTransportsJson,
    Expression<int>? reachabilityLatencyMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (logId != null) 'log_id': logId,
      if (sessionId != null) 'session_id': sessionId,
      if (timestampMs != null) 'timestamp_ms': timestampMs,
      if (eventType != null) 'event_type': eventType,
      if (connectionType != null) 'connection_type': connectionType,
      if (isConnected != null) 'is_connected': isConnected,
      if (hasInternetReachability != null)
        'has_internet_reachability': hasInternetReachability,
      if (availableTransportsJson != null)
        'available_transports_json': availableTransportsJson,
      if (reachabilityLatencyMs != null)
        'reachability_latency_ms': reachabilityLatencyMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NetworkLogsCompanion copyWith({
    Value<String>? logId,
    Value<String>? sessionId,
    Value<int>? timestampMs,
    Value<String>? eventType,
    Value<String>? connectionType,
    Value<bool>? isConnected,
    Value<bool>? hasInternetReachability,
    Value<String>? availableTransportsJson,
    Value<int?>? reachabilityLatencyMs,
    Value<int>? rowid,
  }) {
    return NetworkLogsCompanion(
      logId: logId ?? this.logId,
      sessionId: sessionId ?? this.sessionId,
      timestampMs: timestampMs ?? this.timestampMs,
      eventType: eventType ?? this.eventType,
      connectionType: connectionType ?? this.connectionType,
      isConnected: isConnected ?? this.isConnected,
      hasInternetReachability:
          hasInternetReachability ?? this.hasInternetReachability,
      availableTransportsJson:
          availableTransportsJson ?? this.availableTransportsJson,
      reachabilityLatencyMs:
          reachabilityLatencyMs ?? this.reachabilityLatencyMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (logId.present) {
      map['log_id'] = Variable<String>(logId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (timestampMs.present) {
      map['timestamp_ms'] = Variable<int>(timestampMs.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (connectionType.present) {
      map['connection_type'] = Variable<String>(connectionType.value);
    }
    if (isConnected.present) {
      map['is_connected'] = Variable<bool>(isConnected.value);
    }
    if (hasInternetReachability.present) {
      map['has_internet_reachability'] = Variable<bool>(
        hasInternetReachability.value,
      );
    }
    if (availableTransportsJson.present) {
      map['available_transports_json'] = Variable<String>(
        availableTransportsJson.value,
      );
    }
    if (reachabilityLatencyMs.present) {
      map['reachability_latency_ms'] = Variable<int>(
        reachabilityLatencyMs.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NetworkLogsCompanion(')
          ..write('logId: $logId, ')
          ..write('sessionId: $sessionId, ')
          ..write('timestampMs: $timestampMs, ')
          ..write('eventType: $eventType, ')
          ..write('connectionType: $connectionType, ')
          ..write('isConnected: $isConnected, ')
          ..write('hasInternetReachability: $hasInternetReachability, ')
          ..write('availableTransportsJson: $availableTransportsJson, ')
          ..write('reachabilityLatencyMs: $reachabilityLatencyMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DiagnosticIncidentsTable extends DiagnosticIncidents
    with TableInfo<$DiagnosticIncidentsTable, DiagnosticIncidentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiagnosticIncidentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _incidentIdMeta = const VerificationMeta(
    'incidentId',
  );
  @override
  late final GeneratedColumn<String> incidentId = GeneratedColumn<String>(
    'incident_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES diagnostic_sessions (session_id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _applicationIdMeta = const VerificationMeta(
    'applicationId',
  );
  @override
  late final GeneratedColumn<String> applicationId = GeneratedColumn<String>(
    'application_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _triggerTypeMeta = const VerificationMeta(
    'triggerType',
  );
  @override
  late final GeneratedColumn<String> triggerType = GeneratedColumn<String>(
    'trigger_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _triggerTimestampMsMeta =
      const VerificationMeta('triggerTimestampMs');
  @override
  late final GeneratedColumn<int> triggerTimestampMs = GeneratedColumn<int>(
    'trigger_timestamp_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _windowStartMsMeta = const VerificationMeta(
    'windowStartMs',
  );
  @override
  late final GeneratedColumn<int> windowStartMs = GeneratedColumn<int>(
    'window_start_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _windowEndMsMeta = const VerificationMeta(
    'windowEndMs',
  );
  @override
  late final GeneratedColumn<int> windowEndMs = GeneratedColumn<int>(
    'window_end_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _uploadStatusMeta = const VerificationMeta(
    'uploadStatus',
  );
  @override
  late final GeneratedColumn<String> uploadStatus = GeneratedColumn<String>(
    'upload_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correlationIdMeta = const VerificationMeta(
    'correlationId',
  );
  @override
  late final GeneratedColumn<String> correlationId = GeneratedColumn<String>(
    'correlation_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceSnapshotIdMeta = const VerificationMeta(
    'deviceSnapshotId',
  );
  @override
  late final GeneratedColumn<String> deviceSnapshotId = GeneratedColumn<String>(
    'device_snapshot_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES device_snapshots (snapshot_id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _networkSnapshotIdMeta = const VerificationMeta(
    'networkSnapshotId',
  );
  @override
  late final GeneratedColumn<String> networkSnapshotId =
      GeneratedColumn<String>(
        'network_snapshot_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES network_logs (log_id) ON DELETE SET NULL',
        ),
      );
  static const VerificationMeta _bundlePathMeta = const VerificationMeta(
    'bundlePath',
  );
  @override
  late final GeneratedColumn<String> bundlePath = GeneratedColumn<String>(
    'bundle_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bundleChecksumSha256Meta =
      const VerificationMeta('bundleChecksumSha256');
  @override
  late final GeneratedColumn<String> bundleChecksumSha256 =
      GeneratedColumn<String>(
        'bundle_checksum_sha256',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _bundleSizeBytesMeta = const VerificationMeta(
    'bundleSizeBytes',
  );
  @override
  late final GeneratedColumn<int> bundleSizeBytes = GeneratedColumn<int>(
    'bundle_size_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _uploadAttemptsMeta = const VerificationMeta(
    'uploadAttempts',
  );
  @override
  late final GeneratedColumn<int> uploadAttempts = GeneratedColumn<int>(
    'upload_attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastUploadErrorMeta = const VerificationMeta(
    'lastUploadError',
  );
  @override
  late final GeneratedColumn<String> lastUploadError = GeneratedColumn<String>(
    'last_upload_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _uploadedAtMsMeta = const VerificationMeta(
    'uploadedAtMs',
  );
  @override
  late final GeneratedColumn<int> uploadedAtMs = GeneratedColumn<int>(
    'uploaded_at_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mergedTriggerCountMeta =
      const VerificationMeta('mergedTriggerCount');
  @override
  late final GeneratedColumn<int> mergedTriggerCount = GeneratedColumn<int>(
    'merged_trigger_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _metadataJsonMeta = const VerificationMeta(
    'metadataJson',
  );
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
    'metadata_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    incidentId,
    sessionId,
    applicationId,
    triggerType,
    triggerTimestampMs,
    windowStartMs,
    windowEndMs,
    status,
    uploadStatus,
    correlationId,
    route,
    deviceSnapshotId,
    networkSnapshotId,
    bundlePath,
    bundleChecksumSha256,
    bundleSizeBytes,
    uploadAttempts,
    lastUploadError,
    uploadedAtMs,
    mergedTriggerCount,
    metadataJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diagnostic_incidents';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiagnosticIncidentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('incident_id')) {
      context.handle(
        _incidentIdMeta,
        incidentId.isAcceptableOrUnknown(data['incident_id']!, _incidentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_incidentIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('application_id')) {
      context.handle(
        _applicationIdMeta,
        applicationId.isAcceptableOrUnknown(
          data['application_id']!,
          _applicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_applicationIdMeta);
    }
    if (data.containsKey('trigger_type')) {
      context.handle(
        _triggerTypeMeta,
        triggerType.isAcceptableOrUnknown(
          data['trigger_type']!,
          _triggerTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_triggerTypeMeta);
    }
    if (data.containsKey('trigger_timestamp_ms')) {
      context.handle(
        _triggerTimestampMsMeta,
        triggerTimestampMs.isAcceptableOrUnknown(
          data['trigger_timestamp_ms']!,
          _triggerTimestampMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_triggerTimestampMsMeta);
    }
    if (data.containsKey('window_start_ms')) {
      context.handle(
        _windowStartMsMeta,
        windowStartMs.isAcceptableOrUnknown(
          data['window_start_ms']!,
          _windowStartMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_windowStartMsMeta);
    }
    if (data.containsKey('window_end_ms')) {
      context.handle(
        _windowEndMsMeta,
        windowEndMs.isAcceptableOrUnknown(
          data['window_end_ms']!,
          _windowEndMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_windowEndMsMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('upload_status')) {
      context.handle(
        _uploadStatusMeta,
        uploadStatus.isAcceptableOrUnknown(
          data['upload_status']!,
          _uploadStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_uploadStatusMeta);
    }
    if (data.containsKey('correlation_id')) {
      context.handle(
        _correlationIdMeta,
        correlationId.isAcceptableOrUnknown(
          data['correlation_id']!,
          _correlationIdMeta,
        ),
      );
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    if (data.containsKey('device_snapshot_id')) {
      context.handle(
        _deviceSnapshotIdMeta,
        deviceSnapshotId.isAcceptableOrUnknown(
          data['device_snapshot_id']!,
          _deviceSnapshotIdMeta,
        ),
      );
    }
    if (data.containsKey('network_snapshot_id')) {
      context.handle(
        _networkSnapshotIdMeta,
        networkSnapshotId.isAcceptableOrUnknown(
          data['network_snapshot_id']!,
          _networkSnapshotIdMeta,
        ),
      );
    }
    if (data.containsKey('bundle_path')) {
      context.handle(
        _bundlePathMeta,
        bundlePath.isAcceptableOrUnknown(data['bundle_path']!, _bundlePathMeta),
      );
    }
    if (data.containsKey('bundle_checksum_sha256')) {
      context.handle(
        _bundleChecksumSha256Meta,
        bundleChecksumSha256.isAcceptableOrUnknown(
          data['bundle_checksum_sha256']!,
          _bundleChecksumSha256Meta,
        ),
      );
    }
    if (data.containsKey('bundle_size_bytes')) {
      context.handle(
        _bundleSizeBytesMeta,
        bundleSizeBytes.isAcceptableOrUnknown(
          data['bundle_size_bytes']!,
          _bundleSizeBytesMeta,
        ),
      );
    }
    if (data.containsKey('upload_attempts')) {
      context.handle(
        _uploadAttemptsMeta,
        uploadAttempts.isAcceptableOrUnknown(
          data['upload_attempts']!,
          _uploadAttemptsMeta,
        ),
      );
    }
    if (data.containsKey('last_upload_error')) {
      context.handle(
        _lastUploadErrorMeta,
        lastUploadError.isAcceptableOrUnknown(
          data['last_upload_error']!,
          _lastUploadErrorMeta,
        ),
      );
    }
    if (data.containsKey('uploaded_at_ms')) {
      context.handle(
        _uploadedAtMsMeta,
        uploadedAtMs.isAcceptableOrUnknown(
          data['uploaded_at_ms']!,
          _uploadedAtMsMeta,
        ),
      );
    }
    if (data.containsKey('merged_trigger_count')) {
      context.handle(
        _mergedTriggerCountMeta,
        mergedTriggerCount.isAcceptableOrUnknown(
          data['merged_trigger_count']!,
          _mergedTriggerCountMeta,
        ),
      );
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
        _metadataJsonMeta,
        metadataJson.isAcceptableOrUnknown(
          data['metadata_json']!,
          _metadataJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {incidentId};
  @override
  DiagnosticIncidentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiagnosticIncidentRow(
      incidentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}incident_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      applicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}application_id'],
      )!,
      triggerType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trigger_type'],
      )!,
      triggerTimestampMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trigger_timestamp_ms'],
      )!,
      windowStartMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}window_start_ms'],
      )!,
      windowEndMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}window_end_ms'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      uploadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}upload_status'],
      )!,
      correlationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}correlation_id'],
      ),
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      ),
      deviceSnapshotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_snapshot_id'],
      ),
      networkSnapshotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}network_snapshot_id'],
      ),
      bundlePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bundle_path'],
      ),
      bundleChecksumSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bundle_checksum_sha256'],
      ),
      bundleSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bundle_size_bytes'],
      ),
      uploadAttempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}upload_attempts'],
      )!,
      lastUploadError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_upload_error'],
      ),
      uploadedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}uploaded_at_ms'],
      ),
      mergedTriggerCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}merged_trigger_count'],
      )!,
      metadataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata_json'],
      )!,
    );
  }

  @override
  $DiagnosticIncidentsTable createAlias(String alias) {
    return $DiagnosticIncidentsTable(attachedDatabase, alias);
  }
}

class DiagnosticIncidentRow extends DataClass
    implements Insertable<DiagnosticIncidentRow> {
  final String incidentId;
  final String sessionId;
  final String applicationId;
  final String triggerType;
  final int triggerTimestampMs;
  final int windowStartMs;
  final int windowEndMs;
  final String status;
  final String uploadStatus;
  final String? correlationId;
  final String? route;
  final String? deviceSnapshotId;
  final String? networkSnapshotId;
  final String? bundlePath;
  final String? bundleChecksumSha256;
  final int? bundleSizeBytes;
  final int uploadAttempts;
  final String? lastUploadError;
  final int? uploadedAtMs;
  final int mergedTriggerCount;
  final String metadataJson;
  const DiagnosticIncidentRow({
    required this.incidentId,
    required this.sessionId,
    required this.applicationId,
    required this.triggerType,
    required this.triggerTimestampMs,
    required this.windowStartMs,
    required this.windowEndMs,
    required this.status,
    required this.uploadStatus,
    this.correlationId,
    this.route,
    this.deviceSnapshotId,
    this.networkSnapshotId,
    this.bundlePath,
    this.bundleChecksumSha256,
    this.bundleSizeBytes,
    required this.uploadAttempts,
    this.lastUploadError,
    this.uploadedAtMs,
    required this.mergedTriggerCount,
    required this.metadataJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['incident_id'] = Variable<String>(incidentId);
    map['session_id'] = Variable<String>(sessionId);
    map['application_id'] = Variable<String>(applicationId);
    map['trigger_type'] = Variable<String>(triggerType);
    map['trigger_timestamp_ms'] = Variable<int>(triggerTimestampMs);
    map['window_start_ms'] = Variable<int>(windowStartMs);
    map['window_end_ms'] = Variable<int>(windowEndMs);
    map['status'] = Variable<String>(status);
    map['upload_status'] = Variable<String>(uploadStatus);
    if (!nullToAbsent || correlationId != null) {
      map['correlation_id'] = Variable<String>(correlationId);
    }
    if (!nullToAbsent || route != null) {
      map['route'] = Variable<String>(route);
    }
    if (!nullToAbsent || deviceSnapshotId != null) {
      map['device_snapshot_id'] = Variable<String>(deviceSnapshotId);
    }
    if (!nullToAbsent || networkSnapshotId != null) {
      map['network_snapshot_id'] = Variable<String>(networkSnapshotId);
    }
    if (!nullToAbsent || bundlePath != null) {
      map['bundle_path'] = Variable<String>(bundlePath);
    }
    if (!nullToAbsent || bundleChecksumSha256 != null) {
      map['bundle_checksum_sha256'] = Variable<String>(bundleChecksumSha256);
    }
    if (!nullToAbsent || bundleSizeBytes != null) {
      map['bundle_size_bytes'] = Variable<int>(bundleSizeBytes);
    }
    map['upload_attempts'] = Variable<int>(uploadAttempts);
    if (!nullToAbsent || lastUploadError != null) {
      map['last_upload_error'] = Variable<String>(lastUploadError);
    }
    if (!nullToAbsent || uploadedAtMs != null) {
      map['uploaded_at_ms'] = Variable<int>(uploadedAtMs);
    }
    map['merged_trigger_count'] = Variable<int>(mergedTriggerCount);
    map['metadata_json'] = Variable<String>(metadataJson);
    return map;
  }

  DiagnosticIncidentsCompanion toCompanion(bool nullToAbsent) {
    return DiagnosticIncidentsCompanion(
      incidentId: Value(incidentId),
      sessionId: Value(sessionId),
      applicationId: Value(applicationId),
      triggerType: Value(triggerType),
      triggerTimestampMs: Value(triggerTimestampMs),
      windowStartMs: Value(windowStartMs),
      windowEndMs: Value(windowEndMs),
      status: Value(status),
      uploadStatus: Value(uploadStatus),
      correlationId: correlationId == null && nullToAbsent
          ? const Value.absent()
          : Value(correlationId),
      route: route == null && nullToAbsent
          ? const Value.absent()
          : Value(route),
      deviceSnapshotId: deviceSnapshotId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceSnapshotId),
      networkSnapshotId: networkSnapshotId == null && nullToAbsent
          ? const Value.absent()
          : Value(networkSnapshotId),
      bundlePath: bundlePath == null && nullToAbsent
          ? const Value.absent()
          : Value(bundlePath),
      bundleChecksumSha256: bundleChecksumSha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(bundleChecksumSha256),
      bundleSizeBytes: bundleSizeBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(bundleSizeBytes),
      uploadAttempts: Value(uploadAttempts),
      lastUploadError: lastUploadError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastUploadError),
      uploadedAtMs: uploadedAtMs == null && nullToAbsent
          ? const Value.absent()
          : Value(uploadedAtMs),
      mergedTriggerCount: Value(mergedTriggerCount),
      metadataJson: Value(metadataJson),
    );
  }

  factory DiagnosticIncidentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiagnosticIncidentRow(
      incidentId: serializer.fromJson<String>(json['incidentId']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      applicationId: serializer.fromJson<String>(json['applicationId']),
      triggerType: serializer.fromJson<String>(json['triggerType']),
      triggerTimestampMs: serializer.fromJson<int>(json['triggerTimestampMs']),
      windowStartMs: serializer.fromJson<int>(json['windowStartMs']),
      windowEndMs: serializer.fromJson<int>(json['windowEndMs']),
      status: serializer.fromJson<String>(json['status']),
      uploadStatus: serializer.fromJson<String>(json['uploadStatus']),
      correlationId: serializer.fromJson<String?>(json['correlationId']),
      route: serializer.fromJson<String?>(json['route']),
      deviceSnapshotId: serializer.fromJson<String?>(json['deviceSnapshotId']),
      networkSnapshotId: serializer.fromJson<String?>(
        json['networkSnapshotId'],
      ),
      bundlePath: serializer.fromJson<String?>(json['bundlePath']),
      bundleChecksumSha256: serializer.fromJson<String?>(
        json['bundleChecksumSha256'],
      ),
      bundleSizeBytes: serializer.fromJson<int?>(json['bundleSizeBytes']),
      uploadAttempts: serializer.fromJson<int>(json['uploadAttempts']),
      lastUploadError: serializer.fromJson<String?>(json['lastUploadError']),
      uploadedAtMs: serializer.fromJson<int?>(json['uploadedAtMs']),
      mergedTriggerCount: serializer.fromJson<int>(json['mergedTriggerCount']),
      metadataJson: serializer.fromJson<String>(json['metadataJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'incidentId': serializer.toJson<String>(incidentId),
      'sessionId': serializer.toJson<String>(sessionId),
      'applicationId': serializer.toJson<String>(applicationId),
      'triggerType': serializer.toJson<String>(triggerType),
      'triggerTimestampMs': serializer.toJson<int>(triggerTimestampMs),
      'windowStartMs': serializer.toJson<int>(windowStartMs),
      'windowEndMs': serializer.toJson<int>(windowEndMs),
      'status': serializer.toJson<String>(status),
      'uploadStatus': serializer.toJson<String>(uploadStatus),
      'correlationId': serializer.toJson<String?>(correlationId),
      'route': serializer.toJson<String?>(route),
      'deviceSnapshotId': serializer.toJson<String?>(deviceSnapshotId),
      'networkSnapshotId': serializer.toJson<String?>(networkSnapshotId),
      'bundlePath': serializer.toJson<String?>(bundlePath),
      'bundleChecksumSha256': serializer.toJson<String?>(bundleChecksumSha256),
      'bundleSizeBytes': serializer.toJson<int?>(bundleSizeBytes),
      'uploadAttempts': serializer.toJson<int>(uploadAttempts),
      'lastUploadError': serializer.toJson<String?>(lastUploadError),
      'uploadedAtMs': serializer.toJson<int?>(uploadedAtMs),
      'mergedTriggerCount': serializer.toJson<int>(mergedTriggerCount),
      'metadataJson': serializer.toJson<String>(metadataJson),
    };
  }

  DiagnosticIncidentRow copyWith({
    String? incidentId,
    String? sessionId,
    String? applicationId,
    String? triggerType,
    int? triggerTimestampMs,
    int? windowStartMs,
    int? windowEndMs,
    String? status,
    String? uploadStatus,
    Value<String?> correlationId = const Value.absent(),
    Value<String?> route = const Value.absent(),
    Value<String?> deviceSnapshotId = const Value.absent(),
    Value<String?> networkSnapshotId = const Value.absent(),
    Value<String?> bundlePath = const Value.absent(),
    Value<String?> bundleChecksumSha256 = const Value.absent(),
    Value<int?> bundleSizeBytes = const Value.absent(),
    int? uploadAttempts,
    Value<String?> lastUploadError = const Value.absent(),
    Value<int?> uploadedAtMs = const Value.absent(),
    int? mergedTriggerCount,
    String? metadataJson,
  }) => DiagnosticIncidentRow(
    incidentId: incidentId ?? this.incidentId,
    sessionId: sessionId ?? this.sessionId,
    applicationId: applicationId ?? this.applicationId,
    triggerType: triggerType ?? this.triggerType,
    triggerTimestampMs: triggerTimestampMs ?? this.triggerTimestampMs,
    windowStartMs: windowStartMs ?? this.windowStartMs,
    windowEndMs: windowEndMs ?? this.windowEndMs,
    status: status ?? this.status,
    uploadStatus: uploadStatus ?? this.uploadStatus,
    correlationId: correlationId.present
        ? correlationId.value
        : this.correlationId,
    route: route.present ? route.value : this.route,
    deviceSnapshotId: deviceSnapshotId.present
        ? deviceSnapshotId.value
        : this.deviceSnapshotId,
    networkSnapshotId: networkSnapshotId.present
        ? networkSnapshotId.value
        : this.networkSnapshotId,
    bundlePath: bundlePath.present ? bundlePath.value : this.bundlePath,
    bundleChecksumSha256: bundleChecksumSha256.present
        ? bundleChecksumSha256.value
        : this.bundleChecksumSha256,
    bundleSizeBytes: bundleSizeBytes.present
        ? bundleSizeBytes.value
        : this.bundleSizeBytes,
    uploadAttempts: uploadAttempts ?? this.uploadAttempts,
    lastUploadError: lastUploadError.present
        ? lastUploadError.value
        : this.lastUploadError,
    uploadedAtMs: uploadedAtMs.present ? uploadedAtMs.value : this.uploadedAtMs,
    mergedTriggerCount: mergedTriggerCount ?? this.mergedTriggerCount,
    metadataJson: metadataJson ?? this.metadataJson,
  );
  DiagnosticIncidentRow copyWithCompanion(DiagnosticIncidentsCompanion data) {
    return DiagnosticIncidentRow(
      incidentId: data.incidentId.present
          ? data.incidentId.value
          : this.incidentId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      applicationId: data.applicationId.present
          ? data.applicationId.value
          : this.applicationId,
      triggerType: data.triggerType.present
          ? data.triggerType.value
          : this.triggerType,
      triggerTimestampMs: data.triggerTimestampMs.present
          ? data.triggerTimestampMs.value
          : this.triggerTimestampMs,
      windowStartMs: data.windowStartMs.present
          ? data.windowStartMs.value
          : this.windowStartMs,
      windowEndMs: data.windowEndMs.present
          ? data.windowEndMs.value
          : this.windowEndMs,
      status: data.status.present ? data.status.value : this.status,
      uploadStatus: data.uploadStatus.present
          ? data.uploadStatus.value
          : this.uploadStatus,
      correlationId: data.correlationId.present
          ? data.correlationId.value
          : this.correlationId,
      route: data.route.present ? data.route.value : this.route,
      deviceSnapshotId: data.deviceSnapshotId.present
          ? data.deviceSnapshotId.value
          : this.deviceSnapshotId,
      networkSnapshotId: data.networkSnapshotId.present
          ? data.networkSnapshotId.value
          : this.networkSnapshotId,
      bundlePath: data.bundlePath.present
          ? data.bundlePath.value
          : this.bundlePath,
      bundleChecksumSha256: data.bundleChecksumSha256.present
          ? data.bundleChecksumSha256.value
          : this.bundleChecksumSha256,
      bundleSizeBytes: data.bundleSizeBytes.present
          ? data.bundleSizeBytes.value
          : this.bundleSizeBytes,
      uploadAttempts: data.uploadAttempts.present
          ? data.uploadAttempts.value
          : this.uploadAttempts,
      lastUploadError: data.lastUploadError.present
          ? data.lastUploadError.value
          : this.lastUploadError,
      uploadedAtMs: data.uploadedAtMs.present
          ? data.uploadedAtMs.value
          : this.uploadedAtMs,
      mergedTriggerCount: data.mergedTriggerCount.present
          ? data.mergedTriggerCount.value
          : this.mergedTriggerCount,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticIncidentRow(')
          ..write('incidentId: $incidentId, ')
          ..write('sessionId: $sessionId, ')
          ..write('applicationId: $applicationId, ')
          ..write('triggerType: $triggerType, ')
          ..write('triggerTimestampMs: $triggerTimestampMs, ')
          ..write('windowStartMs: $windowStartMs, ')
          ..write('windowEndMs: $windowEndMs, ')
          ..write('status: $status, ')
          ..write('uploadStatus: $uploadStatus, ')
          ..write('correlationId: $correlationId, ')
          ..write('route: $route, ')
          ..write('deviceSnapshotId: $deviceSnapshotId, ')
          ..write('networkSnapshotId: $networkSnapshotId, ')
          ..write('bundlePath: $bundlePath, ')
          ..write('bundleChecksumSha256: $bundleChecksumSha256, ')
          ..write('bundleSizeBytes: $bundleSizeBytes, ')
          ..write('uploadAttempts: $uploadAttempts, ')
          ..write('lastUploadError: $lastUploadError, ')
          ..write('uploadedAtMs: $uploadedAtMs, ')
          ..write('mergedTriggerCount: $mergedTriggerCount, ')
          ..write('metadataJson: $metadataJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    incidentId,
    sessionId,
    applicationId,
    triggerType,
    triggerTimestampMs,
    windowStartMs,
    windowEndMs,
    status,
    uploadStatus,
    correlationId,
    route,
    deviceSnapshotId,
    networkSnapshotId,
    bundlePath,
    bundleChecksumSha256,
    bundleSizeBytes,
    uploadAttempts,
    lastUploadError,
    uploadedAtMs,
    mergedTriggerCount,
    metadataJson,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiagnosticIncidentRow &&
          other.incidentId == this.incidentId &&
          other.sessionId == this.sessionId &&
          other.applicationId == this.applicationId &&
          other.triggerType == this.triggerType &&
          other.triggerTimestampMs == this.triggerTimestampMs &&
          other.windowStartMs == this.windowStartMs &&
          other.windowEndMs == this.windowEndMs &&
          other.status == this.status &&
          other.uploadStatus == this.uploadStatus &&
          other.correlationId == this.correlationId &&
          other.route == this.route &&
          other.deviceSnapshotId == this.deviceSnapshotId &&
          other.networkSnapshotId == this.networkSnapshotId &&
          other.bundlePath == this.bundlePath &&
          other.bundleChecksumSha256 == this.bundleChecksumSha256 &&
          other.bundleSizeBytes == this.bundleSizeBytes &&
          other.uploadAttempts == this.uploadAttempts &&
          other.lastUploadError == this.lastUploadError &&
          other.uploadedAtMs == this.uploadedAtMs &&
          other.mergedTriggerCount == this.mergedTriggerCount &&
          other.metadataJson == this.metadataJson);
}

class DiagnosticIncidentsCompanion
    extends UpdateCompanion<DiagnosticIncidentRow> {
  final Value<String> incidentId;
  final Value<String> sessionId;
  final Value<String> applicationId;
  final Value<String> triggerType;
  final Value<int> triggerTimestampMs;
  final Value<int> windowStartMs;
  final Value<int> windowEndMs;
  final Value<String> status;
  final Value<String> uploadStatus;
  final Value<String?> correlationId;
  final Value<String?> route;
  final Value<String?> deviceSnapshotId;
  final Value<String?> networkSnapshotId;
  final Value<String?> bundlePath;
  final Value<String?> bundleChecksumSha256;
  final Value<int?> bundleSizeBytes;
  final Value<int> uploadAttempts;
  final Value<String?> lastUploadError;
  final Value<int?> uploadedAtMs;
  final Value<int> mergedTriggerCount;
  final Value<String> metadataJson;
  final Value<int> rowid;
  const DiagnosticIncidentsCompanion({
    this.incidentId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.applicationId = const Value.absent(),
    this.triggerType = const Value.absent(),
    this.triggerTimestampMs = const Value.absent(),
    this.windowStartMs = const Value.absent(),
    this.windowEndMs = const Value.absent(),
    this.status = const Value.absent(),
    this.uploadStatus = const Value.absent(),
    this.correlationId = const Value.absent(),
    this.route = const Value.absent(),
    this.deviceSnapshotId = const Value.absent(),
    this.networkSnapshotId = const Value.absent(),
    this.bundlePath = const Value.absent(),
    this.bundleChecksumSha256 = const Value.absent(),
    this.bundleSizeBytes = const Value.absent(),
    this.uploadAttempts = const Value.absent(),
    this.lastUploadError = const Value.absent(),
    this.uploadedAtMs = const Value.absent(),
    this.mergedTriggerCount = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiagnosticIncidentsCompanion.insert({
    required String incidentId,
    required String sessionId,
    required String applicationId,
    required String triggerType,
    required int triggerTimestampMs,
    required int windowStartMs,
    required int windowEndMs,
    required String status,
    required String uploadStatus,
    this.correlationId = const Value.absent(),
    this.route = const Value.absent(),
    this.deviceSnapshotId = const Value.absent(),
    this.networkSnapshotId = const Value.absent(),
    this.bundlePath = const Value.absent(),
    this.bundleChecksumSha256 = const Value.absent(),
    this.bundleSizeBytes = const Value.absent(),
    this.uploadAttempts = const Value.absent(),
    this.lastUploadError = const Value.absent(),
    this.uploadedAtMs = const Value.absent(),
    this.mergedTriggerCount = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : incidentId = Value(incidentId),
       sessionId = Value(sessionId),
       applicationId = Value(applicationId),
       triggerType = Value(triggerType),
       triggerTimestampMs = Value(triggerTimestampMs),
       windowStartMs = Value(windowStartMs),
       windowEndMs = Value(windowEndMs),
       status = Value(status),
       uploadStatus = Value(uploadStatus);
  static Insertable<DiagnosticIncidentRow> custom({
    Expression<String>? incidentId,
    Expression<String>? sessionId,
    Expression<String>? applicationId,
    Expression<String>? triggerType,
    Expression<int>? triggerTimestampMs,
    Expression<int>? windowStartMs,
    Expression<int>? windowEndMs,
    Expression<String>? status,
    Expression<String>? uploadStatus,
    Expression<String>? correlationId,
    Expression<String>? route,
    Expression<String>? deviceSnapshotId,
    Expression<String>? networkSnapshotId,
    Expression<String>? bundlePath,
    Expression<String>? bundleChecksumSha256,
    Expression<int>? bundleSizeBytes,
    Expression<int>? uploadAttempts,
    Expression<String>? lastUploadError,
    Expression<int>? uploadedAtMs,
    Expression<int>? mergedTriggerCount,
    Expression<String>? metadataJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (incidentId != null) 'incident_id': incidentId,
      if (sessionId != null) 'session_id': sessionId,
      if (applicationId != null) 'application_id': applicationId,
      if (triggerType != null) 'trigger_type': triggerType,
      if (triggerTimestampMs != null)
        'trigger_timestamp_ms': triggerTimestampMs,
      if (windowStartMs != null) 'window_start_ms': windowStartMs,
      if (windowEndMs != null) 'window_end_ms': windowEndMs,
      if (status != null) 'status': status,
      if (uploadStatus != null) 'upload_status': uploadStatus,
      if (correlationId != null) 'correlation_id': correlationId,
      if (route != null) 'route': route,
      if (deviceSnapshotId != null) 'device_snapshot_id': deviceSnapshotId,
      if (networkSnapshotId != null) 'network_snapshot_id': networkSnapshotId,
      if (bundlePath != null) 'bundle_path': bundlePath,
      if (bundleChecksumSha256 != null)
        'bundle_checksum_sha256': bundleChecksumSha256,
      if (bundleSizeBytes != null) 'bundle_size_bytes': bundleSizeBytes,
      if (uploadAttempts != null) 'upload_attempts': uploadAttempts,
      if (lastUploadError != null) 'last_upload_error': lastUploadError,
      if (uploadedAtMs != null) 'uploaded_at_ms': uploadedAtMs,
      if (mergedTriggerCount != null)
        'merged_trigger_count': mergedTriggerCount,
      if (metadataJson != null) 'metadata_json': metadataJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiagnosticIncidentsCompanion copyWith({
    Value<String>? incidentId,
    Value<String>? sessionId,
    Value<String>? applicationId,
    Value<String>? triggerType,
    Value<int>? triggerTimestampMs,
    Value<int>? windowStartMs,
    Value<int>? windowEndMs,
    Value<String>? status,
    Value<String>? uploadStatus,
    Value<String?>? correlationId,
    Value<String?>? route,
    Value<String?>? deviceSnapshotId,
    Value<String?>? networkSnapshotId,
    Value<String?>? bundlePath,
    Value<String?>? bundleChecksumSha256,
    Value<int?>? bundleSizeBytes,
    Value<int>? uploadAttempts,
    Value<String?>? lastUploadError,
    Value<int?>? uploadedAtMs,
    Value<int>? mergedTriggerCount,
    Value<String>? metadataJson,
    Value<int>? rowid,
  }) {
    return DiagnosticIncidentsCompanion(
      incidentId: incidentId ?? this.incidentId,
      sessionId: sessionId ?? this.sessionId,
      applicationId: applicationId ?? this.applicationId,
      triggerType: triggerType ?? this.triggerType,
      triggerTimestampMs: triggerTimestampMs ?? this.triggerTimestampMs,
      windowStartMs: windowStartMs ?? this.windowStartMs,
      windowEndMs: windowEndMs ?? this.windowEndMs,
      status: status ?? this.status,
      uploadStatus: uploadStatus ?? this.uploadStatus,
      correlationId: correlationId ?? this.correlationId,
      route: route ?? this.route,
      deviceSnapshotId: deviceSnapshotId ?? this.deviceSnapshotId,
      networkSnapshotId: networkSnapshotId ?? this.networkSnapshotId,
      bundlePath: bundlePath ?? this.bundlePath,
      bundleChecksumSha256: bundleChecksumSha256 ?? this.bundleChecksumSha256,
      bundleSizeBytes: bundleSizeBytes ?? this.bundleSizeBytes,
      uploadAttempts: uploadAttempts ?? this.uploadAttempts,
      lastUploadError: lastUploadError ?? this.lastUploadError,
      uploadedAtMs: uploadedAtMs ?? this.uploadedAtMs,
      mergedTriggerCount: mergedTriggerCount ?? this.mergedTriggerCount,
      metadataJson: metadataJson ?? this.metadataJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (incidentId.present) {
      map['incident_id'] = Variable<String>(incidentId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (applicationId.present) {
      map['application_id'] = Variable<String>(applicationId.value);
    }
    if (triggerType.present) {
      map['trigger_type'] = Variable<String>(triggerType.value);
    }
    if (triggerTimestampMs.present) {
      map['trigger_timestamp_ms'] = Variable<int>(triggerTimestampMs.value);
    }
    if (windowStartMs.present) {
      map['window_start_ms'] = Variable<int>(windowStartMs.value);
    }
    if (windowEndMs.present) {
      map['window_end_ms'] = Variable<int>(windowEndMs.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (uploadStatus.present) {
      map['upload_status'] = Variable<String>(uploadStatus.value);
    }
    if (correlationId.present) {
      map['correlation_id'] = Variable<String>(correlationId.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (deviceSnapshotId.present) {
      map['device_snapshot_id'] = Variable<String>(deviceSnapshotId.value);
    }
    if (networkSnapshotId.present) {
      map['network_snapshot_id'] = Variable<String>(networkSnapshotId.value);
    }
    if (bundlePath.present) {
      map['bundle_path'] = Variable<String>(bundlePath.value);
    }
    if (bundleChecksumSha256.present) {
      map['bundle_checksum_sha256'] = Variable<String>(
        bundleChecksumSha256.value,
      );
    }
    if (bundleSizeBytes.present) {
      map['bundle_size_bytes'] = Variable<int>(bundleSizeBytes.value);
    }
    if (uploadAttempts.present) {
      map['upload_attempts'] = Variable<int>(uploadAttempts.value);
    }
    if (lastUploadError.present) {
      map['last_upload_error'] = Variable<String>(lastUploadError.value);
    }
    if (uploadedAtMs.present) {
      map['uploaded_at_ms'] = Variable<int>(uploadedAtMs.value);
    }
    if (mergedTriggerCount.present) {
      map['merged_trigger_count'] = Variable<int>(mergedTriggerCount.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticIncidentsCompanion(')
          ..write('incidentId: $incidentId, ')
          ..write('sessionId: $sessionId, ')
          ..write('applicationId: $applicationId, ')
          ..write('triggerType: $triggerType, ')
          ..write('triggerTimestampMs: $triggerTimestampMs, ')
          ..write('windowStartMs: $windowStartMs, ')
          ..write('windowEndMs: $windowEndMs, ')
          ..write('status: $status, ')
          ..write('uploadStatus: $uploadStatus, ')
          ..write('correlationId: $correlationId, ')
          ..write('route: $route, ')
          ..write('deviceSnapshotId: $deviceSnapshotId, ')
          ..write('networkSnapshotId: $networkSnapshotId, ')
          ..write('bundlePath: $bundlePath, ')
          ..write('bundleChecksumSha256: $bundleChecksumSha256, ')
          ..write('bundleSizeBytes: $bundleSizeBytes, ')
          ..write('uploadAttempts: $uploadAttempts, ')
          ..write('lastUploadError: $lastUploadError, ')
          ..write('uploadedAtMs: $uploadedAtMs, ')
          ..write('mergedTriggerCount: $mergedTriggerCount, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IncidentEventLinksTable extends IncidentEventLinks
    with TableInfo<$IncidentEventLinksTable, IncidentEventLinkRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IncidentEventLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _incidentIdMeta = const VerificationMeta(
    'incidentId',
  );
  @override
  late final GeneratedColumn<String> incidentId = GeneratedColumn<String>(
    'incident_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES diagnostic_incidents (incident_id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES diagnostic_events (event_id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _linkedAtMsMeta = const VerificationMeta(
    'linkedAtMs',
  );
  @override
  late final GeneratedColumn<int> linkedAtMs = GeneratedColumn<int>(
    'linked_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [incidentId, eventId, linkedAtMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'incident_event_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<IncidentEventLinkRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('incident_id')) {
      context.handle(
        _incidentIdMeta,
        incidentId.isAcceptableOrUnknown(data['incident_id']!, _incidentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_incidentIdMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('linked_at_ms')) {
      context.handle(
        _linkedAtMsMeta,
        linkedAtMs.isAcceptableOrUnknown(
          data['linked_at_ms']!,
          _linkedAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_linkedAtMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {incidentId, eventId};
  @override
  IncidentEventLinkRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IncidentEventLinkRow(
      incidentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}incident_id'],
      )!,
      eventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_id'],
      )!,
      linkedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}linked_at_ms'],
      )!,
    );
  }

  @override
  $IncidentEventLinksTable createAlias(String alias) {
    return $IncidentEventLinksTable(attachedDatabase, alias);
  }
}

class IncidentEventLinkRow extends DataClass
    implements Insertable<IncidentEventLinkRow> {
  final String incidentId;
  final String eventId;
  final int linkedAtMs;
  const IncidentEventLinkRow({
    required this.incidentId,
    required this.eventId,
    required this.linkedAtMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['incident_id'] = Variable<String>(incidentId);
    map['event_id'] = Variable<String>(eventId);
    map['linked_at_ms'] = Variable<int>(linkedAtMs);
    return map;
  }

  IncidentEventLinksCompanion toCompanion(bool nullToAbsent) {
    return IncidentEventLinksCompanion(
      incidentId: Value(incidentId),
      eventId: Value(eventId),
      linkedAtMs: Value(linkedAtMs),
    );
  }

  factory IncidentEventLinkRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IncidentEventLinkRow(
      incidentId: serializer.fromJson<String>(json['incidentId']),
      eventId: serializer.fromJson<String>(json['eventId']),
      linkedAtMs: serializer.fromJson<int>(json['linkedAtMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'incidentId': serializer.toJson<String>(incidentId),
      'eventId': serializer.toJson<String>(eventId),
      'linkedAtMs': serializer.toJson<int>(linkedAtMs),
    };
  }

  IncidentEventLinkRow copyWith({
    String? incidentId,
    String? eventId,
    int? linkedAtMs,
  }) => IncidentEventLinkRow(
    incidentId: incidentId ?? this.incidentId,
    eventId: eventId ?? this.eventId,
    linkedAtMs: linkedAtMs ?? this.linkedAtMs,
  );
  IncidentEventLinkRow copyWithCompanion(IncidentEventLinksCompanion data) {
    return IncidentEventLinkRow(
      incidentId: data.incidentId.present
          ? data.incidentId.value
          : this.incidentId,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      linkedAtMs: data.linkedAtMs.present
          ? data.linkedAtMs.value
          : this.linkedAtMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IncidentEventLinkRow(')
          ..write('incidentId: $incidentId, ')
          ..write('eventId: $eventId, ')
          ..write('linkedAtMs: $linkedAtMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(incidentId, eventId, linkedAtMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IncidentEventLinkRow &&
          other.incidentId == this.incidentId &&
          other.eventId == this.eventId &&
          other.linkedAtMs == this.linkedAtMs);
}

class IncidentEventLinksCompanion
    extends UpdateCompanion<IncidentEventLinkRow> {
  final Value<String> incidentId;
  final Value<String> eventId;
  final Value<int> linkedAtMs;
  final Value<int> rowid;
  const IncidentEventLinksCompanion({
    this.incidentId = const Value.absent(),
    this.eventId = const Value.absent(),
    this.linkedAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IncidentEventLinksCompanion.insert({
    required String incidentId,
    required String eventId,
    required int linkedAtMs,
    this.rowid = const Value.absent(),
  }) : incidentId = Value(incidentId),
       eventId = Value(eventId),
       linkedAtMs = Value(linkedAtMs);
  static Insertable<IncidentEventLinkRow> custom({
    Expression<String>? incidentId,
    Expression<String>? eventId,
    Expression<int>? linkedAtMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (incidentId != null) 'incident_id': incidentId,
      if (eventId != null) 'event_id': eventId,
      if (linkedAtMs != null) 'linked_at_ms': linkedAtMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IncidentEventLinksCompanion copyWith({
    Value<String>? incidentId,
    Value<String>? eventId,
    Value<int>? linkedAtMs,
    Value<int>? rowid,
  }) {
    return IncidentEventLinksCompanion(
      incidentId: incidentId ?? this.incidentId,
      eventId: eventId ?? this.eventId,
      linkedAtMs: linkedAtMs ?? this.linkedAtMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (incidentId.present) {
      map['incident_id'] = Variable<String>(incidentId.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (linkedAtMs.present) {
      map['linked_at_ms'] = Variable<int>(linkedAtMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IncidentEventLinksCompanion(')
          ..write('incidentId: $incidentId, ')
          ..write('eventId: $eventId, ')
          ..write('linkedAtMs: $linkedAtMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ApiLogsTable extends ApiLogs with TableInfo<$ApiLogsTable, ApiLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ApiLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _logIdMeta = const VerificationMeta('logId');
  @override
  late final GeneratedColumn<String> logId = GeneratedColumn<String>(
    'log_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestIdMeta = const VerificationMeta(
    'requestId',
  );
  @override
  late final GeneratedColumn<String> requestId = GeneratedColumn<String>(
    'request_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES diagnostic_sessions (session_id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endpointMeta = const VerificationMeta(
    'endpoint',
  );
  @override
  late final GeneratedColumn<String> endpoint = GeneratedColumn<String>(
    'endpoint',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestTimestampMsMeta =
      const VerificationMeta('requestTimestampMs');
  @override
  late final GeneratedColumn<int> requestTimestampMs = GeneratedColumn<int>(
    'request_timestamp_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _responseTimestampMsMeta =
      const VerificationMeta('responseTimestampMs');
  @override
  late final GeneratedColumn<int> responseTimestampMs = GeneratedColumn<int>(
    'response_timestamp_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusCodeMeta = const VerificationMeta(
    'statusCode',
  );
  @override
  late final GeneratedColumn<int> statusCode = GeneratedColumn<int>(
    'status_code',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _requestHeadersJsonMeta =
      const VerificationMeta('requestHeadersJson');
  @override
  late final GeneratedColumn<String> requestHeadersJson =
      GeneratedColumn<String>(
        'request_headers_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _responseHeadersJsonMeta =
      const VerificationMeta('responseHeadersJson');
  @override
  late final GeneratedColumn<String> responseHeadersJson =
      GeneratedColumn<String>(
        'response_headers_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _requestBodyMeta = const VerificationMeta(
    'requestBody',
  );
  @override
  late final GeneratedColumn<String> requestBody = GeneratedColumn<String>(
    'request_body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _responseBodyMeta = const VerificationMeta(
    'responseBody',
  );
  @override
  late final GeneratedColumn<String> responseBody = GeneratedColumn<String>(
    'response_body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _requestSizeBytesMeta = const VerificationMeta(
    'requestSizeBytes',
  );
  @override
  late final GeneratedColumn<int> requestSizeBytes = GeneratedColumn<int>(
    'request_size_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _responseSizeBytesMeta = const VerificationMeta(
    'responseSizeBytes',
  );
  @override
  late final GeneratedColumn<int> responseSizeBytes = GeneratedColumn<int>(
    'response_size_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _errorTypeMeta = const VerificationMeta(
    'errorType',
  );
  @override
  late final GeneratedColumn<String> errorType = GeneratedColumn<String>(
    'error_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _isCancelledMeta = const VerificationMeta(
    'isCancelled',
  );
  @override
  late final GeneratedColumn<bool> isCancelled = GeneratedColumn<bool>(
    'is_cancelled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_cancelled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isTimeoutMeta = const VerificationMeta(
    'isTimeout',
  );
  @override
  late final GeneratedColumn<bool> isTimeout = GeneratedColumn<bool>(
    'is_timeout',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_timeout" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isNetworkErrorMeta = const VerificationMeta(
    'isNetworkError',
  );
  @override
  late final GeneratedColumn<bool> isNetworkError = GeneratedColumn<bool>(
    'is_network_error',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_network_error" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    logId,
    requestId,
    sessionId,
    method,
    endpoint,
    requestTimestampMs,
    responseTimestampMs,
    durationMs,
    statusCode,
    requestHeadersJson,
    responseHeadersJson,
    requestBody,
    responseBody,
    requestSizeBytes,
    responseSizeBytes,
    errorType,
    errorMessage,
    isCancelled,
    isTimeout,
    isNetworkError,
    route,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'api_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ApiLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('log_id')) {
      context.handle(
        _logIdMeta,
        logId.isAcceptableOrUnknown(data['log_id']!, _logIdMeta),
      );
    } else if (isInserting) {
      context.missing(_logIdMeta);
    }
    if (data.containsKey('request_id')) {
      context.handle(
        _requestIdMeta,
        requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta),
      );
    } else if (isInserting) {
      context.missing(_requestIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('endpoint')) {
      context.handle(
        _endpointMeta,
        endpoint.isAcceptableOrUnknown(data['endpoint']!, _endpointMeta),
      );
    } else if (isInserting) {
      context.missing(_endpointMeta);
    }
    if (data.containsKey('request_timestamp_ms')) {
      context.handle(
        _requestTimestampMsMeta,
        requestTimestampMs.isAcceptableOrUnknown(
          data['request_timestamp_ms']!,
          _requestTimestampMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requestTimestampMsMeta);
    }
    if (data.containsKey('response_timestamp_ms')) {
      context.handle(
        _responseTimestampMsMeta,
        responseTimestampMs.isAcceptableOrUnknown(
          data['response_timestamp_ms']!,
          _responseTimestampMsMeta,
        ),
      );
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('status_code')) {
      context.handle(
        _statusCodeMeta,
        statusCode.isAcceptableOrUnknown(data['status_code']!, _statusCodeMeta),
      );
    }
    if (data.containsKey('request_headers_json')) {
      context.handle(
        _requestHeadersJsonMeta,
        requestHeadersJson.isAcceptableOrUnknown(
          data['request_headers_json']!,
          _requestHeadersJsonMeta,
        ),
      );
    }
    if (data.containsKey('response_headers_json')) {
      context.handle(
        _responseHeadersJsonMeta,
        responseHeadersJson.isAcceptableOrUnknown(
          data['response_headers_json']!,
          _responseHeadersJsonMeta,
        ),
      );
    }
    if (data.containsKey('request_body')) {
      context.handle(
        _requestBodyMeta,
        requestBody.isAcceptableOrUnknown(
          data['request_body']!,
          _requestBodyMeta,
        ),
      );
    }
    if (data.containsKey('response_body')) {
      context.handle(
        _responseBodyMeta,
        responseBody.isAcceptableOrUnknown(
          data['response_body']!,
          _responseBodyMeta,
        ),
      );
    }
    if (data.containsKey('request_size_bytes')) {
      context.handle(
        _requestSizeBytesMeta,
        requestSizeBytes.isAcceptableOrUnknown(
          data['request_size_bytes']!,
          _requestSizeBytesMeta,
        ),
      );
    }
    if (data.containsKey('response_size_bytes')) {
      context.handle(
        _responseSizeBytesMeta,
        responseSizeBytes.isAcceptableOrUnknown(
          data['response_size_bytes']!,
          _responseSizeBytesMeta,
        ),
      );
    }
    if (data.containsKey('error_type')) {
      context.handle(
        _errorTypeMeta,
        errorType.isAcceptableOrUnknown(data['error_type']!, _errorTypeMeta),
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
    if (data.containsKey('is_cancelled')) {
      context.handle(
        _isCancelledMeta,
        isCancelled.isAcceptableOrUnknown(
          data['is_cancelled']!,
          _isCancelledMeta,
        ),
      );
    }
    if (data.containsKey('is_timeout')) {
      context.handle(
        _isTimeoutMeta,
        isTimeout.isAcceptableOrUnknown(data['is_timeout']!, _isTimeoutMeta),
      );
    }
    if (data.containsKey('is_network_error')) {
      context.handle(
        _isNetworkErrorMeta,
        isNetworkError.isAcceptableOrUnknown(
          data['is_network_error']!,
          _isNetworkErrorMeta,
        ),
      );
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {logId};
  @override
  ApiLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ApiLogRow(
      logId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_id'],
      )!,
      requestId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      endpoint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}endpoint'],
      )!,
      requestTimestampMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}request_timestamp_ms'],
      )!,
      responseTimestampMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}response_timestamp_ms'],
      ),
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      statusCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status_code'],
      ),
      requestHeadersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_headers_json'],
      ),
      responseHeadersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response_headers_json'],
      ),
      requestBody: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_body'],
      ),
      responseBody: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response_body'],
      ),
      requestSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}request_size_bytes'],
      ),
      responseSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}response_size_bytes'],
      ),
      errorType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_type'],
      ),
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
      isCancelled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_cancelled'],
      )!,
      isTimeout: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_timeout'],
      )!,
      isNetworkError: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_network_error'],
      )!,
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      ),
    );
  }

  @override
  $ApiLogsTable createAlias(String alias) {
    return $ApiLogsTable(attachedDatabase, alias);
  }
}

class ApiLogRow extends DataClass implements Insertable<ApiLogRow> {
  final String logId;
  final String requestId;
  final String sessionId;
  final String method;
  final String endpoint;
  final int requestTimestampMs;
  final int? responseTimestampMs;
  final int? durationMs;
  final int? statusCode;
  final String? requestHeadersJson;
  final String? responseHeadersJson;
  final String? requestBody;
  final String? responseBody;
  final int? requestSizeBytes;
  final int? responseSizeBytes;
  final String? errorType;
  final String? errorMessage;
  final bool isCancelled;
  final bool isTimeout;
  final bool isNetworkError;
  final String? route;
  const ApiLogRow({
    required this.logId,
    required this.requestId,
    required this.sessionId,
    required this.method,
    required this.endpoint,
    required this.requestTimestampMs,
    this.responseTimestampMs,
    this.durationMs,
    this.statusCode,
    this.requestHeadersJson,
    this.responseHeadersJson,
    this.requestBody,
    this.responseBody,
    this.requestSizeBytes,
    this.responseSizeBytes,
    this.errorType,
    this.errorMessage,
    required this.isCancelled,
    required this.isTimeout,
    required this.isNetworkError,
    this.route,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['log_id'] = Variable<String>(logId);
    map['request_id'] = Variable<String>(requestId);
    map['session_id'] = Variable<String>(sessionId);
    map['method'] = Variable<String>(method);
    map['endpoint'] = Variable<String>(endpoint);
    map['request_timestamp_ms'] = Variable<int>(requestTimestampMs);
    if (!nullToAbsent || responseTimestampMs != null) {
      map['response_timestamp_ms'] = Variable<int>(responseTimestampMs);
    }
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    if (!nullToAbsent || statusCode != null) {
      map['status_code'] = Variable<int>(statusCode);
    }
    if (!nullToAbsent || requestHeadersJson != null) {
      map['request_headers_json'] = Variable<String>(requestHeadersJson);
    }
    if (!nullToAbsent || responseHeadersJson != null) {
      map['response_headers_json'] = Variable<String>(responseHeadersJson);
    }
    if (!nullToAbsent || requestBody != null) {
      map['request_body'] = Variable<String>(requestBody);
    }
    if (!nullToAbsent || responseBody != null) {
      map['response_body'] = Variable<String>(responseBody);
    }
    if (!nullToAbsent || requestSizeBytes != null) {
      map['request_size_bytes'] = Variable<int>(requestSizeBytes);
    }
    if (!nullToAbsent || responseSizeBytes != null) {
      map['response_size_bytes'] = Variable<int>(responseSizeBytes);
    }
    if (!nullToAbsent || errorType != null) {
      map['error_type'] = Variable<String>(errorType);
    }
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    map['is_cancelled'] = Variable<bool>(isCancelled);
    map['is_timeout'] = Variable<bool>(isTimeout);
    map['is_network_error'] = Variable<bool>(isNetworkError);
    if (!nullToAbsent || route != null) {
      map['route'] = Variable<String>(route);
    }
    return map;
  }

  ApiLogsCompanion toCompanion(bool nullToAbsent) {
    return ApiLogsCompanion(
      logId: Value(logId),
      requestId: Value(requestId),
      sessionId: Value(sessionId),
      method: Value(method),
      endpoint: Value(endpoint),
      requestTimestampMs: Value(requestTimestampMs),
      responseTimestampMs: responseTimestampMs == null && nullToAbsent
          ? const Value.absent()
          : Value(responseTimestampMs),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      statusCode: statusCode == null && nullToAbsent
          ? const Value.absent()
          : Value(statusCode),
      requestHeadersJson: requestHeadersJson == null && nullToAbsent
          ? const Value.absent()
          : Value(requestHeadersJson),
      responseHeadersJson: responseHeadersJson == null && nullToAbsent
          ? const Value.absent()
          : Value(responseHeadersJson),
      requestBody: requestBody == null && nullToAbsent
          ? const Value.absent()
          : Value(requestBody),
      responseBody: responseBody == null && nullToAbsent
          ? const Value.absent()
          : Value(responseBody),
      requestSizeBytes: requestSizeBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(requestSizeBytes),
      responseSizeBytes: responseSizeBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(responseSizeBytes),
      errorType: errorType == null && nullToAbsent
          ? const Value.absent()
          : Value(errorType),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      isCancelled: Value(isCancelled),
      isTimeout: Value(isTimeout),
      isNetworkError: Value(isNetworkError),
      route: route == null && nullToAbsent
          ? const Value.absent()
          : Value(route),
    );
  }

  factory ApiLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ApiLogRow(
      logId: serializer.fromJson<String>(json['logId']),
      requestId: serializer.fromJson<String>(json['requestId']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      method: serializer.fromJson<String>(json['method']),
      endpoint: serializer.fromJson<String>(json['endpoint']),
      requestTimestampMs: serializer.fromJson<int>(json['requestTimestampMs']),
      responseTimestampMs: serializer.fromJson<int?>(
        json['responseTimestampMs'],
      ),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      statusCode: serializer.fromJson<int?>(json['statusCode']),
      requestHeadersJson: serializer.fromJson<String?>(
        json['requestHeadersJson'],
      ),
      responseHeadersJson: serializer.fromJson<String?>(
        json['responseHeadersJson'],
      ),
      requestBody: serializer.fromJson<String?>(json['requestBody']),
      responseBody: serializer.fromJson<String?>(json['responseBody']),
      requestSizeBytes: serializer.fromJson<int?>(json['requestSizeBytes']),
      responseSizeBytes: serializer.fromJson<int?>(json['responseSizeBytes']),
      errorType: serializer.fromJson<String?>(json['errorType']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      isCancelled: serializer.fromJson<bool>(json['isCancelled']),
      isTimeout: serializer.fromJson<bool>(json['isTimeout']),
      isNetworkError: serializer.fromJson<bool>(json['isNetworkError']),
      route: serializer.fromJson<String?>(json['route']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'logId': serializer.toJson<String>(logId),
      'requestId': serializer.toJson<String>(requestId),
      'sessionId': serializer.toJson<String>(sessionId),
      'method': serializer.toJson<String>(method),
      'endpoint': serializer.toJson<String>(endpoint),
      'requestTimestampMs': serializer.toJson<int>(requestTimestampMs),
      'responseTimestampMs': serializer.toJson<int?>(responseTimestampMs),
      'durationMs': serializer.toJson<int?>(durationMs),
      'statusCode': serializer.toJson<int?>(statusCode),
      'requestHeadersJson': serializer.toJson<String?>(requestHeadersJson),
      'responseHeadersJson': serializer.toJson<String?>(responseHeadersJson),
      'requestBody': serializer.toJson<String?>(requestBody),
      'responseBody': serializer.toJson<String?>(responseBody),
      'requestSizeBytes': serializer.toJson<int?>(requestSizeBytes),
      'responseSizeBytes': serializer.toJson<int?>(responseSizeBytes),
      'errorType': serializer.toJson<String?>(errorType),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'isCancelled': serializer.toJson<bool>(isCancelled),
      'isTimeout': serializer.toJson<bool>(isTimeout),
      'isNetworkError': serializer.toJson<bool>(isNetworkError),
      'route': serializer.toJson<String?>(route),
    };
  }

  ApiLogRow copyWith({
    String? logId,
    String? requestId,
    String? sessionId,
    String? method,
    String? endpoint,
    int? requestTimestampMs,
    Value<int?> responseTimestampMs = const Value.absent(),
    Value<int?> durationMs = const Value.absent(),
    Value<int?> statusCode = const Value.absent(),
    Value<String?> requestHeadersJson = const Value.absent(),
    Value<String?> responseHeadersJson = const Value.absent(),
    Value<String?> requestBody = const Value.absent(),
    Value<String?> responseBody = const Value.absent(),
    Value<int?> requestSizeBytes = const Value.absent(),
    Value<int?> responseSizeBytes = const Value.absent(),
    Value<String?> errorType = const Value.absent(),
    Value<String?> errorMessage = const Value.absent(),
    bool? isCancelled,
    bool? isTimeout,
    bool? isNetworkError,
    Value<String?> route = const Value.absent(),
  }) => ApiLogRow(
    logId: logId ?? this.logId,
    requestId: requestId ?? this.requestId,
    sessionId: sessionId ?? this.sessionId,
    method: method ?? this.method,
    endpoint: endpoint ?? this.endpoint,
    requestTimestampMs: requestTimestampMs ?? this.requestTimestampMs,
    responseTimestampMs: responseTimestampMs.present
        ? responseTimestampMs.value
        : this.responseTimestampMs,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    statusCode: statusCode.present ? statusCode.value : this.statusCode,
    requestHeadersJson: requestHeadersJson.present
        ? requestHeadersJson.value
        : this.requestHeadersJson,
    responseHeadersJson: responseHeadersJson.present
        ? responseHeadersJson.value
        : this.responseHeadersJson,
    requestBody: requestBody.present ? requestBody.value : this.requestBody,
    responseBody: responseBody.present ? responseBody.value : this.responseBody,
    requestSizeBytes: requestSizeBytes.present
        ? requestSizeBytes.value
        : this.requestSizeBytes,
    responseSizeBytes: responseSizeBytes.present
        ? responseSizeBytes.value
        : this.responseSizeBytes,
    errorType: errorType.present ? errorType.value : this.errorType,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
    isCancelled: isCancelled ?? this.isCancelled,
    isTimeout: isTimeout ?? this.isTimeout,
    isNetworkError: isNetworkError ?? this.isNetworkError,
    route: route.present ? route.value : this.route,
  );
  ApiLogRow copyWithCompanion(ApiLogsCompanion data) {
    return ApiLogRow(
      logId: data.logId.present ? data.logId.value : this.logId,
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      method: data.method.present ? data.method.value : this.method,
      endpoint: data.endpoint.present ? data.endpoint.value : this.endpoint,
      requestTimestampMs: data.requestTimestampMs.present
          ? data.requestTimestampMs.value
          : this.requestTimestampMs,
      responseTimestampMs: data.responseTimestampMs.present
          ? data.responseTimestampMs.value
          : this.responseTimestampMs,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      statusCode: data.statusCode.present
          ? data.statusCode.value
          : this.statusCode,
      requestHeadersJson: data.requestHeadersJson.present
          ? data.requestHeadersJson.value
          : this.requestHeadersJson,
      responseHeadersJson: data.responseHeadersJson.present
          ? data.responseHeadersJson.value
          : this.responseHeadersJson,
      requestBody: data.requestBody.present
          ? data.requestBody.value
          : this.requestBody,
      responseBody: data.responseBody.present
          ? data.responseBody.value
          : this.responseBody,
      requestSizeBytes: data.requestSizeBytes.present
          ? data.requestSizeBytes.value
          : this.requestSizeBytes,
      responseSizeBytes: data.responseSizeBytes.present
          ? data.responseSizeBytes.value
          : this.responseSizeBytes,
      errorType: data.errorType.present ? data.errorType.value : this.errorType,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      isCancelled: data.isCancelled.present
          ? data.isCancelled.value
          : this.isCancelled,
      isTimeout: data.isTimeout.present ? data.isTimeout.value : this.isTimeout,
      isNetworkError: data.isNetworkError.present
          ? data.isNetworkError.value
          : this.isNetworkError,
      route: data.route.present ? data.route.value : this.route,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ApiLogRow(')
          ..write('logId: $logId, ')
          ..write('requestId: $requestId, ')
          ..write('sessionId: $sessionId, ')
          ..write('method: $method, ')
          ..write('endpoint: $endpoint, ')
          ..write('requestTimestampMs: $requestTimestampMs, ')
          ..write('responseTimestampMs: $responseTimestampMs, ')
          ..write('durationMs: $durationMs, ')
          ..write('statusCode: $statusCode, ')
          ..write('requestHeadersJson: $requestHeadersJson, ')
          ..write('responseHeadersJson: $responseHeadersJson, ')
          ..write('requestBody: $requestBody, ')
          ..write('responseBody: $responseBody, ')
          ..write('requestSizeBytes: $requestSizeBytes, ')
          ..write('responseSizeBytes: $responseSizeBytes, ')
          ..write('errorType: $errorType, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('isCancelled: $isCancelled, ')
          ..write('isTimeout: $isTimeout, ')
          ..write('isNetworkError: $isNetworkError, ')
          ..write('route: $route')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    logId,
    requestId,
    sessionId,
    method,
    endpoint,
    requestTimestampMs,
    responseTimestampMs,
    durationMs,
    statusCode,
    requestHeadersJson,
    responseHeadersJson,
    requestBody,
    responseBody,
    requestSizeBytes,
    responseSizeBytes,
    errorType,
    errorMessage,
    isCancelled,
    isTimeout,
    isNetworkError,
    route,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ApiLogRow &&
          other.logId == this.logId &&
          other.requestId == this.requestId &&
          other.sessionId == this.sessionId &&
          other.method == this.method &&
          other.endpoint == this.endpoint &&
          other.requestTimestampMs == this.requestTimestampMs &&
          other.responseTimestampMs == this.responseTimestampMs &&
          other.durationMs == this.durationMs &&
          other.statusCode == this.statusCode &&
          other.requestHeadersJson == this.requestHeadersJson &&
          other.responseHeadersJson == this.responseHeadersJson &&
          other.requestBody == this.requestBody &&
          other.responseBody == this.responseBody &&
          other.requestSizeBytes == this.requestSizeBytes &&
          other.responseSizeBytes == this.responseSizeBytes &&
          other.errorType == this.errorType &&
          other.errorMessage == this.errorMessage &&
          other.isCancelled == this.isCancelled &&
          other.isTimeout == this.isTimeout &&
          other.isNetworkError == this.isNetworkError &&
          other.route == this.route);
}

class ApiLogsCompanion extends UpdateCompanion<ApiLogRow> {
  final Value<String> logId;
  final Value<String> requestId;
  final Value<String> sessionId;
  final Value<String> method;
  final Value<String> endpoint;
  final Value<int> requestTimestampMs;
  final Value<int?> responseTimestampMs;
  final Value<int?> durationMs;
  final Value<int?> statusCode;
  final Value<String?> requestHeadersJson;
  final Value<String?> responseHeadersJson;
  final Value<String?> requestBody;
  final Value<String?> responseBody;
  final Value<int?> requestSizeBytes;
  final Value<int?> responseSizeBytes;
  final Value<String?> errorType;
  final Value<String?> errorMessage;
  final Value<bool> isCancelled;
  final Value<bool> isTimeout;
  final Value<bool> isNetworkError;
  final Value<String?> route;
  final Value<int> rowid;
  const ApiLogsCompanion({
    this.logId = const Value.absent(),
    this.requestId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.method = const Value.absent(),
    this.endpoint = const Value.absent(),
    this.requestTimestampMs = const Value.absent(),
    this.responseTimestampMs = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.statusCode = const Value.absent(),
    this.requestHeadersJson = const Value.absent(),
    this.responseHeadersJson = const Value.absent(),
    this.requestBody = const Value.absent(),
    this.responseBody = const Value.absent(),
    this.requestSizeBytes = const Value.absent(),
    this.responseSizeBytes = const Value.absent(),
    this.errorType = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.isCancelled = const Value.absent(),
    this.isTimeout = const Value.absent(),
    this.isNetworkError = const Value.absent(),
    this.route = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ApiLogsCompanion.insert({
    required String logId,
    required String requestId,
    required String sessionId,
    required String method,
    required String endpoint,
    required int requestTimestampMs,
    this.responseTimestampMs = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.statusCode = const Value.absent(),
    this.requestHeadersJson = const Value.absent(),
    this.responseHeadersJson = const Value.absent(),
    this.requestBody = const Value.absent(),
    this.responseBody = const Value.absent(),
    this.requestSizeBytes = const Value.absent(),
    this.responseSizeBytes = const Value.absent(),
    this.errorType = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.isCancelled = const Value.absent(),
    this.isTimeout = const Value.absent(),
    this.isNetworkError = const Value.absent(),
    this.route = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : logId = Value(logId),
       requestId = Value(requestId),
       sessionId = Value(sessionId),
       method = Value(method),
       endpoint = Value(endpoint),
       requestTimestampMs = Value(requestTimestampMs);
  static Insertable<ApiLogRow> custom({
    Expression<String>? logId,
    Expression<String>? requestId,
    Expression<String>? sessionId,
    Expression<String>? method,
    Expression<String>? endpoint,
    Expression<int>? requestTimestampMs,
    Expression<int>? responseTimestampMs,
    Expression<int>? durationMs,
    Expression<int>? statusCode,
    Expression<String>? requestHeadersJson,
    Expression<String>? responseHeadersJson,
    Expression<String>? requestBody,
    Expression<String>? responseBody,
    Expression<int>? requestSizeBytes,
    Expression<int>? responseSizeBytes,
    Expression<String>? errorType,
    Expression<String>? errorMessage,
    Expression<bool>? isCancelled,
    Expression<bool>? isTimeout,
    Expression<bool>? isNetworkError,
    Expression<String>? route,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (logId != null) 'log_id': logId,
      if (requestId != null) 'request_id': requestId,
      if (sessionId != null) 'session_id': sessionId,
      if (method != null) 'method': method,
      if (endpoint != null) 'endpoint': endpoint,
      if (requestTimestampMs != null)
        'request_timestamp_ms': requestTimestampMs,
      if (responseTimestampMs != null)
        'response_timestamp_ms': responseTimestampMs,
      if (durationMs != null) 'duration_ms': durationMs,
      if (statusCode != null) 'status_code': statusCode,
      if (requestHeadersJson != null)
        'request_headers_json': requestHeadersJson,
      if (responseHeadersJson != null)
        'response_headers_json': responseHeadersJson,
      if (requestBody != null) 'request_body': requestBody,
      if (responseBody != null) 'response_body': responseBody,
      if (requestSizeBytes != null) 'request_size_bytes': requestSizeBytes,
      if (responseSizeBytes != null) 'response_size_bytes': responseSizeBytes,
      if (errorType != null) 'error_type': errorType,
      if (errorMessage != null) 'error_message': errorMessage,
      if (isCancelled != null) 'is_cancelled': isCancelled,
      if (isTimeout != null) 'is_timeout': isTimeout,
      if (isNetworkError != null) 'is_network_error': isNetworkError,
      if (route != null) 'route': route,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ApiLogsCompanion copyWith({
    Value<String>? logId,
    Value<String>? requestId,
    Value<String>? sessionId,
    Value<String>? method,
    Value<String>? endpoint,
    Value<int>? requestTimestampMs,
    Value<int?>? responseTimestampMs,
    Value<int?>? durationMs,
    Value<int?>? statusCode,
    Value<String?>? requestHeadersJson,
    Value<String?>? responseHeadersJson,
    Value<String?>? requestBody,
    Value<String?>? responseBody,
    Value<int?>? requestSizeBytes,
    Value<int?>? responseSizeBytes,
    Value<String?>? errorType,
    Value<String?>? errorMessage,
    Value<bool>? isCancelled,
    Value<bool>? isTimeout,
    Value<bool>? isNetworkError,
    Value<String?>? route,
    Value<int>? rowid,
  }) {
    return ApiLogsCompanion(
      logId: logId ?? this.logId,
      requestId: requestId ?? this.requestId,
      sessionId: sessionId ?? this.sessionId,
      method: method ?? this.method,
      endpoint: endpoint ?? this.endpoint,
      requestTimestampMs: requestTimestampMs ?? this.requestTimestampMs,
      responseTimestampMs: responseTimestampMs ?? this.responseTimestampMs,
      durationMs: durationMs ?? this.durationMs,
      statusCode: statusCode ?? this.statusCode,
      requestHeadersJson: requestHeadersJson ?? this.requestHeadersJson,
      responseHeadersJson: responseHeadersJson ?? this.responseHeadersJson,
      requestBody: requestBody ?? this.requestBody,
      responseBody: responseBody ?? this.responseBody,
      requestSizeBytes: requestSizeBytes ?? this.requestSizeBytes,
      responseSizeBytes: responseSizeBytes ?? this.responseSizeBytes,
      errorType: errorType ?? this.errorType,
      errorMessage: errorMessage ?? this.errorMessage,
      isCancelled: isCancelled ?? this.isCancelled,
      isTimeout: isTimeout ?? this.isTimeout,
      isNetworkError: isNetworkError ?? this.isNetworkError,
      route: route ?? this.route,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (logId.present) {
      map['log_id'] = Variable<String>(logId.value);
    }
    if (requestId.present) {
      map['request_id'] = Variable<String>(requestId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (endpoint.present) {
      map['endpoint'] = Variable<String>(endpoint.value);
    }
    if (requestTimestampMs.present) {
      map['request_timestamp_ms'] = Variable<int>(requestTimestampMs.value);
    }
    if (responseTimestampMs.present) {
      map['response_timestamp_ms'] = Variable<int>(responseTimestampMs.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (statusCode.present) {
      map['status_code'] = Variable<int>(statusCode.value);
    }
    if (requestHeadersJson.present) {
      map['request_headers_json'] = Variable<String>(requestHeadersJson.value);
    }
    if (responseHeadersJson.present) {
      map['response_headers_json'] = Variable<String>(
        responseHeadersJson.value,
      );
    }
    if (requestBody.present) {
      map['request_body'] = Variable<String>(requestBody.value);
    }
    if (responseBody.present) {
      map['response_body'] = Variable<String>(responseBody.value);
    }
    if (requestSizeBytes.present) {
      map['request_size_bytes'] = Variable<int>(requestSizeBytes.value);
    }
    if (responseSizeBytes.present) {
      map['response_size_bytes'] = Variable<int>(responseSizeBytes.value);
    }
    if (errorType.present) {
      map['error_type'] = Variable<String>(errorType.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (isCancelled.present) {
      map['is_cancelled'] = Variable<bool>(isCancelled.value);
    }
    if (isTimeout.present) {
      map['is_timeout'] = Variable<bool>(isTimeout.value);
    }
    if (isNetworkError.present) {
      map['is_network_error'] = Variable<bool>(isNetworkError.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ApiLogsCompanion(')
          ..write('logId: $logId, ')
          ..write('requestId: $requestId, ')
          ..write('sessionId: $sessionId, ')
          ..write('method: $method, ')
          ..write('endpoint: $endpoint, ')
          ..write('requestTimestampMs: $requestTimestampMs, ')
          ..write('responseTimestampMs: $responseTimestampMs, ')
          ..write('durationMs: $durationMs, ')
          ..write('statusCode: $statusCode, ')
          ..write('requestHeadersJson: $requestHeadersJson, ')
          ..write('responseHeadersJson: $responseHeadersJson, ')
          ..write('requestBody: $requestBody, ')
          ..write('responseBody: $responseBody, ')
          ..write('requestSizeBytes: $requestSizeBytes, ')
          ..write('responseSizeBytes: $responseSizeBytes, ')
          ..write('errorType: $errorType, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('isCancelled: $isCancelled, ')
          ..write('isTimeout: $isTimeout, ')
          ..write('isNetworkError: $isNetworkError, ')
          ..write('route: $route, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ErrorLogsTable extends ErrorLogs
    with TableInfo<$ErrorLogsTable, ErrorLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ErrorLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _errorIdMeta = const VerificationMeta(
    'errorId',
  );
  @override
  late final GeneratedColumn<String> errorId = GeneratedColumn<String>(
    'error_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES diagnostic_sessions (session_id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timestampMsMeta = const VerificationMeta(
    'timestampMs',
  );
  @override
  late final GeneratedColumn<int> timestampMs = GeneratedColumn<int>(
    'timestamp_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _errorTypeMeta = const VerificationMeta(
    'errorType',
  );
  @override
  late final GeneratedColumn<String> errorType = GeneratedColumn<String>(
    'error_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stackTraceMeta = const VerificationMeta(
    'stackTrace',
  );
  @override
  late final GeneratedColumn<String> stackTrace = GeneratedColumn<String>(
    'stack_trace',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isFatalMeta = const VerificationMeta(
    'isFatal',
  );
  @override
  late final GeneratedColumn<bool> isFatal = GeneratedColumn<bool>(
    'is_fatal',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_fatal" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _metadataJsonMeta = const VerificationMeta(
    'metadataJson',
  );
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
    'metadata_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    errorId,
    sessionId,
    timestampMs,
    sourceType,
    errorType,
    message,
    stackTrace,
    source,
    route,
    isFatal,
    metadataJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'error_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ErrorLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('error_id')) {
      context.handle(
        _errorIdMeta,
        errorId.isAcceptableOrUnknown(data['error_id']!, _errorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_errorIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('timestamp_ms')) {
      context.handle(
        _timestampMsMeta,
        timestampMs.isAcceptableOrUnknown(
          data['timestamp_ms']!,
          _timestampMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampMsMeta);
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('error_type')) {
      context.handle(
        _errorTypeMeta,
        errorType.isAcceptableOrUnknown(data['error_type']!, _errorTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_errorTypeMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('stack_trace')) {
      context.handle(
        _stackTraceMeta,
        stackTrace.isAcceptableOrUnknown(data['stack_trace']!, _stackTraceMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    if (data.containsKey('is_fatal')) {
      context.handle(
        _isFatalMeta,
        isFatal.isAcceptableOrUnknown(data['is_fatal']!, _isFatalMeta),
      );
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
        _metadataJsonMeta,
        metadataJson.isAcceptableOrUnknown(
          data['metadata_json']!,
          _metadataJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {errorId};
  @override
  ErrorLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ErrorLogRow(
      errorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      timestampMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp_ms'],
      )!,
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      )!,
      errorType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_type'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      stackTrace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stack_trace'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      ),
      isFatal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_fatal'],
      )!,
      metadataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata_json'],
      )!,
    );
  }

  @override
  $ErrorLogsTable createAlias(String alias) {
    return $ErrorLogsTable(attachedDatabase, alias);
  }
}

class ErrorLogRow extends DataClass implements Insertable<ErrorLogRow> {
  final String errorId;
  final String sessionId;
  final int timestampMs;
  final String sourceType;
  final String errorType;
  final String message;
  final String? stackTrace;
  final String? source;
  final String? route;
  final bool isFatal;
  final String metadataJson;
  const ErrorLogRow({
    required this.errorId,
    required this.sessionId,
    required this.timestampMs,
    required this.sourceType,
    required this.errorType,
    required this.message,
    this.stackTrace,
    this.source,
    this.route,
    required this.isFatal,
    required this.metadataJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['error_id'] = Variable<String>(errorId);
    map['session_id'] = Variable<String>(sessionId);
    map['timestamp_ms'] = Variable<int>(timestampMs);
    map['source_type'] = Variable<String>(sourceType);
    map['error_type'] = Variable<String>(errorType);
    map['message'] = Variable<String>(message);
    if (!nullToAbsent || stackTrace != null) {
      map['stack_trace'] = Variable<String>(stackTrace);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    if (!nullToAbsent || route != null) {
      map['route'] = Variable<String>(route);
    }
    map['is_fatal'] = Variable<bool>(isFatal);
    map['metadata_json'] = Variable<String>(metadataJson);
    return map;
  }

  ErrorLogsCompanion toCompanion(bool nullToAbsent) {
    return ErrorLogsCompanion(
      errorId: Value(errorId),
      sessionId: Value(sessionId),
      timestampMs: Value(timestampMs),
      sourceType: Value(sourceType),
      errorType: Value(errorType),
      message: Value(message),
      stackTrace: stackTrace == null && nullToAbsent
          ? const Value.absent()
          : Value(stackTrace),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
      route: route == null && nullToAbsent
          ? const Value.absent()
          : Value(route),
      isFatal: Value(isFatal),
      metadataJson: Value(metadataJson),
    );
  }

  factory ErrorLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ErrorLogRow(
      errorId: serializer.fromJson<String>(json['errorId']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      timestampMs: serializer.fromJson<int>(json['timestampMs']),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      errorType: serializer.fromJson<String>(json['errorType']),
      message: serializer.fromJson<String>(json['message']),
      stackTrace: serializer.fromJson<String?>(json['stackTrace']),
      source: serializer.fromJson<String?>(json['source']),
      route: serializer.fromJson<String?>(json['route']),
      isFatal: serializer.fromJson<bool>(json['isFatal']),
      metadataJson: serializer.fromJson<String>(json['metadataJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'errorId': serializer.toJson<String>(errorId),
      'sessionId': serializer.toJson<String>(sessionId),
      'timestampMs': serializer.toJson<int>(timestampMs),
      'sourceType': serializer.toJson<String>(sourceType),
      'errorType': serializer.toJson<String>(errorType),
      'message': serializer.toJson<String>(message),
      'stackTrace': serializer.toJson<String?>(stackTrace),
      'source': serializer.toJson<String?>(source),
      'route': serializer.toJson<String?>(route),
      'isFatal': serializer.toJson<bool>(isFatal),
      'metadataJson': serializer.toJson<String>(metadataJson),
    };
  }

  ErrorLogRow copyWith({
    String? errorId,
    String? sessionId,
    int? timestampMs,
    String? sourceType,
    String? errorType,
    String? message,
    Value<String?> stackTrace = const Value.absent(),
    Value<String?> source = const Value.absent(),
    Value<String?> route = const Value.absent(),
    bool? isFatal,
    String? metadataJson,
  }) => ErrorLogRow(
    errorId: errorId ?? this.errorId,
    sessionId: sessionId ?? this.sessionId,
    timestampMs: timestampMs ?? this.timestampMs,
    sourceType: sourceType ?? this.sourceType,
    errorType: errorType ?? this.errorType,
    message: message ?? this.message,
    stackTrace: stackTrace.present ? stackTrace.value : this.stackTrace,
    source: source.present ? source.value : this.source,
    route: route.present ? route.value : this.route,
    isFatal: isFatal ?? this.isFatal,
    metadataJson: metadataJson ?? this.metadataJson,
  );
  ErrorLogRow copyWithCompanion(ErrorLogsCompanion data) {
    return ErrorLogRow(
      errorId: data.errorId.present ? data.errorId.value : this.errorId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      timestampMs: data.timestampMs.present
          ? data.timestampMs.value
          : this.timestampMs,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      errorType: data.errorType.present ? data.errorType.value : this.errorType,
      message: data.message.present ? data.message.value : this.message,
      stackTrace: data.stackTrace.present
          ? data.stackTrace.value
          : this.stackTrace,
      source: data.source.present ? data.source.value : this.source,
      route: data.route.present ? data.route.value : this.route,
      isFatal: data.isFatal.present ? data.isFatal.value : this.isFatal,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ErrorLogRow(')
          ..write('errorId: $errorId, ')
          ..write('sessionId: $sessionId, ')
          ..write('timestampMs: $timestampMs, ')
          ..write('sourceType: $sourceType, ')
          ..write('errorType: $errorType, ')
          ..write('message: $message, ')
          ..write('stackTrace: $stackTrace, ')
          ..write('source: $source, ')
          ..write('route: $route, ')
          ..write('isFatal: $isFatal, ')
          ..write('metadataJson: $metadataJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    errorId,
    sessionId,
    timestampMs,
    sourceType,
    errorType,
    message,
    stackTrace,
    source,
    route,
    isFatal,
    metadataJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ErrorLogRow &&
          other.errorId == this.errorId &&
          other.sessionId == this.sessionId &&
          other.timestampMs == this.timestampMs &&
          other.sourceType == this.sourceType &&
          other.errorType == this.errorType &&
          other.message == this.message &&
          other.stackTrace == this.stackTrace &&
          other.source == this.source &&
          other.route == this.route &&
          other.isFatal == this.isFatal &&
          other.metadataJson == this.metadataJson);
}

class ErrorLogsCompanion extends UpdateCompanion<ErrorLogRow> {
  final Value<String> errorId;
  final Value<String> sessionId;
  final Value<int> timestampMs;
  final Value<String> sourceType;
  final Value<String> errorType;
  final Value<String> message;
  final Value<String?> stackTrace;
  final Value<String?> source;
  final Value<String?> route;
  final Value<bool> isFatal;
  final Value<String> metadataJson;
  final Value<int> rowid;
  const ErrorLogsCompanion({
    this.errorId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.timestampMs = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.errorType = const Value.absent(),
    this.message = const Value.absent(),
    this.stackTrace = const Value.absent(),
    this.source = const Value.absent(),
    this.route = const Value.absent(),
    this.isFatal = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ErrorLogsCompanion.insert({
    required String errorId,
    required String sessionId,
    required int timestampMs,
    required String sourceType,
    required String errorType,
    required String message,
    this.stackTrace = const Value.absent(),
    this.source = const Value.absent(),
    this.route = const Value.absent(),
    this.isFatal = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : errorId = Value(errorId),
       sessionId = Value(sessionId),
       timestampMs = Value(timestampMs),
       sourceType = Value(sourceType),
       errorType = Value(errorType),
       message = Value(message);
  static Insertable<ErrorLogRow> custom({
    Expression<String>? errorId,
    Expression<String>? sessionId,
    Expression<int>? timestampMs,
    Expression<String>? sourceType,
    Expression<String>? errorType,
    Expression<String>? message,
    Expression<String>? stackTrace,
    Expression<String>? source,
    Expression<String>? route,
    Expression<bool>? isFatal,
    Expression<String>? metadataJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (errorId != null) 'error_id': errorId,
      if (sessionId != null) 'session_id': sessionId,
      if (timestampMs != null) 'timestamp_ms': timestampMs,
      if (sourceType != null) 'source_type': sourceType,
      if (errorType != null) 'error_type': errorType,
      if (message != null) 'message': message,
      if (stackTrace != null) 'stack_trace': stackTrace,
      if (source != null) 'source': source,
      if (route != null) 'route': route,
      if (isFatal != null) 'is_fatal': isFatal,
      if (metadataJson != null) 'metadata_json': metadataJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ErrorLogsCompanion copyWith({
    Value<String>? errorId,
    Value<String>? sessionId,
    Value<int>? timestampMs,
    Value<String>? sourceType,
    Value<String>? errorType,
    Value<String>? message,
    Value<String?>? stackTrace,
    Value<String?>? source,
    Value<String?>? route,
    Value<bool>? isFatal,
    Value<String>? metadataJson,
    Value<int>? rowid,
  }) {
    return ErrorLogsCompanion(
      errorId: errorId ?? this.errorId,
      sessionId: sessionId ?? this.sessionId,
      timestampMs: timestampMs ?? this.timestampMs,
      sourceType: sourceType ?? this.sourceType,
      errorType: errorType ?? this.errorType,
      message: message ?? this.message,
      stackTrace: stackTrace ?? this.stackTrace,
      source: source ?? this.source,
      route: route ?? this.route,
      isFatal: isFatal ?? this.isFatal,
      metadataJson: metadataJson ?? this.metadataJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (errorId.present) {
      map['error_id'] = Variable<String>(errorId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (timestampMs.present) {
      map['timestamp_ms'] = Variable<int>(timestampMs.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (errorType.present) {
      map['error_type'] = Variable<String>(errorType.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (stackTrace.present) {
      map['stack_trace'] = Variable<String>(stackTrace.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (isFatal.present) {
      map['is_fatal'] = Variable<bool>(isFatal.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ErrorLogsCompanion(')
          ..write('errorId: $errorId, ')
          ..write('sessionId: $sessionId, ')
          ..write('timestampMs: $timestampMs, ')
          ..write('sourceType: $sourceType, ')
          ..write('errorType: $errorType, ')
          ..write('message: $message, ')
          ..write('stackTrace: $stackTrace, ')
          ..write('source: $source, ')
          ..write('route: $route, ')
          ..write('isFatal: $isFatal, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecordingEventsTable extends RecordingEvents
    with TableInfo<$RecordingEventsTable, RecordingEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecordingEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _recordingEventIdMeta = const VerificationMeta(
    'recordingEventId',
  );
  @override
  late final GeneratedColumn<String> recordingEventId = GeneratedColumn<String>(
    'recording_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordingSessionIdMeta =
      const VerificationMeta('recordingSessionId');
  @override
  late final GeneratedColumn<String> recordingSessionId =
      GeneratedColumn<String>(
        'recording_session_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES diagnostic_sessions (session_id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMsMeta = const VerificationMeta(
    'timestampMs',
  );
  @override
  late final GeneratedColumn<int> timestampMs = GeneratedColumn<int>(
    'timestamp_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _platformMeta = const VerificationMeta(
    'platform',
  );
  @override
  late final GeneratedColumn<String> platform = GeneratedColumn<String>(
    'platform',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _incidentIdMeta = const VerificationMeta(
    'incidentId',
  );
  @override
  late final GeneratedColumn<String> incidentId = GeneratedColumn<String>(
    'incident_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES diagnostic_incidents (incident_id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _detectionMethodMeta = const VerificationMeta(
    'detectionMethod',
  );
  @override
  late final GeneratedColumn<String> detectionMethod = GeneratedColumn<String>(
    'detection_method',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _metadataJsonMeta = const VerificationMeta(
    'metadataJson',
  );
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
    'metadata_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    recordingEventId,
    recordingSessionId,
    sessionId,
    eventType,
    timestampMs,
    platform,
    route,
    incidentId,
    durationSeconds,
    detectionMethod,
    metadataJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recording_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecordingEventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('recording_event_id')) {
      context.handle(
        _recordingEventIdMeta,
        recordingEventId.isAcceptableOrUnknown(
          data['recording_event_id']!,
          _recordingEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordingEventIdMeta);
    }
    if (data.containsKey('recording_session_id')) {
      context.handle(
        _recordingSessionIdMeta,
        recordingSessionId.isAcceptableOrUnknown(
          data['recording_session_id']!,
          _recordingSessionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordingSessionIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('timestamp_ms')) {
      context.handle(
        _timestampMsMeta,
        timestampMs.isAcceptableOrUnknown(
          data['timestamp_ms']!,
          _timestampMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampMsMeta);
    }
    if (data.containsKey('platform')) {
      context.handle(
        _platformMeta,
        platform.isAcceptableOrUnknown(data['platform']!, _platformMeta),
      );
    } else if (isInserting) {
      context.missing(_platformMeta);
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    if (data.containsKey('incident_id')) {
      context.handle(
        _incidentIdMeta,
        incidentId.isAcceptableOrUnknown(data['incident_id']!, _incidentIdMeta),
      );
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('detection_method')) {
      context.handle(
        _detectionMethodMeta,
        detectionMethod.isAcceptableOrUnknown(
          data['detection_method']!,
          _detectionMethodMeta,
        ),
      );
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
        _metadataJsonMeta,
        metadataJson.isAcceptableOrUnknown(
          data['metadata_json']!,
          _metadataJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {recordingEventId};
  @override
  RecordingEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecordingEventRow(
      recordingEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recording_event_id'],
      )!,
      recordingSessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recording_session_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      timestampMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp_ms'],
      )!,
      platform: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}platform'],
      )!,
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      ),
      incidentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}incident_id'],
      ),
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      ),
      detectionMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detection_method'],
      ),
      metadataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata_json'],
      )!,
    );
  }

  @override
  $RecordingEventsTable createAlias(String alias) {
    return $RecordingEventsTable(attachedDatabase, alias);
  }
}

class RecordingEventRow extends DataClass
    implements Insertable<RecordingEventRow> {
  final String recordingEventId;
  final String recordingSessionId;
  final String sessionId;
  final String eventType;
  final int timestampMs;
  final String platform;
  final String? route;
  final String? incidentId;
  final int? durationSeconds;
  final String? detectionMethod;
  final String metadataJson;
  const RecordingEventRow({
    required this.recordingEventId,
    required this.recordingSessionId,
    required this.sessionId,
    required this.eventType,
    required this.timestampMs,
    required this.platform,
    this.route,
    this.incidentId,
    this.durationSeconds,
    this.detectionMethod,
    required this.metadataJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['recording_event_id'] = Variable<String>(recordingEventId);
    map['recording_session_id'] = Variable<String>(recordingSessionId);
    map['session_id'] = Variable<String>(sessionId);
    map['event_type'] = Variable<String>(eventType);
    map['timestamp_ms'] = Variable<int>(timestampMs);
    map['platform'] = Variable<String>(platform);
    if (!nullToAbsent || route != null) {
      map['route'] = Variable<String>(route);
    }
    if (!nullToAbsent || incidentId != null) {
      map['incident_id'] = Variable<String>(incidentId);
    }
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    if (!nullToAbsent || detectionMethod != null) {
      map['detection_method'] = Variable<String>(detectionMethod);
    }
    map['metadata_json'] = Variable<String>(metadataJson);
    return map;
  }

  RecordingEventsCompanion toCompanion(bool nullToAbsent) {
    return RecordingEventsCompanion(
      recordingEventId: Value(recordingEventId),
      recordingSessionId: Value(recordingSessionId),
      sessionId: Value(sessionId),
      eventType: Value(eventType),
      timestampMs: Value(timestampMs),
      platform: Value(platform),
      route: route == null && nullToAbsent
          ? const Value.absent()
          : Value(route),
      incidentId: incidentId == null && nullToAbsent
          ? const Value.absent()
          : Value(incidentId),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
      detectionMethod: detectionMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(detectionMethod),
      metadataJson: Value(metadataJson),
    );
  }

  factory RecordingEventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecordingEventRow(
      recordingEventId: serializer.fromJson<String>(json['recordingEventId']),
      recordingSessionId: serializer.fromJson<String>(
        json['recordingSessionId'],
      ),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      timestampMs: serializer.fromJson<int>(json['timestampMs']),
      platform: serializer.fromJson<String>(json['platform']),
      route: serializer.fromJson<String?>(json['route']),
      incidentId: serializer.fromJson<String?>(json['incidentId']),
      durationSeconds: serializer.fromJson<int?>(json['durationSeconds']),
      detectionMethod: serializer.fromJson<String?>(json['detectionMethod']),
      metadataJson: serializer.fromJson<String>(json['metadataJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'recordingEventId': serializer.toJson<String>(recordingEventId),
      'recordingSessionId': serializer.toJson<String>(recordingSessionId),
      'sessionId': serializer.toJson<String>(sessionId),
      'eventType': serializer.toJson<String>(eventType),
      'timestampMs': serializer.toJson<int>(timestampMs),
      'platform': serializer.toJson<String>(platform),
      'route': serializer.toJson<String?>(route),
      'incidentId': serializer.toJson<String?>(incidentId),
      'durationSeconds': serializer.toJson<int?>(durationSeconds),
      'detectionMethod': serializer.toJson<String?>(detectionMethod),
      'metadataJson': serializer.toJson<String>(metadataJson),
    };
  }

  RecordingEventRow copyWith({
    String? recordingEventId,
    String? recordingSessionId,
    String? sessionId,
    String? eventType,
    int? timestampMs,
    String? platform,
    Value<String?> route = const Value.absent(),
    Value<String?> incidentId = const Value.absent(),
    Value<int?> durationSeconds = const Value.absent(),
    Value<String?> detectionMethod = const Value.absent(),
    String? metadataJson,
  }) => RecordingEventRow(
    recordingEventId: recordingEventId ?? this.recordingEventId,
    recordingSessionId: recordingSessionId ?? this.recordingSessionId,
    sessionId: sessionId ?? this.sessionId,
    eventType: eventType ?? this.eventType,
    timestampMs: timestampMs ?? this.timestampMs,
    platform: platform ?? this.platform,
    route: route.present ? route.value : this.route,
    incidentId: incidentId.present ? incidentId.value : this.incidentId,
    durationSeconds: durationSeconds.present
        ? durationSeconds.value
        : this.durationSeconds,
    detectionMethod: detectionMethod.present
        ? detectionMethod.value
        : this.detectionMethod,
    metadataJson: metadataJson ?? this.metadataJson,
  );
  RecordingEventRow copyWithCompanion(RecordingEventsCompanion data) {
    return RecordingEventRow(
      recordingEventId: data.recordingEventId.present
          ? data.recordingEventId.value
          : this.recordingEventId,
      recordingSessionId: data.recordingSessionId.present
          ? data.recordingSessionId.value
          : this.recordingSessionId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      timestampMs: data.timestampMs.present
          ? data.timestampMs.value
          : this.timestampMs,
      platform: data.platform.present ? data.platform.value : this.platform,
      route: data.route.present ? data.route.value : this.route,
      incidentId: data.incidentId.present
          ? data.incidentId.value
          : this.incidentId,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      detectionMethod: data.detectionMethod.present
          ? data.detectionMethod.value
          : this.detectionMethod,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecordingEventRow(')
          ..write('recordingEventId: $recordingEventId, ')
          ..write('recordingSessionId: $recordingSessionId, ')
          ..write('sessionId: $sessionId, ')
          ..write('eventType: $eventType, ')
          ..write('timestampMs: $timestampMs, ')
          ..write('platform: $platform, ')
          ..write('route: $route, ')
          ..write('incidentId: $incidentId, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('detectionMethod: $detectionMethod, ')
          ..write('metadataJson: $metadataJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    recordingEventId,
    recordingSessionId,
    sessionId,
    eventType,
    timestampMs,
    platform,
    route,
    incidentId,
    durationSeconds,
    detectionMethod,
    metadataJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecordingEventRow &&
          other.recordingEventId == this.recordingEventId &&
          other.recordingSessionId == this.recordingSessionId &&
          other.sessionId == this.sessionId &&
          other.eventType == this.eventType &&
          other.timestampMs == this.timestampMs &&
          other.platform == this.platform &&
          other.route == this.route &&
          other.incidentId == this.incidentId &&
          other.durationSeconds == this.durationSeconds &&
          other.detectionMethod == this.detectionMethod &&
          other.metadataJson == this.metadataJson);
}

class RecordingEventsCompanion extends UpdateCompanion<RecordingEventRow> {
  final Value<String> recordingEventId;
  final Value<String> recordingSessionId;
  final Value<String> sessionId;
  final Value<String> eventType;
  final Value<int> timestampMs;
  final Value<String> platform;
  final Value<String?> route;
  final Value<String?> incidentId;
  final Value<int?> durationSeconds;
  final Value<String?> detectionMethod;
  final Value<String> metadataJson;
  final Value<int> rowid;
  const RecordingEventsCompanion({
    this.recordingEventId = const Value.absent(),
    this.recordingSessionId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.timestampMs = const Value.absent(),
    this.platform = const Value.absent(),
    this.route = const Value.absent(),
    this.incidentId = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.detectionMethod = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecordingEventsCompanion.insert({
    required String recordingEventId,
    required String recordingSessionId,
    required String sessionId,
    required String eventType,
    required int timestampMs,
    required String platform,
    this.route = const Value.absent(),
    this.incidentId = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.detectionMethod = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : recordingEventId = Value(recordingEventId),
       recordingSessionId = Value(recordingSessionId),
       sessionId = Value(sessionId),
       eventType = Value(eventType),
       timestampMs = Value(timestampMs),
       platform = Value(platform);
  static Insertable<RecordingEventRow> custom({
    Expression<String>? recordingEventId,
    Expression<String>? recordingSessionId,
    Expression<String>? sessionId,
    Expression<String>? eventType,
    Expression<int>? timestampMs,
    Expression<String>? platform,
    Expression<String>? route,
    Expression<String>? incidentId,
    Expression<int>? durationSeconds,
    Expression<String>? detectionMethod,
    Expression<String>? metadataJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (recordingEventId != null) 'recording_event_id': recordingEventId,
      if (recordingSessionId != null)
        'recording_session_id': recordingSessionId,
      if (sessionId != null) 'session_id': sessionId,
      if (eventType != null) 'event_type': eventType,
      if (timestampMs != null) 'timestamp_ms': timestampMs,
      if (platform != null) 'platform': platform,
      if (route != null) 'route': route,
      if (incidentId != null) 'incident_id': incidentId,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (detectionMethod != null) 'detection_method': detectionMethod,
      if (metadataJson != null) 'metadata_json': metadataJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecordingEventsCompanion copyWith({
    Value<String>? recordingEventId,
    Value<String>? recordingSessionId,
    Value<String>? sessionId,
    Value<String>? eventType,
    Value<int>? timestampMs,
    Value<String>? platform,
    Value<String?>? route,
    Value<String?>? incidentId,
    Value<int?>? durationSeconds,
    Value<String?>? detectionMethod,
    Value<String>? metadataJson,
    Value<int>? rowid,
  }) {
    return RecordingEventsCompanion(
      recordingEventId: recordingEventId ?? this.recordingEventId,
      recordingSessionId: recordingSessionId ?? this.recordingSessionId,
      sessionId: sessionId ?? this.sessionId,
      eventType: eventType ?? this.eventType,
      timestampMs: timestampMs ?? this.timestampMs,
      platform: platform ?? this.platform,
      route: route ?? this.route,
      incidentId: incidentId ?? this.incidentId,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      detectionMethod: detectionMethod ?? this.detectionMethod,
      metadataJson: metadataJson ?? this.metadataJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (recordingEventId.present) {
      map['recording_event_id'] = Variable<String>(recordingEventId.value);
    }
    if (recordingSessionId.present) {
      map['recording_session_id'] = Variable<String>(recordingSessionId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (timestampMs.present) {
      map['timestamp_ms'] = Variable<int>(timestampMs.value);
    }
    if (platform.present) {
      map['platform'] = Variable<String>(platform.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (incidentId.present) {
      map['incident_id'] = Variable<String>(incidentId.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (detectionMethod.present) {
      map['detection_method'] = Variable<String>(detectionMethod.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecordingEventsCompanion(')
          ..write('recordingEventId: $recordingEventId, ')
          ..write('recordingSessionId: $recordingSessionId, ')
          ..write('sessionId: $sessionId, ')
          ..write('eventType: $eventType, ')
          ..write('timestampMs: $timestampMs, ')
          ..write('platform: $platform, ')
          ..write('route: $route, ')
          ..write('incidentId: $incidentId, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('detectionMethod: $detectionMethod, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UploadQueueTable extends UploadQueue
    with TableInfo<$UploadQueueTable, UploadQueueRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UploadQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _queueIdMeta = const VerificationMeta(
    'queueId',
  );
  @override
  late final GeneratedColumn<String> queueId = GeneratedColumn<String>(
    'queue_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _incidentIdMeta = const VerificationMeta(
    'incidentId',
  );
  @override
  late final GeneratedColumn<String> incidentId = GeneratedColumn<String>(
    'incident_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES diagnostic_incidents (incident_id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _bundlePathMeta = const VerificationMeta(
    'bundlePath',
  );
  @override
  late final GeneratedColumn<String> bundlePath = GeneratedColumn<String>(
    'bundle_path',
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
  static const VerificationMeta _attemptCountMeta = const VerificationMeta(
    'attemptCount',
  );
  @override
  late final GeneratedColumn<int> attemptCount = GeneratedColumn<int>(
    'attempt_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxRetriesMeta = const VerificationMeta(
    'maxRetries',
  );
  @override
  late final GeneratedColumn<int> maxRetries = GeneratedColumn<int>(
    'max_retries',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5),
  );
  static const VerificationMeta _createdAtMsMeta = const VerificationMeta(
    'createdAtMs',
  );
  @override
  late final GeneratedColumn<int> createdAtMs = GeneratedColumn<int>(
    'created_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMsMeta = const VerificationMeta(
    'updatedAtMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtMs = GeneratedColumn<int>(
    'updated_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextAttemptAtMsMeta = const VerificationMeta(
    'nextAttemptAtMs',
  );
  @override
  late final GeneratedColumn<int> nextAttemptAtMs = GeneratedColumn<int>(
    'next_attempt_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastHttpStatusMeta = const VerificationMeta(
    'lastHttpStatus',
  );
  @override
  late final GeneratedColumn<int> lastHttpStatus = GeneratedColumn<int>(
    'last_http_status',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteReferenceIdMeta = const VerificationMeta(
    'remoteReferenceId',
  );
  @override
  late final GeneratedColumn<String> remoteReferenceId =
      GeneratedColumn<String>(
        'remote_reference_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    queueId,
    incidentId,
    bundlePath,
    idempotencyKey,
    status,
    attemptCount,
    maxRetries,
    createdAtMs,
    updatedAtMs,
    nextAttemptAtMs,
    lastError,
    lastHttpStatus,
    remoteReferenceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'upload_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<UploadQueueRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('queue_id')) {
      context.handle(
        _queueIdMeta,
        queueId.isAcceptableOrUnknown(data['queue_id']!, _queueIdMeta),
      );
    } else if (isInserting) {
      context.missing(_queueIdMeta);
    }
    if (data.containsKey('incident_id')) {
      context.handle(
        _incidentIdMeta,
        incidentId.isAcceptableOrUnknown(data['incident_id']!, _incidentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_incidentIdMeta);
    }
    if (data.containsKey('bundle_path')) {
      context.handle(
        _bundlePathMeta,
        bundlePath.isAcceptableOrUnknown(data['bundle_path']!, _bundlePathMeta),
      );
    } else if (isInserting) {
      context.missing(_bundlePathMeta);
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
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('attempt_count')) {
      context.handle(
        _attemptCountMeta,
        attemptCount.isAcceptableOrUnknown(
          data['attempt_count']!,
          _attemptCountMeta,
        ),
      );
    }
    if (data.containsKey('max_retries')) {
      context.handle(
        _maxRetriesMeta,
        maxRetries.isAcceptableOrUnknown(data['max_retries']!, _maxRetriesMeta),
      );
    }
    if (data.containsKey('created_at_ms')) {
      context.handle(
        _createdAtMsMeta,
        createdAtMs.isAcceptableOrUnknown(
          data['created_at_ms']!,
          _createdAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtMsMeta);
    }
    if (data.containsKey('updated_at_ms')) {
      context.handle(
        _updatedAtMsMeta,
        updatedAtMs.isAcceptableOrUnknown(
          data['updated_at_ms']!,
          _updatedAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMsMeta);
    }
    if (data.containsKey('next_attempt_at_ms')) {
      context.handle(
        _nextAttemptAtMsMeta,
        nextAttemptAtMs.isAcceptableOrUnknown(
          data['next_attempt_at_ms']!,
          _nextAttemptAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextAttemptAtMsMeta);
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('last_http_status')) {
      context.handle(
        _lastHttpStatusMeta,
        lastHttpStatus.isAcceptableOrUnknown(
          data['last_http_status']!,
          _lastHttpStatusMeta,
        ),
      );
    }
    if (data.containsKey('remote_reference_id')) {
      context.handle(
        _remoteReferenceIdMeta,
        remoteReferenceId.isAcceptableOrUnknown(
          data['remote_reference_id']!,
          _remoteReferenceIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {queueId};
  @override
  UploadQueueRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UploadQueueRow(
      queueId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}queue_id'],
      )!,
      incidentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}incident_id'],
      )!,
      bundlePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bundle_path'],
      )!,
      idempotencyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idempotency_key'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      attemptCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempt_count'],
      )!,
      maxRetries: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_retries'],
      )!,
      createdAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_ms'],
      )!,
      updatedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_ms'],
      )!,
      nextAttemptAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_attempt_at_ms'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      lastHttpStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_http_status'],
      ),
      remoteReferenceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_reference_id'],
      ),
    );
  }

  @override
  $UploadQueueTable createAlias(String alias) {
    return $UploadQueueTable(attachedDatabase, alias);
  }
}

class UploadQueueRow extends DataClass implements Insertable<UploadQueueRow> {
  final String queueId;
  final String incidentId;
  final String bundlePath;
  final String idempotencyKey;
  final String status;
  final int attemptCount;
  final int maxRetries;
  final int createdAtMs;
  final int updatedAtMs;
  final int nextAttemptAtMs;
  final String? lastError;
  final int? lastHttpStatus;
  final String? remoteReferenceId;
  const UploadQueueRow({
    required this.queueId,
    required this.incidentId,
    required this.bundlePath,
    required this.idempotencyKey,
    required this.status,
    required this.attemptCount,
    required this.maxRetries,
    required this.createdAtMs,
    required this.updatedAtMs,
    required this.nextAttemptAtMs,
    this.lastError,
    this.lastHttpStatus,
    this.remoteReferenceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['queue_id'] = Variable<String>(queueId);
    map['incident_id'] = Variable<String>(incidentId);
    map['bundle_path'] = Variable<String>(bundlePath);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['status'] = Variable<String>(status);
    map['attempt_count'] = Variable<int>(attemptCount);
    map['max_retries'] = Variable<int>(maxRetries);
    map['created_at_ms'] = Variable<int>(createdAtMs);
    map['updated_at_ms'] = Variable<int>(updatedAtMs);
    map['next_attempt_at_ms'] = Variable<int>(nextAttemptAtMs);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    if (!nullToAbsent || lastHttpStatus != null) {
      map['last_http_status'] = Variable<int>(lastHttpStatus);
    }
    if (!nullToAbsent || remoteReferenceId != null) {
      map['remote_reference_id'] = Variable<String>(remoteReferenceId);
    }
    return map;
  }

  UploadQueueCompanion toCompanion(bool nullToAbsent) {
    return UploadQueueCompanion(
      queueId: Value(queueId),
      incidentId: Value(incidentId),
      bundlePath: Value(bundlePath),
      idempotencyKey: Value(idempotencyKey),
      status: Value(status),
      attemptCount: Value(attemptCount),
      maxRetries: Value(maxRetries),
      createdAtMs: Value(createdAtMs),
      updatedAtMs: Value(updatedAtMs),
      nextAttemptAtMs: Value(nextAttemptAtMs),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      lastHttpStatus: lastHttpStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(lastHttpStatus),
      remoteReferenceId: remoteReferenceId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteReferenceId),
    );
  }

  factory UploadQueueRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UploadQueueRow(
      queueId: serializer.fromJson<String>(json['queueId']),
      incidentId: serializer.fromJson<String>(json['incidentId']),
      bundlePath: serializer.fromJson<String>(json['bundlePath']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      status: serializer.fromJson<String>(json['status']),
      attemptCount: serializer.fromJson<int>(json['attemptCount']),
      maxRetries: serializer.fromJson<int>(json['maxRetries']),
      createdAtMs: serializer.fromJson<int>(json['createdAtMs']),
      updatedAtMs: serializer.fromJson<int>(json['updatedAtMs']),
      nextAttemptAtMs: serializer.fromJson<int>(json['nextAttemptAtMs']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      lastHttpStatus: serializer.fromJson<int?>(json['lastHttpStatus']),
      remoteReferenceId: serializer.fromJson<String?>(
        json['remoteReferenceId'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'queueId': serializer.toJson<String>(queueId),
      'incidentId': serializer.toJson<String>(incidentId),
      'bundlePath': serializer.toJson<String>(bundlePath),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'status': serializer.toJson<String>(status),
      'attemptCount': serializer.toJson<int>(attemptCount),
      'maxRetries': serializer.toJson<int>(maxRetries),
      'createdAtMs': serializer.toJson<int>(createdAtMs),
      'updatedAtMs': serializer.toJson<int>(updatedAtMs),
      'nextAttemptAtMs': serializer.toJson<int>(nextAttemptAtMs),
      'lastError': serializer.toJson<String?>(lastError),
      'lastHttpStatus': serializer.toJson<int?>(lastHttpStatus),
      'remoteReferenceId': serializer.toJson<String?>(remoteReferenceId),
    };
  }

  UploadQueueRow copyWith({
    String? queueId,
    String? incidentId,
    String? bundlePath,
    String? idempotencyKey,
    String? status,
    int? attemptCount,
    int? maxRetries,
    int? createdAtMs,
    int? updatedAtMs,
    int? nextAttemptAtMs,
    Value<String?> lastError = const Value.absent(),
    Value<int?> lastHttpStatus = const Value.absent(),
    Value<String?> remoteReferenceId = const Value.absent(),
  }) => UploadQueueRow(
    queueId: queueId ?? this.queueId,
    incidentId: incidentId ?? this.incidentId,
    bundlePath: bundlePath ?? this.bundlePath,
    idempotencyKey: idempotencyKey ?? this.idempotencyKey,
    status: status ?? this.status,
    attemptCount: attemptCount ?? this.attemptCount,
    maxRetries: maxRetries ?? this.maxRetries,
    createdAtMs: createdAtMs ?? this.createdAtMs,
    updatedAtMs: updatedAtMs ?? this.updatedAtMs,
    nextAttemptAtMs: nextAttemptAtMs ?? this.nextAttemptAtMs,
    lastError: lastError.present ? lastError.value : this.lastError,
    lastHttpStatus: lastHttpStatus.present
        ? lastHttpStatus.value
        : this.lastHttpStatus,
    remoteReferenceId: remoteReferenceId.present
        ? remoteReferenceId.value
        : this.remoteReferenceId,
  );
  UploadQueueRow copyWithCompanion(UploadQueueCompanion data) {
    return UploadQueueRow(
      queueId: data.queueId.present ? data.queueId.value : this.queueId,
      incidentId: data.incidentId.present
          ? data.incidentId.value
          : this.incidentId,
      bundlePath: data.bundlePath.present
          ? data.bundlePath.value
          : this.bundlePath,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      status: data.status.present ? data.status.value : this.status,
      attemptCount: data.attemptCount.present
          ? data.attemptCount.value
          : this.attemptCount,
      maxRetries: data.maxRetries.present
          ? data.maxRetries.value
          : this.maxRetries,
      createdAtMs: data.createdAtMs.present
          ? data.createdAtMs.value
          : this.createdAtMs,
      updatedAtMs: data.updatedAtMs.present
          ? data.updatedAtMs.value
          : this.updatedAtMs,
      nextAttemptAtMs: data.nextAttemptAtMs.present
          ? data.nextAttemptAtMs.value
          : this.nextAttemptAtMs,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      lastHttpStatus: data.lastHttpStatus.present
          ? data.lastHttpStatus.value
          : this.lastHttpStatus,
      remoteReferenceId: data.remoteReferenceId.present
          ? data.remoteReferenceId.value
          : this.remoteReferenceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UploadQueueRow(')
          ..write('queueId: $queueId, ')
          ..write('incidentId: $incidentId, ')
          ..write('bundlePath: $bundlePath, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('status: $status, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('maxRetries: $maxRetries, ')
          ..write('createdAtMs: $createdAtMs, ')
          ..write('updatedAtMs: $updatedAtMs, ')
          ..write('nextAttemptAtMs: $nextAttemptAtMs, ')
          ..write('lastError: $lastError, ')
          ..write('lastHttpStatus: $lastHttpStatus, ')
          ..write('remoteReferenceId: $remoteReferenceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    queueId,
    incidentId,
    bundlePath,
    idempotencyKey,
    status,
    attemptCount,
    maxRetries,
    createdAtMs,
    updatedAtMs,
    nextAttemptAtMs,
    lastError,
    lastHttpStatus,
    remoteReferenceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UploadQueueRow &&
          other.queueId == this.queueId &&
          other.incidentId == this.incidentId &&
          other.bundlePath == this.bundlePath &&
          other.idempotencyKey == this.idempotencyKey &&
          other.status == this.status &&
          other.attemptCount == this.attemptCount &&
          other.maxRetries == this.maxRetries &&
          other.createdAtMs == this.createdAtMs &&
          other.updatedAtMs == this.updatedAtMs &&
          other.nextAttemptAtMs == this.nextAttemptAtMs &&
          other.lastError == this.lastError &&
          other.lastHttpStatus == this.lastHttpStatus &&
          other.remoteReferenceId == this.remoteReferenceId);
}

class UploadQueueCompanion extends UpdateCompanion<UploadQueueRow> {
  final Value<String> queueId;
  final Value<String> incidentId;
  final Value<String> bundlePath;
  final Value<String> idempotencyKey;
  final Value<String> status;
  final Value<int> attemptCount;
  final Value<int> maxRetries;
  final Value<int> createdAtMs;
  final Value<int> updatedAtMs;
  final Value<int> nextAttemptAtMs;
  final Value<String?> lastError;
  final Value<int?> lastHttpStatus;
  final Value<String?> remoteReferenceId;
  final Value<int> rowid;
  const UploadQueueCompanion({
    this.queueId = const Value.absent(),
    this.incidentId = const Value.absent(),
    this.bundlePath = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.status = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.maxRetries = const Value.absent(),
    this.createdAtMs = const Value.absent(),
    this.updatedAtMs = const Value.absent(),
    this.nextAttemptAtMs = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastHttpStatus = const Value.absent(),
    this.remoteReferenceId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UploadQueueCompanion.insert({
    required String queueId,
    required String incidentId,
    required String bundlePath,
    required String idempotencyKey,
    required String status,
    this.attemptCount = const Value.absent(),
    this.maxRetries = const Value.absent(),
    required int createdAtMs,
    required int updatedAtMs,
    required int nextAttemptAtMs,
    this.lastError = const Value.absent(),
    this.lastHttpStatus = const Value.absent(),
    this.remoteReferenceId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : queueId = Value(queueId),
       incidentId = Value(incidentId),
       bundlePath = Value(bundlePath),
       idempotencyKey = Value(idempotencyKey),
       status = Value(status),
       createdAtMs = Value(createdAtMs),
       updatedAtMs = Value(updatedAtMs),
       nextAttemptAtMs = Value(nextAttemptAtMs);
  static Insertable<UploadQueueRow> custom({
    Expression<String>? queueId,
    Expression<String>? incidentId,
    Expression<String>? bundlePath,
    Expression<String>? idempotencyKey,
    Expression<String>? status,
    Expression<int>? attemptCount,
    Expression<int>? maxRetries,
    Expression<int>? createdAtMs,
    Expression<int>? updatedAtMs,
    Expression<int>? nextAttemptAtMs,
    Expression<String>? lastError,
    Expression<int>? lastHttpStatus,
    Expression<String>? remoteReferenceId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (queueId != null) 'queue_id': queueId,
      if (incidentId != null) 'incident_id': incidentId,
      if (bundlePath != null) 'bundle_path': bundlePath,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (status != null) 'status': status,
      if (attemptCount != null) 'attempt_count': attemptCount,
      if (maxRetries != null) 'max_retries': maxRetries,
      if (createdAtMs != null) 'created_at_ms': createdAtMs,
      if (updatedAtMs != null) 'updated_at_ms': updatedAtMs,
      if (nextAttemptAtMs != null) 'next_attempt_at_ms': nextAttemptAtMs,
      if (lastError != null) 'last_error': lastError,
      if (lastHttpStatus != null) 'last_http_status': lastHttpStatus,
      if (remoteReferenceId != null) 'remote_reference_id': remoteReferenceId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UploadQueueCompanion copyWith({
    Value<String>? queueId,
    Value<String>? incidentId,
    Value<String>? bundlePath,
    Value<String>? idempotencyKey,
    Value<String>? status,
    Value<int>? attemptCount,
    Value<int>? maxRetries,
    Value<int>? createdAtMs,
    Value<int>? updatedAtMs,
    Value<int>? nextAttemptAtMs,
    Value<String?>? lastError,
    Value<int?>? lastHttpStatus,
    Value<String?>? remoteReferenceId,
    Value<int>? rowid,
  }) {
    return UploadQueueCompanion(
      queueId: queueId ?? this.queueId,
      incidentId: incidentId ?? this.incidentId,
      bundlePath: bundlePath ?? this.bundlePath,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      status: status ?? this.status,
      attemptCount: attemptCount ?? this.attemptCount,
      maxRetries: maxRetries ?? this.maxRetries,
      createdAtMs: createdAtMs ?? this.createdAtMs,
      updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      nextAttemptAtMs: nextAttemptAtMs ?? this.nextAttemptAtMs,
      lastError: lastError ?? this.lastError,
      lastHttpStatus: lastHttpStatus ?? this.lastHttpStatus,
      remoteReferenceId: remoteReferenceId ?? this.remoteReferenceId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (queueId.present) {
      map['queue_id'] = Variable<String>(queueId.value);
    }
    if (incidentId.present) {
      map['incident_id'] = Variable<String>(incidentId.value);
    }
    if (bundlePath.present) {
      map['bundle_path'] = Variable<String>(bundlePath.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attemptCount.present) {
      map['attempt_count'] = Variable<int>(attemptCount.value);
    }
    if (maxRetries.present) {
      map['max_retries'] = Variable<int>(maxRetries.value);
    }
    if (createdAtMs.present) {
      map['created_at_ms'] = Variable<int>(createdAtMs.value);
    }
    if (updatedAtMs.present) {
      map['updated_at_ms'] = Variable<int>(updatedAtMs.value);
    }
    if (nextAttemptAtMs.present) {
      map['next_attempt_at_ms'] = Variable<int>(nextAttemptAtMs.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (lastHttpStatus.present) {
      map['last_http_status'] = Variable<int>(lastHttpStatus.value);
    }
    if (remoteReferenceId.present) {
      map['remote_reference_id'] = Variable<String>(remoteReferenceId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UploadQueueCompanion(')
          ..write('queueId: $queueId, ')
          ..write('incidentId: $incidentId, ')
          ..write('bundlePath: $bundlePath, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('status: $status, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('maxRetries: $maxRetries, ')
          ..write('createdAtMs: $createdAtMs, ')
          ..write('updatedAtMs: $updatedAtMs, ')
          ..write('nextAttemptAtMs: $nextAttemptAtMs, ')
          ..write('lastError: $lastError, ')
          ..write('lastHttpStatus: $lastHttpStatus, ')
          ..write('remoteReferenceId: $remoteReferenceId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DiagnosticConfigurationsTable extends DiagnosticConfigurations
    with TableInfo<$DiagnosticConfigurationsTable, DiagnosticConfigurationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiagnosticConfigurationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _configKeyMeta = const VerificationMeta(
    'configKey',
  );
  @override
  late final GeneratedColumn<String> configKey = GeneratedColumn<String>(
    'config_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _configJsonMeta = const VerificationMeta(
    'configJson',
  );
  @override
  late final GeneratedColumn<String> configJson = GeneratedColumn<String>(
    'config_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMsMeta = const VerificationMeta(
    'updatedAtMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtMs = GeneratedColumn<int>(
    'updated_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    configKey,
    configJson,
    updatedAtMs,
    source,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diagnostic_configurations';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiagnosticConfigurationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('config_key')) {
      context.handle(
        _configKeyMeta,
        configKey.isAcceptableOrUnknown(data['config_key']!, _configKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_configKeyMeta);
    }
    if (data.containsKey('config_json')) {
      context.handle(
        _configJsonMeta,
        configJson.isAcceptableOrUnknown(data['config_json']!, _configJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_configJsonMeta);
    }
    if (data.containsKey('updated_at_ms')) {
      context.handle(
        _updatedAtMsMeta,
        updatedAtMs.isAcceptableOrUnknown(
          data['updated_at_ms']!,
          _updatedAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMsMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {configKey};
  @override
  DiagnosticConfigurationRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiagnosticConfigurationRow(
      configKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}config_key'],
      )!,
      configJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}config_json'],
      )!,
      updatedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_ms'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
    );
  }

  @override
  $DiagnosticConfigurationsTable createAlias(String alias) {
    return $DiagnosticConfigurationsTable(attachedDatabase, alias);
  }
}

class DiagnosticConfigurationRow extends DataClass
    implements Insertable<DiagnosticConfigurationRow> {
  final String configKey;
  final String configJson;
  final int updatedAtMs;
  final String source;
  const DiagnosticConfigurationRow({
    required this.configKey,
    required this.configJson,
    required this.updatedAtMs,
    required this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['config_key'] = Variable<String>(configKey);
    map['config_json'] = Variable<String>(configJson);
    map['updated_at_ms'] = Variable<int>(updatedAtMs);
    map['source'] = Variable<String>(source);
    return map;
  }

  DiagnosticConfigurationsCompanion toCompanion(bool nullToAbsent) {
    return DiagnosticConfigurationsCompanion(
      configKey: Value(configKey),
      configJson: Value(configJson),
      updatedAtMs: Value(updatedAtMs),
      source: Value(source),
    );
  }

  factory DiagnosticConfigurationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiagnosticConfigurationRow(
      configKey: serializer.fromJson<String>(json['configKey']),
      configJson: serializer.fromJson<String>(json['configJson']),
      updatedAtMs: serializer.fromJson<int>(json['updatedAtMs']),
      source: serializer.fromJson<String>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'configKey': serializer.toJson<String>(configKey),
      'configJson': serializer.toJson<String>(configJson),
      'updatedAtMs': serializer.toJson<int>(updatedAtMs),
      'source': serializer.toJson<String>(source),
    };
  }

  DiagnosticConfigurationRow copyWith({
    String? configKey,
    String? configJson,
    int? updatedAtMs,
    String? source,
  }) => DiagnosticConfigurationRow(
    configKey: configKey ?? this.configKey,
    configJson: configJson ?? this.configJson,
    updatedAtMs: updatedAtMs ?? this.updatedAtMs,
    source: source ?? this.source,
  );
  DiagnosticConfigurationRow copyWithCompanion(
    DiagnosticConfigurationsCompanion data,
  ) {
    return DiagnosticConfigurationRow(
      configKey: data.configKey.present ? data.configKey.value : this.configKey,
      configJson: data.configJson.present
          ? data.configJson.value
          : this.configJson,
      updatedAtMs: data.updatedAtMs.present
          ? data.updatedAtMs.value
          : this.updatedAtMs,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticConfigurationRow(')
          ..write('configKey: $configKey, ')
          ..write('configJson: $configJson, ')
          ..write('updatedAtMs: $updatedAtMs, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(configKey, configJson, updatedAtMs, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiagnosticConfigurationRow &&
          other.configKey == this.configKey &&
          other.configJson == this.configJson &&
          other.updatedAtMs == this.updatedAtMs &&
          other.source == this.source);
}

class DiagnosticConfigurationsCompanion
    extends UpdateCompanion<DiagnosticConfigurationRow> {
  final Value<String> configKey;
  final Value<String> configJson;
  final Value<int> updatedAtMs;
  final Value<String> source;
  final Value<int> rowid;
  const DiagnosticConfigurationsCompanion({
    this.configKey = const Value.absent(),
    this.configJson = const Value.absent(),
    this.updatedAtMs = const Value.absent(),
    this.source = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiagnosticConfigurationsCompanion.insert({
    required String configKey,
    required String configJson,
    required int updatedAtMs,
    this.source = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : configKey = Value(configKey),
       configJson = Value(configJson),
       updatedAtMs = Value(updatedAtMs);
  static Insertable<DiagnosticConfigurationRow> custom({
    Expression<String>? configKey,
    Expression<String>? configJson,
    Expression<int>? updatedAtMs,
    Expression<String>? source,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (configKey != null) 'config_key': configKey,
      if (configJson != null) 'config_json': configJson,
      if (updatedAtMs != null) 'updated_at_ms': updatedAtMs,
      if (source != null) 'source': source,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiagnosticConfigurationsCompanion copyWith({
    Value<String>? configKey,
    Value<String>? configJson,
    Value<int>? updatedAtMs,
    Value<String>? source,
    Value<int>? rowid,
  }) {
    return DiagnosticConfigurationsCompanion(
      configKey: configKey ?? this.configKey,
      configJson: configJson ?? this.configJson,
      updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      source: source ?? this.source,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (configKey.present) {
      map['config_key'] = Variable<String>(configKey.value);
    }
    if (configJson.present) {
      map['config_json'] = Variable<String>(configJson.value);
    }
    if (updatedAtMs.present) {
      map['updated_at_ms'] = Variable<int>(updatedAtMs.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticConfigurationsCompanion(')
          ..write('configKey: $configKey, ')
          ..write('configJson: $configJson, ')
          ..write('updatedAtMs: $updatedAtMs, ')
          ..write('source: $source, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$DiagnosticDatabase extends GeneratedDatabase {
  _$DiagnosticDatabase(QueryExecutor e) : super(e);
  $DiagnosticDatabaseManager get managers => $DiagnosticDatabaseManager(this);
  late final $DiagnosticSessionsTable diagnosticSessions =
      $DiagnosticSessionsTable(this);
  late final $DiagnosticEventsTable diagnosticEvents = $DiagnosticEventsTable(
    this,
  );
  late final $DeviceSnapshotsTable deviceSnapshots = $DeviceSnapshotsTable(
    this,
  );
  late final $NetworkLogsTable networkLogs = $NetworkLogsTable(this);
  late final $DiagnosticIncidentsTable diagnosticIncidents =
      $DiagnosticIncidentsTable(this);
  late final $IncidentEventLinksTable incidentEventLinks =
      $IncidentEventLinksTable(this);
  late final $ApiLogsTable apiLogs = $ApiLogsTable(this);
  late final $ErrorLogsTable errorLogs = $ErrorLogsTable(this);
  late final $RecordingEventsTable recordingEvents = $RecordingEventsTable(
    this,
  );
  late final $UploadQueueTable uploadQueue = $UploadQueueTable(this);
  late final $DiagnosticConfigurationsTable diagnosticConfigurations =
      $DiagnosticConfigurationsTable(this);
  late final Index idxSessionsStartedAt = Index(
    'idx_sessions_started_at',
    'CREATE INDEX idx_sessions_started_at ON diagnostic_sessions (started_at_ms)',
  );
  late final Index idxEventsSessionTs = Index(
    'idx_events_session_ts',
    'CREATE INDEX idx_events_session_ts ON diagnostic_events (session_id, timestamp_ms)',
  );
  late final Index idxEventsTypeTs = Index(
    'idx_events_type_ts',
    'CREATE INDEX idx_events_type_ts ON diagnostic_events (event_type, timestamp_ms)',
  );
  late final Index idxEventsTs = Index(
    'idx_events_ts',
    'CREATE INDEX idx_events_ts ON diagnostic_events (timestamp_ms)',
  );
  late final Index idxDeviceSnapshotsCaptured = Index(
    'idx_device_snapshots_captured',
    'CREATE INDEX idx_device_snapshots_captured ON device_snapshots (captured_at_ms)',
  );
  late final Index idxNetworkSessionTs = Index(
    'idx_network_session_ts',
    'CREATE INDEX idx_network_session_ts ON network_logs (session_id, timestamp_ms)',
  );
  late final Index idxNetworkTs = Index(
    'idx_network_ts',
    'CREATE INDEX idx_network_ts ON network_logs (timestamp_ms)',
  );
  late final Index idxIncidentsSessionTs = Index(
    'idx_incidents_session_ts',
    'CREATE INDEX idx_incidents_session_ts ON diagnostic_incidents (session_id, trigger_timestamp_ms)',
  );
  late final Index idxIncidentsUploadStatus = Index(
    'idx_incidents_upload_status',
    'CREATE INDEX idx_incidents_upload_status ON diagnostic_incidents (upload_status)',
  );
  late final Index idxIncidentsTriggerTs = Index(
    'idx_incidents_trigger_ts',
    'CREATE INDEX idx_incidents_trigger_ts ON diagnostic_incidents (trigger_timestamp_ms)',
  );
  late final Index idxIncidentEventLinksEvent = Index(
    'idx_incident_event_links_event',
    'CREATE INDEX idx_incident_event_links_event ON incident_event_links (event_id)',
  );
  late final Index idxApiLogsSessionTs = Index(
    'idx_api_logs_session_ts',
    'CREATE INDEX idx_api_logs_session_ts ON api_logs (session_id, request_timestamp_ms)',
  );
  late final Index idxApiLogsTs = Index(
    'idx_api_logs_ts',
    'CREATE INDEX idx_api_logs_ts ON api_logs (request_timestamp_ms)',
  );
  late final Index idxErrorLogsSessionTs = Index(
    'idx_error_logs_session_ts',
    'CREATE INDEX idx_error_logs_session_ts ON error_logs (session_id, timestamp_ms)',
  );
  late final Index idxErrorLogsTs = Index(
    'idx_error_logs_ts',
    'CREATE INDEX idx_error_logs_ts ON error_logs (timestamp_ms)',
  );
  late final Index idxRecordingEventsSessionTs = Index(
    'idx_recording_events_session_ts',
    'CREATE INDEX idx_recording_events_session_ts ON recording_events (session_id, timestamp_ms)',
  );
  late final Index idxRecordingEventsIncident = Index(
    'idx_recording_events_incident',
    'CREATE INDEX idx_recording_events_incident ON recording_events (incident_id)',
  );
  late final Index idxUploadQueueStatusNext = Index(
    'idx_upload_queue_status_next',
    'CREATE INDEX idx_upload_queue_status_next ON upload_queue (status, next_attempt_at_ms)',
  );
  late final Index idxUploadQueueIncident = Index(
    'idx_upload_queue_incident',
    'CREATE INDEX idx_upload_queue_incident ON upload_queue (incident_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    diagnosticSessions,
    diagnosticEvents,
    deviceSnapshots,
    networkLogs,
    diagnosticIncidents,
    incidentEventLinks,
    apiLogs,
    errorLogs,
    recordingEvents,
    uploadQueue,
    diagnosticConfigurations,
    idxSessionsStartedAt,
    idxEventsSessionTs,
    idxEventsTypeTs,
    idxEventsTs,
    idxDeviceSnapshotsCaptured,
    idxNetworkSessionTs,
    idxNetworkTs,
    idxIncidentsSessionTs,
    idxIncidentsUploadStatus,
    idxIncidentsTriggerTs,
    idxIncidentEventLinksEvent,
    idxApiLogsSessionTs,
    idxApiLogsTs,
    idxErrorLogsSessionTs,
    idxErrorLogsTs,
    idxRecordingEventsSessionTs,
    idxRecordingEventsIncident,
    idxUploadQueueStatusNext,
    idxUploadQueueIncident,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'diagnostic_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('diagnostic_events', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'diagnostic_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('network_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'diagnostic_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('diagnostic_incidents', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'device_snapshots',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('diagnostic_incidents', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'network_logs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('diagnostic_incidents', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'diagnostic_incidents',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('incident_event_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'diagnostic_events',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('incident_event_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'diagnostic_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('api_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'diagnostic_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('error_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'diagnostic_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recording_events', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'diagnostic_incidents',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recording_events', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'diagnostic_incidents',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('upload_queue', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$DiagnosticSessionsTableCreateCompanionBuilder =
    DiagnosticSessionsCompanion Function({
      required String sessionId,
      required String applicationId,
      required String installationId,
      required int startedAtMs,
      Value<int?> endedAtMs,
      Value<String?> userId,
      Value<String?> appVersion,
      Value<String?> buildNumber,
      Value<String?> platform,
      Value<bool> isActive,
      Value<int> rowid,
    });
typedef $$DiagnosticSessionsTableUpdateCompanionBuilder =
    DiagnosticSessionsCompanion Function({
      Value<String> sessionId,
      Value<String> applicationId,
      Value<String> installationId,
      Value<int> startedAtMs,
      Value<int?> endedAtMs,
      Value<String?> userId,
      Value<String?> appVersion,
      Value<String?> buildNumber,
      Value<String?> platform,
      Value<bool> isActive,
      Value<int> rowid,
    });

final class $$DiagnosticSessionsTableReferences
    extends
        BaseReferences<
          _$DiagnosticDatabase,
          $DiagnosticSessionsTable,
          DiagnosticSessionRow
        > {
  $$DiagnosticSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$DiagnosticEventsTable, List<DiagnosticEventRow>>
  _diagnosticEventsRefsTable(_$DiagnosticDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.diagnosticEvents,
        aliasName:
            'diagnostic_sessions__session_id__diagnostic_events__session_id',
      );

  $$DiagnosticEventsTableProcessedTableManager get diagnosticEventsRefs {
    final manager =
        $$DiagnosticEventsTableTableManager($_db, $_db.diagnosticEvents).filter(
          (f) => f.sessionId.sessionId.sqlEquals(
            $_itemColumn<String>('session_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _diagnosticEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NetworkLogsTable, List<NetworkLogRow>>
  _networkLogsRefsTable(_$DiagnosticDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.networkLogs,
        aliasName: 'diagnostic_sessions__session_id__network_logs__session_id',
      );

  $$NetworkLogsTableProcessedTableManager get networkLogsRefs {
    final manager = $$NetworkLogsTableTableManager($_db, $_db.networkLogs)
        .filter(
          (f) => f.sessionId.sessionId.sqlEquals(
            $_itemColumn<String>('session_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(_networkLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $DiagnosticIncidentsTable,
    List<DiagnosticIncidentRow>
  >
  _diagnosticIncidentsRefsTable(_$DiagnosticDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.diagnosticIncidents,
        aliasName:
            'diagnostic_sessions__session_id__diagnostic_incidents__session_id',
      );

  $$DiagnosticIncidentsTableProcessedTableManager get diagnosticIncidentsRefs {
    final manager =
        $$DiagnosticIncidentsTableTableManager(
          $_db,
          $_db.diagnosticIncidents,
        ).filter(
          (f) => f.sessionId.sessionId.sqlEquals(
            $_itemColumn<String>('session_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _diagnosticIncidentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ApiLogsTable, List<ApiLogRow>> _apiLogsRefsTable(
    _$DiagnosticDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.apiLogs,
    aliasName: 'diagnostic_sessions__session_id__api_logs__session_id',
  );

  $$ApiLogsTableProcessedTableManager get apiLogsRefs {
    final manager = $$ApiLogsTableTableManager($_db, $_db.apiLogs).filter(
      (f) =>
          f.sessionId.sessionId.sqlEquals($_itemColumn<String>('session_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_apiLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ErrorLogsTable, List<ErrorLogRow>>
  _errorLogsRefsTable(_$DiagnosticDatabase db) => MultiTypedResultKey.fromTable(
    db.errorLogs,
    aliasName: 'diagnostic_sessions__session_id__error_logs__session_id',
  );

  $$ErrorLogsTableProcessedTableManager get errorLogsRefs {
    final manager = $$ErrorLogsTableTableManager($_db, $_db.errorLogs).filter(
      (f) =>
          f.sessionId.sessionId.sqlEquals($_itemColumn<String>('session_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_errorLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RecordingEventsTable, List<RecordingEventRow>>
  _recordingEventsRefsTable(_$DiagnosticDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recordingEvents,
        aliasName:
            'diagnostic_sessions__session_id__recording_events__session_id',
      );

  $$RecordingEventsTableProcessedTableManager get recordingEventsRefs {
    final manager =
        $$RecordingEventsTableTableManager($_db, $_db.recordingEvents).filter(
          (f) => f.sessionId.sessionId.sqlEquals(
            $_itemColumn<String>('session_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _recordingEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DiagnosticSessionsTableFilterComposer
    extends Composer<_$DiagnosticDatabase, $DiagnosticSessionsTable> {
  $$DiagnosticSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get applicationId => $composableBuilder(
    column: $table.applicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get installationId => $composableBuilder(
    column: $table.installationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startedAtMs => $composableBuilder(
    column: $table.startedAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endedAtMs => $composableBuilder(
    column: $table.endedAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get appVersion => $composableBuilder(
    column: $table.appVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get buildNumber => $composableBuilder(
    column: $table.buildNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> diagnosticEventsRefs(
    Expression<bool> Function($$DiagnosticEventsTableFilterComposer f) f,
  ) {
    final $$DiagnosticEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticEvents,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticEventsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> networkLogsRefs(
    Expression<bool> Function($$NetworkLogsTableFilterComposer f) f,
  ) {
    final $$NetworkLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.networkLogs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NetworkLogsTableFilterComposer(
            $db: $db,
            $table: $db.networkLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> diagnosticIncidentsRefs(
    Expression<bool> Function($$DiagnosticIncidentsTableFilterComposer f) f,
  ) {
    final $$DiagnosticIncidentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticIncidents,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticIncidentsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticIncidents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> apiLogsRefs(
    Expression<bool> Function($$ApiLogsTableFilterComposer f) f,
  ) {
    final $$ApiLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.apiLogs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiLogsTableFilterComposer(
            $db: $db,
            $table: $db.apiLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> errorLogsRefs(
    Expression<bool> Function($$ErrorLogsTableFilterComposer f) f,
  ) {
    final $$ErrorLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.errorLogs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ErrorLogsTableFilterComposer(
            $db: $db,
            $table: $db.errorLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recordingEventsRefs(
    Expression<bool> Function($$RecordingEventsTableFilterComposer f) f,
  ) {
    final $$RecordingEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.recordingEvents,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecordingEventsTableFilterComposer(
            $db: $db,
            $table: $db.recordingEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DiagnosticSessionsTableOrderingComposer
    extends Composer<_$DiagnosticDatabase, $DiagnosticSessionsTable> {
  $$DiagnosticSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get applicationId => $composableBuilder(
    column: $table.applicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get installationId => $composableBuilder(
    column: $table.installationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startedAtMs => $composableBuilder(
    column: $table.startedAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endedAtMs => $composableBuilder(
    column: $table.endedAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get appVersion => $composableBuilder(
    column: $table.appVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get buildNumber => $composableBuilder(
    column: $table.buildNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DiagnosticSessionsTableAnnotationComposer
    extends Composer<_$DiagnosticDatabase, $DiagnosticSessionsTable> {
  $$DiagnosticSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get applicationId => $composableBuilder(
    column: $table.applicationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get installationId => $composableBuilder(
    column: $table.installationId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startedAtMs => $composableBuilder(
    column: $table.startedAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endedAtMs =>
      $composableBuilder(column: $table.endedAtMs, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get appVersion => $composableBuilder(
    column: $table.appVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get buildNumber => $composableBuilder(
    column: $table.buildNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get platform =>
      $composableBuilder(column: $table.platform, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> diagnosticEventsRefs<T extends Object>(
    Expression<T> Function($$DiagnosticEventsTableAnnotationComposer a) f,
  ) {
    final $$DiagnosticEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticEvents,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.diagnosticEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> networkLogsRefs<T extends Object>(
    Expression<T> Function($$NetworkLogsTableAnnotationComposer a) f,
  ) {
    final $$NetworkLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.networkLogs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NetworkLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.networkLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> diagnosticIncidentsRefs<T extends Object>(
    Expression<T> Function($$DiagnosticIncidentsTableAnnotationComposer a) f,
  ) {
    final $$DiagnosticIncidentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.diagnosticIncidents,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticIncidentsTableAnnotationComposer(
                $db: $db,
                $table: $db.diagnosticIncidents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> apiLogsRefs<T extends Object>(
    Expression<T> Function($$ApiLogsTableAnnotationComposer a) f,
  ) {
    final $$ApiLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.apiLogs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApiLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.apiLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> errorLogsRefs<T extends Object>(
    Expression<T> Function($$ErrorLogsTableAnnotationComposer a) f,
  ) {
    final $$ErrorLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.errorLogs,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ErrorLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.errorLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recordingEventsRefs<T extends Object>(
    Expression<T> Function($$RecordingEventsTableAnnotationComposer a) f,
  ) {
    final $$RecordingEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.recordingEvents,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecordingEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.recordingEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DiagnosticSessionsTableTableManager
    extends
        RootTableManager<
          _$DiagnosticDatabase,
          $DiagnosticSessionsTable,
          DiagnosticSessionRow,
          $$DiagnosticSessionsTableFilterComposer,
          $$DiagnosticSessionsTableOrderingComposer,
          $$DiagnosticSessionsTableAnnotationComposer,
          $$DiagnosticSessionsTableCreateCompanionBuilder,
          $$DiagnosticSessionsTableUpdateCompanionBuilder,
          (DiagnosticSessionRow, $$DiagnosticSessionsTableReferences),
          DiagnosticSessionRow,
          PrefetchHooks Function({
            bool diagnosticEventsRefs,
            bool networkLogsRefs,
            bool diagnosticIncidentsRefs,
            bool apiLogsRefs,
            bool errorLogsRefs,
            bool recordingEventsRefs,
          })
        > {
  $$DiagnosticSessionsTableTableManager(
    _$DiagnosticDatabase db,
    $DiagnosticSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiagnosticSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiagnosticSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiagnosticSessionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> sessionId = const Value.absent(),
                Value<String> applicationId = const Value.absent(),
                Value<String> installationId = const Value.absent(),
                Value<int> startedAtMs = const Value.absent(),
                Value<int?> endedAtMs = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String?> appVersion = const Value.absent(),
                Value<String?> buildNumber = const Value.absent(),
                Value<String?> platform = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiagnosticSessionsCompanion(
                sessionId: sessionId,
                applicationId: applicationId,
                installationId: installationId,
                startedAtMs: startedAtMs,
                endedAtMs: endedAtMs,
                userId: userId,
                appVersion: appVersion,
                buildNumber: buildNumber,
                platform: platform,
                isActive: isActive,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sessionId,
                required String applicationId,
                required String installationId,
                required int startedAtMs,
                Value<int?> endedAtMs = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String?> appVersion = const Value.absent(),
                Value<String?> buildNumber = const Value.absent(),
                Value<String?> platform = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiagnosticSessionsCompanion.insert(
                sessionId: sessionId,
                applicationId: applicationId,
                installationId: installationId,
                startedAtMs: startedAtMs,
                endedAtMs: endedAtMs,
                userId: userId,
                appVersion: appVersion,
                buildNumber: buildNumber,
                platform: platform,
                isActive: isActive,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DiagnosticSessionsTable, DiagnosticSessionRow>(
                    table,
                  ),
                  $$DiagnosticSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                diagnosticEventsRefs = false,
                networkLogsRefs = false,
                diagnosticIncidentsRefs = false,
                apiLogsRefs = false,
                errorLogsRefs = false,
                recordingEventsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (diagnosticEventsRefs) db.diagnosticEvents,
                    if (networkLogsRefs) db.networkLogs,
                    if (diagnosticIncidentsRefs) db.diagnosticIncidents,
                    if (apiLogsRefs) db.apiLogs,
                    if (errorLogsRefs) db.errorLogs,
                    if (recordingEventsRefs) db.recordingEvents,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (diagnosticEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          DiagnosticSessionRow,
                          $DiagnosticSessionsTable,
                          DiagnosticEventRow,
                          $DiagnosticEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DiagnosticSessionsTableReferences
                              ._diagnosticEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DiagnosticSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).diagnosticEventsRefs,
                          currentColumn: 'session_id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                      if (networkLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          DiagnosticSessionRow,
                          $DiagnosticSessionsTable,
                          NetworkLogRow,
                          $NetworkLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DiagnosticSessionsTableReferences
                              ._networkLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DiagnosticSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).networkLogsRefs,
                          currentColumn: 'session_id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                      if (diagnosticIncidentsRefs)
                        await $_getPrefetchedDataByColumns<
                          DiagnosticSessionRow,
                          $DiagnosticSessionsTable,
                          DiagnosticIncidentRow,
                          $DiagnosticIncidentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DiagnosticSessionsTableReferences
                              ._diagnosticIncidentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DiagnosticSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).diagnosticIncidentsRefs,
                          currentColumn: 'session_id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                      if (apiLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          DiagnosticSessionRow,
                          $DiagnosticSessionsTable,
                          ApiLogRow,
                          $ApiLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DiagnosticSessionsTableReferences
                              ._apiLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DiagnosticSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).apiLogsRefs,
                          currentColumn: 'session_id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                      if (errorLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          DiagnosticSessionRow,
                          $DiagnosticSessionsTable,
                          ErrorLogRow,
                          $ErrorLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DiagnosticSessionsTableReferences
                              ._errorLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DiagnosticSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).errorLogsRefs,
                          currentColumn: 'session_id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                      if (recordingEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          DiagnosticSessionRow,
                          $DiagnosticSessionsTable,
                          RecordingEventRow,
                          $RecordingEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DiagnosticSessionsTableReferences
                              ._recordingEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DiagnosticSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).recordingEventsRefs,
                          currentColumn: 'session_id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DiagnosticSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$DiagnosticDatabase,
      $DiagnosticSessionsTable,
      DiagnosticSessionRow,
      $$DiagnosticSessionsTableFilterComposer,
      $$DiagnosticSessionsTableOrderingComposer,
      $$DiagnosticSessionsTableAnnotationComposer,
      $$DiagnosticSessionsTableCreateCompanionBuilder,
      $$DiagnosticSessionsTableUpdateCompanionBuilder,
      (DiagnosticSessionRow, $$DiagnosticSessionsTableReferences),
      DiagnosticSessionRow,
      PrefetchHooks Function({
        bool diagnosticEventsRefs,
        bool networkLogsRefs,
        bool diagnosticIncidentsRefs,
        bool apiLogsRefs,
        bool errorLogsRefs,
        bool recordingEventsRefs,
      })
    >;
typedef $$DiagnosticEventsTableCreateCompanionBuilder =
    DiagnosticEventsCompanion Function({
      required String eventId,
      required String sessionId,
      required String eventType,
      required int timestampMs,
      Value<String?> platform,
      Value<String?> route,
      Value<bool> isRecording,
      Value<String?> incidentCorrelationId,
      Value<String> attributesJson,
      Value<int> rowid,
    });
typedef $$DiagnosticEventsTableUpdateCompanionBuilder =
    DiagnosticEventsCompanion Function({
      Value<String> eventId,
      Value<String> sessionId,
      Value<String> eventType,
      Value<int> timestampMs,
      Value<String?> platform,
      Value<String?> route,
      Value<bool> isRecording,
      Value<String?> incidentCorrelationId,
      Value<String> attributesJson,
      Value<int> rowid,
    });

final class $$DiagnosticEventsTableReferences
    extends
        BaseReferences<
          _$DiagnosticDatabase,
          $DiagnosticEventsTable,
          DiagnosticEventRow
        > {
  $$DiagnosticEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DiagnosticSessionsTable _sessionIdTable(_$DiagnosticDatabase db) =>
      db.diagnosticSessions.createAlias(
        'diagnostic_events__session_id__diagnostic_sessions__session_id',
      );

  $$DiagnosticSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$DiagnosticSessionsTableTableManager(
      $_db,
      $_db.diagnosticSessions,
    ).filter((f) => f.sessionId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $IncidentEventLinksTable,
    List<IncidentEventLinkRow>
  >
  _incidentEventLinksRefsTable(_$DiagnosticDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.incidentEventLinks,
        aliasName:
            'diagnostic_events__event_id__incident_event_links__event_id',
      );

  $$IncidentEventLinksTableProcessedTableManager get incidentEventLinksRefs {
    final manager =
        $$IncidentEventLinksTableTableManager(
          $_db,
          $_db.incidentEventLinks,
        ).filter(
          (f) => f.eventId.eventId.sqlEquals($_itemColumn<String>('event_id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _incidentEventLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DiagnosticEventsTableFilterComposer
    extends Composer<_$DiagnosticDatabase, $DiagnosticEventsTable> {
  $$DiagnosticEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRecording => $composableBuilder(
    column: $table.isRecording,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get incidentCorrelationId => $composableBuilder(
    column: $table.incidentCorrelationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributesJson => $composableBuilder(
    column: $table.attributesJson,
    builder: (column) => ColumnFilters(column),
  );

  $$DiagnosticSessionsTableFilterComposer get sessionId {
    final $$DiagnosticSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticSessionsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> incidentEventLinksRefs(
    Expression<bool> Function($$IncidentEventLinksTableFilterComposer f) f,
  ) {
    final $$IncidentEventLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.incidentEventLinks,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IncidentEventLinksTableFilterComposer(
            $db: $db,
            $table: $db.incidentEventLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DiagnosticEventsTableOrderingComposer
    extends Composer<_$DiagnosticDatabase, $DiagnosticEventsTable> {
  $$DiagnosticEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRecording => $composableBuilder(
    column: $table.isRecording,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get incidentCorrelationId => $composableBuilder(
    column: $table.incidentCorrelationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributesJson => $composableBuilder(
    column: $table.attributesJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$DiagnosticSessionsTableOrderingComposer get sessionId {
    final $$DiagnosticSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.diagnosticSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiagnosticEventsTableAnnotationComposer
    extends Composer<_$DiagnosticDatabase, $DiagnosticEventsTable> {
  $$DiagnosticEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get platform =>
      $composableBuilder(column: $table.platform, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<bool> get isRecording => $composableBuilder(
    column: $table.isRecording,
    builder: (column) => column,
  );

  GeneratedColumn<String> get incidentCorrelationId => $composableBuilder(
    column: $table.incidentCorrelationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributesJson => $composableBuilder(
    column: $table.attributesJson,
    builder: (column) => column,
  );

  $$DiagnosticSessionsTableAnnotationComposer get sessionId {
    final $$DiagnosticSessionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.diagnosticSessions,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticSessionsTableAnnotationComposer(
                $db: $db,
                $table: $db.diagnosticSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> incidentEventLinksRefs<T extends Object>(
    Expression<T> Function($$IncidentEventLinksTableAnnotationComposer a) f,
  ) {
    final $$IncidentEventLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.eventId,
          referencedTable: $db.incidentEventLinks,
          getReferencedColumn: (t) => t.eventId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$IncidentEventLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.incidentEventLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$DiagnosticEventsTableTableManager
    extends
        RootTableManager<
          _$DiagnosticDatabase,
          $DiagnosticEventsTable,
          DiagnosticEventRow,
          $$DiagnosticEventsTableFilterComposer,
          $$DiagnosticEventsTableOrderingComposer,
          $$DiagnosticEventsTableAnnotationComposer,
          $$DiagnosticEventsTableCreateCompanionBuilder,
          $$DiagnosticEventsTableUpdateCompanionBuilder,
          (DiagnosticEventRow, $$DiagnosticEventsTableReferences),
          DiagnosticEventRow,
          PrefetchHooks Function({bool sessionId, bool incidentEventLinksRefs})
        > {
  $$DiagnosticEventsTableTableManager(
    _$DiagnosticDatabase db,
    $DiagnosticEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiagnosticEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiagnosticEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiagnosticEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> eventId = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<int> timestampMs = const Value.absent(),
                Value<String?> platform = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<bool> isRecording = const Value.absent(),
                Value<String?> incidentCorrelationId = const Value.absent(),
                Value<String> attributesJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiagnosticEventsCompanion(
                eventId: eventId,
                sessionId: sessionId,
                eventType: eventType,
                timestampMs: timestampMs,
                platform: platform,
                route: route,
                isRecording: isRecording,
                incidentCorrelationId: incidentCorrelationId,
                attributesJson: attributesJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String eventId,
                required String sessionId,
                required String eventType,
                required int timestampMs,
                Value<String?> platform = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<bool> isRecording = const Value.absent(),
                Value<String?> incidentCorrelationId = const Value.absent(),
                Value<String> attributesJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiagnosticEventsCompanion.insert(
                eventId: eventId,
                sessionId: sessionId,
                eventType: eventType,
                timestampMs: timestampMs,
                platform: platform,
                route: route,
                isRecording: isRecording,
                incidentCorrelationId: incidentCorrelationId,
                attributesJson: attributesJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DiagnosticEventsTable, DiagnosticEventRow>(
                    table,
                  ),
                  $$DiagnosticEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({sessionId = false, incidentEventLinksRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (incidentEventLinksRefs) db.incidentEventLinks,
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
                        if (sessionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sessionId,
                                    referencedTable:
                                        $$DiagnosticEventsTableReferences
                                            ._sessionIdTable(db),
                                    referencedColumn:
                                        $$DiagnosticEventsTableReferences
                                            ._sessionIdTable(db)
                                            .sessionId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (incidentEventLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          DiagnosticEventRow,
                          $DiagnosticEventsTable,
                          IncidentEventLinkRow,
                          $IncidentEventLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$DiagnosticEventsTableReferences
                              ._incidentEventLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DiagnosticEventsTableReferences(
                                db,
                                table,
                                p0,
                              ).incidentEventLinksRefs,
                          currentColumn: 'event_id',
                          referencedColumn: 'event_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DiagnosticEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$DiagnosticDatabase,
      $DiagnosticEventsTable,
      DiagnosticEventRow,
      $$DiagnosticEventsTableFilterComposer,
      $$DiagnosticEventsTableOrderingComposer,
      $$DiagnosticEventsTableAnnotationComposer,
      $$DiagnosticEventsTableCreateCompanionBuilder,
      $$DiagnosticEventsTableUpdateCompanionBuilder,
      (DiagnosticEventRow, $$DiagnosticEventsTableReferences),
      DiagnosticEventRow,
      PrefetchHooks Function({bool sessionId, bool incidentEventLinksRefs})
    >;
typedef $$DeviceSnapshotsTableCreateCompanionBuilder =
    DeviceSnapshotsCompanion Function({
      required String snapshotId,
      required int capturedAtMs,
      required String installationId,
      required String platform,
      required String osName,
      required String osVersion,
      required String manufacturer,
      required String model,
      Value<String?> modelIdentifier,
      Value<String?> deviceName,
      Value<int?> sdkVersion,
      Value<String?> appVersion,
      Value<String?> buildNumber,
      Value<String?> packageIdentifier,
      Value<String?> architecture,
      Value<int?> screenWidthPx,
      Value<int?> screenHeightPx,
      Value<double?> screenDensity,
      Value<String?> locale,
      Value<String?> timeZone,
      Value<bool> isPhysicalDevice,
      Value<int?> batteryLevel,
      Value<int?> availableStorageBytes,
      Value<int?> availableMemoryBytes,
      Value<int?> totalMemoryBytes,
      Value<int> rowid,
    });
typedef $$DeviceSnapshotsTableUpdateCompanionBuilder =
    DeviceSnapshotsCompanion Function({
      Value<String> snapshotId,
      Value<int> capturedAtMs,
      Value<String> installationId,
      Value<String> platform,
      Value<String> osName,
      Value<String> osVersion,
      Value<String> manufacturer,
      Value<String> model,
      Value<String?> modelIdentifier,
      Value<String?> deviceName,
      Value<int?> sdkVersion,
      Value<String?> appVersion,
      Value<String?> buildNumber,
      Value<String?> packageIdentifier,
      Value<String?> architecture,
      Value<int?> screenWidthPx,
      Value<int?> screenHeightPx,
      Value<double?> screenDensity,
      Value<String?> locale,
      Value<String?> timeZone,
      Value<bool> isPhysicalDevice,
      Value<int?> batteryLevel,
      Value<int?> availableStorageBytes,
      Value<int?> availableMemoryBytes,
      Value<int?> totalMemoryBytes,
      Value<int> rowid,
    });

final class $$DeviceSnapshotsTableReferences
    extends
        BaseReferences<
          _$DiagnosticDatabase,
          $DeviceSnapshotsTable,
          DeviceSnapshotRow
        > {
  $$DeviceSnapshotsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $DiagnosticIncidentsTable,
    List<DiagnosticIncidentRow>
  >
  _diagnosticIncidentsRefsTable(
    _$DiagnosticDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.diagnosticIncidents,
    aliasName:
        'device_snapshots__snapshot_id__diagnostic_incidents__device_snapshot_id',
  );

  $$DiagnosticIncidentsTableProcessedTableManager get diagnosticIncidentsRefs {
    final manager =
        $$DiagnosticIncidentsTableTableManager(
          $_db,
          $_db.diagnosticIncidents,
        ).filter(
          (f) => f.deviceSnapshotId.snapshotId.sqlEquals(
            $_itemColumn<String>('snapshot_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _diagnosticIncidentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DeviceSnapshotsTableFilterComposer
    extends Composer<_$DiagnosticDatabase, $DeviceSnapshotsTable> {
  $$DeviceSnapshotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get snapshotId => $composableBuilder(
    column: $table.snapshotId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get capturedAtMs => $composableBuilder(
    column: $table.capturedAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get installationId => $composableBuilder(
    column: $table.installationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get osName => $composableBuilder(
    column: $table.osName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get osVersion => $composableBuilder(
    column: $table.osVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelIdentifier => $composableBuilder(
    column: $table.modelIdentifier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sdkVersion => $composableBuilder(
    column: $table.sdkVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get appVersion => $composableBuilder(
    column: $table.appVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get buildNumber => $composableBuilder(
    column: $table.buildNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packageIdentifier => $composableBuilder(
    column: $table.packageIdentifier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get architecture => $composableBuilder(
    column: $table.architecture,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get screenWidthPx => $composableBuilder(
    column: $table.screenWidthPx,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get screenHeightPx => $composableBuilder(
    column: $table.screenHeightPx,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get screenDensity => $composableBuilder(
    column: $table.screenDensity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeZone => $composableBuilder(
    column: $table.timeZone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPhysicalDevice => $composableBuilder(
    column: $table.isPhysicalDevice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batteryLevel => $composableBuilder(
    column: $table.batteryLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get availableStorageBytes => $composableBuilder(
    column: $table.availableStorageBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get availableMemoryBytes => $composableBuilder(
    column: $table.availableMemoryBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalMemoryBytes => $composableBuilder(
    column: $table.totalMemoryBytes,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> diagnosticIncidentsRefs(
    Expression<bool> Function($$DiagnosticIncidentsTableFilterComposer f) f,
  ) {
    final $$DiagnosticIncidentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.snapshotId,
      referencedTable: $db.diagnosticIncidents,
      getReferencedColumn: (t) => t.deviceSnapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticIncidentsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticIncidents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DeviceSnapshotsTableOrderingComposer
    extends Composer<_$DiagnosticDatabase, $DeviceSnapshotsTable> {
  $$DeviceSnapshotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get snapshotId => $composableBuilder(
    column: $table.snapshotId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get capturedAtMs => $composableBuilder(
    column: $table.capturedAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get installationId => $composableBuilder(
    column: $table.installationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get osName => $composableBuilder(
    column: $table.osName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get osVersion => $composableBuilder(
    column: $table.osVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelIdentifier => $composableBuilder(
    column: $table.modelIdentifier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sdkVersion => $composableBuilder(
    column: $table.sdkVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get appVersion => $composableBuilder(
    column: $table.appVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get buildNumber => $composableBuilder(
    column: $table.buildNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packageIdentifier => $composableBuilder(
    column: $table.packageIdentifier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get architecture => $composableBuilder(
    column: $table.architecture,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get screenWidthPx => $composableBuilder(
    column: $table.screenWidthPx,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get screenHeightPx => $composableBuilder(
    column: $table.screenHeightPx,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get screenDensity => $composableBuilder(
    column: $table.screenDensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeZone => $composableBuilder(
    column: $table.timeZone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPhysicalDevice => $composableBuilder(
    column: $table.isPhysicalDevice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batteryLevel => $composableBuilder(
    column: $table.batteryLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get availableStorageBytes => $composableBuilder(
    column: $table.availableStorageBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get availableMemoryBytes => $composableBuilder(
    column: $table.availableMemoryBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalMemoryBytes => $composableBuilder(
    column: $table.totalMemoryBytes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DeviceSnapshotsTableAnnotationComposer
    extends Composer<_$DiagnosticDatabase, $DeviceSnapshotsTable> {
  $$DeviceSnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get snapshotId => $composableBuilder(
    column: $table.snapshotId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get capturedAtMs => $composableBuilder(
    column: $table.capturedAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get installationId => $composableBuilder(
    column: $table.installationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get platform =>
      $composableBuilder(column: $table.platform, builder: (column) => column);

  GeneratedColumn<String> get osName =>
      $composableBuilder(column: $table.osName, builder: (column) => column);

  GeneratedColumn<String> get osVersion =>
      $composableBuilder(column: $table.osVersion, builder: (column) => column);

  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get modelIdentifier => $composableBuilder(
    column: $table.modelIdentifier,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sdkVersion => $composableBuilder(
    column: $table.sdkVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get appVersion => $composableBuilder(
    column: $table.appVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get buildNumber => $composableBuilder(
    column: $table.buildNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packageIdentifier => $composableBuilder(
    column: $table.packageIdentifier,
    builder: (column) => column,
  );

  GeneratedColumn<String> get architecture => $composableBuilder(
    column: $table.architecture,
    builder: (column) => column,
  );

  GeneratedColumn<int> get screenWidthPx => $composableBuilder(
    column: $table.screenWidthPx,
    builder: (column) => column,
  );

  GeneratedColumn<int> get screenHeightPx => $composableBuilder(
    column: $table.screenHeightPx,
    builder: (column) => column,
  );

  GeneratedColumn<double> get screenDensity => $composableBuilder(
    column: $table.screenDensity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get locale =>
      $composableBuilder(column: $table.locale, builder: (column) => column);

  GeneratedColumn<String> get timeZone =>
      $composableBuilder(column: $table.timeZone, builder: (column) => column);

  GeneratedColumn<bool> get isPhysicalDevice => $composableBuilder(
    column: $table.isPhysicalDevice,
    builder: (column) => column,
  );

  GeneratedColumn<int> get batteryLevel => $composableBuilder(
    column: $table.batteryLevel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get availableStorageBytes => $composableBuilder(
    column: $table.availableStorageBytes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get availableMemoryBytes => $composableBuilder(
    column: $table.availableMemoryBytes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalMemoryBytes => $composableBuilder(
    column: $table.totalMemoryBytes,
    builder: (column) => column,
  );

  Expression<T> diagnosticIncidentsRefs<T extends Object>(
    Expression<T> Function($$DiagnosticIncidentsTableAnnotationComposer a) f,
  ) {
    final $$DiagnosticIncidentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.snapshotId,
          referencedTable: $db.diagnosticIncidents,
          getReferencedColumn: (t) => t.deviceSnapshotId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticIncidentsTableAnnotationComposer(
                $db: $db,
                $table: $db.diagnosticIncidents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$DeviceSnapshotsTableTableManager
    extends
        RootTableManager<
          _$DiagnosticDatabase,
          $DeviceSnapshotsTable,
          DeviceSnapshotRow,
          $$DeviceSnapshotsTableFilterComposer,
          $$DeviceSnapshotsTableOrderingComposer,
          $$DeviceSnapshotsTableAnnotationComposer,
          $$DeviceSnapshotsTableCreateCompanionBuilder,
          $$DeviceSnapshotsTableUpdateCompanionBuilder,
          (DeviceSnapshotRow, $$DeviceSnapshotsTableReferences),
          DeviceSnapshotRow,
          PrefetchHooks Function({bool diagnosticIncidentsRefs})
        > {
  $$DeviceSnapshotsTableTableManager(
    _$DiagnosticDatabase db,
    $DeviceSnapshotsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeviceSnapshotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeviceSnapshotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeviceSnapshotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> snapshotId = const Value.absent(),
                Value<int> capturedAtMs = const Value.absent(),
                Value<String> installationId = const Value.absent(),
                Value<String> platform = const Value.absent(),
                Value<String> osName = const Value.absent(),
                Value<String> osVersion = const Value.absent(),
                Value<String> manufacturer = const Value.absent(),
                Value<String> model = const Value.absent(),
                Value<String?> modelIdentifier = const Value.absent(),
                Value<String?> deviceName = const Value.absent(),
                Value<int?> sdkVersion = const Value.absent(),
                Value<String?> appVersion = const Value.absent(),
                Value<String?> buildNumber = const Value.absent(),
                Value<String?> packageIdentifier = const Value.absent(),
                Value<String?> architecture = const Value.absent(),
                Value<int?> screenWidthPx = const Value.absent(),
                Value<int?> screenHeightPx = const Value.absent(),
                Value<double?> screenDensity = const Value.absent(),
                Value<String?> locale = const Value.absent(),
                Value<String?> timeZone = const Value.absent(),
                Value<bool> isPhysicalDevice = const Value.absent(),
                Value<int?> batteryLevel = const Value.absent(),
                Value<int?> availableStorageBytes = const Value.absent(),
                Value<int?> availableMemoryBytes = const Value.absent(),
                Value<int?> totalMemoryBytes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeviceSnapshotsCompanion(
                snapshotId: snapshotId,
                capturedAtMs: capturedAtMs,
                installationId: installationId,
                platform: platform,
                osName: osName,
                osVersion: osVersion,
                manufacturer: manufacturer,
                model: model,
                modelIdentifier: modelIdentifier,
                deviceName: deviceName,
                sdkVersion: sdkVersion,
                appVersion: appVersion,
                buildNumber: buildNumber,
                packageIdentifier: packageIdentifier,
                architecture: architecture,
                screenWidthPx: screenWidthPx,
                screenHeightPx: screenHeightPx,
                screenDensity: screenDensity,
                locale: locale,
                timeZone: timeZone,
                isPhysicalDevice: isPhysicalDevice,
                batteryLevel: batteryLevel,
                availableStorageBytes: availableStorageBytes,
                availableMemoryBytes: availableMemoryBytes,
                totalMemoryBytes: totalMemoryBytes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String snapshotId,
                required int capturedAtMs,
                required String installationId,
                required String platform,
                required String osName,
                required String osVersion,
                required String manufacturer,
                required String model,
                Value<String?> modelIdentifier = const Value.absent(),
                Value<String?> deviceName = const Value.absent(),
                Value<int?> sdkVersion = const Value.absent(),
                Value<String?> appVersion = const Value.absent(),
                Value<String?> buildNumber = const Value.absent(),
                Value<String?> packageIdentifier = const Value.absent(),
                Value<String?> architecture = const Value.absent(),
                Value<int?> screenWidthPx = const Value.absent(),
                Value<int?> screenHeightPx = const Value.absent(),
                Value<double?> screenDensity = const Value.absent(),
                Value<String?> locale = const Value.absent(),
                Value<String?> timeZone = const Value.absent(),
                Value<bool> isPhysicalDevice = const Value.absent(),
                Value<int?> batteryLevel = const Value.absent(),
                Value<int?> availableStorageBytes = const Value.absent(),
                Value<int?> availableMemoryBytes = const Value.absent(),
                Value<int?> totalMemoryBytes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeviceSnapshotsCompanion.insert(
                snapshotId: snapshotId,
                capturedAtMs: capturedAtMs,
                installationId: installationId,
                platform: platform,
                osName: osName,
                osVersion: osVersion,
                manufacturer: manufacturer,
                model: model,
                modelIdentifier: modelIdentifier,
                deviceName: deviceName,
                sdkVersion: sdkVersion,
                appVersion: appVersion,
                buildNumber: buildNumber,
                packageIdentifier: packageIdentifier,
                architecture: architecture,
                screenWidthPx: screenWidthPx,
                screenHeightPx: screenHeightPx,
                screenDensity: screenDensity,
                locale: locale,
                timeZone: timeZone,
                isPhysicalDevice: isPhysicalDevice,
                batteryLevel: batteryLevel,
                availableStorageBytes: availableStorageBytes,
                availableMemoryBytes: availableMemoryBytes,
                totalMemoryBytes: totalMemoryBytes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DeviceSnapshotsTable, DeviceSnapshotRow>(table),
                  $$DeviceSnapshotsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({diagnosticIncidentsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (diagnosticIncidentsRefs) db.diagnosticIncidents,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (diagnosticIncidentsRefs)
                    await $_getPrefetchedDataByColumns<
                      DeviceSnapshotRow,
                      $DeviceSnapshotsTable,
                      DiagnosticIncidentRow,
                      $DiagnosticIncidentsTable
                    >(
                      currentTable: table,
                      referencedTable: $$DeviceSnapshotsTableReferences
                          ._diagnosticIncidentsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DeviceSnapshotsTableReferences(
                            db,
                            table,
                            p0,
                          ).diagnosticIncidentsRefs,
                      currentColumn: 'snapshot_id',
                      referencedColumn: 'device_snapshot_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DeviceSnapshotsTableProcessedTableManager =
    ProcessedTableManager<
      _$DiagnosticDatabase,
      $DeviceSnapshotsTable,
      DeviceSnapshotRow,
      $$DeviceSnapshotsTableFilterComposer,
      $$DeviceSnapshotsTableOrderingComposer,
      $$DeviceSnapshotsTableAnnotationComposer,
      $$DeviceSnapshotsTableCreateCompanionBuilder,
      $$DeviceSnapshotsTableUpdateCompanionBuilder,
      (DeviceSnapshotRow, $$DeviceSnapshotsTableReferences),
      DeviceSnapshotRow,
      PrefetchHooks Function({bool diagnosticIncidentsRefs})
    >;
typedef $$NetworkLogsTableCreateCompanionBuilder =
    NetworkLogsCompanion Function({
      required String logId,
      required String sessionId,
      required int timestampMs,
      required String eventType,
      required String connectionType,
      required bool isConnected,
      required bool hasInternetReachability,
      Value<String> availableTransportsJson,
      Value<int?> reachabilityLatencyMs,
      Value<int> rowid,
    });
typedef $$NetworkLogsTableUpdateCompanionBuilder =
    NetworkLogsCompanion Function({
      Value<String> logId,
      Value<String> sessionId,
      Value<int> timestampMs,
      Value<String> eventType,
      Value<String> connectionType,
      Value<bool> isConnected,
      Value<bool> hasInternetReachability,
      Value<String> availableTransportsJson,
      Value<int?> reachabilityLatencyMs,
      Value<int> rowid,
    });

final class $$NetworkLogsTableReferences
    extends
        BaseReferences<_$DiagnosticDatabase, $NetworkLogsTable, NetworkLogRow> {
  $$NetworkLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DiagnosticSessionsTable _sessionIdTable(_$DiagnosticDatabase db) => db
      .diagnosticSessions
      .createAlias('network_logs__session_id__diagnostic_sessions__session_id');

  $$DiagnosticSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$DiagnosticSessionsTableTableManager(
      $_db,
      $_db.diagnosticSessions,
    ).filter((f) => f.sessionId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $DiagnosticIncidentsTable,
    List<DiagnosticIncidentRow>
  >
  _diagnosticIncidentsRefsTable(_$DiagnosticDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.diagnosticIncidents,
        aliasName:
            'network_logs__log_id__diagnostic_incidents__network_snapshot_id',
      );

  $$DiagnosticIncidentsTableProcessedTableManager get diagnosticIncidentsRefs {
    final manager =
        $$DiagnosticIncidentsTableTableManager(
          $_db,
          $_db.diagnosticIncidents,
        ).filter(
          (f) => f.networkSnapshotId.logId.sqlEquals(
            $_itemColumn<String>('log_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _diagnosticIncidentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$NetworkLogsTableFilterComposer
    extends Composer<_$DiagnosticDatabase, $NetworkLogsTable> {
  $$NetworkLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get logId => $composableBuilder(
    column: $table.logId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get connectionType => $composableBuilder(
    column: $table.connectionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isConnected => $composableBuilder(
    column: $table.isConnected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasInternetReachability => $composableBuilder(
    column: $table.hasInternetReachability,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get availableTransportsJson => $composableBuilder(
    column: $table.availableTransportsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reachabilityLatencyMs => $composableBuilder(
    column: $table.reachabilityLatencyMs,
    builder: (column) => ColumnFilters(column),
  );

  $$DiagnosticSessionsTableFilterComposer get sessionId {
    final $$DiagnosticSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticSessionsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> diagnosticIncidentsRefs(
    Expression<bool> Function($$DiagnosticIncidentsTableFilterComposer f) f,
  ) {
    final $$DiagnosticIncidentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.logId,
      referencedTable: $db.diagnosticIncidents,
      getReferencedColumn: (t) => t.networkSnapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticIncidentsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticIncidents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NetworkLogsTableOrderingComposer
    extends Composer<_$DiagnosticDatabase, $NetworkLogsTable> {
  $$NetworkLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get logId => $composableBuilder(
    column: $table.logId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get connectionType => $composableBuilder(
    column: $table.connectionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isConnected => $composableBuilder(
    column: $table.isConnected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasInternetReachability => $composableBuilder(
    column: $table.hasInternetReachability,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get availableTransportsJson => $composableBuilder(
    column: $table.availableTransportsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reachabilityLatencyMs => $composableBuilder(
    column: $table.reachabilityLatencyMs,
    builder: (column) => ColumnOrderings(column),
  );

  $$DiagnosticSessionsTableOrderingComposer get sessionId {
    final $$DiagnosticSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.diagnosticSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NetworkLogsTableAnnotationComposer
    extends Composer<_$DiagnosticDatabase, $NetworkLogsTable> {
  $$NetworkLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get logId =>
      $composableBuilder(column: $table.logId, builder: (column) => column);

  GeneratedColumn<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<String> get connectionType => $composableBuilder(
    column: $table.connectionType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isConnected => $composableBuilder(
    column: $table.isConnected,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasInternetReachability => $composableBuilder(
    column: $table.hasInternetReachability,
    builder: (column) => column,
  );

  GeneratedColumn<String> get availableTransportsJson => $composableBuilder(
    column: $table.availableTransportsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reachabilityLatencyMs => $composableBuilder(
    column: $table.reachabilityLatencyMs,
    builder: (column) => column,
  );

  $$DiagnosticSessionsTableAnnotationComposer get sessionId {
    final $$DiagnosticSessionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.diagnosticSessions,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticSessionsTableAnnotationComposer(
                $db: $db,
                $table: $db.diagnosticSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> diagnosticIncidentsRefs<T extends Object>(
    Expression<T> Function($$DiagnosticIncidentsTableAnnotationComposer a) f,
  ) {
    final $$DiagnosticIncidentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.logId,
          referencedTable: $db.diagnosticIncidents,
          getReferencedColumn: (t) => t.networkSnapshotId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticIncidentsTableAnnotationComposer(
                $db: $db,
                $table: $db.diagnosticIncidents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$NetworkLogsTableTableManager
    extends
        RootTableManager<
          _$DiagnosticDatabase,
          $NetworkLogsTable,
          NetworkLogRow,
          $$NetworkLogsTableFilterComposer,
          $$NetworkLogsTableOrderingComposer,
          $$NetworkLogsTableAnnotationComposer,
          $$NetworkLogsTableCreateCompanionBuilder,
          $$NetworkLogsTableUpdateCompanionBuilder,
          (NetworkLogRow, $$NetworkLogsTableReferences),
          NetworkLogRow,
          PrefetchHooks Function({bool sessionId, bool diagnosticIncidentsRefs})
        > {
  $$NetworkLogsTableTableManager(
    _$DiagnosticDatabase db,
    $NetworkLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NetworkLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NetworkLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NetworkLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> logId = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<int> timestampMs = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<String> connectionType = const Value.absent(),
                Value<bool> isConnected = const Value.absent(),
                Value<bool> hasInternetReachability = const Value.absent(),
                Value<String> availableTransportsJson = const Value.absent(),
                Value<int?> reachabilityLatencyMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NetworkLogsCompanion(
                logId: logId,
                sessionId: sessionId,
                timestampMs: timestampMs,
                eventType: eventType,
                connectionType: connectionType,
                isConnected: isConnected,
                hasInternetReachability: hasInternetReachability,
                availableTransportsJson: availableTransportsJson,
                reachabilityLatencyMs: reachabilityLatencyMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String logId,
                required String sessionId,
                required int timestampMs,
                required String eventType,
                required String connectionType,
                required bool isConnected,
                required bool hasInternetReachability,
                Value<String> availableTransportsJson = const Value.absent(),
                Value<int?> reachabilityLatencyMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NetworkLogsCompanion.insert(
                logId: logId,
                sessionId: sessionId,
                timestampMs: timestampMs,
                eventType: eventType,
                connectionType: connectionType,
                isConnected: isConnected,
                hasInternetReachability: hasInternetReachability,
                availableTransportsJson: availableTransportsJson,
                reachabilityLatencyMs: reachabilityLatencyMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NetworkLogsTable, NetworkLogRow>(table),
                  $$NetworkLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({sessionId = false, diagnosticIncidentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (diagnosticIncidentsRefs) db.diagnosticIncidents,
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
                        if (sessionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sessionId,
                                    referencedTable:
                                        $$NetworkLogsTableReferences
                                            ._sessionIdTable(db),
                                    referencedColumn:
                                        $$NetworkLogsTableReferences
                                            ._sessionIdTable(db)
                                            .sessionId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (diagnosticIncidentsRefs)
                        await $_getPrefetchedDataByColumns<
                          NetworkLogRow,
                          $NetworkLogsTable,
                          DiagnosticIncidentRow,
                          $DiagnosticIncidentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$NetworkLogsTableReferences
                              ._diagnosticIncidentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$NetworkLogsTableReferences(
                                db,
                                table,
                                p0,
                              ).diagnosticIncidentsRefs,
                          currentColumn: 'log_id',
                          referencedColumn: 'network_snapshot_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$NetworkLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$DiagnosticDatabase,
      $NetworkLogsTable,
      NetworkLogRow,
      $$NetworkLogsTableFilterComposer,
      $$NetworkLogsTableOrderingComposer,
      $$NetworkLogsTableAnnotationComposer,
      $$NetworkLogsTableCreateCompanionBuilder,
      $$NetworkLogsTableUpdateCompanionBuilder,
      (NetworkLogRow, $$NetworkLogsTableReferences),
      NetworkLogRow,
      PrefetchHooks Function({bool sessionId, bool diagnosticIncidentsRefs})
    >;
typedef $$DiagnosticIncidentsTableCreateCompanionBuilder =
    DiagnosticIncidentsCompanion Function({
      required String incidentId,
      required String sessionId,
      required String applicationId,
      required String triggerType,
      required int triggerTimestampMs,
      required int windowStartMs,
      required int windowEndMs,
      required String status,
      required String uploadStatus,
      Value<String?> correlationId,
      Value<String?> route,
      Value<String?> deviceSnapshotId,
      Value<String?> networkSnapshotId,
      Value<String?> bundlePath,
      Value<String?> bundleChecksumSha256,
      Value<int?> bundleSizeBytes,
      Value<int> uploadAttempts,
      Value<String?> lastUploadError,
      Value<int?> uploadedAtMs,
      Value<int> mergedTriggerCount,
      Value<String> metadataJson,
      Value<int> rowid,
    });
typedef $$DiagnosticIncidentsTableUpdateCompanionBuilder =
    DiagnosticIncidentsCompanion Function({
      Value<String> incidentId,
      Value<String> sessionId,
      Value<String> applicationId,
      Value<String> triggerType,
      Value<int> triggerTimestampMs,
      Value<int> windowStartMs,
      Value<int> windowEndMs,
      Value<String> status,
      Value<String> uploadStatus,
      Value<String?> correlationId,
      Value<String?> route,
      Value<String?> deviceSnapshotId,
      Value<String?> networkSnapshotId,
      Value<String?> bundlePath,
      Value<String?> bundleChecksumSha256,
      Value<int?> bundleSizeBytes,
      Value<int> uploadAttempts,
      Value<String?> lastUploadError,
      Value<int?> uploadedAtMs,
      Value<int> mergedTriggerCount,
      Value<String> metadataJson,
      Value<int> rowid,
    });

final class $$DiagnosticIncidentsTableReferences
    extends
        BaseReferences<
          _$DiagnosticDatabase,
          $DiagnosticIncidentsTable,
          DiagnosticIncidentRow
        > {
  $$DiagnosticIncidentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DiagnosticSessionsTable _sessionIdTable(_$DiagnosticDatabase db) =>
      db.diagnosticSessions.createAlias(
        'diagnostic_incidents__session_id__diagnostic_sessions__session_id',
      );

  $$DiagnosticSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$DiagnosticSessionsTableTableManager(
      $_db,
      $_db.diagnosticSessions,
    ).filter((f) => f.sessionId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DeviceSnapshotsTable _deviceSnapshotIdTable(
    _$DiagnosticDatabase db,
  ) => db.deviceSnapshots.createAlias(
    'diagnostic_incidents__device_snapshot_id__device_snapshots__snapshot_id',
  );

  $$DeviceSnapshotsTableProcessedTableManager? get deviceSnapshotId {
    final $_column = $_itemColumn<String>('device_snapshot_id');
    if ($_column == null) return null;
    final manager = $$DeviceSnapshotsTableTableManager(
      $_db,
      $_db.deviceSnapshots,
    ).filter((f) => f.snapshotId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_deviceSnapshotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $NetworkLogsTable _networkSnapshotIdTable(_$DiagnosticDatabase db) =>
      db.networkLogs.createAlias(
        'diagnostic_incidents__network_snapshot_id__network_logs__log_id',
      );

  $$NetworkLogsTableProcessedTableManager? get networkSnapshotId {
    final $_column = $_itemColumn<String>('network_snapshot_id');
    if ($_column == null) return null;
    final manager = $$NetworkLogsTableTableManager(
      $_db,
      $_db.networkLogs,
    ).filter((f) => f.logId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_networkSnapshotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $IncidentEventLinksTable,
    List<IncidentEventLinkRow>
  >
  _incidentEventLinksRefsTable(
    _$DiagnosticDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.incidentEventLinks,
    aliasName:
        'diagnostic_incidents__incident_id__incident_event_links__incident_id',
  );

  $$IncidentEventLinksTableProcessedTableManager get incidentEventLinksRefs {
    final manager =
        $$IncidentEventLinksTableTableManager(
          $_db,
          $_db.incidentEventLinks,
        ).filter(
          (f) => f.incidentId.incidentId.sqlEquals(
            $_itemColumn<String>('incident_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _incidentEventLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RecordingEventsTable, List<RecordingEventRow>>
  _recordingEventsRefsTable(_$DiagnosticDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recordingEvents,
        aliasName:
            'diagnostic_incidents__incident_id__recording_events__incident_id',
      );

  $$RecordingEventsTableProcessedTableManager get recordingEventsRefs {
    final manager =
        $$RecordingEventsTableTableManager($_db, $_db.recordingEvents).filter(
          (f) => f.incidentId.incidentId.sqlEquals(
            $_itemColumn<String>('incident_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _recordingEventsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$UploadQueueTable, List<UploadQueueRow>>
  _uploadQueueRefsTable(_$DiagnosticDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.uploadQueue,
        aliasName:
            'diagnostic_incidents__incident_id__upload_queue__incident_id',
      );

  $$UploadQueueTableProcessedTableManager get uploadQueueRefs {
    final manager = $$UploadQueueTableTableManager($_db, $_db.uploadQueue)
        .filter(
          (f) => f.incidentId.incidentId.sqlEquals(
            $_itemColumn<String>('incident_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(_uploadQueueRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DiagnosticIncidentsTableFilterComposer
    extends Composer<_$DiagnosticDatabase, $DiagnosticIncidentsTable> {
  $$DiagnosticIncidentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get incidentId => $composableBuilder(
    column: $table.incidentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get applicationId => $composableBuilder(
    column: $table.applicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get triggerType => $composableBuilder(
    column: $table.triggerType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get triggerTimestampMs => $composableBuilder(
    column: $table.triggerTimestampMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get windowStartMs => $composableBuilder(
    column: $table.windowStartMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get windowEndMs => $composableBuilder(
    column: $table.windowEndMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get correlationId => $composableBuilder(
    column: $table.correlationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bundlePath => $composableBuilder(
    column: $table.bundlePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bundleChecksumSha256 => $composableBuilder(
    column: $table.bundleChecksumSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bundleSizeBytes => $composableBuilder(
    column: $table.bundleSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get uploadAttempts => $composableBuilder(
    column: $table.uploadAttempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastUploadError => $composableBuilder(
    column: $table.lastUploadError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get uploadedAtMs => $composableBuilder(
    column: $table.uploadedAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mergedTriggerCount => $composableBuilder(
    column: $table.mergedTriggerCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnFilters(column),
  );

  $$DiagnosticSessionsTableFilterComposer get sessionId {
    final $$DiagnosticSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticSessionsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DeviceSnapshotsTableFilterComposer get deviceSnapshotId {
    final $$DeviceSnapshotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deviceSnapshotId,
      referencedTable: $db.deviceSnapshots,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeviceSnapshotsTableFilterComposer(
            $db: $db,
            $table: $db.deviceSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NetworkLogsTableFilterComposer get networkSnapshotId {
    final $$NetworkLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.networkSnapshotId,
      referencedTable: $db.networkLogs,
      getReferencedColumn: (t) => t.logId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NetworkLogsTableFilterComposer(
            $db: $db,
            $table: $db.networkLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> incidentEventLinksRefs(
    Expression<bool> Function($$IncidentEventLinksTableFilterComposer f) f,
  ) {
    final $$IncidentEventLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incidentId,
      referencedTable: $db.incidentEventLinks,
      getReferencedColumn: (t) => t.incidentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IncidentEventLinksTableFilterComposer(
            $db: $db,
            $table: $db.incidentEventLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recordingEventsRefs(
    Expression<bool> Function($$RecordingEventsTableFilterComposer f) f,
  ) {
    final $$RecordingEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incidentId,
      referencedTable: $db.recordingEvents,
      getReferencedColumn: (t) => t.incidentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecordingEventsTableFilterComposer(
            $db: $db,
            $table: $db.recordingEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> uploadQueueRefs(
    Expression<bool> Function($$UploadQueueTableFilterComposer f) f,
  ) {
    final $$UploadQueueTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incidentId,
      referencedTable: $db.uploadQueue,
      getReferencedColumn: (t) => t.incidentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UploadQueueTableFilterComposer(
            $db: $db,
            $table: $db.uploadQueue,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DiagnosticIncidentsTableOrderingComposer
    extends Composer<_$DiagnosticDatabase, $DiagnosticIncidentsTable> {
  $$DiagnosticIncidentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get incidentId => $composableBuilder(
    column: $table.incidentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get applicationId => $composableBuilder(
    column: $table.applicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get triggerType => $composableBuilder(
    column: $table.triggerType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get triggerTimestampMs => $composableBuilder(
    column: $table.triggerTimestampMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get windowStartMs => $composableBuilder(
    column: $table.windowStartMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get windowEndMs => $composableBuilder(
    column: $table.windowEndMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get correlationId => $composableBuilder(
    column: $table.correlationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bundlePath => $composableBuilder(
    column: $table.bundlePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bundleChecksumSha256 => $composableBuilder(
    column: $table.bundleChecksumSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bundleSizeBytes => $composableBuilder(
    column: $table.bundleSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get uploadAttempts => $composableBuilder(
    column: $table.uploadAttempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastUploadError => $composableBuilder(
    column: $table.lastUploadError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get uploadedAtMs => $composableBuilder(
    column: $table.uploadedAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mergedTriggerCount => $composableBuilder(
    column: $table.mergedTriggerCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$DiagnosticSessionsTableOrderingComposer get sessionId {
    final $$DiagnosticSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.diagnosticSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DeviceSnapshotsTableOrderingComposer get deviceSnapshotId {
    final $$DeviceSnapshotsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deviceSnapshotId,
      referencedTable: $db.deviceSnapshots,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeviceSnapshotsTableOrderingComposer(
            $db: $db,
            $table: $db.deviceSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NetworkLogsTableOrderingComposer get networkSnapshotId {
    final $$NetworkLogsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.networkSnapshotId,
      referencedTable: $db.networkLogs,
      getReferencedColumn: (t) => t.logId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NetworkLogsTableOrderingComposer(
            $db: $db,
            $table: $db.networkLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiagnosticIncidentsTableAnnotationComposer
    extends Composer<_$DiagnosticDatabase, $DiagnosticIncidentsTable> {
  $$DiagnosticIncidentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get incidentId => $composableBuilder(
    column: $table.incidentId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get applicationId => $composableBuilder(
    column: $table.applicationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get triggerType => $composableBuilder(
    column: $table.triggerType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get triggerTimestampMs => $composableBuilder(
    column: $table.triggerTimestampMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get windowStartMs => $composableBuilder(
    column: $table.windowStartMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get windowEndMs => $composableBuilder(
    column: $table.windowEndMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get correlationId => $composableBuilder(
    column: $table.correlationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<String> get bundlePath => $composableBuilder(
    column: $table.bundlePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bundleChecksumSha256 => $composableBuilder(
    column: $table.bundleChecksumSha256,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bundleSizeBytes => $composableBuilder(
    column: $table.bundleSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get uploadAttempts => $composableBuilder(
    column: $table.uploadAttempts,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastUploadError => $composableBuilder(
    column: $table.lastUploadError,
    builder: (column) => column,
  );

  GeneratedColumn<int> get uploadedAtMs => $composableBuilder(
    column: $table.uploadedAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mergedTriggerCount => $composableBuilder(
    column: $table.mergedTriggerCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );

  $$DiagnosticSessionsTableAnnotationComposer get sessionId {
    final $$DiagnosticSessionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.diagnosticSessions,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticSessionsTableAnnotationComposer(
                $db: $db,
                $table: $db.diagnosticSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$DeviceSnapshotsTableAnnotationComposer get deviceSnapshotId {
    final $$DeviceSnapshotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deviceSnapshotId,
      referencedTable: $db.deviceSnapshots,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeviceSnapshotsTableAnnotationComposer(
            $db: $db,
            $table: $db.deviceSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NetworkLogsTableAnnotationComposer get networkSnapshotId {
    final $$NetworkLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.networkSnapshotId,
      referencedTable: $db.networkLogs,
      getReferencedColumn: (t) => t.logId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NetworkLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.networkLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> incidentEventLinksRefs<T extends Object>(
    Expression<T> Function($$IncidentEventLinksTableAnnotationComposer a) f,
  ) {
    final $$IncidentEventLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.incidentId,
          referencedTable: $db.incidentEventLinks,
          getReferencedColumn: (t) => t.incidentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$IncidentEventLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.incidentEventLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> recordingEventsRefs<T extends Object>(
    Expression<T> Function($$RecordingEventsTableAnnotationComposer a) f,
  ) {
    final $$RecordingEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incidentId,
      referencedTable: $db.recordingEvents,
      getReferencedColumn: (t) => t.incidentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecordingEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.recordingEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> uploadQueueRefs<T extends Object>(
    Expression<T> Function($$UploadQueueTableAnnotationComposer a) f,
  ) {
    final $$UploadQueueTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incidentId,
      referencedTable: $db.uploadQueue,
      getReferencedColumn: (t) => t.incidentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UploadQueueTableAnnotationComposer(
            $db: $db,
            $table: $db.uploadQueue,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DiagnosticIncidentsTableTableManager
    extends
        RootTableManager<
          _$DiagnosticDatabase,
          $DiagnosticIncidentsTable,
          DiagnosticIncidentRow,
          $$DiagnosticIncidentsTableFilterComposer,
          $$DiagnosticIncidentsTableOrderingComposer,
          $$DiagnosticIncidentsTableAnnotationComposer,
          $$DiagnosticIncidentsTableCreateCompanionBuilder,
          $$DiagnosticIncidentsTableUpdateCompanionBuilder,
          (DiagnosticIncidentRow, $$DiagnosticIncidentsTableReferences),
          DiagnosticIncidentRow,
          PrefetchHooks Function({
            bool sessionId,
            bool deviceSnapshotId,
            bool networkSnapshotId,
            bool incidentEventLinksRefs,
            bool recordingEventsRefs,
            bool uploadQueueRefs,
          })
        > {
  $$DiagnosticIncidentsTableTableManager(
    _$DiagnosticDatabase db,
    $DiagnosticIncidentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiagnosticIncidentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiagnosticIncidentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DiagnosticIncidentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> incidentId = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> applicationId = const Value.absent(),
                Value<String> triggerType = const Value.absent(),
                Value<int> triggerTimestampMs = const Value.absent(),
                Value<int> windowStartMs = const Value.absent(),
                Value<int> windowEndMs = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> uploadStatus = const Value.absent(),
                Value<String?> correlationId = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<String?> deviceSnapshotId = const Value.absent(),
                Value<String?> networkSnapshotId = const Value.absent(),
                Value<String?> bundlePath = const Value.absent(),
                Value<String?> bundleChecksumSha256 = const Value.absent(),
                Value<int?> bundleSizeBytes = const Value.absent(),
                Value<int> uploadAttempts = const Value.absent(),
                Value<String?> lastUploadError = const Value.absent(),
                Value<int?> uploadedAtMs = const Value.absent(),
                Value<int> mergedTriggerCount = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiagnosticIncidentsCompanion(
                incidentId: incidentId,
                sessionId: sessionId,
                applicationId: applicationId,
                triggerType: triggerType,
                triggerTimestampMs: triggerTimestampMs,
                windowStartMs: windowStartMs,
                windowEndMs: windowEndMs,
                status: status,
                uploadStatus: uploadStatus,
                correlationId: correlationId,
                route: route,
                deviceSnapshotId: deviceSnapshotId,
                networkSnapshotId: networkSnapshotId,
                bundlePath: bundlePath,
                bundleChecksumSha256: bundleChecksumSha256,
                bundleSizeBytes: bundleSizeBytes,
                uploadAttempts: uploadAttempts,
                lastUploadError: lastUploadError,
                uploadedAtMs: uploadedAtMs,
                mergedTriggerCount: mergedTriggerCount,
                metadataJson: metadataJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String incidentId,
                required String sessionId,
                required String applicationId,
                required String triggerType,
                required int triggerTimestampMs,
                required int windowStartMs,
                required int windowEndMs,
                required String status,
                required String uploadStatus,
                Value<String?> correlationId = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<String?> deviceSnapshotId = const Value.absent(),
                Value<String?> networkSnapshotId = const Value.absent(),
                Value<String?> bundlePath = const Value.absent(),
                Value<String?> bundleChecksumSha256 = const Value.absent(),
                Value<int?> bundleSizeBytes = const Value.absent(),
                Value<int> uploadAttempts = const Value.absent(),
                Value<String?> lastUploadError = const Value.absent(),
                Value<int?> uploadedAtMs = const Value.absent(),
                Value<int> mergedTriggerCount = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiagnosticIncidentsCompanion.insert(
                incidentId: incidentId,
                sessionId: sessionId,
                applicationId: applicationId,
                triggerType: triggerType,
                triggerTimestampMs: triggerTimestampMs,
                windowStartMs: windowStartMs,
                windowEndMs: windowEndMs,
                status: status,
                uploadStatus: uploadStatus,
                correlationId: correlationId,
                route: route,
                deviceSnapshotId: deviceSnapshotId,
                networkSnapshotId: networkSnapshotId,
                bundlePath: bundlePath,
                bundleChecksumSha256: bundleChecksumSha256,
                bundleSizeBytes: bundleSizeBytes,
                uploadAttempts: uploadAttempts,
                lastUploadError: lastUploadError,
                uploadedAtMs: uploadedAtMs,
                mergedTriggerCount: mergedTriggerCount,
                metadataJson: metadataJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DiagnosticIncidentsTable, DiagnosticIncidentRow>(
                    table,
                  ),
                  $$DiagnosticIncidentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sessionId = false,
                deviceSnapshotId = false,
                networkSnapshotId = false,
                incidentEventLinksRefs = false,
                recordingEventsRefs = false,
                uploadQueueRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (incidentEventLinksRefs) db.incidentEventLinks,
                    if (recordingEventsRefs) db.recordingEvents,
                    if (uploadQueueRefs) db.uploadQueue,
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
                        if (sessionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sessionId,
                                    referencedTable:
                                        $$DiagnosticIncidentsTableReferences
                                            ._sessionIdTable(db),
                                    referencedColumn:
                                        $$DiagnosticIncidentsTableReferences
                                            ._sessionIdTable(db)
                                            .sessionId,
                                  )
                                  as T;
                        }
                        if (deviceSnapshotId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.deviceSnapshotId,
                                    referencedTable:
                                        $$DiagnosticIncidentsTableReferences
                                            ._deviceSnapshotIdTable(db),
                                    referencedColumn:
                                        $$DiagnosticIncidentsTableReferences
                                            ._deviceSnapshotIdTable(db)
                                            .snapshotId,
                                  )
                                  as T;
                        }
                        if (networkSnapshotId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.networkSnapshotId,
                                    referencedTable:
                                        $$DiagnosticIncidentsTableReferences
                                            ._networkSnapshotIdTable(db),
                                    referencedColumn:
                                        $$DiagnosticIncidentsTableReferences
                                            ._networkSnapshotIdTable(db)
                                            .logId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (incidentEventLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          DiagnosticIncidentRow,
                          $DiagnosticIncidentsTable,
                          IncidentEventLinkRow,
                          $IncidentEventLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$DiagnosticIncidentsTableReferences
                              ._incidentEventLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DiagnosticIncidentsTableReferences(
                                db,
                                table,
                                p0,
                              ).incidentEventLinksRefs,
                          currentColumn: 'incident_id',
                          referencedColumn: 'incident_id',
                          typedResults: items,
                        ),
                      if (recordingEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          DiagnosticIncidentRow,
                          $DiagnosticIncidentsTable,
                          RecordingEventRow,
                          $RecordingEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DiagnosticIncidentsTableReferences
                              ._recordingEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DiagnosticIncidentsTableReferences(
                                db,
                                table,
                                p0,
                              ).recordingEventsRefs,
                          currentColumn: 'incident_id',
                          referencedColumn: 'incident_id',
                          typedResults: items,
                        ),
                      if (uploadQueueRefs)
                        await $_getPrefetchedDataByColumns<
                          DiagnosticIncidentRow,
                          $DiagnosticIncidentsTable,
                          UploadQueueRow,
                          $UploadQueueTable
                        >(
                          currentTable: table,
                          referencedTable: $$DiagnosticIncidentsTableReferences
                              ._uploadQueueRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DiagnosticIncidentsTableReferences(
                                db,
                                table,
                                p0,
                              ).uploadQueueRefs,
                          currentColumn: 'incident_id',
                          referencedColumn: 'incident_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DiagnosticIncidentsTableProcessedTableManager =
    ProcessedTableManager<
      _$DiagnosticDatabase,
      $DiagnosticIncidentsTable,
      DiagnosticIncidentRow,
      $$DiagnosticIncidentsTableFilterComposer,
      $$DiagnosticIncidentsTableOrderingComposer,
      $$DiagnosticIncidentsTableAnnotationComposer,
      $$DiagnosticIncidentsTableCreateCompanionBuilder,
      $$DiagnosticIncidentsTableUpdateCompanionBuilder,
      (DiagnosticIncidentRow, $$DiagnosticIncidentsTableReferences),
      DiagnosticIncidentRow,
      PrefetchHooks Function({
        bool sessionId,
        bool deviceSnapshotId,
        bool networkSnapshotId,
        bool incidentEventLinksRefs,
        bool recordingEventsRefs,
        bool uploadQueueRefs,
      })
    >;
typedef $$IncidentEventLinksTableCreateCompanionBuilder =
    IncidentEventLinksCompanion Function({
      required String incidentId,
      required String eventId,
      required int linkedAtMs,
      Value<int> rowid,
    });
typedef $$IncidentEventLinksTableUpdateCompanionBuilder =
    IncidentEventLinksCompanion Function({
      Value<String> incidentId,
      Value<String> eventId,
      Value<int> linkedAtMs,
      Value<int> rowid,
    });

final class $$IncidentEventLinksTableReferences
    extends
        BaseReferences<
          _$DiagnosticDatabase,
          $IncidentEventLinksTable,
          IncidentEventLinkRow
        > {
  $$IncidentEventLinksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DiagnosticIncidentsTable _incidentIdTable(_$DiagnosticDatabase db) =>
      db.diagnosticIncidents.createAlias(
        'incident_event_links__incident_id__diagnostic_incidents__incident_id',
      );

  $$DiagnosticIncidentsTableProcessedTableManager get incidentId {
    final $_column = $_itemColumn<String>('incident_id')!;

    final manager = $$DiagnosticIncidentsTableTableManager(
      $_db,
      $_db.diagnosticIncidents,
    ).filter((f) => f.incidentId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_incidentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DiagnosticEventsTable _eventIdTable(_$DiagnosticDatabase db) =>
      db.diagnosticEvents.createAlias(
        'incident_event_links__event_id__diagnostic_events__event_id',
      );

  $$DiagnosticEventsTableProcessedTableManager get eventId {
    final $_column = $_itemColumn<String>('event_id')!;

    final manager = $$DiagnosticEventsTableTableManager(
      $_db,
      $_db.diagnosticEvents,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_eventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$IncidentEventLinksTableFilterComposer
    extends Composer<_$DiagnosticDatabase, $IncidentEventLinksTable> {
  $$IncidentEventLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get linkedAtMs => $composableBuilder(
    column: $table.linkedAtMs,
    builder: (column) => ColumnFilters(column),
  );

  $$DiagnosticIncidentsTableFilterComposer get incidentId {
    final $$DiagnosticIncidentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incidentId,
      referencedTable: $db.diagnosticIncidents,
      getReferencedColumn: (t) => t.incidentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticIncidentsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticIncidents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DiagnosticEventsTableFilterComposer get eventId {
    final $$DiagnosticEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.diagnosticEvents,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticEventsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IncidentEventLinksTableOrderingComposer
    extends Composer<_$DiagnosticDatabase, $IncidentEventLinksTable> {
  $$IncidentEventLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get linkedAtMs => $composableBuilder(
    column: $table.linkedAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  $$DiagnosticIncidentsTableOrderingComposer get incidentId {
    final $$DiagnosticIncidentsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.incidentId,
          referencedTable: $db.diagnosticIncidents,
          getReferencedColumn: (t) => t.incidentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticIncidentsTableOrderingComposer(
                $db: $db,
                $table: $db.diagnosticIncidents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$DiagnosticEventsTableOrderingComposer get eventId {
    final $$DiagnosticEventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.diagnosticEvents,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticEventsTableOrderingComposer(
            $db: $db,
            $table: $db.diagnosticEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IncidentEventLinksTableAnnotationComposer
    extends Composer<_$DiagnosticDatabase, $IncidentEventLinksTable> {
  $$IncidentEventLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get linkedAtMs => $composableBuilder(
    column: $table.linkedAtMs,
    builder: (column) => column,
  );

  $$DiagnosticIncidentsTableAnnotationComposer get incidentId {
    final $$DiagnosticIncidentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.incidentId,
          referencedTable: $db.diagnosticIncidents,
          getReferencedColumn: (t) => t.incidentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticIncidentsTableAnnotationComposer(
                $db: $db,
                $table: $db.diagnosticIncidents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$DiagnosticEventsTableAnnotationComposer get eventId {
    final $$DiagnosticEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.diagnosticEvents,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.diagnosticEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IncidentEventLinksTableTableManager
    extends
        RootTableManager<
          _$DiagnosticDatabase,
          $IncidentEventLinksTable,
          IncidentEventLinkRow,
          $$IncidentEventLinksTableFilterComposer,
          $$IncidentEventLinksTableOrderingComposer,
          $$IncidentEventLinksTableAnnotationComposer,
          $$IncidentEventLinksTableCreateCompanionBuilder,
          $$IncidentEventLinksTableUpdateCompanionBuilder,
          (IncidentEventLinkRow, $$IncidentEventLinksTableReferences),
          IncidentEventLinkRow,
          PrefetchHooks Function({bool incidentId, bool eventId})
        > {
  $$IncidentEventLinksTableTableManager(
    _$DiagnosticDatabase db,
    $IncidentEventLinksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IncidentEventLinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IncidentEventLinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IncidentEventLinksTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> incidentId = const Value.absent(),
                Value<String> eventId = const Value.absent(),
                Value<int> linkedAtMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IncidentEventLinksCompanion(
                incidentId: incidentId,
                eventId: eventId,
                linkedAtMs: linkedAtMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String incidentId,
                required String eventId,
                required int linkedAtMs,
                Value<int> rowid = const Value.absent(),
              }) => IncidentEventLinksCompanion.insert(
                incidentId: incidentId,
                eventId: eventId,
                linkedAtMs: linkedAtMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$IncidentEventLinksTable, IncidentEventLinkRow>(
                    table,
                  ),
                  $$IncidentEventLinksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({incidentId = false, eventId = false}) {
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
                    if (incidentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.incidentId,
                                referencedTable:
                                    $$IncidentEventLinksTableReferences
                                        ._incidentIdTable(db),
                                referencedColumn:
                                    $$IncidentEventLinksTableReferences
                                        ._incidentIdTable(db)
                                        .incidentId,
                              )
                              as T;
                    }
                    if (eventId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.eventId,
                                referencedTable:
                                    $$IncidentEventLinksTableReferences
                                        ._eventIdTable(db),
                                referencedColumn:
                                    $$IncidentEventLinksTableReferences
                                        ._eventIdTable(db)
                                        .eventId,
                              )
                              as T;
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

typedef $$IncidentEventLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$DiagnosticDatabase,
      $IncidentEventLinksTable,
      IncidentEventLinkRow,
      $$IncidentEventLinksTableFilterComposer,
      $$IncidentEventLinksTableOrderingComposer,
      $$IncidentEventLinksTableAnnotationComposer,
      $$IncidentEventLinksTableCreateCompanionBuilder,
      $$IncidentEventLinksTableUpdateCompanionBuilder,
      (IncidentEventLinkRow, $$IncidentEventLinksTableReferences),
      IncidentEventLinkRow,
      PrefetchHooks Function({bool incidentId, bool eventId})
    >;
typedef $$ApiLogsTableCreateCompanionBuilder =
    ApiLogsCompanion Function({
      required String logId,
      required String requestId,
      required String sessionId,
      required String method,
      required String endpoint,
      required int requestTimestampMs,
      Value<int?> responseTimestampMs,
      Value<int?> durationMs,
      Value<int?> statusCode,
      Value<String?> requestHeadersJson,
      Value<String?> responseHeadersJson,
      Value<String?> requestBody,
      Value<String?> responseBody,
      Value<int?> requestSizeBytes,
      Value<int?> responseSizeBytes,
      Value<String?> errorType,
      Value<String?> errorMessage,
      Value<bool> isCancelled,
      Value<bool> isTimeout,
      Value<bool> isNetworkError,
      Value<String?> route,
      Value<int> rowid,
    });
typedef $$ApiLogsTableUpdateCompanionBuilder =
    ApiLogsCompanion Function({
      Value<String> logId,
      Value<String> requestId,
      Value<String> sessionId,
      Value<String> method,
      Value<String> endpoint,
      Value<int> requestTimestampMs,
      Value<int?> responseTimestampMs,
      Value<int?> durationMs,
      Value<int?> statusCode,
      Value<String?> requestHeadersJson,
      Value<String?> responseHeadersJson,
      Value<String?> requestBody,
      Value<String?> responseBody,
      Value<int?> requestSizeBytes,
      Value<int?> responseSizeBytes,
      Value<String?> errorType,
      Value<String?> errorMessage,
      Value<bool> isCancelled,
      Value<bool> isTimeout,
      Value<bool> isNetworkError,
      Value<String?> route,
      Value<int> rowid,
    });

final class $$ApiLogsTableReferences
    extends BaseReferences<_$DiagnosticDatabase, $ApiLogsTable, ApiLogRow> {
  $$ApiLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DiagnosticSessionsTable _sessionIdTable(_$DiagnosticDatabase db) => db
      .diagnosticSessions
      .createAlias('api_logs__session_id__diagnostic_sessions__session_id');

  $$DiagnosticSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$DiagnosticSessionsTableTableManager(
      $_db,
      $_db.diagnosticSessions,
    ).filter((f) => f.sessionId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ApiLogsTableFilterComposer
    extends Composer<_$DiagnosticDatabase, $ApiLogsTable> {
  $$ApiLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get logId => $composableBuilder(
    column: $table.logId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestId => $composableBuilder(
    column: $table.requestId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endpoint => $composableBuilder(
    column: $table.endpoint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get requestTimestampMs => $composableBuilder(
    column: $table.requestTimestampMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get responseTimestampMs => $composableBuilder(
    column: $table.responseTimestampMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get statusCode => $composableBuilder(
    column: $table.statusCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestHeadersJson => $composableBuilder(
    column: $table.requestHeadersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get responseHeadersJson => $composableBuilder(
    column: $table.responseHeadersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestBody => $composableBuilder(
    column: $table.requestBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get responseBody => $composableBuilder(
    column: $table.responseBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get requestSizeBytes => $composableBuilder(
    column: $table.requestSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get responseSizeBytes => $composableBuilder(
    column: $table.responseSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorType => $composableBuilder(
    column: $table.errorType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCancelled => $composableBuilder(
    column: $table.isCancelled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isTimeout => $composableBuilder(
    column: $table.isTimeout,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isNetworkError => $composableBuilder(
    column: $table.isNetworkError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  $$DiagnosticSessionsTableFilterComposer get sessionId {
    final $$DiagnosticSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticSessionsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ApiLogsTableOrderingComposer
    extends Composer<_$DiagnosticDatabase, $ApiLogsTable> {
  $$ApiLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get logId => $composableBuilder(
    column: $table.logId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestId => $composableBuilder(
    column: $table.requestId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endpoint => $composableBuilder(
    column: $table.endpoint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get requestTimestampMs => $composableBuilder(
    column: $table.requestTimestampMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get responseTimestampMs => $composableBuilder(
    column: $table.responseTimestampMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get statusCode => $composableBuilder(
    column: $table.statusCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestHeadersJson => $composableBuilder(
    column: $table.requestHeadersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get responseHeadersJson => $composableBuilder(
    column: $table.responseHeadersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestBody => $composableBuilder(
    column: $table.requestBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get responseBody => $composableBuilder(
    column: $table.responseBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get requestSizeBytes => $composableBuilder(
    column: $table.requestSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get responseSizeBytes => $composableBuilder(
    column: $table.responseSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorType => $composableBuilder(
    column: $table.errorType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCancelled => $composableBuilder(
    column: $table.isCancelled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isTimeout => $composableBuilder(
    column: $table.isTimeout,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isNetworkError => $composableBuilder(
    column: $table.isNetworkError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  $$DiagnosticSessionsTableOrderingComposer get sessionId {
    final $$DiagnosticSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.diagnosticSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ApiLogsTableAnnotationComposer
    extends Composer<_$DiagnosticDatabase, $ApiLogsTable> {
  $$ApiLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get logId =>
      $composableBuilder(column: $table.logId, builder: (column) => column);

  GeneratedColumn<String> get requestId =>
      $composableBuilder(column: $table.requestId, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get endpoint =>
      $composableBuilder(column: $table.endpoint, builder: (column) => column);

  GeneratedColumn<int> get requestTimestampMs => $composableBuilder(
    column: $table.requestTimestampMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get responseTimestampMs => $composableBuilder(
    column: $table.responseTimestampMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get statusCode => $composableBuilder(
    column: $table.statusCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get requestHeadersJson => $composableBuilder(
    column: $table.requestHeadersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get responseHeadersJson => $composableBuilder(
    column: $table.responseHeadersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get requestBody => $composableBuilder(
    column: $table.requestBody,
    builder: (column) => column,
  );

  GeneratedColumn<String> get responseBody => $composableBuilder(
    column: $table.responseBody,
    builder: (column) => column,
  );

  GeneratedColumn<int> get requestSizeBytes => $composableBuilder(
    column: $table.requestSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get responseSizeBytes => $composableBuilder(
    column: $table.responseSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorType =>
      $composableBuilder(column: $table.errorType, builder: (column) => column);

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCancelled => $composableBuilder(
    column: $table.isCancelled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isTimeout =>
      $composableBuilder(column: $table.isTimeout, builder: (column) => column);

  GeneratedColumn<bool> get isNetworkError => $composableBuilder(
    column: $table.isNetworkError,
    builder: (column) => column,
  );

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  $$DiagnosticSessionsTableAnnotationComposer get sessionId {
    final $$DiagnosticSessionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.diagnosticSessions,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticSessionsTableAnnotationComposer(
                $db: $db,
                $table: $db.diagnosticSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ApiLogsTableTableManager
    extends
        RootTableManager<
          _$DiagnosticDatabase,
          $ApiLogsTable,
          ApiLogRow,
          $$ApiLogsTableFilterComposer,
          $$ApiLogsTableOrderingComposer,
          $$ApiLogsTableAnnotationComposer,
          $$ApiLogsTableCreateCompanionBuilder,
          $$ApiLogsTableUpdateCompanionBuilder,
          (ApiLogRow, $$ApiLogsTableReferences),
          ApiLogRow,
          PrefetchHooks Function({bool sessionId})
        > {
  $$ApiLogsTableTableManager(_$DiagnosticDatabase db, $ApiLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ApiLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ApiLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ApiLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> logId = const Value.absent(),
                Value<String> requestId = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String> endpoint = const Value.absent(),
                Value<int> requestTimestampMs = const Value.absent(),
                Value<int?> responseTimestampMs = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<int?> statusCode = const Value.absent(),
                Value<String?> requestHeadersJson = const Value.absent(),
                Value<String?> responseHeadersJson = const Value.absent(),
                Value<String?> requestBody = const Value.absent(),
                Value<String?> responseBody = const Value.absent(),
                Value<int?> requestSizeBytes = const Value.absent(),
                Value<int?> responseSizeBytes = const Value.absent(),
                Value<String?> errorType = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<bool> isCancelled = const Value.absent(),
                Value<bool> isTimeout = const Value.absent(),
                Value<bool> isNetworkError = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ApiLogsCompanion(
                logId: logId,
                requestId: requestId,
                sessionId: sessionId,
                method: method,
                endpoint: endpoint,
                requestTimestampMs: requestTimestampMs,
                responseTimestampMs: responseTimestampMs,
                durationMs: durationMs,
                statusCode: statusCode,
                requestHeadersJson: requestHeadersJson,
                responseHeadersJson: responseHeadersJson,
                requestBody: requestBody,
                responseBody: responseBody,
                requestSizeBytes: requestSizeBytes,
                responseSizeBytes: responseSizeBytes,
                errorType: errorType,
                errorMessage: errorMessage,
                isCancelled: isCancelled,
                isTimeout: isTimeout,
                isNetworkError: isNetworkError,
                route: route,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String logId,
                required String requestId,
                required String sessionId,
                required String method,
                required String endpoint,
                required int requestTimestampMs,
                Value<int?> responseTimestampMs = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<int?> statusCode = const Value.absent(),
                Value<String?> requestHeadersJson = const Value.absent(),
                Value<String?> responseHeadersJson = const Value.absent(),
                Value<String?> requestBody = const Value.absent(),
                Value<String?> responseBody = const Value.absent(),
                Value<int?> requestSizeBytes = const Value.absent(),
                Value<int?> responseSizeBytes = const Value.absent(),
                Value<String?> errorType = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<bool> isCancelled = const Value.absent(),
                Value<bool> isTimeout = const Value.absent(),
                Value<bool> isNetworkError = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ApiLogsCompanion.insert(
                logId: logId,
                requestId: requestId,
                sessionId: sessionId,
                method: method,
                endpoint: endpoint,
                requestTimestampMs: requestTimestampMs,
                responseTimestampMs: responseTimestampMs,
                durationMs: durationMs,
                statusCode: statusCode,
                requestHeadersJson: requestHeadersJson,
                responseHeadersJson: responseHeadersJson,
                requestBody: requestBody,
                responseBody: responseBody,
                requestSizeBytes: requestSizeBytes,
                responseSizeBytes: responseSizeBytes,
                errorType: errorType,
                errorMessage: errorMessage,
                isCancelled: isCancelled,
                isTimeout: isTimeout,
                isNetworkError: isNetworkError,
                route: route,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ApiLogsTable, ApiLogRow>(table),
                  $$ApiLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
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
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$ApiLogsTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn: $$ApiLogsTableReferences
                                    ._sessionIdTable(db)
                                    .sessionId,
                              )
                              as T;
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

typedef $$ApiLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$DiagnosticDatabase,
      $ApiLogsTable,
      ApiLogRow,
      $$ApiLogsTableFilterComposer,
      $$ApiLogsTableOrderingComposer,
      $$ApiLogsTableAnnotationComposer,
      $$ApiLogsTableCreateCompanionBuilder,
      $$ApiLogsTableUpdateCompanionBuilder,
      (ApiLogRow, $$ApiLogsTableReferences),
      ApiLogRow,
      PrefetchHooks Function({bool sessionId})
    >;
typedef $$ErrorLogsTableCreateCompanionBuilder =
    ErrorLogsCompanion Function({
      required String errorId,
      required String sessionId,
      required int timestampMs,
      required String sourceType,
      required String errorType,
      required String message,
      Value<String?> stackTrace,
      Value<String?> source,
      Value<String?> route,
      Value<bool> isFatal,
      Value<String> metadataJson,
      Value<int> rowid,
    });
typedef $$ErrorLogsTableUpdateCompanionBuilder =
    ErrorLogsCompanion Function({
      Value<String> errorId,
      Value<String> sessionId,
      Value<int> timestampMs,
      Value<String> sourceType,
      Value<String> errorType,
      Value<String> message,
      Value<String?> stackTrace,
      Value<String?> source,
      Value<String?> route,
      Value<bool> isFatal,
      Value<String> metadataJson,
      Value<int> rowid,
    });

final class $$ErrorLogsTableReferences
    extends BaseReferences<_$DiagnosticDatabase, $ErrorLogsTable, ErrorLogRow> {
  $$ErrorLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DiagnosticSessionsTable _sessionIdTable(_$DiagnosticDatabase db) => db
      .diagnosticSessions
      .createAlias('error_logs__session_id__diagnostic_sessions__session_id');

  $$DiagnosticSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$DiagnosticSessionsTableTableManager(
      $_db,
      $_db.diagnosticSessions,
    ).filter((f) => f.sessionId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ErrorLogsTableFilterComposer
    extends Composer<_$DiagnosticDatabase, $ErrorLogsTable> {
  $$ErrorLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get errorId => $composableBuilder(
    column: $table.errorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorType => $composableBuilder(
    column: $table.errorType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stackTrace => $composableBuilder(
    column: $table.stackTrace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFatal => $composableBuilder(
    column: $table.isFatal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnFilters(column),
  );

  $$DiagnosticSessionsTableFilterComposer get sessionId {
    final $$DiagnosticSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticSessionsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ErrorLogsTableOrderingComposer
    extends Composer<_$DiagnosticDatabase, $ErrorLogsTable> {
  $$ErrorLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get errorId => $composableBuilder(
    column: $table.errorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorType => $composableBuilder(
    column: $table.errorType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stackTrace => $composableBuilder(
    column: $table.stackTrace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFatal => $composableBuilder(
    column: $table.isFatal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$DiagnosticSessionsTableOrderingComposer get sessionId {
    final $$DiagnosticSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.diagnosticSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ErrorLogsTableAnnotationComposer
    extends Composer<_$DiagnosticDatabase, $ErrorLogsTable> {
  $$ErrorLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get errorId =>
      $composableBuilder(column: $table.errorId, builder: (column) => column);

  GeneratedColumn<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorType =>
      $composableBuilder(column: $table.errorType, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<String> get stackTrace => $composableBuilder(
    column: $table.stackTrace,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<bool> get isFatal =>
      $composableBuilder(column: $table.isFatal, builder: (column) => column);

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );

  $$DiagnosticSessionsTableAnnotationComposer get sessionId {
    final $$DiagnosticSessionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.diagnosticSessions,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticSessionsTableAnnotationComposer(
                $db: $db,
                $table: $db.diagnosticSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ErrorLogsTableTableManager
    extends
        RootTableManager<
          _$DiagnosticDatabase,
          $ErrorLogsTable,
          ErrorLogRow,
          $$ErrorLogsTableFilterComposer,
          $$ErrorLogsTableOrderingComposer,
          $$ErrorLogsTableAnnotationComposer,
          $$ErrorLogsTableCreateCompanionBuilder,
          $$ErrorLogsTableUpdateCompanionBuilder,
          (ErrorLogRow, $$ErrorLogsTableReferences),
          ErrorLogRow,
          PrefetchHooks Function({bool sessionId})
        > {
  $$ErrorLogsTableTableManager(_$DiagnosticDatabase db, $ErrorLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ErrorLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ErrorLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ErrorLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> errorId = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<int> timestampMs = const Value.absent(),
                Value<String> sourceType = const Value.absent(),
                Value<String> errorType = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<String?> stackTrace = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<bool> isFatal = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ErrorLogsCompanion(
                errorId: errorId,
                sessionId: sessionId,
                timestampMs: timestampMs,
                sourceType: sourceType,
                errorType: errorType,
                message: message,
                stackTrace: stackTrace,
                source: source,
                route: route,
                isFatal: isFatal,
                metadataJson: metadataJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String errorId,
                required String sessionId,
                required int timestampMs,
                required String sourceType,
                required String errorType,
                required String message,
                Value<String?> stackTrace = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<bool> isFatal = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ErrorLogsCompanion.insert(
                errorId: errorId,
                sessionId: sessionId,
                timestampMs: timestampMs,
                sourceType: sourceType,
                errorType: errorType,
                message: message,
                stackTrace: stackTrace,
                source: source,
                route: route,
                isFatal: isFatal,
                metadataJson: metadataJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ErrorLogsTable, ErrorLogRow>(table),
                  $$ErrorLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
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
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$ErrorLogsTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn: $$ErrorLogsTableReferences
                                    ._sessionIdTable(db)
                                    .sessionId,
                              )
                              as T;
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

typedef $$ErrorLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$DiagnosticDatabase,
      $ErrorLogsTable,
      ErrorLogRow,
      $$ErrorLogsTableFilterComposer,
      $$ErrorLogsTableOrderingComposer,
      $$ErrorLogsTableAnnotationComposer,
      $$ErrorLogsTableCreateCompanionBuilder,
      $$ErrorLogsTableUpdateCompanionBuilder,
      (ErrorLogRow, $$ErrorLogsTableReferences),
      ErrorLogRow,
      PrefetchHooks Function({bool sessionId})
    >;
typedef $$RecordingEventsTableCreateCompanionBuilder =
    RecordingEventsCompanion Function({
      required String recordingEventId,
      required String recordingSessionId,
      required String sessionId,
      required String eventType,
      required int timestampMs,
      required String platform,
      Value<String?> route,
      Value<String?> incidentId,
      Value<int?> durationSeconds,
      Value<String?> detectionMethod,
      Value<String> metadataJson,
      Value<int> rowid,
    });
typedef $$RecordingEventsTableUpdateCompanionBuilder =
    RecordingEventsCompanion Function({
      Value<String> recordingEventId,
      Value<String> recordingSessionId,
      Value<String> sessionId,
      Value<String> eventType,
      Value<int> timestampMs,
      Value<String> platform,
      Value<String?> route,
      Value<String?> incidentId,
      Value<int?> durationSeconds,
      Value<String?> detectionMethod,
      Value<String> metadataJson,
      Value<int> rowid,
    });

final class $$RecordingEventsTableReferences
    extends
        BaseReferences<
          _$DiagnosticDatabase,
          $RecordingEventsTable,
          RecordingEventRow
        > {
  $$RecordingEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DiagnosticSessionsTable _sessionIdTable(_$DiagnosticDatabase db) =>
      db.diagnosticSessions.createAlias(
        'recording_events__session_id__diagnostic_sessions__session_id',
      );

  $$DiagnosticSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$DiagnosticSessionsTableTableManager(
      $_db,
      $_db.diagnosticSessions,
    ).filter((f) => f.sessionId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DiagnosticIncidentsTable _incidentIdTable(_$DiagnosticDatabase db) =>
      db.diagnosticIncidents.createAlias(
        'recording_events__incident_id__diagnostic_incidents__incident_id',
      );

  $$DiagnosticIncidentsTableProcessedTableManager? get incidentId {
    final $_column = $_itemColumn<String>('incident_id');
    if ($_column == null) return null;
    final manager = $$DiagnosticIncidentsTableTableManager(
      $_db,
      $_db.diagnosticIncidents,
    ).filter((f) => f.incidentId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_incidentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecordingEventsTableFilterComposer
    extends Composer<_$DiagnosticDatabase, $RecordingEventsTable> {
  $$RecordingEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get recordingEventId => $composableBuilder(
    column: $table.recordingEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordingSessionId => $composableBuilder(
    column: $table.recordingSessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detectionMethod => $composableBuilder(
    column: $table.detectionMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnFilters(column),
  );

  $$DiagnosticSessionsTableFilterComposer get sessionId {
    final $$DiagnosticSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticSessionsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DiagnosticIncidentsTableFilterComposer get incidentId {
    final $$DiagnosticIncidentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incidentId,
      referencedTable: $db.diagnosticIncidents,
      getReferencedColumn: (t) => t.incidentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticIncidentsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticIncidents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecordingEventsTableOrderingComposer
    extends Composer<_$DiagnosticDatabase, $RecordingEventsTable> {
  $$RecordingEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get recordingEventId => $composableBuilder(
    column: $table.recordingEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordingSessionId => $composableBuilder(
    column: $table.recordingSessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detectionMethod => $composableBuilder(
    column: $table.detectionMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$DiagnosticSessionsTableOrderingComposer get sessionId {
    final $$DiagnosticSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.diagnosticSessions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.diagnosticSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DiagnosticIncidentsTableOrderingComposer get incidentId {
    final $$DiagnosticIncidentsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.incidentId,
          referencedTable: $db.diagnosticIncidents,
          getReferencedColumn: (t) => t.incidentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticIncidentsTableOrderingComposer(
                $db: $db,
                $table: $db.diagnosticIncidents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$RecordingEventsTableAnnotationComposer
    extends Composer<_$DiagnosticDatabase, $RecordingEventsTable> {
  $$RecordingEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get recordingEventId => $composableBuilder(
    column: $table.recordingEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recordingSessionId => $composableBuilder(
    column: $table.recordingSessionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get platform =>
      $composableBuilder(column: $table.platform, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get detectionMethod => $composableBuilder(
    column: $table.detectionMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );

  $$DiagnosticSessionsTableAnnotationComposer get sessionId {
    final $$DiagnosticSessionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.diagnosticSessions,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticSessionsTableAnnotationComposer(
                $db: $db,
                $table: $db.diagnosticSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$DiagnosticIncidentsTableAnnotationComposer get incidentId {
    final $$DiagnosticIncidentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.incidentId,
          referencedTable: $db.diagnosticIncidents,
          getReferencedColumn: (t) => t.incidentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticIncidentsTableAnnotationComposer(
                $db: $db,
                $table: $db.diagnosticIncidents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$RecordingEventsTableTableManager
    extends
        RootTableManager<
          _$DiagnosticDatabase,
          $RecordingEventsTable,
          RecordingEventRow,
          $$RecordingEventsTableFilterComposer,
          $$RecordingEventsTableOrderingComposer,
          $$RecordingEventsTableAnnotationComposer,
          $$RecordingEventsTableCreateCompanionBuilder,
          $$RecordingEventsTableUpdateCompanionBuilder,
          (RecordingEventRow, $$RecordingEventsTableReferences),
          RecordingEventRow,
          PrefetchHooks Function({bool sessionId, bool incidentId})
        > {
  $$RecordingEventsTableTableManager(
    _$DiagnosticDatabase db,
    $RecordingEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecordingEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecordingEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecordingEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> recordingEventId = const Value.absent(),
                Value<String> recordingSessionId = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<int> timestampMs = const Value.absent(),
                Value<String> platform = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<String?> incidentId = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<String?> detectionMethod = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecordingEventsCompanion(
                recordingEventId: recordingEventId,
                recordingSessionId: recordingSessionId,
                sessionId: sessionId,
                eventType: eventType,
                timestampMs: timestampMs,
                platform: platform,
                route: route,
                incidentId: incidentId,
                durationSeconds: durationSeconds,
                detectionMethod: detectionMethod,
                metadataJson: metadataJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String recordingEventId,
                required String recordingSessionId,
                required String sessionId,
                required String eventType,
                required int timestampMs,
                required String platform,
                Value<String?> route = const Value.absent(),
                Value<String?> incidentId = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<String?> detectionMethod = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecordingEventsCompanion.insert(
                recordingEventId: recordingEventId,
                recordingSessionId: recordingSessionId,
                sessionId: sessionId,
                eventType: eventType,
                timestampMs: timestampMs,
                platform: platform,
                route: route,
                incidentId: incidentId,
                durationSeconds: durationSeconds,
                detectionMethod: detectionMethod,
                metadataJson: metadataJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecordingEventsTable, RecordingEventRow>(table),
                  $$RecordingEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false, incidentId = false}) {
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
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable:
                                    $$RecordingEventsTableReferences
                                        ._sessionIdTable(db),
                                referencedColumn:
                                    $$RecordingEventsTableReferences
                                        ._sessionIdTable(db)
                                        .sessionId,
                              )
                              as T;
                    }
                    if (incidentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.incidentId,
                                referencedTable:
                                    $$RecordingEventsTableReferences
                                        ._incidentIdTable(db),
                                referencedColumn:
                                    $$RecordingEventsTableReferences
                                        ._incidentIdTable(db)
                                        .incidentId,
                              )
                              as T;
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

typedef $$RecordingEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$DiagnosticDatabase,
      $RecordingEventsTable,
      RecordingEventRow,
      $$RecordingEventsTableFilterComposer,
      $$RecordingEventsTableOrderingComposer,
      $$RecordingEventsTableAnnotationComposer,
      $$RecordingEventsTableCreateCompanionBuilder,
      $$RecordingEventsTableUpdateCompanionBuilder,
      (RecordingEventRow, $$RecordingEventsTableReferences),
      RecordingEventRow,
      PrefetchHooks Function({bool sessionId, bool incidentId})
    >;
typedef $$UploadQueueTableCreateCompanionBuilder =
    UploadQueueCompanion Function({
      required String queueId,
      required String incidentId,
      required String bundlePath,
      required String idempotencyKey,
      required String status,
      Value<int> attemptCount,
      Value<int> maxRetries,
      required int createdAtMs,
      required int updatedAtMs,
      required int nextAttemptAtMs,
      Value<String?> lastError,
      Value<int?> lastHttpStatus,
      Value<String?> remoteReferenceId,
      Value<int> rowid,
    });
typedef $$UploadQueueTableUpdateCompanionBuilder =
    UploadQueueCompanion Function({
      Value<String> queueId,
      Value<String> incidentId,
      Value<String> bundlePath,
      Value<String> idempotencyKey,
      Value<String> status,
      Value<int> attemptCount,
      Value<int> maxRetries,
      Value<int> createdAtMs,
      Value<int> updatedAtMs,
      Value<int> nextAttemptAtMs,
      Value<String?> lastError,
      Value<int?> lastHttpStatus,
      Value<String?> remoteReferenceId,
      Value<int> rowid,
    });

final class $$UploadQueueTableReferences
    extends
        BaseReferences<
          _$DiagnosticDatabase,
          $UploadQueueTable,
          UploadQueueRow
        > {
  $$UploadQueueTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DiagnosticIncidentsTable _incidentIdTable(_$DiagnosticDatabase db) =>
      db.diagnosticIncidents.createAlias(
        'upload_queue__incident_id__diagnostic_incidents__incident_id',
      );

  $$DiagnosticIncidentsTableProcessedTableManager get incidentId {
    final $_column = $_itemColumn<String>('incident_id')!;

    final manager = $$DiagnosticIncidentsTableTableManager(
      $_db,
      $_db.diagnosticIncidents,
    ).filter((f) => f.incidentId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_incidentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$UploadQueueTableFilterComposer
    extends Composer<_$DiagnosticDatabase, $UploadQueueTable> {
  $$UploadQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get queueId => $composableBuilder(
    column: $table.queueId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bundlePath => $composableBuilder(
    column: $table.bundlePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxRetries => $composableBuilder(
    column: $table.maxRetries,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtMs => $composableBuilder(
    column: $table.createdAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMs => $composableBuilder(
    column: $table.updatedAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextAttemptAtMs => $composableBuilder(
    column: $table.nextAttemptAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastHttpStatus => $composableBuilder(
    column: $table.lastHttpStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteReferenceId => $composableBuilder(
    column: $table.remoteReferenceId,
    builder: (column) => ColumnFilters(column),
  );

  $$DiagnosticIncidentsTableFilterComposer get incidentId {
    final $$DiagnosticIncidentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.incidentId,
      referencedTable: $db.diagnosticIncidents,
      getReferencedColumn: (t) => t.incidentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiagnosticIncidentsTableFilterComposer(
            $db: $db,
            $table: $db.diagnosticIncidents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UploadQueueTableOrderingComposer
    extends Composer<_$DiagnosticDatabase, $UploadQueueTable> {
  $$UploadQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get queueId => $composableBuilder(
    column: $table.queueId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bundlePath => $composableBuilder(
    column: $table.bundlePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxRetries => $composableBuilder(
    column: $table.maxRetries,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtMs => $composableBuilder(
    column: $table.createdAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMs => $composableBuilder(
    column: $table.updatedAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextAttemptAtMs => $composableBuilder(
    column: $table.nextAttemptAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastHttpStatus => $composableBuilder(
    column: $table.lastHttpStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteReferenceId => $composableBuilder(
    column: $table.remoteReferenceId,
    builder: (column) => ColumnOrderings(column),
  );

  $$DiagnosticIncidentsTableOrderingComposer get incidentId {
    final $$DiagnosticIncidentsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.incidentId,
          referencedTable: $db.diagnosticIncidents,
          getReferencedColumn: (t) => t.incidentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticIncidentsTableOrderingComposer(
                $db: $db,
                $table: $db.diagnosticIncidents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$UploadQueueTableAnnotationComposer
    extends Composer<_$DiagnosticDatabase, $UploadQueueTable> {
  $$UploadQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get queueId =>
      $composableBuilder(column: $table.queueId, builder: (column) => column);

  GeneratedColumn<String> get bundlePath => $composableBuilder(
    column: $table.bundlePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxRetries => $composableBuilder(
    column: $table.maxRetries,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtMs => $composableBuilder(
    column: $table.createdAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtMs => $composableBuilder(
    column: $table.updatedAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nextAttemptAtMs => $composableBuilder(
    column: $table.nextAttemptAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<int> get lastHttpStatus => $composableBuilder(
    column: $table.lastHttpStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remoteReferenceId => $composableBuilder(
    column: $table.remoteReferenceId,
    builder: (column) => column,
  );

  $$DiagnosticIncidentsTableAnnotationComposer get incidentId {
    final $$DiagnosticIncidentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.incidentId,
          referencedTable: $db.diagnosticIncidents,
          getReferencedColumn: (t) => t.incidentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiagnosticIncidentsTableAnnotationComposer(
                $db: $db,
                $table: $db.diagnosticIncidents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$UploadQueueTableTableManager
    extends
        RootTableManager<
          _$DiagnosticDatabase,
          $UploadQueueTable,
          UploadQueueRow,
          $$UploadQueueTableFilterComposer,
          $$UploadQueueTableOrderingComposer,
          $$UploadQueueTableAnnotationComposer,
          $$UploadQueueTableCreateCompanionBuilder,
          $$UploadQueueTableUpdateCompanionBuilder,
          (UploadQueueRow, $$UploadQueueTableReferences),
          UploadQueueRow,
          PrefetchHooks Function({bool incidentId})
        > {
  $$UploadQueueTableTableManager(
    _$DiagnosticDatabase db,
    $UploadQueueTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UploadQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UploadQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UploadQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> queueId = const Value.absent(),
                Value<String> incidentId = const Value.absent(),
                Value<String> bundlePath = const Value.absent(),
                Value<String> idempotencyKey = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> attemptCount = const Value.absent(),
                Value<int> maxRetries = const Value.absent(),
                Value<int> createdAtMs = const Value.absent(),
                Value<int> updatedAtMs = const Value.absent(),
                Value<int> nextAttemptAtMs = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int?> lastHttpStatus = const Value.absent(),
                Value<String?> remoteReferenceId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UploadQueueCompanion(
                queueId: queueId,
                incidentId: incidentId,
                bundlePath: bundlePath,
                idempotencyKey: idempotencyKey,
                status: status,
                attemptCount: attemptCount,
                maxRetries: maxRetries,
                createdAtMs: createdAtMs,
                updatedAtMs: updatedAtMs,
                nextAttemptAtMs: nextAttemptAtMs,
                lastError: lastError,
                lastHttpStatus: lastHttpStatus,
                remoteReferenceId: remoteReferenceId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String queueId,
                required String incidentId,
                required String bundlePath,
                required String idempotencyKey,
                required String status,
                Value<int> attemptCount = const Value.absent(),
                Value<int> maxRetries = const Value.absent(),
                required int createdAtMs,
                required int updatedAtMs,
                required int nextAttemptAtMs,
                Value<String?> lastError = const Value.absent(),
                Value<int?> lastHttpStatus = const Value.absent(),
                Value<String?> remoteReferenceId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UploadQueueCompanion.insert(
                queueId: queueId,
                incidentId: incidentId,
                bundlePath: bundlePath,
                idempotencyKey: idempotencyKey,
                status: status,
                attemptCount: attemptCount,
                maxRetries: maxRetries,
                createdAtMs: createdAtMs,
                updatedAtMs: updatedAtMs,
                nextAttemptAtMs: nextAttemptAtMs,
                lastError: lastError,
                lastHttpStatus: lastHttpStatus,
                remoteReferenceId: remoteReferenceId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UploadQueueTable, UploadQueueRow>(table),
                  $$UploadQueueTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({incidentId = false}) {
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
                    if (incidentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.incidentId,
                                referencedTable: $$UploadQueueTableReferences
                                    ._incidentIdTable(db),
                                referencedColumn: $$UploadQueueTableReferences
                                    ._incidentIdTable(db)
                                    .incidentId,
                              )
                              as T;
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

typedef $$UploadQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$DiagnosticDatabase,
      $UploadQueueTable,
      UploadQueueRow,
      $$UploadQueueTableFilterComposer,
      $$UploadQueueTableOrderingComposer,
      $$UploadQueueTableAnnotationComposer,
      $$UploadQueueTableCreateCompanionBuilder,
      $$UploadQueueTableUpdateCompanionBuilder,
      (UploadQueueRow, $$UploadQueueTableReferences),
      UploadQueueRow,
      PrefetchHooks Function({bool incidentId})
    >;
typedef $$DiagnosticConfigurationsTableCreateCompanionBuilder =
    DiagnosticConfigurationsCompanion Function({
      required String configKey,
      required String configJson,
      required int updatedAtMs,
      Value<String> source,
      Value<int> rowid,
    });
typedef $$DiagnosticConfigurationsTableUpdateCompanionBuilder =
    DiagnosticConfigurationsCompanion Function({
      Value<String> configKey,
      Value<String> configJson,
      Value<int> updatedAtMs,
      Value<String> source,
      Value<int> rowid,
    });

class $$DiagnosticConfigurationsTableFilterComposer
    extends Composer<_$DiagnosticDatabase, $DiagnosticConfigurationsTable> {
  $$DiagnosticConfigurationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get configKey => $composableBuilder(
    column: $table.configKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get configJson => $composableBuilder(
    column: $table.configJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMs => $composableBuilder(
    column: $table.updatedAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DiagnosticConfigurationsTableOrderingComposer
    extends Composer<_$DiagnosticDatabase, $DiagnosticConfigurationsTable> {
  $$DiagnosticConfigurationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get configKey => $composableBuilder(
    column: $table.configKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get configJson => $composableBuilder(
    column: $table.configJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMs => $composableBuilder(
    column: $table.updatedAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DiagnosticConfigurationsTableAnnotationComposer
    extends Composer<_$DiagnosticDatabase, $DiagnosticConfigurationsTable> {
  $$DiagnosticConfigurationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get configKey =>
      $composableBuilder(column: $table.configKey, builder: (column) => column);

  GeneratedColumn<String> get configJson => $composableBuilder(
    column: $table.configJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtMs => $composableBuilder(
    column: $table.updatedAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$DiagnosticConfigurationsTableTableManager
    extends
        RootTableManager<
          _$DiagnosticDatabase,
          $DiagnosticConfigurationsTable,
          DiagnosticConfigurationRow,
          $$DiagnosticConfigurationsTableFilterComposer,
          $$DiagnosticConfigurationsTableOrderingComposer,
          $$DiagnosticConfigurationsTableAnnotationComposer,
          $$DiagnosticConfigurationsTableCreateCompanionBuilder,
          $$DiagnosticConfigurationsTableUpdateCompanionBuilder,
          (
            DiagnosticConfigurationRow,
            BaseReferences<
              _$DiagnosticDatabase,
              $DiagnosticConfigurationsTable,
              DiagnosticConfigurationRow
            >,
          ),
          DiagnosticConfigurationRow,
          PrefetchHooks Function()
        > {
  $$DiagnosticConfigurationsTableTableManager(
    _$DiagnosticDatabase db,
    $DiagnosticConfigurationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiagnosticConfigurationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$DiagnosticConfigurationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DiagnosticConfigurationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> configKey = const Value.absent(),
                Value<String> configJson = const Value.absent(),
                Value<int> updatedAtMs = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiagnosticConfigurationsCompanion(
                configKey: configKey,
                configJson: configJson,
                updatedAtMs: updatedAtMs,
                source: source,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String configKey,
                required String configJson,
                required int updatedAtMs,
                Value<String> source = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiagnosticConfigurationsCompanion.insert(
                configKey: configKey,
                configJson: configJson,
                updatedAtMs: updatedAtMs,
                source: source,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $DiagnosticConfigurationsTable,
                    DiagnosticConfigurationRow
                  >(table),
                  BaseReferences<
                    _$DiagnosticDatabase,
                    $DiagnosticConfigurationsTable,
                    DiagnosticConfigurationRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DiagnosticConfigurationsTableProcessedTableManager =
    ProcessedTableManager<
      _$DiagnosticDatabase,
      $DiagnosticConfigurationsTable,
      DiagnosticConfigurationRow,
      $$DiagnosticConfigurationsTableFilterComposer,
      $$DiagnosticConfigurationsTableOrderingComposer,
      $$DiagnosticConfigurationsTableAnnotationComposer,
      $$DiagnosticConfigurationsTableCreateCompanionBuilder,
      $$DiagnosticConfigurationsTableUpdateCompanionBuilder,
      (
        DiagnosticConfigurationRow,
        BaseReferences<
          _$DiagnosticDatabase,
          $DiagnosticConfigurationsTable,
          DiagnosticConfigurationRow
        >,
      ),
      DiagnosticConfigurationRow,
      PrefetchHooks Function()
    >;

class $DiagnosticDatabaseManager {
  final _$DiagnosticDatabase _db;
  $DiagnosticDatabaseManager(this._db);
  $$DiagnosticSessionsTableTableManager get diagnosticSessions =>
      $$DiagnosticSessionsTableTableManager(_db, _db.diagnosticSessions);
  $$DiagnosticEventsTableTableManager get diagnosticEvents =>
      $$DiagnosticEventsTableTableManager(_db, _db.diagnosticEvents);
  $$DeviceSnapshotsTableTableManager get deviceSnapshots =>
      $$DeviceSnapshotsTableTableManager(_db, _db.deviceSnapshots);
  $$NetworkLogsTableTableManager get networkLogs =>
      $$NetworkLogsTableTableManager(_db, _db.networkLogs);
  $$DiagnosticIncidentsTableTableManager get diagnosticIncidents =>
      $$DiagnosticIncidentsTableTableManager(_db, _db.diagnosticIncidents);
  $$IncidentEventLinksTableTableManager get incidentEventLinks =>
      $$IncidentEventLinksTableTableManager(_db, _db.incidentEventLinks);
  $$ApiLogsTableTableManager get apiLogs =>
      $$ApiLogsTableTableManager(_db, _db.apiLogs);
  $$ErrorLogsTableTableManager get errorLogs =>
      $$ErrorLogsTableTableManager(_db, _db.errorLogs);
  $$RecordingEventsTableTableManager get recordingEvents =>
      $$RecordingEventsTableTableManager(_db, _db.recordingEvents);
  $$UploadQueueTableTableManager get uploadQueue =>
      $$UploadQueueTableTableManager(_db, _db.uploadQueue);
  $$DiagnosticConfigurationsTableTableManager get diagnosticConfigurations =>
      $$DiagnosticConfigurationsTableTableManager(
        _db,
        _db.diagnosticConfigurations,
      );
}
