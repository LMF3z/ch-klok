import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TextFieldTimers extends StatelessWidget {
  final TextEditingController controller;

  const TextFieldTimers({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 57,
      child: TextField(
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        textAlignVertical: TextAlignVertical.center,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          isDense: true,
          contentPadding: EdgeInsets.all(6),
          counterText: '',
          hintText: '00',
        ),
        controller: controller,
      ),
    );
  }
}
