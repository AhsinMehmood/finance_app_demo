import 'package:finance_app_demo/features/book/ride_book.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarBrightness: Brightness.dark, // Icons color (iOS)
      ),
    );
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              SvgPicture.asset(
                'assets/images/Head.svg',
                fit: BoxFit.cover,
                width: MediaQuery.of(context).size.width,
              ),

              Positioned(
                left: 15,
                bottom: 30,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        'assets/images/Logo.svg',
                        fit: BoxFit.cover,
                        height: 20,
                        width: 20,
                      ),
                      const SizedBox(height: 30),
                      Text(
                        'Sign in to your\nAccount',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            'Don\'t have an account?',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Signup',
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.blueAccent,
                              color: Colors.blueAccent,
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
            ],
          ),
          const SizedBox(height: 20),
          inputField('Email', 'Enter your email'),
          inputField('Password', 'Enter your passowrd'),
          Padding(
            padding: const EdgeInsets.only(left: 12, right: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Checkbox(value: false, onChanged: (onChanged) {}),
                    Text('Remember me'),
                  ],
                ),
                Text(
                  'Forgot Password?',
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.blueAccent,
                    color: Colors.blueAccent,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 55),
          ElevatedButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => RideBook()));
            },
            style: ElevatedButton.styleFrom(
              maximumSize: Size(MediaQuery.of(context).size.width * 0.85, 55),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(12),
              ),
              backgroundColor: Colors.blueAccent,
              minimumSize: Size(MediaQuery.of(context).size.width * 0.85, 55),
            ),

            child: Text(
              'Log in',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 1,
                width: MediaQuery.of(context).size.width * 0.3,
                color: Colors.grey.withOpacity(0.5),
              ),
              const SizedBox(width: 10),
              Text('Or Login With', style: TextStyle(fontSize: 14)),
              const SizedBox(width: 10),

              Container(
                height: 1,
                width: MediaQuery.of(context).size.width * 0.3,
                color: Colors.grey.withOpacity(0.5),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              OutlinedButton.icon(
                onPressed: () {},

                style: OutlinedButton.styleFrom(
                  side: const BorderSide(
                    color: Colors.grey, // Border color
                    width: 0.5, // Border width
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),

                  minimumSize: Size(
                    MediaQuery.of(context).size.width * 0.3,

                    55,
                  ),
                ),
                icon: SvgPicture.asset('assets/images/facebook.svg'),
                label: Text(
                  'Facebook',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {},

                style: OutlinedButton.styleFrom(
                  side: const BorderSide(
                    color: Colors.grey, // Border color
                    width: 0.5, // Border width
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),

                  minimumSize: Size(
                    MediaQuery.of(context).size.width * 0.3,

                    55,
                  ),
                ),
                icon: SvgPicture.asset('assets/images/google.svg'),

                label: Text(
                  'Google',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('By signing up, you agree to the '),
              Text(
                'Terms of Service.',
                style: TextStyle(
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget inputField(String title, String hint) {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 10,
          bottom: 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
            ),
            const SizedBox(height: 5),
            Card(
              elevation: 0.1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 10.0,
                  right: 10,
                  top: 3,
                  bottom: 3,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hint: Text(hint),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    if (title != 'Email')
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.visibility, color: Colors.grey),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
