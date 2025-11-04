import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_application_1/login.dart';

class SplashScreen extends StatefulWidget {
  SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  double opacity = 0.0;
  bool slideUp = false;

  List<String> image = [
    'https://rukminim2.flixcart.com/image/704/844/l16rde80/ring/y/k/d/adjustable-2-couple-ring-ring-linsok-original-imagctfpcvu9pfts.jpeg?q=90&crop=false',
    'https://rukminim2.flixcart.com/image/480/640/xif0q/ring/d/a/j/adjustable-rc-7029-couple-ring-model-1-ring-ruhi-collection-original-imagrnhr9fhugvgs.jpeg?q=90',
    'https://m.media-amazon.com/images/I/61pBvfMgI1L._AC_UF894,1000_QL80_.jpg',
    'https://assets.myntassets.com/dpr_1.5,q_30,w_400,c_limit,fl_progressive/assets/images/2025/JULY/15/1GG0F8J7_8e7e429e8c214a0da8c5bcfabc0dfb47.jpg',
  ];

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(milliseconds: 300), () {
      setState(() {
        opacity = 1.0;
        slideUp = true;
      });
    });

    Future.delayed(Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginRegisterScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    Color textColor = Colors.black;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: double.infinity,
              viewportFraction: 1,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 1),
              autoPlayAnimationDuration: Duration(milliseconds: 800),
              autoPlayCurve: Curves.easeInOut,
              enableInfiniteScroll: true,
            ),
            items: image.map((url) {
              return Image.network(
                url,
                fit: BoxFit.cover,
                height: double.infinity,
                width: double.infinity,
              );
            }).toList(),
          ),
          Center(
            child: AnimatedOpacity(
              opacity: opacity,
              duration: Duration(seconds: 2),
              curve: Curves.easeIn,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_outline,
                    size: 70,
                    color: textColor,
                  ),
                  SizedBox(height: 20),
                  AnimatedSlide(
                    offset: slideUp ? Offset(0, 0) : Offset(0, 0.5),
                    duration: Duration(milliseconds: 800),
                    curve: Curves.easeOut,
                    child: Column(
                      children: [
                        Text(
                          'Wed Plan',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.4,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Your wedding, perfectly planned.',
                          style: TextStyle(
                            color: textColor.withOpacity(0.9),
                            fontSize: 16,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
