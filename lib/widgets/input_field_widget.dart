import 'package:flutter/material.dart';

class InputFieldWidget extends StatefulWidget {
  final String label;
  final double marginBottom;
  final bool obscureText;
  final TextEditingController? controller;
  final bool readOnly;
  final bool enabled;

  const InputFieldWidget({
    super.key,
    required this.label,
    this.marginBottom = 16,
    this.obscureText = false,
    required this.controller,
    this.readOnly = false,
    this.enabled = true,
  });

  @override
  State<InputFieldWidget> createState() => _InputFieldWidgetState();
}

class _InputFieldWidgetState extends State<InputFieldWidget> {
  late bool _visible;

  @override
  void initState() {
    super.initState();
    _visible = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.marginBottom),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: TextFormField(
          controller: widget.controller,
          obscureText: _visible,
          readOnly: widget.readOnly,
          enabled: widget.enabled,
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.blue),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade200),
            ),
            floatingLabelStyle: TextStyle(color: Colors.blue),
            labelText: widget.label,
            labelStyle: TextStyle(color: Colors.black.withAlpha(60)),
            suffixIcon: widget.obscureText
                ? IconButton(
                    onPressed: () => setState(() {
                      _visible = !_visible;
                    }),
                    icon: Icon(
                      _visible ? Icons.visibility : Icons.visibility_off,
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
