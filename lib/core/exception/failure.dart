import 'package:equatable/equatable.dart';

class FailureFirebase extends Equatable {
  final String? message;
  final int? errorCode;

  const FailureFirebase(this.message, this.errorCode);

  factory FailureFirebase.fromJson(Map<String, dynamic> json) {
    return FailureFirebase(
      json['message'] as String?,
      json['errorCode'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'errorCode': errorCode,
    };
  }

  FailureFirebase copyWith({
    String? message,
    int? errorCode,
  }) {
    return FailureFirebase(
      message ?? this.message,
      errorCode ?? this.errorCode,
    );
  }

  @override
  List<Object?> get props => [message, errorCode];

  @override
  String toString() {
    return 'Failure( message: $message,  errorCode: $errorCode,)';
  }
}
