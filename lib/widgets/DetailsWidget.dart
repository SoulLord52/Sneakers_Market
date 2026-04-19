import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sneakers_app/models/SneakersModel.dart';

class DetailsWidget extends StatefulWidget {
  const DetailsWidget({super.key, required this.sneakers});
  final SneakersModel sneakers;
  @override
  State<DetailsWidget> createState() => _DetailsWidgetState();
}

class _DetailsWidgetState extends State<DetailsWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              flex: 6,
                child: Image.network(widget.sneakers.image,
                  fit: BoxFit.cover,
                  height: double.infinity,
                  width: double.infinity,
                ),
            ),
            SizedBox(height: 15,),
            Expanded(
              flex: 4,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topRight: Radius.circular(16), topLeft: Radius.circular(16)),
                ),
                child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(widget.sneakers.name, style: GoogleFonts.workSans(fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold),),
                      Spacer(),
                      Text("${widget.sneakers.rating.rate.toString()} ✨", style: GoogleFonts.workSans(fontSize: 16, color: Colors.yellow, fontWeight: FontWeight.bold),),
                    ],
                  ),
                  SizedBox(height: 10,),
                  Text(widget.sneakers.description, style: GoogleFonts.workSans(fontSize: 18, color: Colors.black,),),
                  Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navigator.pushReplacement(
                        //   context,
                        //   MaterialPageRoute(builder: (context) => HomeScreen()),
                        // );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        "Add to cart",
                        style: GoogleFonts.workSans(
                          fontSize: 14,
                          color: Colors.white,
                        ),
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
