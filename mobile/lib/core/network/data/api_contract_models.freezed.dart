// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_contract_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApiHomeResponse {

 String get currentUserId; List<ApiStokvelHomeItem> get stokvels;
/// Create a copy of ApiHomeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiHomeResponseCopyWith<ApiHomeResponse> get copyWith => _$ApiHomeResponseCopyWithImpl<ApiHomeResponse>(this as ApiHomeResponse, _$identity);

  /// Serializes this ApiHomeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiHomeResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiHomeResponse&&(identical(other.currentUserId, _this.currentUserId) || other.currentUserId == _this.currentUserId)&&const DeepCollectionEquality().equals(other.stokvels, _this.stokvels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiHomeResponse;
  return Object.hash(runtimeType,_this.currentUserId,const DeepCollectionEquality().hash(_this.stokvels));
}

@override
String toString() {
  final _this = this as ApiHomeResponse;
  return 'ApiHomeResponse(currentUserId: ${_this.currentUserId}, stokvels: ${_this.stokvels})';
}


}

/// @nodoc
abstract mixin class $ApiHomeResponseCopyWith<$Res>  {
  factory $ApiHomeResponseCopyWith(ApiHomeResponse value, $Res Function(ApiHomeResponse) _then) = _$ApiHomeResponseCopyWithImpl;
@useResult
$Res call({
 String currentUserId, List<ApiStokvelHomeItem> stokvels
});




}
/// @nodoc
class _$ApiHomeResponseCopyWithImpl<$Res>
    implements $ApiHomeResponseCopyWith<$Res> {
  _$ApiHomeResponseCopyWithImpl(this._self, this._then);

  final ApiHomeResponse _self;
  final $Res Function(ApiHomeResponse) _then;

/// Create a copy of ApiHomeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentUserId = null,Object? stokvels = null,}) {
  return _then(ApiHomeResponse(
currentUserId: null == currentUserId ? _self.currentUserId : currentUserId // ignore: cast_nullable_to_non_nullable
as String,stokvels: null == stokvels ? _self.stokvels : stokvels // ignore: cast_nullable_to_non_nullable
as List<ApiStokvelHomeItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiHomeResponse].
extension ApiHomeResponsePatterns on ApiHomeResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiHomeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiHomeResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiHomeResponse value)  $default,){
final _that = this;
switch (_that) {
case _ApiHomeResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiHomeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ApiHomeResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String currentUserId,  List<ApiStokvelHomeItem> stokvels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiHomeResponse() when $default != null:
return $default(_that.currentUserId,_that.stokvels);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String currentUserId,  List<ApiStokvelHomeItem> stokvels)  $default,) {final _that = this;
switch (_that) {
case _ApiHomeResponse():
return $default(_that.currentUserId,_that.stokvels);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String currentUserId,  List<ApiStokvelHomeItem> stokvels)?  $default,) {final _that = this;
switch (_that) {
case _ApiHomeResponse() when $default != null:
return $default(_that.currentUserId,_that.stokvels);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiHomeResponse implements ApiHomeResponse {
  const _ApiHomeResponse({required this.currentUserId, required  List<ApiStokvelHomeItem> stokvels}): _stokvels = stokvels;
  factory _ApiHomeResponse.fromJson(Map<String, dynamic> json) => _$ApiHomeResponseFromJson(json);

@override final  String currentUserId;
 final  List<ApiStokvelHomeItem> _stokvels;
@override List<ApiStokvelHomeItem> get stokvels {
  if (_stokvels is EqualUnmodifiableListView) return _stokvels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stokvels);
}


/// Create a copy of ApiHomeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiHomeResponseCopyWith<_ApiHomeResponse> get copyWith => __$ApiHomeResponseCopyWithImpl<_ApiHomeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiHomeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiHomeResponse&&(identical(other.currentUserId, currentUserId) || other.currentUserId == currentUserId)&&const DeepCollectionEquality().equals(other.stokvels, _stokvels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currentUserId,const DeepCollectionEquality().hash(_stokvels));
}

@override
String toString() {
    return 'ApiHomeResponse(currentUserId: $currentUserId, stokvels: $stokvels)';
}


}

/// @nodoc
abstract mixin class _$ApiHomeResponseCopyWith<$Res> implements $ApiHomeResponseCopyWith<$Res> {
  factory _$ApiHomeResponseCopyWith(_ApiHomeResponse value, $Res Function(_ApiHomeResponse) _then) = __$ApiHomeResponseCopyWithImpl;
@override @useResult
$Res call({
 String currentUserId, List<ApiStokvelHomeItem> stokvels
});




}
/// @nodoc
class __$ApiHomeResponseCopyWithImpl<$Res>
    implements _$ApiHomeResponseCopyWith<$Res> {
  __$ApiHomeResponseCopyWithImpl(this._self, this._then);

  final _ApiHomeResponse _self;
  final $Res Function(_ApiHomeResponse) _then;

/// Create a copy of ApiHomeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentUserId = null,Object? stokvels = null,}) {
  return _then(_ApiHomeResponse(
currentUserId: null == currentUserId ? _self.currentUserId : currentUserId // ignore: cast_nullable_to_non_nullable
as String,stokvels: null == stokvels ? _self._stokvels : stokvels // ignore: cast_nullable_to_non_nullable
as List<ApiStokvelHomeItem>,
  ));
}


}


/// @nodoc
mixin _$ApiStokvelHomeItem {

 String get stokvelId; String get name; String get role; int? get currentCycle; int get amountPaidThisCycleCents; int get amountOwedCents; DateTime? get nextPayoutDateUtc; int get arrearsCents;
/// Create a copy of ApiStokvelHomeItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiStokvelHomeItemCopyWith<ApiStokvelHomeItem> get copyWith => _$ApiStokvelHomeItemCopyWithImpl<ApiStokvelHomeItem>(this as ApiStokvelHomeItem, _$identity);

  /// Serializes this ApiStokvelHomeItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiStokvelHomeItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiStokvelHomeItem&&(identical(other.stokvelId, _this.stokvelId) || other.stokvelId == _this.stokvelId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.currentCycle, _this.currentCycle) || other.currentCycle == _this.currentCycle)&&(identical(other.amountPaidThisCycleCents, _this.amountPaidThisCycleCents) || other.amountPaidThisCycleCents == _this.amountPaidThisCycleCents)&&(identical(other.amountOwedCents, _this.amountOwedCents) || other.amountOwedCents == _this.amountOwedCents)&&(identical(other.nextPayoutDateUtc, _this.nextPayoutDateUtc) || other.nextPayoutDateUtc == _this.nextPayoutDateUtc)&&(identical(other.arrearsCents, _this.arrearsCents) || other.arrearsCents == _this.arrearsCents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiStokvelHomeItem;
  return Object.hash(runtimeType,_this.stokvelId,_this.name,_this.role,_this.currentCycle,_this.amountPaidThisCycleCents,_this.amountOwedCents,_this.nextPayoutDateUtc,_this.arrearsCents);
}

@override
String toString() {
  final _this = this as ApiStokvelHomeItem;
  return 'ApiStokvelHomeItem(stokvelId: ${_this.stokvelId}, name: ${_this.name}, role: ${_this.role}, currentCycle: ${_this.currentCycle}, amountPaidThisCycleCents: ${_this.amountPaidThisCycleCents}, amountOwedCents: ${_this.amountOwedCents}, nextPayoutDateUtc: ${_this.nextPayoutDateUtc}, arrearsCents: ${_this.arrearsCents})';
}


}

/// @nodoc
abstract mixin class $ApiStokvelHomeItemCopyWith<$Res>  {
  factory $ApiStokvelHomeItemCopyWith(ApiStokvelHomeItem value, $Res Function(ApiStokvelHomeItem) _then) = _$ApiStokvelHomeItemCopyWithImpl;
@useResult
$Res call({
 String stokvelId, String name, String role, int? currentCycle, int amountPaidThisCycleCents, int amountOwedCents, DateTime? nextPayoutDateUtc, int arrearsCents
});




}
/// @nodoc
class _$ApiStokvelHomeItemCopyWithImpl<$Res>
    implements $ApiStokvelHomeItemCopyWith<$Res> {
  _$ApiStokvelHomeItemCopyWithImpl(this._self, this._then);

  final ApiStokvelHomeItem _self;
  final $Res Function(ApiStokvelHomeItem) _then;

/// Create a copy of ApiStokvelHomeItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stokvelId = null,Object? name = null,Object? role = null,Object? currentCycle = freezed,Object? amountPaidThisCycleCents = null,Object? amountOwedCents = null,Object? nextPayoutDateUtc = freezed,Object? arrearsCents = null,}) {
  return _then(ApiStokvelHomeItem(
stokvelId: null == stokvelId ? _self.stokvelId : stokvelId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,currentCycle: freezed == currentCycle ? _self.currentCycle : currentCycle // ignore: cast_nullable_to_non_nullable
as int?,amountPaidThisCycleCents: null == amountPaidThisCycleCents ? _self.amountPaidThisCycleCents : amountPaidThisCycleCents // ignore: cast_nullable_to_non_nullable
as int,amountOwedCents: null == amountOwedCents ? _self.amountOwedCents : amountOwedCents // ignore: cast_nullable_to_non_nullable
as int,nextPayoutDateUtc: freezed == nextPayoutDateUtc ? _self.nextPayoutDateUtc : nextPayoutDateUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,arrearsCents: null == arrearsCents ? _self.arrearsCents : arrearsCents // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiStokvelHomeItem].
extension ApiStokvelHomeItemPatterns on ApiStokvelHomeItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiStokvelHomeItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiStokvelHomeItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiStokvelHomeItem value)  $default,){
final _that = this;
switch (_that) {
case _ApiStokvelHomeItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiStokvelHomeItem value)?  $default,){
final _that = this;
switch (_that) {
case _ApiStokvelHomeItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String stokvelId,  String name,  String role,  int? currentCycle,  int amountPaidThisCycleCents,  int amountOwedCents,  DateTime? nextPayoutDateUtc,  int arrearsCents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiStokvelHomeItem() when $default != null:
return $default(_that.stokvelId,_that.name,_that.role,_that.currentCycle,_that.amountPaidThisCycleCents,_that.amountOwedCents,_that.nextPayoutDateUtc,_that.arrearsCents);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String stokvelId,  String name,  String role,  int? currentCycle,  int amountPaidThisCycleCents,  int amountOwedCents,  DateTime? nextPayoutDateUtc,  int arrearsCents)  $default,) {final _that = this;
switch (_that) {
case _ApiStokvelHomeItem():
return $default(_that.stokvelId,_that.name,_that.role,_that.currentCycle,_that.amountPaidThisCycleCents,_that.amountOwedCents,_that.nextPayoutDateUtc,_that.arrearsCents);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String stokvelId,  String name,  String role,  int? currentCycle,  int amountPaidThisCycleCents,  int amountOwedCents,  DateTime? nextPayoutDateUtc,  int arrearsCents)?  $default,) {final _that = this;
switch (_that) {
case _ApiStokvelHomeItem() when $default != null:
return $default(_that.stokvelId,_that.name,_that.role,_that.currentCycle,_that.amountPaidThisCycleCents,_that.amountOwedCents,_that.nextPayoutDateUtc,_that.arrearsCents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiStokvelHomeItem implements ApiStokvelHomeItem {
  const _ApiStokvelHomeItem({required this.stokvelId, required this.name, required this.role, required this.currentCycle, required this.amountPaidThisCycleCents, required this.amountOwedCents, required this.nextPayoutDateUtc, required this.arrearsCents});
  factory _ApiStokvelHomeItem.fromJson(Map<String, dynamic> json) => _$ApiStokvelHomeItemFromJson(json);

@override final  String stokvelId;
@override final  String name;
@override final  String role;
@override final  int? currentCycle;
@override final  int amountPaidThisCycleCents;
@override final  int amountOwedCents;
@override final  DateTime? nextPayoutDateUtc;
@override final  int arrearsCents;

/// Create a copy of ApiStokvelHomeItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiStokvelHomeItemCopyWith<_ApiStokvelHomeItem> get copyWith => __$ApiStokvelHomeItemCopyWithImpl<_ApiStokvelHomeItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiStokvelHomeItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiStokvelHomeItem&&(identical(other.stokvelId, stokvelId) || other.stokvelId == stokvelId)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.currentCycle, currentCycle) || other.currentCycle == currentCycle)&&(identical(other.amountPaidThisCycleCents, amountPaidThisCycleCents) || other.amountPaidThisCycleCents == amountPaidThisCycleCents)&&(identical(other.amountOwedCents, amountOwedCents) || other.amountOwedCents == amountOwedCents)&&(identical(other.nextPayoutDateUtc, nextPayoutDateUtc) || other.nextPayoutDateUtc == nextPayoutDateUtc)&&(identical(other.arrearsCents, arrearsCents) || other.arrearsCents == arrearsCents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,stokvelId,name,role,currentCycle,amountPaidThisCycleCents,amountOwedCents,nextPayoutDateUtc,arrearsCents);
}

@override
String toString() {
    return 'ApiStokvelHomeItem(stokvelId: $stokvelId, name: $name, role: $role, currentCycle: $currentCycle, amountPaidThisCycleCents: $amountPaidThisCycleCents, amountOwedCents: $amountOwedCents, nextPayoutDateUtc: $nextPayoutDateUtc, arrearsCents: $arrearsCents)';
}


}

/// @nodoc
abstract mixin class _$ApiStokvelHomeItemCopyWith<$Res> implements $ApiStokvelHomeItemCopyWith<$Res> {
  factory _$ApiStokvelHomeItemCopyWith(_ApiStokvelHomeItem value, $Res Function(_ApiStokvelHomeItem) _then) = __$ApiStokvelHomeItemCopyWithImpl;
@override @useResult
$Res call({
 String stokvelId, String name, String role, int? currentCycle, int amountPaidThisCycleCents, int amountOwedCents, DateTime? nextPayoutDateUtc, int arrearsCents
});




}
/// @nodoc
class __$ApiStokvelHomeItemCopyWithImpl<$Res>
    implements _$ApiStokvelHomeItemCopyWith<$Res> {
  __$ApiStokvelHomeItemCopyWithImpl(this._self, this._then);

  final _ApiStokvelHomeItem _self;
  final $Res Function(_ApiStokvelHomeItem) _then;

/// Create a copy of ApiStokvelHomeItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stokvelId = null,Object? name = null,Object? role = null,Object? currentCycle = freezed,Object? amountPaidThisCycleCents = null,Object? amountOwedCents = null,Object? nextPayoutDateUtc = freezed,Object? arrearsCents = null,}) {
  return _then(_ApiStokvelHomeItem(
stokvelId: null == stokvelId ? _self.stokvelId : stokvelId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,currentCycle: freezed == currentCycle ? _self.currentCycle : currentCycle // ignore: cast_nullable_to_non_nullable
as int?,amountPaidThisCycleCents: null == amountPaidThisCycleCents ? _self.amountPaidThisCycleCents : amountPaidThisCycleCents // ignore: cast_nullable_to_non_nullable
as int,amountOwedCents: null == amountOwedCents ? _self.amountOwedCents : amountOwedCents // ignore: cast_nullable_to_non_nullable
as int,nextPayoutDateUtc: freezed == nextPayoutDateUtc ? _self.nextPayoutDateUtc : nextPayoutDateUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,arrearsCents: null == arrearsCents ? _self.arrearsCents : arrearsCents // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ApiStokvelResponse {

 String get id; String get name; double get monthlyContribution; String get rules; int get memberCount; int get version;
/// Create a copy of ApiStokvelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiStokvelResponseCopyWith<ApiStokvelResponse> get copyWith => _$ApiStokvelResponseCopyWithImpl<ApiStokvelResponse>(this as ApiStokvelResponse, _$identity);

  /// Serializes this ApiStokvelResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiStokvelResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiStokvelResponse&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.monthlyContribution, _this.monthlyContribution) || other.monthlyContribution == _this.monthlyContribution)&&(identical(other.rules, _this.rules) || other.rules == _this.rules)&&(identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiStokvelResponse;
  return Object.hash(runtimeType,_this.id,_this.name,_this.monthlyContribution,_this.rules,_this.memberCount,_this.version);
}

@override
String toString() {
  final _this = this as ApiStokvelResponse;
  return 'ApiStokvelResponse(id: ${_this.id}, name: ${_this.name}, monthlyContribution: ${_this.monthlyContribution}, rules: ${_this.rules}, memberCount: ${_this.memberCount}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $ApiStokvelResponseCopyWith<$Res>  {
  factory $ApiStokvelResponseCopyWith(ApiStokvelResponse value, $Res Function(ApiStokvelResponse) _then) = _$ApiStokvelResponseCopyWithImpl;
@useResult
$Res call({
 String id, String name, double monthlyContribution, String rules, int memberCount, int version
});




}
/// @nodoc
class _$ApiStokvelResponseCopyWithImpl<$Res>
    implements $ApiStokvelResponseCopyWith<$Res> {
  _$ApiStokvelResponseCopyWithImpl(this._self, this._then);

  final ApiStokvelResponse _self;
  final $Res Function(ApiStokvelResponse) _then;

/// Create a copy of ApiStokvelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? monthlyContribution = null,Object? rules = null,Object? memberCount = null,Object? version = null,}) {
  return _then(ApiStokvelResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,monthlyContribution: null == monthlyContribution ? _self.monthlyContribution : monthlyContribution // ignore: cast_nullable_to_non_nullable
as double,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as String,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiStokvelResponse].
extension ApiStokvelResponsePatterns on ApiStokvelResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiStokvelResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiStokvelResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiStokvelResponse value)  $default,){
final _that = this;
switch (_that) {
case _ApiStokvelResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiStokvelResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ApiStokvelResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double monthlyContribution,  String rules,  int memberCount,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiStokvelResponse() when $default != null:
return $default(_that.id,_that.name,_that.monthlyContribution,_that.rules,_that.memberCount,_that.version);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double monthlyContribution,  String rules,  int memberCount,  int version)  $default,) {final _that = this;
switch (_that) {
case _ApiStokvelResponse():
return $default(_that.id,_that.name,_that.monthlyContribution,_that.rules,_that.memberCount,_that.version);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double monthlyContribution,  String rules,  int memberCount,  int version)?  $default,) {final _that = this;
switch (_that) {
case _ApiStokvelResponse() when $default != null:
return $default(_that.id,_that.name,_that.monthlyContribution,_that.rules,_that.memberCount,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiStokvelResponse implements ApiStokvelResponse {
  const _ApiStokvelResponse({required this.id, required this.name, required this.monthlyContribution, required this.rules, required this.memberCount, required this.version});
  factory _ApiStokvelResponse.fromJson(Map<String, dynamic> json) => _$ApiStokvelResponseFromJson(json);

@override final  String id;
@override final  String name;
@override final  double monthlyContribution;
@override final  String rules;
@override final  int memberCount;
@override final  int version;

/// Create a copy of ApiStokvelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiStokvelResponseCopyWith<_ApiStokvelResponse> get copyWith => __$ApiStokvelResponseCopyWithImpl<_ApiStokvelResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiStokvelResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiStokvelResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.monthlyContribution, monthlyContribution) || other.monthlyContribution == monthlyContribution)&&(identical(other.rules, rules) || other.rules == rules)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,monthlyContribution,rules,memberCount,version);
}

@override
String toString() {
    return 'ApiStokvelResponse(id: $id, name: $name, monthlyContribution: $monthlyContribution, rules: $rules, memberCount: $memberCount, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ApiStokvelResponseCopyWith<$Res> implements $ApiStokvelResponseCopyWith<$Res> {
  factory _$ApiStokvelResponseCopyWith(_ApiStokvelResponse value, $Res Function(_ApiStokvelResponse) _then) = __$ApiStokvelResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double monthlyContribution, String rules, int memberCount, int version
});




}
/// @nodoc
class __$ApiStokvelResponseCopyWithImpl<$Res>
    implements _$ApiStokvelResponseCopyWith<$Res> {
  __$ApiStokvelResponseCopyWithImpl(this._self, this._then);

  final _ApiStokvelResponse _self;
  final $Res Function(_ApiStokvelResponse) _then;

/// Create a copy of ApiStokvelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? monthlyContribution = null,Object? rules = null,Object? memberCount = null,Object? version = null,}) {
  return _then(_ApiStokvelResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,monthlyContribution: null == monthlyContribution ? _self.monthlyContribution : monthlyContribution // ignore: cast_nullable_to_non_nullable
as double,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as String,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ApiCycleResponse {

 String get id; String get stokvelId; int get periodNumber; DateTime get startDate; DateTime get endDate; double get targetAmount; int get version; DateTime? get payoutProcessedAtUtc; DateTime? get closedAtUtc; String get status; int get totalCollectedCents; int get amountDueCents;
/// Create a copy of ApiCycleResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiCycleResponseCopyWith<ApiCycleResponse> get copyWith => _$ApiCycleResponseCopyWithImpl<ApiCycleResponse>(this as ApiCycleResponse, _$identity);

  /// Serializes this ApiCycleResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiCycleResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiCycleResponse&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.stokvelId, _this.stokvelId) || other.stokvelId == _this.stokvelId)&&(identical(other.periodNumber, _this.periodNumber) || other.periodNumber == _this.periodNumber)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.targetAmount, _this.targetAmount) || other.targetAmount == _this.targetAmount)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.payoutProcessedAtUtc, _this.payoutProcessedAtUtc) || other.payoutProcessedAtUtc == _this.payoutProcessedAtUtc)&&(identical(other.closedAtUtc, _this.closedAtUtc) || other.closedAtUtc == _this.closedAtUtc)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.totalCollectedCents, _this.totalCollectedCents) || other.totalCollectedCents == _this.totalCollectedCents)&&(identical(other.amountDueCents, _this.amountDueCents) || other.amountDueCents == _this.amountDueCents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiCycleResponse;
  return Object.hash(runtimeType,_this.id,_this.stokvelId,_this.periodNumber,_this.startDate,_this.endDate,_this.targetAmount,_this.version,_this.payoutProcessedAtUtc,_this.closedAtUtc,_this.status,_this.totalCollectedCents,_this.amountDueCents);
}

@override
String toString() {
  final _this = this as ApiCycleResponse;
  return 'ApiCycleResponse(id: ${_this.id}, stokvelId: ${_this.stokvelId}, periodNumber: ${_this.periodNumber}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, targetAmount: ${_this.targetAmount}, version: ${_this.version}, payoutProcessedAtUtc: ${_this.payoutProcessedAtUtc}, closedAtUtc: ${_this.closedAtUtc}, status: ${_this.status}, totalCollectedCents: ${_this.totalCollectedCents}, amountDueCents: ${_this.amountDueCents})';
}


}

/// @nodoc
abstract mixin class $ApiCycleResponseCopyWith<$Res>  {
  factory $ApiCycleResponseCopyWith(ApiCycleResponse value, $Res Function(ApiCycleResponse) _then) = _$ApiCycleResponseCopyWithImpl;
@useResult
$Res call({
 String id, String stokvelId, int periodNumber, DateTime startDate, DateTime endDate, double targetAmount, int version, DateTime? payoutProcessedAtUtc, DateTime? closedAtUtc, String status, int totalCollectedCents, int amountDueCents
});




}
/// @nodoc
class _$ApiCycleResponseCopyWithImpl<$Res>
    implements $ApiCycleResponseCopyWith<$Res> {
  _$ApiCycleResponseCopyWithImpl(this._self, this._then);

  final ApiCycleResponse _self;
  final $Res Function(ApiCycleResponse) _then;

/// Create a copy of ApiCycleResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stokvelId = null,Object? periodNumber = null,Object? startDate = null,Object? endDate = null,Object? targetAmount = null,Object? version = null,Object? payoutProcessedAtUtc = freezed,Object? closedAtUtc = freezed,Object? status = null,Object? totalCollectedCents = null,Object? amountDueCents = null,}) {
  return _then(ApiCycleResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stokvelId: null == stokvelId ? _self.stokvelId : stokvelId // ignore: cast_nullable_to_non_nullable
as String,periodNumber: null == periodNumber ? _self.periodNumber : periodNumber // ignore: cast_nullable_to_non_nullable
as int,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as double,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,payoutProcessedAtUtc: freezed == payoutProcessedAtUtc ? _self.payoutProcessedAtUtc : payoutProcessedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,closedAtUtc: freezed == closedAtUtc ? _self.closedAtUtc : closedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalCollectedCents: null == totalCollectedCents ? _self.totalCollectedCents : totalCollectedCents // ignore: cast_nullable_to_non_nullable
as int,amountDueCents: null == amountDueCents ? _self.amountDueCents : amountDueCents // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiCycleResponse].
extension ApiCycleResponsePatterns on ApiCycleResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiCycleResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiCycleResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiCycleResponse value)  $default,){
final _that = this;
switch (_that) {
case _ApiCycleResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiCycleResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ApiCycleResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String stokvelId,  int periodNumber,  DateTime startDate,  DateTime endDate,  double targetAmount,  int version,  DateTime? payoutProcessedAtUtc,  DateTime? closedAtUtc,  String status,  int totalCollectedCents,  int amountDueCents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiCycleResponse() when $default != null:
return $default(_that.id,_that.stokvelId,_that.periodNumber,_that.startDate,_that.endDate,_that.targetAmount,_that.version,_that.payoutProcessedAtUtc,_that.closedAtUtc,_that.status,_that.totalCollectedCents,_that.amountDueCents);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String stokvelId,  int periodNumber,  DateTime startDate,  DateTime endDate,  double targetAmount,  int version,  DateTime? payoutProcessedAtUtc,  DateTime? closedAtUtc,  String status,  int totalCollectedCents,  int amountDueCents)  $default,) {final _that = this;
switch (_that) {
case _ApiCycleResponse():
return $default(_that.id,_that.stokvelId,_that.periodNumber,_that.startDate,_that.endDate,_that.targetAmount,_that.version,_that.payoutProcessedAtUtc,_that.closedAtUtc,_that.status,_that.totalCollectedCents,_that.amountDueCents);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String stokvelId,  int periodNumber,  DateTime startDate,  DateTime endDate,  double targetAmount,  int version,  DateTime? payoutProcessedAtUtc,  DateTime? closedAtUtc,  String status,  int totalCollectedCents,  int amountDueCents)?  $default,) {final _that = this;
switch (_that) {
case _ApiCycleResponse() when $default != null:
return $default(_that.id,_that.stokvelId,_that.periodNumber,_that.startDate,_that.endDate,_that.targetAmount,_that.version,_that.payoutProcessedAtUtc,_that.closedAtUtc,_that.status,_that.totalCollectedCents,_that.amountDueCents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiCycleResponse implements ApiCycleResponse {
  const _ApiCycleResponse({required this.id, required this.stokvelId, required this.periodNumber, required this.startDate, required this.endDate, required this.targetAmount, required this.version, required this.payoutProcessedAtUtc, required this.closedAtUtc, required this.status, required this.totalCollectedCents, required this.amountDueCents});
  factory _ApiCycleResponse.fromJson(Map<String, dynamic> json) => _$ApiCycleResponseFromJson(json);

@override final  String id;
@override final  String stokvelId;
@override final  int periodNumber;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override final  double targetAmount;
@override final  int version;
@override final  DateTime? payoutProcessedAtUtc;
@override final  DateTime? closedAtUtc;
@override final  String status;
@override final  int totalCollectedCents;
@override final  int amountDueCents;

/// Create a copy of ApiCycleResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiCycleResponseCopyWith<_ApiCycleResponse> get copyWith => __$ApiCycleResponseCopyWithImpl<_ApiCycleResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiCycleResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiCycleResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.stokvelId, stokvelId) || other.stokvelId == stokvelId)&&(identical(other.periodNumber, periodNumber) || other.periodNumber == periodNumber)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.version, version) || other.version == version)&&(identical(other.payoutProcessedAtUtc, payoutProcessedAtUtc) || other.payoutProcessedAtUtc == payoutProcessedAtUtc)&&(identical(other.closedAtUtc, closedAtUtc) || other.closedAtUtc == closedAtUtc)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalCollectedCents, totalCollectedCents) || other.totalCollectedCents == totalCollectedCents)&&(identical(other.amountDueCents, amountDueCents) || other.amountDueCents == amountDueCents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,stokvelId,periodNumber,startDate,endDate,targetAmount,version,payoutProcessedAtUtc,closedAtUtc,status,totalCollectedCents,amountDueCents);
}

@override
String toString() {
    return 'ApiCycleResponse(id: $id, stokvelId: $stokvelId, periodNumber: $periodNumber, startDate: $startDate, endDate: $endDate, targetAmount: $targetAmount, version: $version, payoutProcessedAtUtc: $payoutProcessedAtUtc, closedAtUtc: $closedAtUtc, status: $status, totalCollectedCents: $totalCollectedCents, amountDueCents: $amountDueCents)';
}


}

/// @nodoc
abstract mixin class _$ApiCycleResponseCopyWith<$Res> implements $ApiCycleResponseCopyWith<$Res> {
  factory _$ApiCycleResponseCopyWith(_ApiCycleResponse value, $Res Function(_ApiCycleResponse) _then) = __$ApiCycleResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String stokvelId, int periodNumber, DateTime startDate, DateTime endDate, double targetAmount, int version, DateTime? payoutProcessedAtUtc, DateTime? closedAtUtc, String status, int totalCollectedCents, int amountDueCents
});




}
/// @nodoc
class __$ApiCycleResponseCopyWithImpl<$Res>
    implements _$ApiCycleResponseCopyWith<$Res> {
  __$ApiCycleResponseCopyWithImpl(this._self, this._then);

  final _ApiCycleResponse _self;
  final $Res Function(_ApiCycleResponse) _then;

/// Create a copy of ApiCycleResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stokvelId = null,Object? periodNumber = null,Object? startDate = null,Object? endDate = null,Object? targetAmount = null,Object? version = null,Object? payoutProcessedAtUtc = freezed,Object? closedAtUtc = freezed,Object? status = null,Object? totalCollectedCents = null,Object? amountDueCents = null,}) {
  return _then(_ApiCycleResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stokvelId: null == stokvelId ? _self.stokvelId : stokvelId // ignore: cast_nullable_to_non_nullable
as String,periodNumber: null == periodNumber ? _self.periodNumber : periodNumber // ignore: cast_nullable_to_non_nullable
as int,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as double,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,payoutProcessedAtUtc: freezed == payoutProcessedAtUtc ? _self.payoutProcessedAtUtc : payoutProcessedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,closedAtUtc: freezed == closedAtUtc ? _self.closedAtUtc : closedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalCollectedCents: null == totalCollectedCents ? _self.totalCollectedCents : totalCollectedCents // ignore: cast_nullable_to_non_nullable
as int,amountDueCents: null == amountDueCents ? _self.amountDueCents : amountDueCents // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ApiContributionResponse {

 String get id; String get stokvelId; String get userId; int get cycle; String get cycleId; double get amount; DateTime get recordedAt;
/// Create a copy of ApiContributionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiContributionResponseCopyWith<ApiContributionResponse> get copyWith => _$ApiContributionResponseCopyWithImpl<ApiContributionResponse>(this as ApiContributionResponse, _$identity);

  /// Serializes this ApiContributionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiContributionResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiContributionResponse&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.stokvelId, _this.stokvelId) || other.stokvelId == _this.stokvelId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.cycle, _this.cycle) || other.cycle == _this.cycle)&&(identical(other.cycleId, _this.cycleId) || other.cycleId == _this.cycleId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.recordedAt, _this.recordedAt) || other.recordedAt == _this.recordedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiContributionResponse;
  return Object.hash(runtimeType,_this.id,_this.stokvelId,_this.userId,_this.cycle,_this.cycleId,_this.amount,_this.recordedAt);
}

@override
String toString() {
  final _this = this as ApiContributionResponse;
  return 'ApiContributionResponse(id: ${_this.id}, stokvelId: ${_this.stokvelId}, userId: ${_this.userId}, cycle: ${_this.cycle}, cycleId: ${_this.cycleId}, amount: ${_this.amount}, recordedAt: ${_this.recordedAt})';
}


}

/// @nodoc
abstract mixin class $ApiContributionResponseCopyWith<$Res>  {
  factory $ApiContributionResponseCopyWith(ApiContributionResponse value, $Res Function(ApiContributionResponse) _then) = _$ApiContributionResponseCopyWithImpl;
@useResult
$Res call({
 String id, String stokvelId, String userId, int cycle, String cycleId, double amount, DateTime recordedAt
});




}
/// @nodoc
class _$ApiContributionResponseCopyWithImpl<$Res>
    implements $ApiContributionResponseCopyWith<$Res> {
  _$ApiContributionResponseCopyWithImpl(this._self, this._then);

  final ApiContributionResponse _self;
  final $Res Function(ApiContributionResponse) _then;

/// Create a copy of ApiContributionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stokvelId = null,Object? userId = null,Object? cycle = null,Object? cycleId = null,Object? amount = null,Object? recordedAt = null,}) {
  return _then(ApiContributionResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stokvelId: null == stokvelId ? _self.stokvelId : stokvelId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as int,cycleId: null == cycleId ? _self.cycleId : cycleId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,recordedAt: null == recordedAt ? _self.recordedAt : recordedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiContributionResponse].
extension ApiContributionResponsePatterns on ApiContributionResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiContributionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiContributionResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiContributionResponse value)  $default,){
final _that = this;
switch (_that) {
case _ApiContributionResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiContributionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ApiContributionResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String stokvelId,  String userId,  int cycle,  String cycleId,  double amount,  DateTime recordedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiContributionResponse() when $default != null:
return $default(_that.id,_that.stokvelId,_that.userId,_that.cycle,_that.cycleId,_that.amount,_that.recordedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String stokvelId,  String userId,  int cycle,  String cycleId,  double amount,  DateTime recordedAt)  $default,) {final _that = this;
switch (_that) {
case _ApiContributionResponse():
return $default(_that.id,_that.stokvelId,_that.userId,_that.cycle,_that.cycleId,_that.amount,_that.recordedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String stokvelId,  String userId,  int cycle,  String cycleId,  double amount,  DateTime recordedAt)?  $default,) {final _that = this;
switch (_that) {
case _ApiContributionResponse() when $default != null:
return $default(_that.id,_that.stokvelId,_that.userId,_that.cycle,_that.cycleId,_that.amount,_that.recordedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiContributionResponse implements ApiContributionResponse {
  const _ApiContributionResponse({required this.id, required this.stokvelId, required this.userId, required this.cycle, required this.cycleId, required this.amount, required this.recordedAt});
  factory _ApiContributionResponse.fromJson(Map<String, dynamic> json) => _$ApiContributionResponseFromJson(json);

@override final  String id;
@override final  String stokvelId;
@override final  String userId;
@override final  int cycle;
@override final  String cycleId;
@override final  double amount;
@override final  DateTime recordedAt;

/// Create a copy of ApiContributionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiContributionResponseCopyWith<_ApiContributionResponse> get copyWith => __$ApiContributionResponseCopyWithImpl<_ApiContributionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiContributionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiContributionResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.stokvelId, stokvelId) || other.stokvelId == stokvelId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.cycleId, cycleId) || other.cycleId == cycleId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.recordedAt, recordedAt) || other.recordedAt == recordedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,stokvelId,userId,cycle,cycleId,amount,recordedAt);
}

@override
String toString() {
    return 'ApiContributionResponse(id: $id, stokvelId: $stokvelId, userId: $userId, cycle: $cycle, cycleId: $cycleId, amount: $amount, recordedAt: $recordedAt)';
}


}

/// @nodoc
abstract mixin class _$ApiContributionResponseCopyWith<$Res> implements $ApiContributionResponseCopyWith<$Res> {
  factory _$ApiContributionResponseCopyWith(_ApiContributionResponse value, $Res Function(_ApiContributionResponse) _then) = __$ApiContributionResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String stokvelId, String userId, int cycle, String cycleId, double amount, DateTime recordedAt
});




}
/// @nodoc
class __$ApiContributionResponseCopyWithImpl<$Res>
    implements _$ApiContributionResponseCopyWith<$Res> {
  __$ApiContributionResponseCopyWithImpl(this._self, this._then);

  final _ApiContributionResponse _self;
  final $Res Function(_ApiContributionResponse) _then;

/// Create a copy of ApiContributionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stokvelId = null,Object? userId = null,Object? cycle = null,Object? cycleId = null,Object? amount = null,Object? recordedAt = null,}) {
  return _then(_ApiContributionResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stokvelId: null == stokvelId ? _self.stokvelId : stokvelId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as int,cycleId: null == cycleId ? _self.cycleId : cycleId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,recordedAt: null == recordedAt ? _self.recordedAt : recordedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$ApiActivityFeedItemResponse {

 String get id; String get stokvelId; String get stokvelName; String get type; DateTime get occurredAtUtc; String get summary; String? get relatedUserId; String? get relatedUserName; int? get amountInCents; int? get cycleNumber;
/// Create a copy of ApiActivityFeedItemResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiActivityFeedItemResponseCopyWith<ApiActivityFeedItemResponse> get copyWith => _$ApiActivityFeedItemResponseCopyWithImpl<ApiActivityFeedItemResponse>(this as ApiActivityFeedItemResponse, _$identity);

  /// Serializes this ApiActivityFeedItemResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiActivityFeedItemResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiActivityFeedItemResponse&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.stokvelId, _this.stokvelId) || other.stokvelId == _this.stokvelId)&&(identical(other.stokvelName, _this.stokvelName) || other.stokvelName == _this.stokvelName)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.occurredAtUtc, _this.occurredAtUtc) || other.occurredAtUtc == _this.occurredAtUtc)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.relatedUserId, _this.relatedUserId) || other.relatedUserId == _this.relatedUserId)&&(identical(other.relatedUserName, _this.relatedUserName) || other.relatedUserName == _this.relatedUserName)&&(identical(other.amountInCents, _this.amountInCents) || other.amountInCents == _this.amountInCents)&&(identical(other.cycleNumber, _this.cycleNumber) || other.cycleNumber == _this.cycleNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiActivityFeedItemResponse;
  return Object.hash(runtimeType,_this.id,_this.stokvelId,_this.stokvelName,_this.type,_this.occurredAtUtc,_this.summary,_this.relatedUserId,_this.relatedUserName,_this.amountInCents,_this.cycleNumber);
}

@override
String toString() {
  final _this = this as ApiActivityFeedItemResponse;
  return 'ApiActivityFeedItemResponse(id: ${_this.id}, stokvelId: ${_this.stokvelId}, stokvelName: ${_this.stokvelName}, type: ${_this.type}, occurredAtUtc: ${_this.occurredAtUtc}, summary: ${_this.summary}, relatedUserId: ${_this.relatedUserId}, relatedUserName: ${_this.relatedUserName}, amountInCents: ${_this.amountInCents}, cycleNumber: ${_this.cycleNumber})';
}


}

/// @nodoc
abstract mixin class $ApiActivityFeedItemResponseCopyWith<$Res>  {
  factory $ApiActivityFeedItemResponseCopyWith(ApiActivityFeedItemResponse value, $Res Function(ApiActivityFeedItemResponse) _then) = _$ApiActivityFeedItemResponseCopyWithImpl;
@useResult
$Res call({
 String id, String stokvelId, String stokvelName, String type, DateTime occurredAtUtc, String summary, String? relatedUserId, String? relatedUserName, int? amountInCents, int? cycleNumber
});




}
/// @nodoc
class _$ApiActivityFeedItemResponseCopyWithImpl<$Res>
    implements $ApiActivityFeedItemResponseCopyWith<$Res> {
  _$ApiActivityFeedItemResponseCopyWithImpl(this._self, this._then);

  final ApiActivityFeedItemResponse _self;
  final $Res Function(ApiActivityFeedItemResponse) _then;

/// Create a copy of ApiActivityFeedItemResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stokvelId = null,Object? stokvelName = null,Object? type = null,Object? occurredAtUtc = null,Object? summary = null,Object? relatedUserId = freezed,Object? relatedUserName = freezed,Object? amountInCents = freezed,Object? cycleNumber = freezed,}) {
  return _then(ApiActivityFeedItemResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stokvelId: null == stokvelId ? _self.stokvelId : stokvelId // ignore: cast_nullable_to_non_nullable
as String,stokvelName: null == stokvelName ? _self.stokvelName : stokvelName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,occurredAtUtc: null == occurredAtUtc ? _self.occurredAtUtc : occurredAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,relatedUserId: freezed == relatedUserId ? _self.relatedUserId : relatedUserId // ignore: cast_nullable_to_non_nullable
as String?,relatedUserName: freezed == relatedUserName ? _self.relatedUserName : relatedUserName // ignore: cast_nullable_to_non_nullable
as String?,amountInCents: freezed == amountInCents ? _self.amountInCents : amountInCents // ignore: cast_nullable_to_non_nullable
as int?,cycleNumber: freezed == cycleNumber ? _self.cycleNumber : cycleNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiActivityFeedItemResponse].
extension ApiActivityFeedItemResponsePatterns on ApiActivityFeedItemResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiActivityFeedItemResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiActivityFeedItemResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiActivityFeedItemResponse value)  $default,){
final _that = this;
switch (_that) {
case _ApiActivityFeedItemResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiActivityFeedItemResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ApiActivityFeedItemResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String stokvelId,  String stokvelName,  String type,  DateTime occurredAtUtc,  String summary,  String? relatedUserId,  String? relatedUserName,  int? amountInCents,  int? cycleNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiActivityFeedItemResponse() when $default != null:
return $default(_that.id,_that.stokvelId,_that.stokvelName,_that.type,_that.occurredAtUtc,_that.summary,_that.relatedUserId,_that.relatedUserName,_that.amountInCents,_that.cycleNumber);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String stokvelId,  String stokvelName,  String type,  DateTime occurredAtUtc,  String summary,  String? relatedUserId,  String? relatedUserName,  int? amountInCents,  int? cycleNumber)  $default,) {final _that = this;
switch (_that) {
case _ApiActivityFeedItemResponse():
return $default(_that.id,_that.stokvelId,_that.stokvelName,_that.type,_that.occurredAtUtc,_that.summary,_that.relatedUserId,_that.relatedUserName,_that.amountInCents,_that.cycleNumber);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String stokvelId,  String stokvelName,  String type,  DateTime occurredAtUtc,  String summary,  String? relatedUserId,  String? relatedUserName,  int? amountInCents,  int? cycleNumber)?  $default,) {final _that = this;
switch (_that) {
case _ApiActivityFeedItemResponse() when $default != null:
return $default(_that.id,_that.stokvelId,_that.stokvelName,_that.type,_that.occurredAtUtc,_that.summary,_that.relatedUserId,_that.relatedUserName,_that.amountInCents,_that.cycleNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiActivityFeedItemResponse implements ApiActivityFeedItemResponse {
  const _ApiActivityFeedItemResponse({required this.id, required this.stokvelId, required this.stokvelName, required this.type, required this.occurredAtUtc, required this.summary, required this.relatedUserId, required this.relatedUserName, required this.amountInCents, required this.cycleNumber});
  factory _ApiActivityFeedItemResponse.fromJson(Map<String, dynamic> json) => _$ApiActivityFeedItemResponseFromJson(json);

@override final  String id;
@override final  String stokvelId;
@override final  String stokvelName;
@override final  String type;
@override final  DateTime occurredAtUtc;
@override final  String summary;
@override final  String? relatedUserId;
@override final  String? relatedUserName;
@override final  int? amountInCents;
@override final  int? cycleNumber;

/// Create a copy of ApiActivityFeedItemResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiActivityFeedItemResponseCopyWith<_ApiActivityFeedItemResponse> get copyWith => __$ApiActivityFeedItemResponseCopyWithImpl<_ApiActivityFeedItemResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiActivityFeedItemResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiActivityFeedItemResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.stokvelId, stokvelId) || other.stokvelId == stokvelId)&&(identical(other.stokvelName, stokvelName) || other.stokvelName == stokvelName)&&(identical(other.type, type) || other.type == type)&&(identical(other.occurredAtUtc, occurredAtUtc) || other.occurredAtUtc == occurredAtUtc)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.relatedUserId, relatedUserId) || other.relatedUserId == relatedUserId)&&(identical(other.relatedUserName, relatedUserName) || other.relatedUserName == relatedUserName)&&(identical(other.amountInCents, amountInCents) || other.amountInCents == amountInCents)&&(identical(other.cycleNumber, cycleNumber) || other.cycleNumber == cycleNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,stokvelId,stokvelName,type,occurredAtUtc,summary,relatedUserId,relatedUserName,amountInCents,cycleNumber);
}

@override
String toString() {
    return 'ApiActivityFeedItemResponse(id: $id, stokvelId: $stokvelId, stokvelName: $stokvelName, type: $type, occurredAtUtc: $occurredAtUtc, summary: $summary, relatedUserId: $relatedUserId, relatedUserName: $relatedUserName, amountInCents: $amountInCents, cycleNumber: $cycleNumber)';
}


}

/// @nodoc
abstract mixin class _$ApiActivityFeedItemResponseCopyWith<$Res> implements $ApiActivityFeedItemResponseCopyWith<$Res> {
  factory _$ApiActivityFeedItemResponseCopyWith(_ApiActivityFeedItemResponse value, $Res Function(_ApiActivityFeedItemResponse) _then) = __$ApiActivityFeedItemResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String stokvelId, String stokvelName, String type, DateTime occurredAtUtc, String summary, String? relatedUserId, String? relatedUserName, int? amountInCents, int? cycleNumber
});




}
/// @nodoc
class __$ApiActivityFeedItemResponseCopyWithImpl<$Res>
    implements _$ApiActivityFeedItemResponseCopyWith<$Res> {
  __$ApiActivityFeedItemResponseCopyWithImpl(this._self, this._then);

  final _ApiActivityFeedItemResponse _self;
  final $Res Function(_ApiActivityFeedItemResponse) _then;

/// Create a copy of ApiActivityFeedItemResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stokvelId = null,Object? stokvelName = null,Object? type = null,Object? occurredAtUtc = null,Object? summary = null,Object? relatedUserId = freezed,Object? relatedUserName = freezed,Object? amountInCents = freezed,Object? cycleNumber = freezed,}) {
  return _then(_ApiActivityFeedItemResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stokvelId: null == stokvelId ? _self.stokvelId : stokvelId // ignore: cast_nullable_to_non_nullable
as String,stokvelName: null == stokvelName ? _self.stokvelName : stokvelName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,occurredAtUtc: null == occurredAtUtc ? _self.occurredAtUtc : occurredAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,relatedUserId: freezed == relatedUserId ? _self.relatedUserId : relatedUserId // ignore: cast_nullable_to_non_nullable
as String?,relatedUserName: freezed == relatedUserName ? _self.relatedUserName : relatedUserName // ignore: cast_nullable_to_non_nullable
as String?,amountInCents: freezed == amountInCents ? _self.amountInCents : amountInCents // ignore: cast_nullable_to_non_nullable
as int?,cycleNumber: freezed == cycleNumber ? _self.cycleNumber : cycleNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ApiActivityFeedPageResponse {

 List<ApiActivityFeedItemResponse> get items; String get nextPageToken; int get pageSize;
/// Create a copy of ApiActivityFeedPageResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiActivityFeedPageResponseCopyWith<ApiActivityFeedPageResponse> get copyWith => _$ApiActivityFeedPageResponseCopyWithImpl<ApiActivityFeedPageResponse>(this as ApiActivityFeedPageResponse, _$identity);

  /// Serializes this ApiActivityFeedPageResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiActivityFeedPageResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiActivityFeedPageResponse&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextPageToken, _this.nextPageToken) || other.nextPageToken == _this.nextPageToken)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiActivityFeedPageResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextPageToken,_this.pageSize);
}

@override
String toString() {
  final _this = this as ApiActivityFeedPageResponse;
  return 'ApiActivityFeedPageResponse(items: ${_this.items}, nextPageToken: ${_this.nextPageToken}, pageSize: ${_this.pageSize})';
}


}

/// @nodoc
abstract mixin class $ApiActivityFeedPageResponseCopyWith<$Res>  {
  factory $ApiActivityFeedPageResponseCopyWith(ApiActivityFeedPageResponse value, $Res Function(ApiActivityFeedPageResponse) _then) = _$ApiActivityFeedPageResponseCopyWithImpl;
@useResult
$Res call({
 List<ApiActivityFeedItemResponse> items, String nextPageToken, int pageSize
});




}
/// @nodoc
class _$ApiActivityFeedPageResponseCopyWithImpl<$Res>
    implements $ApiActivityFeedPageResponseCopyWith<$Res> {
  _$ApiActivityFeedPageResponseCopyWithImpl(this._self, this._then);

  final ApiActivityFeedPageResponse _self;
  final $Res Function(ApiActivityFeedPageResponse) _then;

/// Create a copy of ApiActivityFeedPageResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextPageToken = null,Object? pageSize = null,}) {
  return _then(ApiActivityFeedPageResponse(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ApiActivityFeedItemResponse>,nextPageToken: null == nextPageToken ? _self.nextPageToken : nextPageToken // ignore: cast_nullable_to_non_nullable
as String,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiActivityFeedPageResponse].
extension ApiActivityFeedPageResponsePatterns on ApiActivityFeedPageResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiActivityFeedPageResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiActivityFeedPageResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiActivityFeedPageResponse value)  $default,){
final _that = this;
switch (_that) {
case _ApiActivityFeedPageResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiActivityFeedPageResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ApiActivityFeedPageResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ApiActivityFeedItemResponse> items,  String nextPageToken,  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiActivityFeedPageResponse() when $default != null:
return $default(_that.items,_that.nextPageToken,_that.pageSize);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ApiActivityFeedItemResponse> items,  String nextPageToken,  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _ApiActivityFeedPageResponse():
return $default(_that.items,_that.nextPageToken,_that.pageSize);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ApiActivityFeedItemResponse> items,  String nextPageToken,  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _ApiActivityFeedPageResponse() when $default != null:
return $default(_that.items,_that.nextPageToken,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiActivityFeedPageResponse implements ApiActivityFeedPageResponse {
  const _ApiActivityFeedPageResponse({required  List<ApiActivityFeedItemResponse> items, required this.nextPageToken, required this.pageSize}): _items = items;
  factory _ApiActivityFeedPageResponse.fromJson(Map<String, dynamic> json) => _$ApiActivityFeedPageResponseFromJson(json);

 final  List<ApiActivityFeedItemResponse> _items;
@override List<ApiActivityFeedItemResponse> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String nextPageToken;
@override final  int pageSize;

/// Create a copy of ApiActivityFeedPageResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiActivityFeedPageResponseCopyWith<_ApiActivityFeedPageResponse> get copyWith => __$ApiActivityFeedPageResponseCopyWithImpl<_ApiActivityFeedPageResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiActivityFeedPageResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiActivityFeedPageResponse&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextPageToken, nextPageToken) || other.nextPageToken == nextPageToken)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextPageToken,pageSize);
}

@override
String toString() {
    return 'ApiActivityFeedPageResponse(items: $items, nextPageToken: $nextPageToken, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$ApiActivityFeedPageResponseCopyWith<$Res> implements $ApiActivityFeedPageResponseCopyWith<$Res> {
  factory _$ApiActivityFeedPageResponseCopyWith(_ApiActivityFeedPageResponse value, $Res Function(_ApiActivityFeedPageResponse) _then) = __$ApiActivityFeedPageResponseCopyWithImpl;
@override @useResult
$Res call({
 List<ApiActivityFeedItemResponse> items, String nextPageToken, int pageSize
});




}
/// @nodoc
class __$ApiActivityFeedPageResponseCopyWithImpl<$Res>
    implements _$ApiActivityFeedPageResponseCopyWith<$Res> {
  __$ApiActivityFeedPageResponseCopyWithImpl(this._self, this._then);

  final _ApiActivityFeedPageResponse _self;
  final $Res Function(_ApiActivityFeedPageResponse) _then;

/// Create a copy of ApiActivityFeedPageResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextPageToken = null,Object? pageSize = null,}) {
  return _then(_ApiActivityFeedPageResponse(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ApiActivityFeedItemResponse>,nextPageToken: null == nextPageToken ? _self.nextPageToken : nextPageToken // ignore: cast_nullable_to_non_nullable
as String,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ApiCyclePageResponse {

 List<ApiCycleResponse> get items; String get nextPageToken; int get pageSize;
/// Create a copy of ApiCyclePageResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiCyclePageResponseCopyWith<ApiCyclePageResponse> get copyWith => _$ApiCyclePageResponseCopyWithImpl<ApiCyclePageResponse>(this as ApiCyclePageResponse, _$identity);

  /// Serializes this ApiCyclePageResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiCyclePageResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiCyclePageResponse&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextPageToken, _this.nextPageToken) || other.nextPageToken == _this.nextPageToken)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiCyclePageResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextPageToken,_this.pageSize);
}

@override
String toString() {
  final _this = this as ApiCyclePageResponse;
  return 'ApiCyclePageResponse(items: ${_this.items}, nextPageToken: ${_this.nextPageToken}, pageSize: ${_this.pageSize})';
}


}

/// @nodoc
abstract mixin class $ApiCyclePageResponseCopyWith<$Res>  {
  factory $ApiCyclePageResponseCopyWith(ApiCyclePageResponse value, $Res Function(ApiCyclePageResponse) _then) = _$ApiCyclePageResponseCopyWithImpl;
@useResult
$Res call({
 List<ApiCycleResponse> items, String nextPageToken, int pageSize
});




}
/// @nodoc
class _$ApiCyclePageResponseCopyWithImpl<$Res>
    implements $ApiCyclePageResponseCopyWith<$Res> {
  _$ApiCyclePageResponseCopyWithImpl(this._self, this._then);

  final ApiCyclePageResponse _self;
  final $Res Function(ApiCyclePageResponse) _then;

/// Create a copy of ApiCyclePageResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextPageToken = null,Object? pageSize = null,}) {
  return _then(ApiCyclePageResponse(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ApiCycleResponse>,nextPageToken: null == nextPageToken ? _self.nextPageToken : nextPageToken // ignore: cast_nullable_to_non_nullable
as String,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiCyclePageResponse].
extension ApiCyclePageResponsePatterns on ApiCyclePageResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiCyclePageResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiCyclePageResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiCyclePageResponse value)  $default,){
final _that = this;
switch (_that) {
case _ApiCyclePageResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiCyclePageResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ApiCyclePageResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ApiCycleResponse> items,  String nextPageToken,  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiCyclePageResponse() when $default != null:
return $default(_that.items,_that.nextPageToken,_that.pageSize);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ApiCycleResponse> items,  String nextPageToken,  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _ApiCyclePageResponse():
return $default(_that.items,_that.nextPageToken,_that.pageSize);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ApiCycleResponse> items,  String nextPageToken,  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _ApiCyclePageResponse() when $default != null:
return $default(_that.items,_that.nextPageToken,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiCyclePageResponse implements ApiCyclePageResponse {
  const _ApiCyclePageResponse({required  List<ApiCycleResponse> items, required this.nextPageToken, required this.pageSize}): _items = items;
  factory _ApiCyclePageResponse.fromJson(Map<String, dynamic> json) => _$ApiCyclePageResponseFromJson(json);

 final  List<ApiCycleResponse> _items;
@override List<ApiCycleResponse> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String nextPageToken;
@override final  int pageSize;

/// Create a copy of ApiCyclePageResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiCyclePageResponseCopyWith<_ApiCyclePageResponse> get copyWith => __$ApiCyclePageResponseCopyWithImpl<_ApiCyclePageResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiCyclePageResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiCyclePageResponse&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextPageToken, nextPageToken) || other.nextPageToken == nextPageToken)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextPageToken,pageSize);
}

@override
String toString() {
    return 'ApiCyclePageResponse(items: $items, nextPageToken: $nextPageToken, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$ApiCyclePageResponseCopyWith<$Res> implements $ApiCyclePageResponseCopyWith<$Res> {
  factory _$ApiCyclePageResponseCopyWith(_ApiCyclePageResponse value, $Res Function(_ApiCyclePageResponse) _then) = __$ApiCyclePageResponseCopyWithImpl;
@override @useResult
$Res call({
 List<ApiCycleResponse> items, String nextPageToken, int pageSize
});




}
/// @nodoc
class __$ApiCyclePageResponseCopyWithImpl<$Res>
    implements _$ApiCyclePageResponseCopyWith<$Res> {
  __$ApiCyclePageResponseCopyWithImpl(this._self, this._then);

  final _ApiCyclePageResponse _self;
  final $Res Function(_ApiCyclePageResponse) _then;

/// Create a copy of ApiCyclePageResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextPageToken = null,Object? pageSize = null,}) {
  return _then(_ApiCyclePageResponse(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ApiCycleResponse>,nextPageToken: null == nextPageToken ? _self.nextPageToken : nextPageToken // ignore: cast_nullable_to_non_nullable
as String,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ApiContributionPageResponse {

 List<ApiContributionResponse> get items; String get nextPageToken; int get pageSize;
/// Create a copy of ApiContributionPageResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiContributionPageResponseCopyWith<ApiContributionPageResponse> get copyWith => _$ApiContributionPageResponseCopyWithImpl<ApiContributionPageResponse>(this as ApiContributionPageResponse, _$identity);

  /// Serializes this ApiContributionPageResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiContributionPageResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiContributionPageResponse&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextPageToken, _this.nextPageToken) || other.nextPageToken == _this.nextPageToken)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiContributionPageResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextPageToken,_this.pageSize);
}

@override
String toString() {
  final _this = this as ApiContributionPageResponse;
  return 'ApiContributionPageResponse(items: ${_this.items}, nextPageToken: ${_this.nextPageToken}, pageSize: ${_this.pageSize})';
}


}

/// @nodoc
abstract mixin class $ApiContributionPageResponseCopyWith<$Res>  {
  factory $ApiContributionPageResponseCopyWith(ApiContributionPageResponse value, $Res Function(ApiContributionPageResponse) _then) = _$ApiContributionPageResponseCopyWithImpl;
@useResult
$Res call({
 List<ApiContributionResponse> items, String nextPageToken, int pageSize
});




}
/// @nodoc
class _$ApiContributionPageResponseCopyWithImpl<$Res>
    implements $ApiContributionPageResponseCopyWith<$Res> {
  _$ApiContributionPageResponseCopyWithImpl(this._self, this._then);

  final ApiContributionPageResponse _self;
  final $Res Function(ApiContributionPageResponse) _then;

/// Create a copy of ApiContributionPageResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextPageToken = null,Object? pageSize = null,}) {
  return _then(ApiContributionPageResponse(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ApiContributionResponse>,nextPageToken: null == nextPageToken ? _self.nextPageToken : nextPageToken // ignore: cast_nullable_to_non_nullable
as String,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiContributionPageResponse].
extension ApiContributionPageResponsePatterns on ApiContributionPageResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiContributionPageResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiContributionPageResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiContributionPageResponse value)  $default,){
final _that = this;
switch (_that) {
case _ApiContributionPageResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiContributionPageResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ApiContributionPageResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ApiContributionResponse> items,  String nextPageToken,  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiContributionPageResponse() when $default != null:
return $default(_that.items,_that.nextPageToken,_that.pageSize);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ApiContributionResponse> items,  String nextPageToken,  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _ApiContributionPageResponse():
return $default(_that.items,_that.nextPageToken,_that.pageSize);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ApiContributionResponse> items,  String nextPageToken,  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _ApiContributionPageResponse() when $default != null:
return $default(_that.items,_that.nextPageToken,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiContributionPageResponse implements ApiContributionPageResponse {
  const _ApiContributionPageResponse({required  List<ApiContributionResponse> items, required this.nextPageToken, required this.pageSize}): _items = items;
  factory _ApiContributionPageResponse.fromJson(Map<String, dynamic> json) => _$ApiContributionPageResponseFromJson(json);

 final  List<ApiContributionResponse> _items;
@override List<ApiContributionResponse> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String nextPageToken;
@override final  int pageSize;

/// Create a copy of ApiContributionPageResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiContributionPageResponseCopyWith<_ApiContributionPageResponse> get copyWith => __$ApiContributionPageResponseCopyWithImpl<_ApiContributionPageResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiContributionPageResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiContributionPageResponse&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextPageToken, nextPageToken) || other.nextPageToken == nextPageToken)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextPageToken,pageSize);
}

@override
String toString() {
    return 'ApiContributionPageResponse(items: $items, nextPageToken: $nextPageToken, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$ApiContributionPageResponseCopyWith<$Res> implements $ApiContributionPageResponseCopyWith<$Res> {
  factory _$ApiContributionPageResponseCopyWith(_ApiContributionPageResponse value, $Res Function(_ApiContributionPageResponse) _then) = __$ApiContributionPageResponseCopyWithImpl;
@override @useResult
$Res call({
 List<ApiContributionResponse> items, String nextPageToken, int pageSize
});




}
/// @nodoc
class __$ApiContributionPageResponseCopyWithImpl<$Res>
    implements _$ApiContributionPageResponseCopyWith<$Res> {
  __$ApiContributionPageResponseCopyWithImpl(this._self, this._then);

  final _ApiContributionPageResponse _self;
  final $Res Function(_ApiContributionPageResponse) _then;

/// Create a copy of ApiContributionPageResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextPageToken = null,Object? pageSize = null,}) {
  return _then(_ApiContributionPageResponse(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ApiContributionResponse>,nextPageToken: null == nextPageToken ? _self.nextPageToken : nextPageToken // ignore: cast_nullable_to_non_nullable
as String,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ApiPayoutOrderResponse {

 String get stokvelId; String get cycleId; int get cycleNumber; List<ApiPayoutOrderEntryResponse> get entries;
/// Create a copy of ApiPayoutOrderResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiPayoutOrderResponseCopyWith<ApiPayoutOrderResponse> get copyWith => _$ApiPayoutOrderResponseCopyWithImpl<ApiPayoutOrderResponse>(this as ApiPayoutOrderResponse, _$identity);

  /// Serializes this ApiPayoutOrderResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiPayoutOrderResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiPayoutOrderResponse&&(identical(other.stokvelId, _this.stokvelId) || other.stokvelId == _this.stokvelId)&&(identical(other.cycleId, _this.cycleId) || other.cycleId == _this.cycleId)&&(identical(other.cycleNumber, _this.cycleNumber) || other.cycleNumber == _this.cycleNumber)&&const DeepCollectionEquality().equals(other.entries, _this.entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiPayoutOrderResponse;
  return Object.hash(runtimeType,_this.stokvelId,_this.cycleId,_this.cycleNumber,const DeepCollectionEquality().hash(_this.entries));
}

@override
String toString() {
  final _this = this as ApiPayoutOrderResponse;
  return 'ApiPayoutOrderResponse(stokvelId: ${_this.stokvelId}, cycleId: ${_this.cycleId}, cycleNumber: ${_this.cycleNumber}, entries: ${_this.entries})';
}


}

/// @nodoc
abstract mixin class $ApiPayoutOrderResponseCopyWith<$Res>  {
  factory $ApiPayoutOrderResponseCopyWith(ApiPayoutOrderResponse value, $Res Function(ApiPayoutOrderResponse) _then) = _$ApiPayoutOrderResponseCopyWithImpl;
@useResult
$Res call({
 String stokvelId, String cycleId, int cycleNumber, List<ApiPayoutOrderEntryResponse> entries
});




}
/// @nodoc
class _$ApiPayoutOrderResponseCopyWithImpl<$Res>
    implements $ApiPayoutOrderResponseCopyWith<$Res> {
  _$ApiPayoutOrderResponseCopyWithImpl(this._self, this._then);

  final ApiPayoutOrderResponse _self;
  final $Res Function(ApiPayoutOrderResponse) _then;

/// Create a copy of ApiPayoutOrderResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stokvelId = null,Object? cycleId = null,Object? cycleNumber = null,Object? entries = null,}) {
  return _then(ApiPayoutOrderResponse(
stokvelId: null == stokvelId ? _self.stokvelId : stokvelId // ignore: cast_nullable_to_non_nullable
as String,cycleId: null == cycleId ? _self.cycleId : cycleId // ignore: cast_nullable_to_non_nullable
as String,cycleNumber: null == cycleNumber ? _self.cycleNumber : cycleNumber // ignore: cast_nullable_to_non_nullable
as int,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<ApiPayoutOrderEntryResponse>,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiPayoutOrderResponse].
extension ApiPayoutOrderResponsePatterns on ApiPayoutOrderResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiPayoutOrderResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiPayoutOrderResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiPayoutOrderResponse value)  $default,){
final _that = this;
switch (_that) {
case _ApiPayoutOrderResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiPayoutOrderResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ApiPayoutOrderResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String stokvelId,  String cycleId,  int cycleNumber,  List<ApiPayoutOrderEntryResponse> entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiPayoutOrderResponse() when $default != null:
return $default(_that.stokvelId,_that.cycleId,_that.cycleNumber,_that.entries);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String stokvelId,  String cycleId,  int cycleNumber,  List<ApiPayoutOrderEntryResponse> entries)  $default,) {final _that = this;
switch (_that) {
case _ApiPayoutOrderResponse():
return $default(_that.stokvelId,_that.cycleId,_that.cycleNumber,_that.entries);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String stokvelId,  String cycleId,  int cycleNumber,  List<ApiPayoutOrderEntryResponse> entries)?  $default,) {final _that = this;
switch (_that) {
case _ApiPayoutOrderResponse() when $default != null:
return $default(_that.stokvelId,_that.cycleId,_that.cycleNumber,_that.entries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiPayoutOrderResponse implements ApiPayoutOrderResponse {
  const _ApiPayoutOrderResponse({required this.stokvelId, required this.cycleId, required this.cycleNumber, required  List<ApiPayoutOrderEntryResponse> entries}): _entries = entries;
  factory _ApiPayoutOrderResponse.fromJson(Map<String, dynamic> json) => _$ApiPayoutOrderResponseFromJson(json);

@override final  String stokvelId;
@override final  String cycleId;
@override final  int cycleNumber;
 final  List<ApiPayoutOrderEntryResponse> _entries;
@override List<ApiPayoutOrderEntryResponse> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


/// Create a copy of ApiPayoutOrderResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiPayoutOrderResponseCopyWith<_ApiPayoutOrderResponse> get copyWith => __$ApiPayoutOrderResponseCopyWithImpl<_ApiPayoutOrderResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiPayoutOrderResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiPayoutOrderResponse&&(identical(other.stokvelId, stokvelId) || other.stokvelId == stokvelId)&&(identical(other.cycleId, cycleId) || other.cycleId == cycleId)&&(identical(other.cycleNumber, cycleNumber) || other.cycleNumber == cycleNumber)&&const DeepCollectionEquality().equals(other.entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,stokvelId,cycleId,cycleNumber,const DeepCollectionEquality().hash(_entries));
}

@override
String toString() {
    return 'ApiPayoutOrderResponse(stokvelId: $stokvelId, cycleId: $cycleId, cycleNumber: $cycleNumber, entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$ApiPayoutOrderResponseCopyWith<$Res> implements $ApiPayoutOrderResponseCopyWith<$Res> {
  factory _$ApiPayoutOrderResponseCopyWith(_ApiPayoutOrderResponse value, $Res Function(_ApiPayoutOrderResponse) _then) = __$ApiPayoutOrderResponseCopyWithImpl;
@override @useResult
$Res call({
 String stokvelId, String cycleId, int cycleNumber, List<ApiPayoutOrderEntryResponse> entries
});




}
/// @nodoc
class __$ApiPayoutOrderResponseCopyWithImpl<$Res>
    implements _$ApiPayoutOrderResponseCopyWith<$Res> {
  __$ApiPayoutOrderResponseCopyWithImpl(this._self, this._then);

  final _ApiPayoutOrderResponse _self;
  final $Res Function(_ApiPayoutOrderResponse) _then;

/// Create a copy of ApiPayoutOrderResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stokvelId = null,Object? cycleId = null,Object? cycleNumber = null,Object? entries = null,}) {
  return _then(_ApiPayoutOrderResponse(
stokvelId: null == stokvelId ? _self.stokvelId : stokvelId // ignore: cast_nullable_to_non_nullable
as String,cycleId: null == cycleId ? _self.cycleId : cycleId // ignore: cast_nullable_to_non_nullable
as String,cycleNumber: null == cycleNumber ? _self.cycleNumber : cycleNumber // ignore: cast_nullable_to_non_nullable
as int,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<ApiPayoutOrderEntryResponse>,
  ));
}


}


/// @nodoc
mixin _$ApiPayoutOrderEntryResponse {

 String get memberId; String get memberName; int get position; int get amountInCents; DateTime get payoutDateUtc; String get status;
/// Create a copy of ApiPayoutOrderEntryResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiPayoutOrderEntryResponseCopyWith<ApiPayoutOrderEntryResponse> get copyWith => _$ApiPayoutOrderEntryResponseCopyWithImpl<ApiPayoutOrderEntryResponse>(this as ApiPayoutOrderEntryResponse, _$identity);

  /// Serializes this ApiPayoutOrderEntryResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiPayoutOrderEntryResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiPayoutOrderEntryResponse&&(identical(other.memberId, _this.memberId) || other.memberId == _this.memberId)&&(identical(other.memberName, _this.memberName) || other.memberName == _this.memberName)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.amountInCents, _this.amountInCents) || other.amountInCents == _this.amountInCents)&&(identical(other.payoutDateUtc, _this.payoutDateUtc) || other.payoutDateUtc == _this.payoutDateUtc)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiPayoutOrderEntryResponse;
  return Object.hash(runtimeType,_this.memberId,_this.memberName,_this.position,_this.amountInCents,_this.payoutDateUtc,_this.status);
}

@override
String toString() {
  final _this = this as ApiPayoutOrderEntryResponse;
  return 'ApiPayoutOrderEntryResponse(memberId: ${_this.memberId}, memberName: ${_this.memberName}, position: ${_this.position}, amountInCents: ${_this.amountInCents}, payoutDateUtc: ${_this.payoutDateUtc}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $ApiPayoutOrderEntryResponseCopyWith<$Res>  {
  factory $ApiPayoutOrderEntryResponseCopyWith(ApiPayoutOrderEntryResponse value, $Res Function(ApiPayoutOrderEntryResponse) _then) = _$ApiPayoutOrderEntryResponseCopyWithImpl;
@useResult
$Res call({
 String memberId, String memberName, int position, int amountInCents, DateTime payoutDateUtc, String status
});




}
/// @nodoc
class _$ApiPayoutOrderEntryResponseCopyWithImpl<$Res>
    implements $ApiPayoutOrderEntryResponseCopyWith<$Res> {
  _$ApiPayoutOrderEntryResponseCopyWithImpl(this._self, this._then);

  final ApiPayoutOrderEntryResponse _self;
  final $Res Function(ApiPayoutOrderEntryResponse) _then;

/// Create a copy of ApiPayoutOrderEntryResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberId = null,Object? memberName = null,Object? position = null,Object? amountInCents = null,Object? payoutDateUtc = null,Object? status = null,}) {
  return _then(ApiPayoutOrderEntryResponse(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,amountInCents: null == amountInCents ? _self.amountInCents : amountInCents // ignore: cast_nullable_to_non_nullable
as int,payoutDateUtc: null == payoutDateUtc ? _self.payoutDateUtc : payoutDateUtc // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiPayoutOrderEntryResponse].
extension ApiPayoutOrderEntryResponsePatterns on ApiPayoutOrderEntryResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiPayoutOrderEntryResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiPayoutOrderEntryResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiPayoutOrderEntryResponse value)  $default,){
final _that = this;
switch (_that) {
case _ApiPayoutOrderEntryResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiPayoutOrderEntryResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ApiPayoutOrderEntryResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberId,  String memberName,  int position,  int amountInCents,  DateTime payoutDateUtc,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiPayoutOrderEntryResponse() when $default != null:
return $default(_that.memberId,_that.memberName,_that.position,_that.amountInCents,_that.payoutDateUtc,_that.status);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberId,  String memberName,  int position,  int amountInCents,  DateTime payoutDateUtc,  String status)  $default,) {final _that = this;
switch (_that) {
case _ApiPayoutOrderEntryResponse():
return $default(_that.memberId,_that.memberName,_that.position,_that.amountInCents,_that.payoutDateUtc,_that.status);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberId,  String memberName,  int position,  int amountInCents,  DateTime payoutDateUtc,  String status)?  $default,) {final _that = this;
switch (_that) {
case _ApiPayoutOrderEntryResponse() when $default != null:
return $default(_that.memberId,_that.memberName,_that.position,_that.amountInCents,_that.payoutDateUtc,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiPayoutOrderEntryResponse implements ApiPayoutOrderEntryResponse {
  const _ApiPayoutOrderEntryResponse({required this.memberId, required this.memberName, required this.position, required this.amountInCents, required this.payoutDateUtc, required this.status});
  factory _ApiPayoutOrderEntryResponse.fromJson(Map<String, dynamic> json) => _$ApiPayoutOrderEntryResponseFromJson(json);

@override final  String memberId;
@override final  String memberName;
@override final  int position;
@override final  int amountInCents;
@override final  DateTime payoutDateUtc;
@override final  String status;

/// Create a copy of ApiPayoutOrderEntryResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiPayoutOrderEntryResponseCopyWith<_ApiPayoutOrderEntryResponse> get copyWith => __$ApiPayoutOrderEntryResponseCopyWithImpl<_ApiPayoutOrderEntryResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiPayoutOrderEntryResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiPayoutOrderEntryResponse&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.memberName, memberName) || other.memberName == memberName)&&(identical(other.position, position) || other.position == position)&&(identical(other.amountInCents, amountInCents) || other.amountInCents == amountInCents)&&(identical(other.payoutDateUtc, payoutDateUtc) || other.payoutDateUtc == payoutDateUtc)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,memberId,memberName,position,amountInCents,payoutDateUtc,status);
}

@override
String toString() {
    return 'ApiPayoutOrderEntryResponse(memberId: $memberId, memberName: $memberName, position: $position, amountInCents: $amountInCents, payoutDateUtc: $payoutDateUtc, status: $status)';
}


}

/// @nodoc
abstract mixin class _$ApiPayoutOrderEntryResponseCopyWith<$Res> implements $ApiPayoutOrderEntryResponseCopyWith<$Res> {
  factory _$ApiPayoutOrderEntryResponseCopyWith(_ApiPayoutOrderEntryResponse value, $Res Function(_ApiPayoutOrderEntryResponse) _then) = __$ApiPayoutOrderEntryResponseCopyWithImpl;
@override @useResult
$Res call({
 String memberId, String memberName, int position, int amountInCents, DateTime payoutDateUtc, String status
});




}
/// @nodoc
class __$ApiPayoutOrderEntryResponseCopyWithImpl<$Res>
    implements _$ApiPayoutOrderEntryResponseCopyWith<$Res> {
  __$ApiPayoutOrderEntryResponseCopyWithImpl(this._self, this._then);

  final _ApiPayoutOrderEntryResponse _self;
  final $Res Function(_ApiPayoutOrderEntryResponse) _then;

/// Create a copy of ApiPayoutOrderEntryResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberId = null,Object? memberName = null,Object? position = null,Object? amountInCents = null,Object? payoutDateUtc = null,Object? status = null,}) {
  return _then(_ApiPayoutOrderEntryResponse(
memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,memberName: null == memberName ? _self.memberName : memberName // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,amountInCents: null == amountInCents ? _self.amountInCents : amountInCents // ignore: cast_nullable_to_non_nullable
as int,payoutDateUtc: null == payoutDateUtc ? _self.payoutDateUtc : payoutDateUtc // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
