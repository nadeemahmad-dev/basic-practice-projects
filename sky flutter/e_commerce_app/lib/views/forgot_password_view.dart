import 'package:e_commerce_app/services/auth.dart';
import 'package:flutter/material.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends State<ForgotScreen> {
TextEditingController emailController= TextEditingController();
 bool isLoading= false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forgot Password'),centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment:MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                label: Text('Enter Your Email'),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(20)
                  ),
                  borderSide: BorderSide(color: Colors.blue)
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(20)
                  ),
                  borderSide: BorderSide(color: Colors.blue)
                ),
              ),
            ),
            const SizedBox(height: 10,),
            
            const SizedBox(height: 10,),
             ElevatedButton(
                onPressed: () async {
                  if (emailController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                       const  SnackBar(content: Text("Email cannot be empty.")));
                    return;
                  }
                  
                  try{
                    isLoading=true;
                    setState(() {
                      
                    });
                    await AuthServices()
                    .forgotPassword(emailController.text.toString())
                    .then((val){
                     isLoading=false;
                     setState(() {
                       
                     });
                     showDialog(context: context, builder: (contex){
                      return  AlertDialog(
                        title: const Text('Message'),
                        content: const Text('Recover Password Link has been sent on your email'),
                        actions: [
                          TextButton(onPressed: (){
                            Navigator.pop(context);
                            Navigator.pop(context);
                            
                          }, child: const Text('Ok'))
                        ],
                      );
                     });
                    });
                  }
                  catch(e){
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(e.toString())));
                  }
        
          
                },
                child:isLoading ? const Center(child: CircularProgressIndicator()): const Text("Sent Email"))
          ],
        ),
      ),
    );
  }
}