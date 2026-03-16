import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:pinput/pinput.dart';


class LocalAuthPage extends StatefulWidget {
  const LocalAuthPage({super.key});

  @override
  State<LocalAuthPage> createState() => _LocalAuthPageState();
}

class _LocalAuthPageState extends State<LocalAuthPage> {

  final LocalAuthentication auth = LocalAuthentication();
  final TextEditingController controller = TextEditingController();
  bool biometricAvailable = false;
  String pin = "1234";
  bool isLoading = false;

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    _checkBiometricAvailability();
  }

 void _checkBiometricAvailability()async{
  try {
    bool available = await auth.canCheckBiometrics;
    setState(() {
      biometricAvailable = available;
    });
    _biometricAuthentication;
  }catch(e){
    print(e.toString());
  }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Column(children: [
        SizedBox(height: 20,),
        Text('Enter PIN', style: TextStyle(fontWeight: FontWeight.w700,color: Colors.black87),),
        Text("Please enter your 4-digit PIN to continue", style: TextStyle(fontSize: 18,color: Colors.grey),),
        SizedBox(height: 32,),
        Pinput(controller: controller,
        length: 4,
          onChanged: _onCompleted,
        ),
        Spacer(),
        if(biometricAvailable)
          Column(
            children: [
              Text("or",style: TextStyle(fontSize: 18, color: Colors.grey),),

              SizedBox(height: 10,),
              InkWell(
                onTap:isLoading? null:_biometricAuthentication,
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(color: Colors.blue[50],shape: BoxShape.circle,border: Border.all(color: Colors.blue[200]!)
                  ),
                  child: isLoading ? CircularProgressIndicator(): Icon(Icons.fingerprint,size: 32,color: Colors.blue[600],),
                ),
              ),

            ],
          )

      ],)),
    );
  }
  void _onCompleted(String enteredPin){
  if(enteredPin == pin){

  }
  }

  Future<void> _biometricAuthentication() async {
  if(!biometricAvailable){
    return;
  }
  setState(() {
    isLoading = true;
  });
  try{
    bool authentication = await auth.authenticate(localizedReason: "",
        biometricOnly: true,
    );
    if(authentication){
      print("insided auth");
    }
  }catch(e){
    print("error ${e.toString()}");
  }
  }
}

enum _SupportState { unknown, supported, unsupported }