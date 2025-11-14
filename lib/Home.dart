import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  var billAmtController = TextEditingController();

  int perCount=1;
  int tipPercent=0;
  num totalBillAmt=0.0;
  num totalTipAmt=0.0;
  num totalAmt=0.0;
  num perPersonAmt=0.0;
  bool iscustomTip=false;

  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Color(0xFFF5F3F4),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("assets/img/logo.png", width: 60, height: 60),
                      SizedBox(width: 11),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              text: "Mr",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              children: [
                                TextSpan(
                                  text: "TIP",
                                  style: TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            "Calculator",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 5,
                child: Card(
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: Colors.white,
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: 15,
                        left: 15,
                        top: 25,
                        bottom: 20,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Total p/person",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 17,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 80, top: 5),
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 15),
                                  child: Text(
                                    "\₹",
                                    style: TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                                Text(
                                  "${perPersonAmt==0.0?"000":perPersonAmt.toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 45,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Container(
                              width: 400,
                              height: 1,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 1.3,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Total bill",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 8,
                                          ),
                                          child: Text(
                                            "\₹",
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF03C9BD),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          "${totalBillAmt==0.0 ? "000" : totalBillAmt.toStringAsFixed(2)}",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 25,
                                            color: Color(0xFF03C9BD),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Total tip",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 8,
                                          ),
                                          child: Text(
                                            "\₹",
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF03C9BD),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          "${totalTipAmt==0.0 ?"000":totalTipAmt.toStringAsFixed(2)}",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 25,
                                            color: Color(0xFF03C9BD),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Container(
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Enter",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text("your bill", style: TextStyle(fontSize: 18)),
                          ],
                        ),
                      ),
                      SizedBox(width: 25),
                      Expanded(
                        flex: 3,
                        child: TextField(
                          controller: billAmtController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            prefix: Text(
                              "\₹",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                style: BorderStyle.none,
                                color: Colors.white,
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: Expanded(
                  flex: 4,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Choose",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text("your tip", style: TextStyle(fontSize: 18)),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(width: 25),
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              InkWell(
                                onTap:(){
                                  tipPercent=10;
                                  updateResult();
                                   },
                                child: Container(
                                  width: 70,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Color(0xFF03C9BD),
                                  ),
                                  child: Center(
                                    child: Text.rich(
                                      TextSpan(
                                        text: "10",
                                        style: TextStyle(
                                          fontSize: 25,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: "\%",
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: (){
                                  tipPercent=15;
                                  updateResult();
                                },
                                child: Container(
                                  margin: EdgeInsets.only(left: 10),
                                  width: 70,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Color(0xFF03C9BD),
                                  ),
                                  child: Center(
                                    child: Text.rich(
                                      TextSpan(
                                        text: "15",
                                        style: TextStyle(
                                          fontSize: 25,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: "\%",
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              InkWell(onTap: (){
                                tipPercent=20;
                                updateResult();
                              },
                                child: Container(
                                  margin: EdgeInsets.only(left: 10),

                                  width: 70,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Color(0xFF03C9BD),
                                  ),
                                  child: Center(
                                    child: Text.rich(
                                      TextSpan(
                                        text: "20",
                                        style: TextStyle(
                                          fontSize: 25,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: "\%",
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Stack(
                            children: [
                              iscustomTip ? Container() :InkWell(
                                onTap: (){
                                  iscustomTip=true;
                                  setState(() {

                                  });
                                },
                                child: Container(
                                  width: 230,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Color(0xFF03C9BD),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Custom tip",
                                      style: TextStyle(
                                        fontSize: 23,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // TextField(
                              //
                              //   keyboardType: TextInputType.number,
                              //   decoration: InputDecoration(
                              //     fillColor: Colors.white,
                              //     filled: true,
                              //     prefix: Text(
                              //       "\%",
                              //       style: TextStyle(
                              //         fontWeight: FontWeight.bold,
                              //         color: Colors.black,
                              //       ),
                              //     ),
                              //     border: OutlineInputBorder(
                              //       borderRadius: BorderRadius.circular(10),
                              //       borderSide: BorderSide(
                              //         style: BorderStyle.none,
                              //         color: Colors.white,
                              //         width: 1,
                              //       ),
                              //     ),
                              //   ),
                              // ),

                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(flex: 2,
                  child: Row(
                    children: [
                      Padding(
                        padding:  EdgeInsets.only(top: 30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Split",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text("the total", style: TextStyle(fontSize: 18)),
                          ],
                        ),
                      ),
                      SizedBox(width: 25),
                      Row(
                        children: [
                          InkWell(onTap: (){
                            if(perCount>1)
                            {
                              perCount--;
                              updateResult();
                            }
                          },
                            child: Container(
                                width: 63,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(topLeft: Radius.circular(10),bottomLeft: Radius.circular(10)),
                                  color: Color(0xFF03C9BD),
                                ),
                                child: Center(
                                  child: Text("-",style: TextStyle(
                                      fontSize: 35,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white
                                  ),
                                  ),
                                )
                            ),
                          ),
                          Container(
                              width: 99,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.white,
                              ),
                              child: Center(
                                child: Text("$perCount",style: TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black
                                ),
                                ),
                              )
                          ),
                          InkWell(onTap: (){
                            perCount++;
                           updateResult();
                          },
                            child: Container(
                                width: 63,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(topRight: Radius.circular(10),bottomRight: Radius.circular(10)),
                                  color: Color(0xFF03C9BD),
                                ),
                                child: Center(
                                  child: Text("+",style: TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white
                                  ),
                                  ),
                                )
                            ),
                          ),
                        ],
                      )
                    ],
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }
  void updateResult()
  {
    if(billAmtController.text!="")
      {
        totalBillAmt=double.parse(billAmtController.text.toString());
        totalTipAmt=totalBillAmt*(tipPercent/100);
        totalAmt=totalBillAmt+totalTipAmt;
        perPersonAmt=totalAmt/perCount;
        setState(() {

        });
      }else{
      perCount=1;
    }
  }
}
