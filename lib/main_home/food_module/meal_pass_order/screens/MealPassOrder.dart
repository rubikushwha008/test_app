import 'package:flutter/material.dart';
import 'package:willcartfood/main_home/food_module/meal_pass_details/screens/MealPassDetails.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/widgets/back_button_widget.dart';

class MealPassOrder extends StatelessWidget {
  const MealPassOrder({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ApplicationColours.backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 13),
          child: BackBtn.backButton(context),
        ),
        titleSpacing: 0,
        elevation: 0,
        backgroundColor: const Color(0xffffffff),
        title: const Text(
          'Meal Pass Orders',
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: ApplicationColours.darkColor),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Select Type',
                        style: TextStyle(fontSize: 10),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      SizedBox(
                        height: 44,
                        child: TextFormField(
                          decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              suffixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 18, horizontal: 15),
                                child: ImageIcon(
                                  AssetImage('assets/HomePage/Drop white.png'),
                                  size: 12,
                                ),
                              )),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Select Type',
                        style: TextStyle(fontSize: 10),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      SizedBox(
                        height: 44,
                        child: TextFormField(
                          decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              suffixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 18, horizontal: 15),
                                child: ImageIcon(
                                  AssetImage('assets/HomePage/Drop white.png'),
                                  size: 12,
                                ),
                              )),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'From',
                        style: TextStyle(fontSize: 10),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      SizedBox(
                        height: 44,
                        child: TextFormField(
                          decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              suffixIcon: Icon(Icons.calendar_month_outlined)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'To',
                        style: TextStyle(fontSize: 10),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      SizedBox(
                        height: 44,
                        child: TextFormField(
                          decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              suffixIcon: Icon(Icons.calendar_month_outlined)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 3,
            color: const Color(0xffF1F0F5),
          ),
          Card(
            child: ListTile(
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const MealPassDetails())),
              leading: Image.asset(
                'assets/HomePage/Group 1087.png',
                height: 46,
                width: 46,
              ),
              title: const Text(
                'Barbeque Nation',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              subtitle: const Text(
                '30 days Meals',
                style: TextStyle(color: Color(0xff747474), fontSize: 12),
              ),
              trailing: SizedBox(
                height: 25,
                width: 85,
                child: OutlinedButton(
                  child: const Text(
                    'VIEW DETAILS',
                    style: TextStyle(
                      fontSize: 8,
                    ),
                  ),
                  onPressed: () {},
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
