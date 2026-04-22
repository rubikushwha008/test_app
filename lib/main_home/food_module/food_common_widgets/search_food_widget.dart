import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class SearchFoodWidget extends StatefulWidget {
  final String hint;
  final Function(String value)? onChanged;
  const SearchFoodWidget(
      {super.key, required this.hint, required this.onChanged});

  @override
  State<SearchFoodWidget> createState() => _SearchFoodWidgetState();
}

class _SearchFoodWidgetState extends State<SearchFoodWidget> {
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: TextFormField(
        focusNode: _focusNode,
        autofocus: true,
        inputFormatters: [
          FilteringTextInputFormatter.deny(RegExp(r'^ +')),
        ],
        onChanged: widget.onChanged,
        decoration: InputDecoration(
          fillColor: Colors.white,
          filled: true,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12.0, vertical: 3.0),
          prefixIcon: const Padding(
            padding: EdgeInsets.only(left: 8.0, right: 8.0),
            child: Icon(Icons.search),
          ),
          // border: InputBorder.none,
          border: UnderlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(8.0)),
          hintText: widget.hint,
          hintStyle: const TextStyle(
            color: Color.fromARGB(255, 0, 0, 0),
            fontSize: 13,
            fontFamily: ApplicationFont.manropeFontFamily,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
