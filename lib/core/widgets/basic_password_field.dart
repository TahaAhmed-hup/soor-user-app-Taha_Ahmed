import 'package:material_ui/material_ui.dart';

class BasicPasswordField extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? Function(String?)? validator;
  final bool enabled;

  const BasicPasswordField({
    super.key,
    required this.hintText,
     this.controller,
    this.focusNode,
    this.validator,
    this.enabled = true
  });

  @override
  State<BasicPasswordField> createState() => _BasicPasswordFieldState();
}

class _BasicPasswordFieldState extends State<BasicPasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      obscureText: _obscureText,
      validator: widget.validator,
      enabled: widget.enabled,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: TextInputAction.done,
      enableSuggestions: false,
      autocorrect: false,
      decoration: InputDecoration(
        hintText: widget.hintText,
        border: InputBorder.none,
        suffixIcon: widget.enabled ? IconButton(
          icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        ): null
      ),
    );
  }
}
