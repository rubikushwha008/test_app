import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/about_restaurant/screens/AboutRestaurant.dart';
import 'package:willcartfood/main_home/food_module/food_categories/logic/cart_count/bloc/cart_count_bloc.dart';
import 'package:willcartfood/main_home/food_module/get_cart/get_cart_test/screens/get_cart_test.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';

class CartButtonWidget extends StatelessWidget {
  final CartCountBloc cartCountBlocInstance;
  const CartButtonWidget({super.key, required this.cartCountBlocInstance});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          icon: const Icon(Icons.shopping_cart,
              color: ApplicationColours.whiteColor),
          onPressed: () {
            Navigator.pop(context);

            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const GetCartTestScreeen(
                          fromScreen: 'restarunt_view',
                        )));
          },
        ),
        BlocBuilder<CartCountBloc, CartCountState>(
          bloc: cartCountBlocInstance,
          builder: (context, cartCountState) {
            if (cartCountState is cartCountDetailsLoadedSuccess) {
              return Positioned(
                top: 0,
                right: 2,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                      radius: 7,
                      backgroundColor: Colors.red,
                      child: Text(
                        cartCountState.cartCountModel.count,
                        style: const TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.w500,
                            color: Colors.white),
                      )),
                ),
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ],
    );
  }
}

class HeadInfoWidget extends StatelessWidget {
  final String arguments;
  const HeadInfoWidget({super.key, required this.arguments});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => AboutRestaurantScreen(args: arguments)));
      },
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(5)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        margin: const EdgeInsets.only(left: 10),
        child: Text(
          'Info',
          style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: ApplicationColours.mainColor),
        ),
      ),
    );

    // PopupMenuButton<String>(
    //   itemBuilder: (BuildContext context) {
    //     return [
    //       const PopupMenuItem<String>(
    //         height: 24,
    //         value: 'option1',
    //         child: Row(
    //           children: [
    //             Icon(
    //               Icons.markunread_outlined,
    //               color: ApplicationColours.darkColor,
    //               size: 14,
    //             ),
    //             SizedBox(
    //               width: 4,
    //             ),
    //             Text(
    //               'Info of Restaurant',
    //               style: TextStyle(
    //                 fontSize: 10,
    //                 fontWeight: FontWeight.w500,
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //     ];
    //   },
    //   shadowColor: ApplicationColours.darkColor,
    //   elevation: 1000,
    //   constraints: const BoxConstraints(maxHeight: 65, maxWidth: 142),
    //   shape: OutlineInputBorder(
    //     borderRadius: BorderRadius.circular(4),
    //     borderSide: BorderSide.none,
    //   ),
    //   position: PopupMenuPosition.under,
    //   onSelected: (String value) {
    //     print(value);
    //     switch (value) {
    //       case 'option1':
    //         Navigator.push(
    //             context,
    //             MaterialPageRoute(
    //                 builder: (context) =>
    //                     AboutRestaurantScreen(args: arguments)));

    //         break;
    //       case 'option2':
    //         Navigator.push(
    //             context,
    //             MaterialPageRoute(
    //                 builder: (context) =>
    //                     AboutRestaurantScreen(args: arguments)));
    //         break;
    //     }
    //   },
    //   child: const CircleAvatar(
    //     radius: 15,
    //     backgroundColor: ApplicationColours.whiteColor,
    //     child: Icon(
    //       Icons.more_vert,
    //       color: ApplicationColours.mainColor,
    //       size: 26,
    //     ),
    //   ),
    // );
  }
}
