// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WorkoutNotifier)
final workoutProvider = WorkoutNotifierFamily._();

final class WorkoutNotifierProvider
    extends $NotifierProvider<WorkoutNotifier, WorkoutState> {
  WorkoutNotifierProvider._({
    required WorkoutNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'workoutProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workoutNotifierHash();

  @override
  String toString() {
    return r'workoutProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  WorkoutNotifier create() => WorkoutNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WorkoutState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WorkoutState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is WorkoutNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workoutNotifierHash() => r'90cb6a7a338d11525d3caaf21f841ec1a2e36d24';

final class WorkoutNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          WorkoutNotifier,
          WorkoutState,
          WorkoutState,
          WorkoutState,
          String
        > {
  WorkoutNotifierFamily._()
    : super(
        retry: null,
        name: r'workoutProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WorkoutNotifierProvider call(String setId) =>
      WorkoutNotifierProvider._(argument: setId, from: this);

  @override
  String toString() => r'workoutProvider';
}

abstract class _$WorkoutNotifier extends $Notifier<WorkoutState> {
  late final _$args = ref.$arg as String;
  String get setId => _$args;

  WorkoutState build(String setId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<WorkoutState, WorkoutState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WorkoutState, WorkoutState>,
              WorkoutState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
