
// usage ==> add this to your TextField Or CustomTextField ==> validator: validateNonNegativeNumber,
String? validateNonNegativeNumber(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'This field is required';
  }

  final number = double.tryParse(value);

  if (number == null || number < 0) {
    return 'Value must be greater than or equal to 0';
  }

  return null;
}
