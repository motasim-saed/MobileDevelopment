import 'package:flutter/material.dart';

class forget_Screen extends StatelessWidget {
  //const forget_Screen({super.key});
  var textNmae=TextEditingController();
  var textEmail=TextEditingController();
  var textdatepirthday=TextEditingController();
  var textpassword=TextEditingController();
  var textpasswordagain=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.black12,
              child: Icon(Icons.lock_open, color: Colors.white),
            ),
            SizedBox(width: 20),
            Text('إستعادة كلمة المرور '),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [

              Text(
                  'التحقق من بياناتك',
              style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700),
        
              ),//النص الواضح
              SizedBox(
                height:10,
              ),
              TextFormField(
                keyboardType: TextInputType.text,
                controller: textNmae,
                onFieldSubmitted: (value)
                {
        
        
                },
                decoration: InputDecoration(
                  labelText: 'الاسم',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  )
                ),
        
              ),//name
              SizedBox(
                height: 15,
              ),
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                controller: textEmail,
                onFieldSubmitted: (value)
                {
        
        
                },
                decoration: InputDecoration(
                    labelText: 'البريد الالكتروني',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    )
                ),
        
              ),//email
              SizedBox(
                height: 15,
              ),
              TextFormField(
        
                keyboardType: TextInputType.datetime,
                controller: textdatepirthday,
                onFieldSubmitted: (value)
                {
        
        
                },
                decoration: InputDecoration(
                    labelText: 'تاريخ الميلاد',
                    prefixIcon: Icon(Icons.date_range),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    )
                ),
        
              ),//date pirthday
              SizedBox(
                height: 20,
              ),
              Container(
                height: 3.0,
                // ارتفاع صغير جدًا لجعله يبدو كخط
                width: double.infinity, // يملأ العرض بالكامل
                color: Colors.black, // لون الخط
              ),
        
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    ':كلمة المرور الجديدة',style:TextStyle(fontSize: 20,fontWeight:FontWeight.w700),
                  ),
                ],
              ),
              SizedBox(
                height: 15,
              ),
              TextFormField(
                keyboardType: TextInputType.visiblePassword,
                controller: textEmail,
                onFieldSubmitted: (value)
                {
        
        
                },
                decoration: InputDecoration(
                    labelText: 'كلمة المرور الجديدة',
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: Icon(Icons.remove_red_eye),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    )
                ),
        
              ),//password now
              SizedBox(
                height: 15,
              ),
              TextFormField(
                keyboardType: TextInputType.visiblePassword,
                controller: textpasswordagain,
                onFieldSubmitted: (value)
                {
        
        
                },
                decoration: InputDecoration(
                    labelText: 'أعد ادخال كلمة المرور الجديدة:',
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: Icon(Icons.remove_red_eye),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    )
                ),
        
              ),//password now again
              SizedBox(
                height: 15,
              ),
        
              Container(
                width: double.infinity,
        
                  decoration:BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    color: Colors.green
        
                  ),
                  child: MaterialButton(
                    onPressed: (){},
                    child: Text('حفظ',
                      style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),
                    ),

        
                  )
              ),
              SizedBox(
                height: 10,

              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.0),
                  color: Colors.green,
                ),
                child: MaterialButton(
                  onPressed: () {
                    Navigator.pop(context); // يرجع للصفحة السابقة
                  },
                  child: Text(
                    'رجوع',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
        
            ],
          ),
        ),
      ),
    );
  }
}
