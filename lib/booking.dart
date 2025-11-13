import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:wed_plan_1/booked.dart';
import 'package:wed_plan_1/main.dart';
import 'package:wed_plan_1/razeropaypage.dart';


class BookPage extends StatefulWidget {
  String? namehotel ;
  var budget;
 BookPage({super.key, this.namehotel,this.budget});

  @override
  State<BookPage> createState() => _BookPageState();
}

class _BookPageState extends State<BookPage> {
  final Color primaryColor = const Color(0xFF667C8C);
  final _formKey = GlobalKey<FormState>();
  DateTime? selectedDate;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController guestsController = TextEditingController();



 late Razorpay _razorpay;
  var txtcontrol = TextEditingController();
  void opencheckout(amount) async {
    amount = amount * 100;
    var options = {
      'key': 'rzp_test_1DP5mmOlF5G5ag',
      'amount': amount,
      'name': nameController.text,
      'description': 'Payment',
      'retry': {'enabled': true, 'max_count': 1},
      'send_sms_hash': true,
      'prefill': {'contact': phoneController.text, 'email': 'test@razorpay.com'},
      'external': {
        'wallets': ['paytm']
      }
    };
    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('error:e');
    }
  }

  // void handlePaymentsuccess(PaymentSuccessResponse response) {
  //   Fluttertoast.showToast(
  //       msg: "Payment successful" + response.paymentId!,
  //       toastLength: Toast.LENGTH_SHORT);
  // }

  //  void handlePaymentsuccess(PaymentSuccessResponse response) {
  //   Fluttertoast.showToast(
  //     msg: "Payment Successful: ${response.paymentId}",
  //     toastLength: Toast.LENGTH_SHORT,
  //   );

  //   // ✅ Prepare booking data to pass to Booke()
  //   final bookingData = {
  //     "name": "John Doe",
  //     "guests": "150",
  //     "date": "2025-12-10",
  //     "phone": "9999999999",
  //     "amount": txtcontrol.text,
  //     "paymentId": response.paymentId,
  //   };

  //   // ✅ Navigate to Booke() page
  //   // Navigator.pushReplacement(
  //   //   context,
  //   //   MaterialPageRoute(
  //   //     builder: (context) => Booke(bookingData: bookingData),
  //   //   ),
  //   // );
  //      _razorpay.clear(); 
  //    WidgetsBinding.instance.addPostFrameCallback((_) {
  //   Navigator.pushReplacement(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => Booke(bookingData: bookingData),
  //     ),
  //   );
  // });
  // }


  void handlePaymentSuccess(PaymentSuccessResponse response) async {
  Fluttertoast.showToast(
    msg: "Payment Successful: ${response.paymentId}",
    toastLength: Toast.LENGTH_SHORT,
  );

  // // ✅ Prepare booking data
  // final bookingData = {
  //   "name": nameController.text,
  //   "guests": guestsController.text,
  //   "date": selectedDate,
  //   "phone": phoneController.text,
  //   "amount": widget.budget,
  //   "paymentId": response.paymentId,
  //   "hotelname":widget.namehotel,
  // };

  // // ✅ Always clear Razorpay
  // _razorpay.clear();

  // // ✅ Wait a bit for Razorpay's WebView to close completely
  // await Future.delayed(const Duration(milliseconds: 800));

  // // ✅ Use navigatorKey to navigate safely
  // navigatorKey.currentState?.pushReplacement(
  //   MaterialPageRoute(
  //     builder: (context) => Booke(bookingData: bookingData),
  //   ),
  // );
   final bookingData = {
      "name": nameController.text,
      "guests": guestsController.text,
      "date": selectedDate?.toIso8601String(),
      "phone": phoneController.text,
      "amount": widget.budget,
      "hotelName": widget.namehotel,
      "paymentId": response.paymentId,
      "timestamp": FieldValue.serverTimestamp(),
    };

    try {
      // ✅ Store booking in Firestore
      await FirebaseFirestore.instance.collection("bookings").add(bookingData);

      _razorpay.clear();
      await Future.delayed(const Duration(milliseconds: 800));

      // ✅ Navigate to Booke page with booking data
      navigatorKey.currentState?.pushReplacement(
        MaterialPageRoute(
          builder: (context) => Booke(bookingData: bookingData),
        ),
      );
    } catch (e) {
      Fluttertoast.showToast(msg: "Error saving booking: $e");
    }
  }




  void handlepaymenterror(PaymentSuccessResponse response) {
    Fluttertoast.showToast(
        msg: "Payment failed" + response.paymentId!,
        toastLength: Toast.LENGTH_SHORT);
  }

  void handleExternalwallet(ExternalWalletResponse response) {
    Fluttertoast.showToast(
        msg: "Payment failed" + response.walletName!,
        toastLength: Toast.LENGTH_SHORT);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _razorpay.clear();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handlepaymenterror);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, handleExternalwallet);
  }



  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Book Your Venue",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600,),),
        backgroundColor: primaryColor,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              "https://images.unsplash.com/photo-1519741497674-611481863552",
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Image.network(
              "https://images.squarespace-cdn.com/content/v1/58180c13c534a52382cd4724/1673387988920-JSCZLW0DIMZUV6PCSEQU/Legendary-Villa-La-Joya-Wedding-in-Playa-Del-Carmen-S-C-068+.JPG?format=2500w",
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Image.network(
              "https://static.wixstatic.com/media/037687_05cbdc46822f4c989a0762b16fd0a2b4~mv2.jpg/v1/fill/w_900,h_600,al_c,q_85,enc_avif,quality_auto/037687_05cbdc46822f4c989a0762b16fd0a2b4~mv2.jpg",
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Booking Details",
                      style: TextStyle(
                        color: primaryColor,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    TextFormField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: "Full Name",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person),
                      ),
                      validator: (value) =>
                          value!.isEmpty ? "Please enter your name" : null,
                    ),
                    const SizedBox(height: 15),

                    TextFormField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: "Phone Number",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.phone),
                      ),
                      validator: (value) =>
                          value!.isEmpty ? "Please enter your phone number" : null,
                    ),
                    const SizedBox(height: 15),

                    TextFormField(
                      controller: guestsController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Number of Guests",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.group),
                      ),
                      validator: (value) =>
                          value!.isEmpty ? "Please enter number of guests" : null,
                    ),
                    const SizedBox(height: 15),

                    InkWell(
                      onTap: () => _selectDate(context),
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: "Select Date",
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.calendar_today),
                        ),
                        child: Text(
                          selectedDate == null
                              ? 'Choose a date'
                              : '${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 60, vertical: 15),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: () {
                          // if (_formKey.currentState!.validate()) {
                          //   ScaffoldMessenger.of(context).showSnackBar(
                          //     const SnackBar(
                          //       content: Text("Booking Confirmed!"),
                          //       backgroundColor: Colors.green,
                          //     ),
                          //   );
                          // }

                        //  Navigator.push(context, MaterialPageRoute(builder: (context)=>Homescreen(name: nameController.text,
                        //  phnnum: phoneController.text, date: selectedDate,numberofgust: guestsController.text,hotelname: widget.namehotel,budget:widget.budget
                        //  )));

                         setState(() {
                    int amount = widget.budget;
                    opencheckout(amount);
                  });
                        },
                        child: const Text(
                          "Book Now",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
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
