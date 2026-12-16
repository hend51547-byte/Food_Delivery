import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class TelFields extends StatelessWidget {
  const TelFields({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IntlPhoneField(
      initialCountryCode: 'US',
      showCountryFlag: false,
      disableLengthCheck: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: Color(0xffEFF2F5),
        hintText: "000 000 0000",
        hintStyle: TextStyle(
          color: Color(0xffB3BFCB),
          fontSize: 17,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.black),
        ),
      ),
    );
  }
}
