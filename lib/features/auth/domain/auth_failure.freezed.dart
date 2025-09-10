// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AuthFailure {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() wrongPassword,
    required TResult Function() userNotFound,
    required TResult Function() invalidEmail,
    required TResult Function() networkError,
    required TResult Function() tooManyRequests,
    required TResult Function() userDisabled,
    required TResult Function(String message) unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? wrongPassword,
    TResult? Function()? userNotFound,
    TResult? Function()? invalidEmail,
    TResult? Function()? networkError,
    TResult? Function()? tooManyRequests,
    TResult? Function()? userDisabled,
    TResult? Function(String message)? unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? wrongPassword,
    TResult Function()? userNotFound,
    TResult Function()? invalidEmail,
    TResult Function()? networkError,
    TResult Function()? tooManyRequests,
    TResult Function()? userDisabled,
    TResult Function(String message)? unknown,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WrongPassword value) wrongPassword,
    required TResult Function(UserNotFound value) userNotFound,
    required TResult Function(InvalidEmail value) invalidEmail,
    required TResult Function(NetworkError value) networkError,
    required TResult Function(TooManyRequests value) tooManyRequests,
    required TResult Function(UserDisabled value) userDisabled,
    required TResult Function(Unknown value) unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WrongPassword value)? wrongPassword,
    TResult? Function(UserNotFound value)? userNotFound,
    TResult? Function(InvalidEmail value)? invalidEmail,
    TResult? Function(NetworkError value)? networkError,
    TResult? Function(TooManyRequests value)? tooManyRequests,
    TResult? Function(UserDisabled value)? userDisabled,
    TResult? Function(Unknown value)? unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WrongPassword value)? wrongPassword,
    TResult Function(UserNotFound value)? userNotFound,
    TResult Function(InvalidEmail value)? invalidEmail,
    TResult Function(NetworkError value)? networkError,
    TResult Function(TooManyRequests value)? tooManyRequests,
    TResult Function(UserDisabled value)? userDisabled,
    TResult Function(Unknown value)? unknown,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthFailureCopyWith<$Res> {
  factory $AuthFailureCopyWith(
    AuthFailure value,
    $Res Function(AuthFailure) then,
  ) = _$AuthFailureCopyWithImpl<$Res, AuthFailure>;
}

/// @nodoc
class _$AuthFailureCopyWithImpl<$Res, $Val extends AuthFailure>
    implements $AuthFailureCopyWith<$Res> {
  _$AuthFailureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$WrongPasswordImplCopyWith<$Res> {
  factory _$$WrongPasswordImplCopyWith(
    _$WrongPasswordImpl value,
    $Res Function(_$WrongPasswordImpl) then,
  ) = __$$WrongPasswordImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WrongPasswordImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$WrongPasswordImpl>
    implements _$$WrongPasswordImplCopyWith<$Res> {
  __$$WrongPasswordImplCopyWithImpl(
    _$WrongPasswordImpl _value,
    $Res Function(_$WrongPasswordImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$WrongPasswordImpl extends WrongPassword {
  const _$WrongPasswordImpl() : super._();

  @override
  String toString() {
    return 'AuthFailure.wrongPassword()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$WrongPasswordImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() wrongPassword,
    required TResult Function() userNotFound,
    required TResult Function() invalidEmail,
    required TResult Function() networkError,
    required TResult Function() tooManyRequests,
    required TResult Function() userDisabled,
    required TResult Function(String message) unknown,
  }) {
    return wrongPassword();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? wrongPassword,
    TResult? Function()? userNotFound,
    TResult? Function()? invalidEmail,
    TResult? Function()? networkError,
    TResult? Function()? tooManyRequests,
    TResult? Function()? userDisabled,
    TResult? Function(String message)? unknown,
  }) {
    return wrongPassword?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? wrongPassword,
    TResult Function()? userNotFound,
    TResult Function()? invalidEmail,
    TResult Function()? networkError,
    TResult Function()? tooManyRequests,
    TResult Function()? userDisabled,
    TResult Function(String message)? unknown,
    required TResult orElse(),
  }) {
    if (wrongPassword != null) {
      return wrongPassword();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WrongPassword value) wrongPassword,
    required TResult Function(UserNotFound value) userNotFound,
    required TResult Function(InvalidEmail value) invalidEmail,
    required TResult Function(NetworkError value) networkError,
    required TResult Function(TooManyRequests value) tooManyRequests,
    required TResult Function(UserDisabled value) userDisabled,
    required TResult Function(Unknown value) unknown,
  }) {
    return wrongPassword(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WrongPassword value)? wrongPassword,
    TResult? Function(UserNotFound value)? userNotFound,
    TResult? Function(InvalidEmail value)? invalidEmail,
    TResult? Function(NetworkError value)? networkError,
    TResult? Function(TooManyRequests value)? tooManyRequests,
    TResult? Function(UserDisabled value)? userDisabled,
    TResult? Function(Unknown value)? unknown,
  }) {
    return wrongPassword?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WrongPassword value)? wrongPassword,
    TResult Function(UserNotFound value)? userNotFound,
    TResult Function(InvalidEmail value)? invalidEmail,
    TResult Function(NetworkError value)? networkError,
    TResult Function(TooManyRequests value)? tooManyRequests,
    TResult Function(UserDisabled value)? userDisabled,
    TResult Function(Unknown value)? unknown,
    required TResult orElse(),
  }) {
    if (wrongPassword != null) {
      return wrongPassword(this);
    }
    return orElse();
  }
}

abstract class WrongPassword extends AuthFailure {
  const factory WrongPassword() = _$WrongPasswordImpl;
  const WrongPassword._() : super._();
}

/// @nodoc
abstract class _$$UserNotFoundImplCopyWith<$Res> {
  factory _$$UserNotFoundImplCopyWith(
    _$UserNotFoundImpl value,
    $Res Function(_$UserNotFoundImpl) then,
  ) = __$$UserNotFoundImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$UserNotFoundImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$UserNotFoundImpl>
    implements _$$UserNotFoundImplCopyWith<$Res> {
  __$$UserNotFoundImplCopyWithImpl(
    _$UserNotFoundImpl _value,
    $Res Function(_$UserNotFoundImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UserNotFoundImpl extends UserNotFound {
  const _$UserNotFoundImpl() : super._();

  @override
  String toString() {
    return 'AuthFailure.userNotFound()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$UserNotFoundImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() wrongPassword,
    required TResult Function() userNotFound,
    required TResult Function() invalidEmail,
    required TResult Function() networkError,
    required TResult Function() tooManyRequests,
    required TResult Function() userDisabled,
    required TResult Function(String message) unknown,
  }) {
    return userNotFound();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? wrongPassword,
    TResult? Function()? userNotFound,
    TResult? Function()? invalidEmail,
    TResult? Function()? networkError,
    TResult? Function()? tooManyRequests,
    TResult? Function()? userDisabled,
    TResult? Function(String message)? unknown,
  }) {
    return userNotFound?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? wrongPassword,
    TResult Function()? userNotFound,
    TResult Function()? invalidEmail,
    TResult Function()? networkError,
    TResult Function()? tooManyRequests,
    TResult Function()? userDisabled,
    TResult Function(String message)? unknown,
    required TResult orElse(),
  }) {
    if (userNotFound != null) {
      return userNotFound();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WrongPassword value) wrongPassword,
    required TResult Function(UserNotFound value) userNotFound,
    required TResult Function(InvalidEmail value) invalidEmail,
    required TResult Function(NetworkError value) networkError,
    required TResult Function(TooManyRequests value) tooManyRequests,
    required TResult Function(UserDisabled value) userDisabled,
    required TResult Function(Unknown value) unknown,
  }) {
    return userNotFound(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WrongPassword value)? wrongPassword,
    TResult? Function(UserNotFound value)? userNotFound,
    TResult? Function(InvalidEmail value)? invalidEmail,
    TResult? Function(NetworkError value)? networkError,
    TResult? Function(TooManyRequests value)? tooManyRequests,
    TResult? Function(UserDisabled value)? userDisabled,
    TResult? Function(Unknown value)? unknown,
  }) {
    return userNotFound?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WrongPassword value)? wrongPassword,
    TResult Function(UserNotFound value)? userNotFound,
    TResult Function(InvalidEmail value)? invalidEmail,
    TResult Function(NetworkError value)? networkError,
    TResult Function(TooManyRequests value)? tooManyRequests,
    TResult Function(UserDisabled value)? userDisabled,
    TResult Function(Unknown value)? unknown,
    required TResult orElse(),
  }) {
    if (userNotFound != null) {
      return userNotFound(this);
    }
    return orElse();
  }
}

abstract class UserNotFound extends AuthFailure {
  const factory UserNotFound() = _$UserNotFoundImpl;
  const UserNotFound._() : super._();
}

/// @nodoc
abstract class _$$InvalidEmailImplCopyWith<$Res> {
  factory _$$InvalidEmailImplCopyWith(
    _$InvalidEmailImpl value,
    $Res Function(_$InvalidEmailImpl) then,
  ) = __$$InvalidEmailImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InvalidEmailImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$InvalidEmailImpl>
    implements _$$InvalidEmailImplCopyWith<$Res> {
  __$$InvalidEmailImplCopyWithImpl(
    _$InvalidEmailImpl _value,
    $Res Function(_$InvalidEmailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InvalidEmailImpl extends InvalidEmail {
  const _$InvalidEmailImpl() : super._();

  @override
  String toString() {
    return 'AuthFailure.invalidEmail()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InvalidEmailImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() wrongPassword,
    required TResult Function() userNotFound,
    required TResult Function() invalidEmail,
    required TResult Function() networkError,
    required TResult Function() tooManyRequests,
    required TResult Function() userDisabled,
    required TResult Function(String message) unknown,
  }) {
    return invalidEmail();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? wrongPassword,
    TResult? Function()? userNotFound,
    TResult? Function()? invalidEmail,
    TResult? Function()? networkError,
    TResult? Function()? tooManyRequests,
    TResult? Function()? userDisabled,
    TResult? Function(String message)? unknown,
  }) {
    return invalidEmail?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? wrongPassword,
    TResult Function()? userNotFound,
    TResult Function()? invalidEmail,
    TResult Function()? networkError,
    TResult Function()? tooManyRequests,
    TResult Function()? userDisabled,
    TResult Function(String message)? unknown,
    required TResult orElse(),
  }) {
    if (invalidEmail != null) {
      return invalidEmail();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WrongPassword value) wrongPassword,
    required TResult Function(UserNotFound value) userNotFound,
    required TResult Function(InvalidEmail value) invalidEmail,
    required TResult Function(NetworkError value) networkError,
    required TResult Function(TooManyRequests value) tooManyRequests,
    required TResult Function(UserDisabled value) userDisabled,
    required TResult Function(Unknown value) unknown,
  }) {
    return invalidEmail(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WrongPassword value)? wrongPassword,
    TResult? Function(UserNotFound value)? userNotFound,
    TResult? Function(InvalidEmail value)? invalidEmail,
    TResult? Function(NetworkError value)? networkError,
    TResult? Function(TooManyRequests value)? tooManyRequests,
    TResult? Function(UserDisabled value)? userDisabled,
    TResult? Function(Unknown value)? unknown,
  }) {
    return invalidEmail?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WrongPassword value)? wrongPassword,
    TResult Function(UserNotFound value)? userNotFound,
    TResult Function(InvalidEmail value)? invalidEmail,
    TResult Function(NetworkError value)? networkError,
    TResult Function(TooManyRequests value)? tooManyRequests,
    TResult Function(UserDisabled value)? userDisabled,
    TResult Function(Unknown value)? unknown,
    required TResult orElse(),
  }) {
    if (invalidEmail != null) {
      return invalidEmail(this);
    }
    return orElse();
  }
}

abstract class InvalidEmail extends AuthFailure {
  const factory InvalidEmail() = _$InvalidEmailImpl;
  const InvalidEmail._() : super._();
}

/// @nodoc
abstract class _$$NetworkErrorImplCopyWith<$Res> {
  factory _$$NetworkErrorImplCopyWith(
    _$NetworkErrorImpl value,
    $Res Function(_$NetworkErrorImpl) then,
  ) = __$$NetworkErrorImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$NetworkErrorImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$NetworkErrorImpl>
    implements _$$NetworkErrorImplCopyWith<$Res> {
  __$$NetworkErrorImplCopyWithImpl(
    _$NetworkErrorImpl _value,
    $Res Function(_$NetworkErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$NetworkErrorImpl extends NetworkError {
  const _$NetworkErrorImpl() : super._();

  @override
  String toString() {
    return 'AuthFailure.networkError()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$NetworkErrorImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() wrongPassword,
    required TResult Function() userNotFound,
    required TResult Function() invalidEmail,
    required TResult Function() networkError,
    required TResult Function() tooManyRequests,
    required TResult Function() userDisabled,
    required TResult Function(String message) unknown,
  }) {
    return networkError();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? wrongPassword,
    TResult? Function()? userNotFound,
    TResult? Function()? invalidEmail,
    TResult? Function()? networkError,
    TResult? Function()? tooManyRequests,
    TResult? Function()? userDisabled,
    TResult? Function(String message)? unknown,
  }) {
    return networkError?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? wrongPassword,
    TResult Function()? userNotFound,
    TResult Function()? invalidEmail,
    TResult Function()? networkError,
    TResult Function()? tooManyRequests,
    TResult Function()? userDisabled,
    TResult Function(String message)? unknown,
    required TResult orElse(),
  }) {
    if (networkError != null) {
      return networkError();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WrongPassword value) wrongPassword,
    required TResult Function(UserNotFound value) userNotFound,
    required TResult Function(InvalidEmail value) invalidEmail,
    required TResult Function(NetworkError value) networkError,
    required TResult Function(TooManyRequests value) tooManyRequests,
    required TResult Function(UserDisabled value) userDisabled,
    required TResult Function(Unknown value) unknown,
  }) {
    return networkError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WrongPassword value)? wrongPassword,
    TResult? Function(UserNotFound value)? userNotFound,
    TResult? Function(InvalidEmail value)? invalidEmail,
    TResult? Function(NetworkError value)? networkError,
    TResult? Function(TooManyRequests value)? tooManyRequests,
    TResult? Function(UserDisabled value)? userDisabled,
    TResult? Function(Unknown value)? unknown,
  }) {
    return networkError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WrongPassword value)? wrongPassword,
    TResult Function(UserNotFound value)? userNotFound,
    TResult Function(InvalidEmail value)? invalidEmail,
    TResult Function(NetworkError value)? networkError,
    TResult Function(TooManyRequests value)? tooManyRequests,
    TResult Function(UserDisabled value)? userDisabled,
    TResult Function(Unknown value)? unknown,
    required TResult orElse(),
  }) {
    if (networkError != null) {
      return networkError(this);
    }
    return orElse();
  }
}

abstract class NetworkError extends AuthFailure {
  const factory NetworkError() = _$NetworkErrorImpl;
  const NetworkError._() : super._();
}

/// @nodoc
abstract class _$$TooManyRequestsImplCopyWith<$Res> {
  factory _$$TooManyRequestsImplCopyWith(
    _$TooManyRequestsImpl value,
    $Res Function(_$TooManyRequestsImpl) then,
  ) = __$$TooManyRequestsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TooManyRequestsImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$TooManyRequestsImpl>
    implements _$$TooManyRequestsImplCopyWith<$Res> {
  __$$TooManyRequestsImplCopyWithImpl(
    _$TooManyRequestsImpl _value,
    $Res Function(_$TooManyRequestsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TooManyRequestsImpl extends TooManyRequests {
  const _$TooManyRequestsImpl() : super._();

  @override
  String toString() {
    return 'AuthFailure.tooManyRequests()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$TooManyRequestsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() wrongPassword,
    required TResult Function() userNotFound,
    required TResult Function() invalidEmail,
    required TResult Function() networkError,
    required TResult Function() tooManyRequests,
    required TResult Function() userDisabled,
    required TResult Function(String message) unknown,
  }) {
    return tooManyRequests();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? wrongPassword,
    TResult? Function()? userNotFound,
    TResult? Function()? invalidEmail,
    TResult? Function()? networkError,
    TResult? Function()? tooManyRequests,
    TResult? Function()? userDisabled,
    TResult? Function(String message)? unknown,
  }) {
    return tooManyRequests?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? wrongPassword,
    TResult Function()? userNotFound,
    TResult Function()? invalidEmail,
    TResult Function()? networkError,
    TResult Function()? tooManyRequests,
    TResult Function()? userDisabled,
    TResult Function(String message)? unknown,
    required TResult orElse(),
  }) {
    if (tooManyRequests != null) {
      return tooManyRequests();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WrongPassword value) wrongPassword,
    required TResult Function(UserNotFound value) userNotFound,
    required TResult Function(InvalidEmail value) invalidEmail,
    required TResult Function(NetworkError value) networkError,
    required TResult Function(TooManyRequests value) tooManyRequests,
    required TResult Function(UserDisabled value) userDisabled,
    required TResult Function(Unknown value) unknown,
  }) {
    return tooManyRequests(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WrongPassword value)? wrongPassword,
    TResult? Function(UserNotFound value)? userNotFound,
    TResult? Function(InvalidEmail value)? invalidEmail,
    TResult? Function(NetworkError value)? networkError,
    TResult? Function(TooManyRequests value)? tooManyRequests,
    TResult? Function(UserDisabled value)? userDisabled,
    TResult? Function(Unknown value)? unknown,
  }) {
    return tooManyRequests?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WrongPassword value)? wrongPassword,
    TResult Function(UserNotFound value)? userNotFound,
    TResult Function(InvalidEmail value)? invalidEmail,
    TResult Function(NetworkError value)? networkError,
    TResult Function(TooManyRequests value)? tooManyRequests,
    TResult Function(UserDisabled value)? userDisabled,
    TResult Function(Unknown value)? unknown,
    required TResult orElse(),
  }) {
    if (tooManyRequests != null) {
      return tooManyRequests(this);
    }
    return orElse();
  }
}

abstract class TooManyRequests extends AuthFailure {
  const factory TooManyRequests() = _$TooManyRequestsImpl;
  const TooManyRequests._() : super._();
}

/// @nodoc
abstract class _$$UserDisabledImplCopyWith<$Res> {
  factory _$$UserDisabledImplCopyWith(
    _$UserDisabledImpl value,
    $Res Function(_$UserDisabledImpl) then,
  ) = __$$UserDisabledImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$UserDisabledImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$UserDisabledImpl>
    implements _$$UserDisabledImplCopyWith<$Res> {
  __$$UserDisabledImplCopyWithImpl(
    _$UserDisabledImpl _value,
    $Res Function(_$UserDisabledImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UserDisabledImpl extends UserDisabled {
  const _$UserDisabledImpl() : super._();

  @override
  String toString() {
    return 'AuthFailure.userDisabled()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$UserDisabledImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() wrongPassword,
    required TResult Function() userNotFound,
    required TResult Function() invalidEmail,
    required TResult Function() networkError,
    required TResult Function() tooManyRequests,
    required TResult Function() userDisabled,
    required TResult Function(String message) unknown,
  }) {
    return userDisabled();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? wrongPassword,
    TResult? Function()? userNotFound,
    TResult? Function()? invalidEmail,
    TResult? Function()? networkError,
    TResult? Function()? tooManyRequests,
    TResult? Function()? userDisabled,
    TResult? Function(String message)? unknown,
  }) {
    return userDisabled?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? wrongPassword,
    TResult Function()? userNotFound,
    TResult Function()? invalidEmail,
    TResult Function()? networkError,
    TResult Function()? tooManyRequests,
    TResult Function()? userDisabled,
    TResult Function(String message)? unknown,
    required TResult orElse(),
  }) {
    if (userDisabled != null) {
      return userDisabled();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WrongPassword value) wrongPassword,
    required TResult Function(UserNotFound value) userNotFound,
    required TResult Function(InvalidEmail value) invalidEmail,
    required TResult Function(NetworkError value) networkError,
    required TResult Function(TooManyRequests value) tooManyRequests,
    required TResult Function(UserDisabled value) userDisabled,
    required TResult Function(Unknown value) unknown,
  }) {
    return userDisabled(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WrongPassword value)? wrongPassword,
    TResult? Function(UserNotFound value)? userNotFound,
    TResult? Function(InvalidEmail value)? invalidEmail,
    TResult? Function(NetworkError value)? networkError,
    TResult? Function(TooManyRequests value)? tooManyRequests,
    TResult? Function(UserDisabled value)? userDisabled,
    TResult? Function(Unknown value)? unknown,
  }) {
    return userDisabled?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WrongPassword value)? wrongPassword,
    TResult Function(UserNotFound value)? userNotFound,
    TResult Function(InvalidEmail value)? invalidEmail,
    TResult Function(NetworkError value)? networkError,
    TResult Function(TooManyRequests value)? tooManyRequests,
    TResult Function(UserDisabled value)? userDisabled,
    TResult Function(Unknown value)? unknown,
    required TResult orElse(),
  }) {
    if (userDisabled != null) {
      return userDisabled(this);
    }
    return orElse();
  }
}

abstract class UserDisabled extends AuthFailure {
  const factory UserDisabled() = _$UserDisabledImpl;
  const UserDisabled._() : super._();
}

/// @nodoc
abstract class _$$UnknownImplCopyWith<$Res> {
  factory _$$UnknownImplCopyWith(
    _$UnknownImpl value,
    $Res Function(_$UnknownImpl) then,
  ) = __$$UnknownImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$UnknownImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$UnknownImpl>
    implements _$$UnknownImplCopyWith<$Res> {
  __$$UnknownImplCopyWithImpl(
    _$UnknownImpl _value,
    $Res Function(_$UnknownImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _$UnknownImpl(
        null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$UnknownImpl extends Unknown {
  const _$UnknownImpl(this.message) : super._();

  @override
  final String message;

  @override
  String toString() {
    return 'AuthFailure.unknown(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnknownImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnknownImplCopyWith<_$UnknownImpl> get copyWith =>
      __$$UnknownImplCopyWithImpl<_$UnknownImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() wrongPassword,
    required TResult Function() userNotFound,
    required TResult Function() invalidEmail,
    required TResult Function() networkError,
    required TResult Function() tooManyRequests,
    required TResult Function() userDisabled,
    required TResult Function(String message) unknown,
  }) {
    return unknown(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? wrongPassword,
    TResult? Function()? userNotFound,
    TResult? Function()? invalidEmail,
    TResult? Function()? networkError,
    TResult? Function()? tooManyRequests,
    TResult? Function()? userDisabled,
    TResult? Function(String message)? unknown,
  }) {
    return unknown?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? wrongPassword,
    TResult Function()? userNotFound,
    TResult Function()? invalidEmail,
    TResult Function()? networkError,
    TResult Function()? tooManyRequests,
    TResult Function()? userDisabled,
    TResult Function(String message)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WrongPassword value) wrongPassword,
    required TResult Function(UserNotFound value) userNotFound,
    required TResult Function(InvalidEmail value) invalidEmail,
    required TResult Function(NetworkError value) networkError,
    required TResult Function(TooManyRequests value) tooManyRequests,
    required TResult Function(UserDisabled value) userDisabled,
    required TResult Function(Unknown value) unknown,
  }) {
    return unknown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WrongPassword value)? wrongPassword,
    TResult? Function(UserNotFound value)? userNotFound,
    TResult? Function(InvalidEmail value)? invalidEmail,
    TResult? Function(NetworkError value)? networkError,
    TResult? Function(TooManyRequests value)? tooManyRequests,
    TResult? Function(UserDisabled value)? userDisabled,
    TResult? Function(Unknown value)? unknown,
  }) {
    return unknown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WrongPassword value)? wrongPassword,
    TResult Function(UserNotFound value)? userNotFound,
    TResult Function(InvalidEmail value)? invalidEmail,
    TResult Function(NetworkError value)? networkError,
    TResult Function(TooManyRequests value)? tooManyRequests,
    TResult Function(UserDisabled value)? userDisabled,
    TResult Function(Unknown value)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(this);
    }
    return orElse();
  }
}

abstract class Unknown extends AuthFailure {
  const factory Unknown(final String message) = _$UnknownImpl;
  const Unknown._() : super._();

  String get message;

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnknownImplCopyWith<_$UnknownImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
