import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vehicle_radar/components/themes.dart';

class InputForm extends StatefulWidget {
  final String textLabel;
  final Widget? suffixLabel;
  final bool isPassword;
  final TextEditingController? controller;
  final List<TextInputFormatter> formatter;
  final TextInputType? keyboardType;
  final bool disabled;
  final String? placeholder;

  const InputForm({
    super.key,
    required this.textLabel,
    this.suffixLabel,
    this.isPassword = false,
    this.controller,
    this.formatter = const [],
    this.keyboardType,
    this.disabled = false,
    this.placeholder,
  });

  @override
  State<InputForm> createState() => _InputFormState();
}

class _InputFormState extends State<InputForm> {
  bool isObscure = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.textLabel,
                style: Themes.baseTextStyle.copyWith(
                  color: Themes.blackColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              widget.suffixLabel ?? const SizedBox(),
            ],
          ),
          const SizedBox(height: 6),
          TextField(
            enabled: !widget.disabled,
            controller: widget.controller,
            inputFormatters: [...widget.formatter],
            keyboardType: widget.keyboardType,
            maxLines: widget.keyboardType == TextInputType.multiline ? null : 1,
            obscureText: isObscure && widget.isPassword,
            decoration: InputDecoration(
              suffixIcon: () {
                if (!widget.isPassword) {
                  return null;
                }
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      isObscure = !isObscure;
                    });
                  },
                  child: () {
                    if (isObscure) {
                      return const Icon(Icons.visibility_off);
                    }
                    return const Icon(Icons.visibility);
                  }(),
                );
              }(),
              contentPadding: Themes.containerPadding,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              hintText:
                  widget.placeholder ??
                  'Masukan ${widget.textLabel.toLowerCase()} disini ...',
              hintStyle: Themes.baseTextStyle.copyWith(
                color: Themes.grayColor,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
