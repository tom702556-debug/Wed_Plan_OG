import 'package:flutter/material.dart';
import 'package:wed_plan_1/razeropaypage.dart';


class BookPage extends StatefulWidget {
  const BookPage({super.key});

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
                          if (_formKey.currentState!.validate()) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Booking Confirmed!"),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }

                        //  Navigator.push(context, MaterialPageRoute(builder: (context)=>Homescreenn()));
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

