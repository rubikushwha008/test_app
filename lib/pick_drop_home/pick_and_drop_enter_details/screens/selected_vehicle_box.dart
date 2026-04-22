import 'package:flutter/material.dart';
import '../../../main_home/food_module/common_food/Widgets/network_image.dart';
import '../../../ride_module/ride_map/model/near_by_riders_model.dart';
import '../../../widgets/common_text_widget.dart';
import 'show_vehicle_info_widget.dart';

class SelectedVechicleBoxWidget extends StatelessWidget {
  final AvailableVehicleModel? availableVehicleModel;

  const SelectedVechicleBoxWidget({super.key, this.availableVehicleModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(6)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: ListTile(
          minLeadingWidth: 10,
          dense: true,
          contentPadding: EdgeInsets.zero,
          visualDensity: const VisualDensity(vertical: 2.0, horizontal: 0.0),
          leading: NetworkImageWidget(
            image: availableVehicleModel!.vehicleImage,
            width: 55,
            height: 34,
          ),
          title: CommonProximaNovaTextWidget(
            text: availableVehicleModel!.vehicleName.toString(),
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          subtitle: Row(
            children: [
              Image.asset(
                'assets/pick_and_drop/kg.png',
                width: 10,
                height: 10,
              ),
              CommonProximaNovaTextWidget(
                  text: '${availableVehicleModel!.maxNumberOfPersons} KGS',
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff3A3A3A)),
              CommonProximaNovaTextWidget(
                  text: ' ${availableVehicleModel!.estimatedTimeMinutes} away',
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff3A3A3A))
            ],
          ),
          trailing: SizedBox(
            width: MediaQuery.sizeOf(context).width * 0.30,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CommonProximaNovaTextWidget(
                  text: '₹ ${availableVehicleModel!.grandTotal} ',
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return ShowVechicleInfoWdget(
                          fareDetails: availableVehicleModel!.fareDetails,
                        );
                      },
                    );
                  },
                  child: const Icon(
                    Icons.info_outline,
                    color: Color(0xffF29D00),
                    size: 15,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
