import 'package:flutter/material.dart';

class MoreOptionBottomSheet extends StatelessWidget {
  const MoreOptionBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        children: [
          Align(
            alignment: .bottomRight,
            child: Container(
              padding: EdgeInsets.all(12),
              margin: EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xffEFF2F5),
              ),
              child: InkWell(
                onTap:(){
                     Navigator.pop(context);
                  },
                child: Icon(Icons.close)),
            ),
          ),

          SizedBox(height: 15,),

          MoreOptionsItem(icon: Icons.people, text: "Order with Friends"),

          Divider(height: 50),

          MoreOptionsItem(
            icon: Icons.favorite_outlined,
            text: "Add to Favourites",
          ),

          Divider(height: 50),
          MoreOptionsItem(icon: Icons.send, text: "Share to..."),

          Divider(height: 50),
          MoreOptionsItem(icon: Icons.error, text: "Report Store"),

        ],
      ),
    );
  }
}

class MoreOptionsItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const MoreOptionsItem({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 21.0),
      child: Row(
        children: [
          Icon(icon),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 17, fontWeight: FontWeight(400)),
            ),
          ),
        ],
      ),
    );
  }
}
