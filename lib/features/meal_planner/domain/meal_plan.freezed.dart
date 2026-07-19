// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MealPlanRequest {

 CuisineStyle get cuisine; BudgetLevel get budget;/// Prefer new / less-common dishes over standards.
 bool get preferNewDishes;/// Free-form extra request, e.g. allergies.
 String get extraRequest;
/// Create a copy of MealPlanRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealPlanRequestCopyWith<MealPlanRequest> get copyWith => _$MealPlanRequestCopyWithImpl<MealPlanRequest>(this as MealPlanRequest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealPlanRequest&&(identical(other.cuisine, cuisine) || other.cuisine == cuisine)&&(identical(other.budget, budget) || other.budget == budget)&&(identical(other.preferNewDishes, preferNewDishes) || other.preferNewDishes == preferNewDishes)&&(identical(other.extraRequest, extraRequest) || other.extraRequest == extraRequest));
}


@override
int get hashCode => Object.hash(runtimeType,cuisine,budget,preferNewDishes,extraRequest);

@override
String toString() {
  return 'MealPlanRequest(cuisine: $cuisine, budget: $budget, preferNewDishes: $preferNewDishes, extraRequest: $extraRequest)';
}


}

/// @nodoc
abstract mixin class $MealPlanRequestCopyWith<$Res>  {
  factory $MealPlanRequestCopyWith(MealPlanRequest value, $Res Function(MealPlanRequest) _then) = _$MealPlanRequestCopyWithImpl;
@useResult
$Res call({
 CuisineStyle cuisine, BudgetLevel budget, bool preferNewDishes, String extraRequest
});




}
/// @nodoc
class _$MealPlanRequestCopyWithImpl<$Res>
    implements $MealPlanRequestCopyWith<$Res> {
  _$MealPlanRequestCopyWithImpl(this._self, this._then);

  final MealPlanRequest _self;
  final $Res Function(MealPlanRequest) _then;

/// Create a copy of MealPlanRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cuisine = null,Object? budget = null,Object? preferNewDishes = null,Object? extraRequest = null,}) {
  return _then(_self.copyWith(
cuisine: null == cuisine ? _self.cuisine : cuisine // ignore: cast_nullable_to_non_nullable
as CuisineStyle,budget: null == budget ? _self.budget : budget // ignore: cast_nullable_to_non_nullable
as BudgetLevel,preferNewDishes: null == preferNewDishes ? _self.preferNewDishes : preferNewDishes // ignore: cast_nullable_to_non_nullable
as bool,extraRequest: null == extraRequest ? _self.extraRequest : extraRequest // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MealPlanRequest].
extension MealPlanRequestPatterns on MealPlanRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealPlanRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealPlanRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealPlanRequest value)  $default,){
final _that = this;
switch (_that) {
case _MealPlanRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealPlanRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MealPlanRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CuisineStyle cuisine,  BudgetLevel budget,  bool preferNewDishes,  String extraRequest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealPlanRequest() when $default != null:
return $default(_that.cuisine,_that.budget,_that.preferNewDishes,_that.extraRequest);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CuisineStyle cuisine,  BudgetLevel budget,  bool preferNewDishes,  String extraRequest)  $default,) {final _that = this;
switch (_that) {
case _MealPlanRequest():
return $default(_that.cuisine,_that.budget,_that.preferNewDishes,_that.extraRequest);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CuisineStyle cuisine,  BudgetLevel budget,  bool preferNewDishes,  String extraRequest)?  $default,) {final _that = this;
switch (_that) {
case _MealPlanRequest() when $default != null:
return $default(_that.cuisine,_that.budget,_that.preferNewDishes,_that.extraRequest);case _:
  return null;

}
}

}

/// @nodoc


class _MealPlanRequest implements MealPlanRequest {
  const _MealPlanRequest({this.cuisine = CuisineStyle.any, this.budget = BudgetLevel.medium, this.preferNewDishes = false, this.extraRequest = ''});
  

@override@JsonKey() final  CuisineStyle cuisine;
@override@JsonKey() final  BudgetLevel budget;
/// Prefer new / less-common dishes over standards.
@override@JsonKey() final  bool preferNewDishes;
/// Free-form extra request, e.g. allergies.
@override@JsonKey() final  String extraRequest;

/// Create a copy of MealPlanRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealPlanRequestCopyWith<_MealPlanRequest> get copyWith => __$MealPlanRequestCopyWithImpl<_MealPlanRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealPlanRequest&&(identical(other.cuisine, cuisine) || other.cuisine == cuisine)&&(identical(other.budget, budget) || other.budget == budget)&&(identical(other.preferNewDishes, preferNewDishes) || other.preferNewDishes == preferNewDishes)&&(identical(other.extraRequest, extraRequest) || other.extraRequest == extraRequest));
}


@override
int get hashCode => Object.hash(runtimeType,cuisine,budget,preferNewDishes,extraRequest);

@override
String toString() {
  return 'MealPlanRequest(cuisine: $cuisine, budget: $budget, preferNewDishes: $preferNewDishes, extraRequest: $extraRequest)';
}


}

/// @nodoc
abstract mixin class _$MealPlanRequestCopyWith<$Res> implements $MealPlanRequestCopyWith<$Res> {
  factory _$MealPlanRequestCopyWith(_MealPlanRequest value, $Res Function(_MealPlanRequest) _then) = __$MealPlanRequestCopyWithImpl;
@override @useResult
$Res call({
 CuisineStyle cuisine, BudgetLevel budget, bool preferNewDishes, String extraRequest
});




}
/// @nodoc
class __$MealPlanRequestCopyWithImpl<$Res>
    implements _$MealPlanRequestCopyWith<$Res> {
  __$MealPlanRequestCopyWithImpl(this._self, this._then);

  final _MealPlanRequest _self;
  final $Res Function(_MealPlanRequest) _then;

/// Create a copy of MealPlanRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cuisine = null,Object? budget = null,Object? preferNewDishes = null,Object? extraRequest = null,}) {
  return _then(_MealPlanRequest(
cuisine: null == cuisine ? _self.cuisine : cuisine // ignore: cast_nullable_to_non_nullable
as CuisineStyle,budget: null == budget ? _self.budget : budget // ignore: cast_nullable_to_non_nullable
as BudgetLevel,preferNewDishes: null == preferNewDishes ? _self.preferNewDishes : preferNewDishes // ignore: cast_nullable_to_non_nullable
as bool,extraRequest: null == extraRequest ? _self.extraRequest : extraRequest // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$MealPlan {

 String get markdown; DateTime get createdAt;
/// Create a copy of MealPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealPlanCopyWith<MealPlan> get copyWith => _$MealPlanCopyWithImpl<MealPlan>(this as MealPlan, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealPlan&&(identical(other.markdown, markdown) || other.markdown == markdown)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,markdown,createdAt);

@override
String toString() {
  return 'MealPlan(markdown: $markdown, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $MealPlanCopyWith<$Res>  {
  factory $MealPlanCopyWith(MealPlan value, $Res Function(MealPlan) _then) = _$MealPlanCopyWithImpl;
@useResult
$Res call({
 String markdown, DateTime createdAt
});




}
/// @nodoc
class _$MealPlanCopyWithImpl<$Res>
    implements $MealPlanCopyWith<$Res> {
  _$MealPlanCopyWithImpl(this._self, this._then);

  final MealPlan _self;
  final $Res Function(MealPlan) _then;

/// Create a copy of MealPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? markdown = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
markdown: null == markdown ? _self.markdown : markdown // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MealPlan].
extension MealPlanPatterns on MealPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealPlan value)  $default,){
final _that = this;
switch (_that) {
case _MealPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealPlan value)?  $default,){
final _that = this;
switch (_that) {
case _MealPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String markdown,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealPlan() when $default != null:
return $default(_that.markdown,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String markdown,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _MealPlan():
return $default(_that.markdown,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String markdown,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MealPlan() when $default != null:
return $default(_that.markdown,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _MealPlan implements MealPlan {
  const _MealPlan({required this.markdown, required this.createdAt});
  

@override final  String markdown;
@override final  DateTime createdAt;

/// Create a copy of MealPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealPlanCopyWith<_MealPlan> get copyWith => __$MealPlanCopyWithImpl<_MealPlan>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealPlan&&(identical(other.markdown, markdown) || other.markdown == markdown)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,markdown,createdAt);

@override
String toString() {
  return 'MealPlan(markdown: $markdown, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MealPlanCopyWith<$Res> implements $MealPlanCopyWith<$Res> {
  factory _$MealPlanCopyWith(_MealPlan value, $Res Function(_MealPlan) _then) = __$MealPlanCopyWithImpl;
@override @useResult
$Res call({
 String markdown, DateTime createdAt
});




}
/// @nodoc
class __$MealPlanCopyWithImpl<$Res>
    implements _$MealPlanCopyWith<$Res> {
  __$MealPlanCopyWithImpl(this._self, this._then);

  final _MealPlan _self;
  final $Res Function(_MealPlan) _then;

/// Create a copy of MealPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? markdown = null,Object? createdAt = null,}) {
  return _then(_MealPlan(
markdown: null == markdown ? _self.markdown : markdown // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
