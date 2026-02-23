import 'package:flutter/material.dart';

class SetPassword extends StatefulWidget {
  const SetPassword({super.key});
  @override
  State<SetPassword> createState() => _SetPassword();
}
class _SetPassword extends State<SetPassword>{

  @override
  void initState(){
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: true,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                icon: const BackButtonIcon(),
                onPressed: () => Navigator.pop(context),
                style: ButtonStyle(
                  backgroundColor:
                      WidgetStateProperty.all(Colors.grey.shade100),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Set a new password",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Create a new password. Ensure it differs from  previous ones for security",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 40),
              
              Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start, // <-- also fix alignment
                children: [
                  Text(
                    "Password",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  const SizedBox(height: 5),
                  TextField(
                    obscureText: true,
                    keyboardType: TextInputType.visiblePassword,
                    enableSuggestions: false,
                    autocorrect: false,
                    decoration: InputDecoration(
                      hintText: 'Enter your password',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0), 
                        borderSide: BorderSide(color: Colors.lightBlue), 
                      ),
                      enabledBorder: OutlineInputBorder( 
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(color: Colors.lightBlue.withValues(alpha: 0.8)),
                      ),
                      focusedBorder: OutlineInputBorder( 
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(color: Colors.blue, width: 2.0),
                      ),
                      errorBorder: OutlineInputBorder( 
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      prefixIcon: Icon(Icons.lock),
                      filled: true,
                      fillColor: Colors.lightBlue.withValues(alpha: 0.09), 
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Confirm Password",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  const SizedBox(height: 5),
                  TextField(
                    obscureText: true,
                    keyboardType: TextInputType.visiblePassword,
                    enableSuggestions: false,
                    autocorrect: false,
                    decoration: InputDecoration(
                      hintText: 'Re-enter your password',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0), 
                        borderSide: BorderSide(color: Colors.lightBlue), 
                      ),
                      enabledBorder: OutlineInputBorder( 
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(color: Colors.lightBlue.withValues(alpha: 0.8)),
                      ),
                      focusedBorder: OutlineInputBorder( 
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(color: Colors.blue, width: 2.0),
                      ),
                      errorBorder: OutlineInputBorder( 
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      prefixIcon: Icon(Icons.lock),
                      filled: true,
                      fillColor: Colors.lightBlue.withValues(alpha: 0.09), 
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        shadowColor: Colors.lightBlue,
                      ),
                      child: const Text(
                        'Update Password',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              
            ],
          ),
        ),
      ),
    );
  }
}