// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(activityRepository)
final activityRepositoryProvider = ActivityRepositoryProvider._();

final class ActivityRepositoryProvider
    extends
        $FunctionalProvider<
          ActivityRepository,
          ActivityRepository,
          ActivityRepository
        >
    with $Provider<ActivityRepository> {
  ActivityRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activityRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activityRepositoryHash();

  @$internal
  @override
  $ProviderElement<ActivityRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ActivityRepository create(Ref ref) {
    return activityRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ActivityRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ActivityRepository>(value),
    );
  }
}

String _$activityRepositoryHash() =>
    r'4c6ca4bf6779182df18f7468239a2f5e8aa51f65';

@ProviderFor(activityFeed)
final activityFeedProvider = ActivityFeedProvider._();

final class ActivityFeedProvider
    extends
        $FunctionalProvider<
          AsyncValue<ActivityFeed>,
          ActivityFeed,
          FutureOr<ActivityFeed>
        >
    with $FutureModifier<ActivityFeed>, $FutureProvider<ActivityFeed> {
  ActivityFeedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activityFeedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activityFeedHash();

  @$internal
  @override
  $FutureProviderElement<ActivityFeed> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ActivityFeed> create(Ref ref) {
    return activityFeed(ref);
  }
}

String _$activityFeedHash() => r'c12d34b71549e2f11b256be05a022f3ea645407c';
