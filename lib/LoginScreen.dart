import 'package:flutter/material.dart';
import 'package:practical1/CreateScreen.dart';

import 'forget_Password.dart';

class Loginscreen extends StatelessWidget {
  var textemail = TextEditingController();
  var textpassword = TextEditingController();
  var textname = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Colors.teal,
        leading: Icon(Icons.language_sharp),
        title: Text('الدخول الى النظام'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [

                // Image(
                //
                //   fit: BoxFit.cover,
                //     width: double.infinity,
                //     height: 300,
                //     image: AssetImage('images/1.jpg')

                //),
                SizedBox(
                  height: 10,
                ),

                Text(
                  'الدخول ',
                  style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20.0),
                TextFormField(
                  //name
                  controller: textname,
                  keyboardType: TextInputType.text,

                  onFieldSubmitted: (value) {
                    print(value);
                  },
                  decoration: InputDecoration(
                    labelText: 'الاسم',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                  ),
                ),
                SizedBox(height: 15),

                /// Email
                TextFormField(
                  controller: textemail,
                  keyboardType: TextInputType.emailAddress,
                  onFieldSubmitted: (value) {
                    print(value);
                  },
                  decoration: InputDecoration(
                    labelText: 'البريد الالكتروني',
                    prefixIcon: Icon(Icons.email),

                    // هنا نعمل البوردر
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15), // تدوير الزوايا
                      borderSide: BorderSide(color: Colors.blue, width: 2),
                    ),
                  ),
                ),
                SizedBox(height: 15.0),

                /// Password
                TextFormField(
                  controller: textpassword,
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true,
                  onFieldSubmitted: (value) {
                    print(value);
                  },
                  decoration: InputDecoration(
                    labelText: 'كلمة المرور',
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: Icon(Icons.remove_red_eye),

                    // البوردر
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.red, width: 2),
                    ),
                  ),
                ),
                SizedBox(height: 10.0),


                Row(
                  children: [
                    SizedBox(width: 50),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.green,
                        border: Border.all(color: Colors.black, width: 2),

                        borderRadius: BorderRadius.circular(20,),
                      ),
                      child: MaterialButton(
                        onPressed: () {
                          print(textpassword.text);
                          print(textemail.text);
                        },
                        textColor: Colors.white,
                        child: Text('دخول'),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      // decoration: BoxDecoration(
                      //   color: Colors.green,
                      //   border: Border.all(color: Colors.black,width: 1),
                      //   borderRadius: BorderRadius.circular(20)
                      // ),
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => forget_Screen(),
                            ),
                          );
                        },
                        child: Text('هل نسيت كلمة السر ؟'),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("أليس لديك حساب "),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Createscreen(),
                          ),
                        );
                      },
                      child: Text('سجـل الان'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
