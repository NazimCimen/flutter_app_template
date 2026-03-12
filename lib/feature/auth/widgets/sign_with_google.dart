import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/utils/size/app_border_radius_extensions.dart';
import 'package:flutter_template/core/utils/size/constant_size.dart';
import 'package:flutter_template/feature/auth/bloc/auth_cubit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SignWithGoogle extends StatelessWidget {
  final bool isRequestAvaliable;

  const SignWithGoogle({this.isRequestAvaliable = false, super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: context.cXLargeValue * 1.65,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: context.cMediumValue * 0.95),
          shape: RoundedRectangleBorder(borderRadius: context.cBorderRadiusAllMedium),
          side: BorderSide(color: colorScheme.onSurface.withValues(alpha: 0.5), width: 1.5),
        ),
        onPressed: () async {
          await context.read<AuthCubit>().signInWithGoogle();
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(FontAwesomeIcons.google, color: colorScheme.onSurface.withValues(alpha: 0.5)),
            SizedBox(width: context.cSmallValue),
            Text(
              StringConstants.signWithGoogle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
