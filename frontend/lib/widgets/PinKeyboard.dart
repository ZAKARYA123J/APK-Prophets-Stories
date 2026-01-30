import 'package:flutter/material.dart';

class PinKeyboard extends StatefulWidget {
  final Function(String) onSubmit;

  const PinKeyboard({super.key, required this.onSubmit});

  @override
  State<PinKeyboard> createState() => _PinKeyboardState();
}

class _PinKeyboardState extends State<PinKeyboard> {
  String pin = "";

  void _onKeyTap(String value) {
    if (pin.length < 4) {
      setState(() {
        pin += value;
      });
    }
  }

  void _onBackspace() {
    if (pin.isNotEmpty) {
      setState(() {
        pin = pin.substring(0, pin.length - 1);
      });
    }
  }

  void _onSubmit() {
    if (pin.length == 4) {
      widget.onSubmit(pin);
    }
  }

  Widget _buildPinBox(int index) {
    return Container(
      width: 50,
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Center(
        child: Text(
          index < pin.length ? "●" : "",
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildKey(String value) {
    return GestureDetector(
      onTap: () => _onKeyTap(value),
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade400, width: 1),
        ),
        child: Center(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackspace() {
    return GestureDetector(
      onTap: _onBackspace,
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade400, width: 1),
        ),
        child: const Icon(Icons.backspace, size: 28, color: Colors.black),
      ),
    );
  }

  Widget _buildSubmit() {
    return GestureDetector(
      onTap: _onSubmit,
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade400, width: 1),
        ),
        child: const Icon(Icons.arrow_forward, size: 28, color: Colors.black),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, _buildPinBox),
        ),
        const SizedBox(height: 32),
        SizedBox(
          width: 258,
          height: 352,
          child: GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 24,
            crossAxisSpacing: 24,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            children: [
              ...List.generate(9, (i) => _buildKey("${i + 1}")),
              _buildBackspace(),
              _buildKey("0"),
              _buildSubmit(),
            ],
          ),
        ),
      ],
    );
  }
}
