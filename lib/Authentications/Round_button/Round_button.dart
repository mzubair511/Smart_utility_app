import 'package:flutter/material.dart';

class RoundButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final  bool loading ;
  const RoundButton({super.key,
    required this.title,
    required this.onTap,
    this.loading = false
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(

            color:Color(0xFF1E46B1),
            borderRadius: BorderRadius.circular(18)
        ),
        child: Center(
          child: loading? CircularProgressIndicator(color:  Colors.white,):
          Text(title,style: TextStyle(color: Colors.white),),
        ),
      ),
    );
  }
}