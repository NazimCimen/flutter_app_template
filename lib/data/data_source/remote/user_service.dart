import 'package:dartz/dartz.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/error/failure.dart';
import 'package:flutter_template/data/model/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class UserService {
  Future<Either<Failure, UserModel>> getUser();
  Future<Either<Failure, void>> changePassword({required String currentPassword, required String newPassword});

  /// Update user
  Future<Either<Failure, UserModel?>> updateUser({required UserModel user});
}

class UserServiceImpl implements UserService {
  final SupabaseClient _supabase;
  UserServiceImpl({required SupabaseClient supabase}) : _supabase = supabase;
  @override
  Future<Either<Failure, UserModel>> getUser() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        return left(AuthFailure(errorMessage: StringConstants.errorUserSessionNotFound));
      }

      final response = await _supabase.from('user').select().eq('id', user.id).single();

      final userModel = UserModel.fromJson(response);
      return right(userModel);
    } catch (e) {
      return left(ServerFailure(errorMessage: StringConstants.errorOccurred));
    }
  }

  @override
  Future<Either<Failure, void>> changePassword({required String currentPassword, required String newPassword}) async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        return left(AuthFailure(errorMessage: StringConstants.errorUserSessionNotFound));
      }

      // Verify current password by attempting to sign in
      if (user.email != null) {
        try {
          await _supabase.auth.signInWithPassword(email: user.email, password: currentPassword);
          await _supabase.auth.updateUser(UserAttributes(password: newPassword));
        } catch (e) {
          // If sign in fails, the current password is likely incorrect
          return left(AuthFailure(errorMessage: StringConstants.errorIncorrectPassword));
        }
      }

      return right(null);
    } catch (e) {
      return left(ServerFailure(errorMessage: StringConstants.errorOccurred));
    }
  }

  @override
  Future<Either<Failure, UserModel?>> updateUser({required UserModel user}) async {
    try {
      final currentUser = _supabase.auth.currentUser;
      if (currentUser == null) {
        return left(AuthFailure(errorMessage: StringConstants.errorUserSessionNotFound));
      }

      final response = await _supabase.from('user').update(user.toJson()).eq('id', currentUser.id).select().single();

      final updatedUser = UserModel.fromJson(response);
      return right(updatedUser);
    } catch (e) {
      return left(ServerFailure(errorMessage: StringConstants.errorOccurred));
    }
  }
}
