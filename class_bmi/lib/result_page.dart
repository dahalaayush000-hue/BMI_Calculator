
import 'package:flutter/material.dart';
import 'data.dart';
class ResultPage extends StatelessWidget {
  const ResultPage({
    super.key});

  Widget addText(
    double fontSize,
    Color textColor,
    FontWeight fontWeight,
    TextAlign textAlign,
    String text,
  ) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontSize: fontSize,
        color: textColor,
        fontWeight: fontWeight,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 5,
        shadowColor: Colors.orange,
        title: Text(
          'BMI Calculator',
          style: TextStyle(
            fontSize: 25,
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),

      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50),

            addText(
              25,
              Colors.white,
              FontWeight.w900,
              TextAlign.center,
              'Your Result',
            ),

            SizedBox(height: 30),

            Container(
              alignment: Alignment.centerLeft,
              margin: EdgeInsets.only(left: 30),
              child: addText(
                20,
                Colors.white,
                FontWeight.w500,
                TextAlign.left,
                'Gender: ${gender == 1 ? 'Male' : 'Female'}\nAge: $age\nHeight: $heightValue cm\nWeight: $weight kg',
              )
            ),

            //  Container(
            //   alignment: Alignment.centerLeft,
            //   margin: EdgeInsets.only(left: 30),
            //   child: addText(
            //     25,
            //     Colors.white,
            //     FontWeight.w500,
            //     TextAlign.left,
            //     'Age: $age',
            //   )
            // ),


            
            SizedBox(height: 30,),

            Container(
              width: double.infinity,
              height: 400,
              alignment:Alignment.center ,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [

                  addText(30, resultColor, FontWeight(700), TextAlign.center, resultType),
                  SizedBox(height: 30,),
                  addText(40, Colors.white, FontWeight(1000), TextAlign.center,bmi.toStringAsFixed(1)),
                  SizedBox(height: 30,),
                  addText(20, resultColor, FontWeight(1000), TextAlign.center, comment),
                ],
              ),
              // child: Column(
              //   children: [
              //     Text('Normal',
              //     style: TextStyle(
              //       fontSize: 30,
              //       color: Colors.yellow,
              //       fontWeight: FontWeight.bold,
              //     ),),

             

            ),

            SizedBox(height: 30,),









TextButton(
  onPressed: () {
    Navigator.pop(context);
  },
  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(15),
                     decoration: BoxDecoration(
                                color: Colors.teal,
                                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(60),bottomRight: Radius.circular(60)),
                                border: Border.all(color: Colors.orange, width: 3),
                              ),
                        child: Text(
                          'RE-CALCULATE',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 30,
                                      fontWeight: FontWeight(1000), 
                          ),
                        ),
                  
                  ),
),
        ]),
      ),
    );
  }
}
