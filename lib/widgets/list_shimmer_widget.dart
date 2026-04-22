import 'package:flutter/material.dart';
import 'package:willcartfood/widgets/custom_sized_box.dart';
import 'package:willcartfood/widgets/shimmer_data.dart';

class ListLoadShimmerWidget extends StatelessWidget {
  const ListLoadShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              child: buildSimmer1(
                height: 100,
                width: 127,
              ),
            ),
            const SizedBox(
              width: 5,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildSimmer1(
                    height: 20,
                    width: 140,
                  ),
                  8.ph,
                  buildSimmer1(
                    height: 15,
                    width: 140,
                  ),
                  8.ph,
                  buildSimmer1(
                    height: 10,
                    width: 140,
                  ),
                  8.ph,
                  buildSimmer1(
                    height: 8,
                    width: 140,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
      itemCount: 3,
      shrinkWrap: true,
    );
  }
}
