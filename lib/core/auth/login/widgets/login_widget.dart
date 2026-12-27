// Modified by Tanuvintech: "Login with" is shown only when the server offers it; no QR sign-in; form on a sheet over the picture.
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/core/auth/login/provider/login_provider.dart';
import 'package:thingsboard_app/core/auth/login/provider/oauth_provider.dart';
import 'package:thingsboard_app/core/auth/login/widgets/footer/login_footer.dart';
import 'package:thingsboard_app/core/auth/login/widgets/full_screen_loader.dart';
import 'package:thingsboard_app/core/auth/login/widgets/header/login_header.dart';
import 'package:thingsboard_app/core/auth/login/widgets/login_page_background.dart';
import 'package:thingsboard_app/core/auth/login/widgets/o_auth_buttons.dart';
import 'package:thingsboard_app/core/auth/login/widgets/text_divider.dart';
import 'package:thingsboard_app/core/auth/login/widgets/text_field.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/utils/ui/visibility_widget.dart';

class LoginWidget extends HookConsumerWidget {
  const LoginWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loading = useState(true);
    final providers = ref.watch(oauthProvider);
    final form = useMemoized(
      () => FormGroup({
        "email": FormControl(
          validators: [Validators.required, Validators.email],
        ),
        "password": FormControl(validators: [Validators.required]),
      }),
    );
    useEffect(() {
      if (providers is! AsyncLoading) {
        loading.value = false;
      }
      return null;
    }, [providers]);
    final mediaQuery = MediaQuery.of(context);
    return Stack(
      children: [
        ReactiveForm(
          formGroup: form,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final top = LoginPageBackground.pictureHeight(context) - 32;
              return SingleChildScrollView(
                padding: EdgeInsets.only(top: top),
                child: Container(
                  constraints: BoxConstraints(
                    minHeight: (constraints.maxHeight - top).clamp(
                      0,
                      double.infinity,
                    ),
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                  ),
                  padding: EdgeInsets.fromLTRB(
                    24,
                    28,
                    24,
                    24 + mediaQuery.padding.bottom,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 14,
                    children: [
                      const LoginHeader(),
                      Text(
                        S.of(context).loginToYourAccount,
                        style: TbTextStyles.titleMedium.copyWith(
                          color: AppColors.primaryNavy,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: AutofillGroup(
                          child: Column(
                            spacing: 12,
                            children: [
                              if (providers.value?.oAuth2Clients.isNotEmpty ??
                                  false) ...[
                              Text(
                                S.of(context).loginWith.toUpperCase(),
                                style: TbTextStyles.labelMedium.copyWith(
                                  fontWeight: FontWeight.w400,
                                        letterSpacing: 0.4,
                                ),
                              ),
                              OAuthButtons(
                                onButtonPressed:
                                    (client) => onOauth2ButtonPressed(
                                      client,
                                      context,
                                      loading,
                                      ref,
                                    ),
                                clients: providers.value?.oAuth2Clients ?? [],
                              ),
                              TextDivider(text: S.of(context).or),
                              ],

                              Column(
                                spacing: 24,
                                children: [
                                  TbTextField(
                                    formControlName: "email",
                                    label: S.of(context).email,
                                    hint: S.of(context).email,
                                    autoFillHints: const [AutofillHints.email],
                                  ),
                                  TbTextField(
                                    formControlName: "password",
                                    label: S.of(context).password,
                                    hint: S.of(context).password,
                                    obscureText: true,
                                    autoFillHints: const [
                                      AutofillHints.password,
                                    ],
                                  ),
                                ],
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: () => onForgotPassword(context),
                                  child: Text(
                                    S.of(context).passwordForgotText,
                                    style: TbTextStyles.labelSmall,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      ReactiveFormConsumer(
                        builder:
                            (context, formGroup, child) => SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.accentAmber,
                                  foregroundColor: AppColors.primaryNavy,
                                ),
                                onPressed:
                                    formGroup.invalid && formGroup.touched
                                        ? null
                                        : () => onLoginPressed(
                                          context,
                                          form,
                                          ref,
                                          loading,
                                        ),
                                child: Text(
                                  S.of(context).login,
                                  style: TbTextStyles.labelLarge.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                      ),
                      const LoginFooter(),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        AnimatedVisibilityWidget(
          show: loading.value || providers is AsyncLoading,
          child: const FullScreenLoader(),
        ),
      ],
    );
  }
}

Future<void> onLoginPressed(
  BuildContext context,
  FormGroup form,
  WidgetRef ref,
  ValueNotifier<bool> loading,
) async {
  FocusScope.of(context).unfocus();
  form.markAllAsTouched();
  if (form.invalid) {
    return;
  }
  final String username = form.control('email').value.toString();
  final String password = form.control('password').value.toString();
  try {
    loading.value = true;
  final res =   await ref.read(loginProvider.notifier).login(username, password);
    
    loading.value = res;
  } catch (e) {
    form.setErrors({"err": {}});
  }
}

Future<void> onOauth2ButtonPressed(
  OAuth2ClientInfo client,
  BuildContext context,
  ValueNotifier<bool> loading,
  WidgetRef ref,
) async {
  FocusScope.of(context).unfocus();
  loading.value = true;
final res =  await  ref.read(loginProvider.notifier).oauthLogin(client.url);
  loading.value = res;
}

Future<void> onForgotPassword(BuildContext context) async {
  context.push('/login/resetPasswordRequest');
}
