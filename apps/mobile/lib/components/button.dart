import 'package:flutter/material.dart';
import 'package:vehicle_radar/components/themes.dart';

class ButtonPrimary extends StatelessWidget {
  const ButtonPrimary({
    super.key,
    required this.label,
    this.onPressed,
    this.rounded = false,
    this.loading = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final bool rounded;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextButton(
        onPressed: () {
          FocusManager.instance.primaryFocus?.unfocus();
          if (loading) {
            return;
          }
          onPressed?.call();
        },
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(
            loading ? Themes.primaryColor.withAlpha(100) : Themes.primaryColor,
          ),
          minimumSize: const WidgetStatePropertyAll(Size(double.infinity, 48)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(rounded ? 99 : 10),
            ),
          ),
        ),
        child:
            loading
                ? SizedBox(
                  height: 25,
                  width: 25,
                  child: CircularProgressIndicator(color: Themes.whiteColor),
                )
                : Text(
                  label,
                  style: Themes.subtitleStyle.copyWith(
                    color: Themes.whiteColor,
                  ),
                ),
      ),
    );
  }
}

class ButtonSecondary extends StatelessWidget {
  const ButtonSecondary({
    super.key,
    required this.label,
    this.onPressed,
    this.rounded = false,
    this.loading = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final bool rounded;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextButton(
        onPressed: () {
          FocusManager.instance.primaryFocus?.unfocus();
          if (loading) {
            return;
          }
          onPressed?.call();
        },
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(
            loading ? Themes.blackColor.withAlpha(100) : Themes.blackColor,
          ),
          minimumSize: const WidgetStatePropertyAll(Size(double.infinity, 48)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(rounded ? 99 : 10),
            ),
          ),
        ),
        child:
            loading
                ? SizedBox(
                  height: 25,
                  width: 25,
                  child: CircularProgressIndicator(color: Themes.whiteColor),
                )
                : Text(
                  label,
                  style: Themes.subtitleStyle.copyWith(
                    color: Themes.whiteColor,
                  ),
                ),
      ),
    );
  }
}

class ButtonRainbow extends StatelessWidget {
  const ButtonRainbow({
    super.key,
    required this.label,
    this.onPressed,
    this.rounded = false,
    this.prefixIcon,
    this.loading = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final bool rounded;
  final bool loading;
  final Widget? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(rounded ? 99 : 10),
        gradient: const LinearGradient(
          colors: [Color(0xFF6913D8), Color(0xFFD81313)],
          begin: Alignment(-0.8, -0.4),
        ),
      ),
      child: TextButton(
        onPressed: () {
          FocusManager.instance.primaryFocus?.unfocus();
          if (loading) {
            return;
          }
          onPressed?.call();
        },
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(
            loading ? Themes.whiteColor.withAlpha(50) : Colors.transparent,
          ),
          minimumSize: const WidgetStatePropertyAll(Size(double.infinity, 48)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(rounded ? 99 : 10),
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            prefixIcon ?? const SizedBox(),
            Flexible(
              child:
                  loading
                      ? SizedBox(
                        height: 25,
                        width: 25,
                        child: CircularProgressIndicator(
                          color: Themes.whiteColor,
                        ),
                      )
                      : Text(
                        label,
                        style: Themes.subtitleStyle.copyWith(
                          color: Themes.whiteColor,
                        ),
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
