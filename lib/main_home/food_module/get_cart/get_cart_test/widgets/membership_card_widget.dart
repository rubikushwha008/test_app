import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_home/logic/cubit/subscription_cubit.dart';

import '../../../../../widgets/common_text_widget.dart';
import '../../../food_home/models/subscription_list_model.dart';

class MembershipCardWidgetCart extends StatelessWidget {
  final String membershipId;
  final VoidCallback? onRemove;
  const MembershipCardWidgetCart(
      {super.key, required this.membershipId, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      builder: (context, subState) {
        final subscriptionListModel = subState.subscriptionListModel;

        if (subscriptionListModel == null) return const SizedBox();

        final match = subscriptionListModel.data.firstWhere(
          (sub) => sub.id == membershipId,
          orElse: () => SubscriptionData(
              id: '',
              title: '',
              validity: '',
              description: '',
              price: '',
              minimumOrderAmount: '',
              freeDeliveries: '',
              freeDeliveryRadius: '',
              specialTitle: '',
              specialDescription: '',
              createdAt: '',
              updatedAt: '',
              status: '',
              validityInMonths: ''),
        );

        if (match.id.isEmpty) return const SizedBox();
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFFFFF1DC),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
          margin: const EdgeInsets.only(left: 10, right: 10, top: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset('assets/food_restaurant/members.png', width: 50),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonProximaNovaTextWidget(
                          text: match.title,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                        SizedBox(height: 4),
                        CommonProximaNovaTextWidget(
                          text: match.description,
                          fontSize: 12,
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: onRemove,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                    ),
                    child: const CommonProximaNovaTextWidget(
                      text: 'Remove',
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonProximaNovaTextWidget(
                    text: 'Free Deliveries: ${match.freeDeliveries}',
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 2),
                  CommonProximaNovaTextWidget(
                    text: 'Validity: ${match.validityInMonths}',
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }
}
