import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/chat_model.dart';
import '../utils/constants.dart';


class Message extends StatefulWidget {
  const Message({required this.vendorId,required this.message, super.key,});
  final Datum message;
  final String vendorId;

  @override
  State<Message> createState() => _MessageState();
}

class _MessageState extends State<Message> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        mainAxisAlignment:  (widget.message.senderId != int.parse(widget.vendorId)) ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          if (widget.message.senderId == int.parse(widget.vendorId)) ...[
            const SizedBox(width: 5),
          ],
          ...[
            Container(
              // color: MediaQuery.of(context).platformBrightness == Brightness.dark
              //     ? Colors.white
              //     : Colors.black,
              padding: const EdgeInsets.only(
                  right: 14, left: 8, top: 10, bottom: 10),
              decoration: BoxDecoration(
                  color: (widget.message.senderId == int.parse(widget.vendorId))
                      ? const Color(0xFFFDCDC1)
                      : Colors.white,
                  borderRadius: (widget.message.senderId == int.parse(widget.vendorId))
                      ? const BorderRadius.only(
                          topRight: Radius.circular(10),
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        )
                      : const BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        )),
              child: Text(
                widget.message.message,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: (widget.message.senderId == int.parse(widget.vendorId))
                      ? messageText
                      : Theme.of(context).textTheme.bodyLarge!.color,
                ),
              ),
            ),
          ],
          // if (widget.message.messageType == ChatMessageType.image &&
          //     widget.message.isTicket == false) ...[
          //   SizedBox(
          //     width: MediaQuery.of(context).size.width *
          //         0.45, // 45% of total width
          //     child: AspectRatio(
          //       aspectRatio: 1.6,
          //       child: Stack(
          //         alignment: Alignment.center,
          //         children: [
          //           ClipRRect(
          //             borderRadius: BorderRadius.circular(8),
          //             child: Image.network(
          //                 "https://5.imimg.com/data5/DX/YK/QS/SELLER-2751211/futsal-court-flooring.jpg"),
          //           ),
          //         ],
          //       ),
          //     ),
          //   )
          // ]
        ],
      ),
    );
  }
}
