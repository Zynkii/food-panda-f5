import 'package:flutter/material.dart';

class RestaurantCard extends StatelessWidget {
  const RestaurantCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              SizedBox(
                  width: MediaQuery.of(context).size.width * .75,
                  height: 250,
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network('https://images.yummy.ph/yummy/uploads/2022/04/starbucks-foodpanda-promo-april-2022.png',
                        fit: BoxFit.cover,
                      ))
              ),
              Positioned(
                  top: 10,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(15),
                          topRight: Radius.circular(15),
                        )),
                    child: const Text('Top Restaurant'),
                  )),
              Positioned(
                bottom: 10,
                left: 10,
                child: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(25))
                  ),
                  child: Text('15min'),
                ),
              )
            ],
          ),
          SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * .75,
            child: Text('Tube cafe TK Samai Square',style: TextStyle(fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
          Text(' Tea Coffee, Bevage'),
          Text('Delivery fee'),
        ],
      ),
    );
  }
}