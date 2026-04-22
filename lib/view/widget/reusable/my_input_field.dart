import 'package:flutter/material.dart';

class MyInputField extends StatelessWidget {
  final String? title;
  final String hint;
  final TextEditingController? controller;
  final Widget? widget;
  final double? height;
  final double? width;
  final EdgeInsets? contentPadding;

   

  const MyInputField({
    super.key,
    this.title,
    required this.hint,
    this.controller,
    this.widget,
    this.height,
    this.width,
    this.contentPadding,  
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) // ✅ safe null check
            Text(title!),
          const SizedBox(height: 8),
          Container(
            height: height,
            width: width,
            padding: contentPadding,
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.grey,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    readOnly: widget == null ? false : true,
                    autofocus: false,
                    controller: controller,
                    style:  TextStyle(fontSize: 14, color: Colors.grey),
                    decoration:  InputDecoration(
                      hintText: hint,
                      border: InputBorder.none, // ✅ cleaner
                    ),
                  ),
                ),
                        widget == null ? Container() : Container(child: widget), 
              ],
            ),
          ),
        ],
      ),
    );
  }
}