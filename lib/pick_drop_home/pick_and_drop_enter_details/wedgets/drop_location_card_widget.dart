import 'package:flutter/material.dart';

import '../../../utility/constant/application_colours.dart';
import '../../../widgets/common_text_widget.dart';
import '../../../widgets/dotted_line_widget.dart';
import 'location_markers_for_address.dart';

class DropLocationCardWidget extends StatelessWidget {
  final String pickUpCustomerName;
  final void Function()? tapOnChange;
  final void Function()? tapOnAdd;
  final void Function()? tapRemove;
  final String pickUpAddress;
  final String pickUpCustomerNumber;
  final bool? isRemove;
  final bool? isAdd;
  final int dropLocationsCountM;

  const DropLocationCardWidget(
      {super.key,
      required this.pickUpCustomerName,
      this.tapOnChange,
      this.tapOnAdd,
      this.tapRemove,
      required this.pickUpAddress,
      required this.pickUpCustomerNumber,
      this.isRemove,
      this.isAdd,
      required this.dropLocationsCountM});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // LEFT MARKER + DOTTED LINE (UNCHANGED)
        dropLocationsCountM == 4
            ? const Expanded(flex: 1, child: LastLocationIocnMarker())
            : Expanded(
                flex: 1,
                child: LocationMarkersForAddressDropOne(
                  dropLocationsCount: dropLocationsCountM,
                ),
              ),

        // CARD
        Expanded(
          flex: 10,
          child: Container(
            margin: const EdgeInsets.only(bottom: 12, right: 6),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HEADER
                Row(
                  children: [
                    const Text(
                      "DROP TO",
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1,
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: tapOnChange,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "Change",
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                // NAME
                Text(
                  pickUpCustomerName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 4),

                // ADDRESS
                Text(
                  pickUpAddress,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 10),

                // PHONE
                Row(
                  children: [
                    const Icon(Icons.call, size: 16, color: Colors.grey),
                    const SizedBox(width: 6),
                    Text(
                      pickUpCustomerNumber,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),

                    // REMOVE / ADD (optional)
                    if (isRemove == true)
                      InkWell(
                        onTap: tapRemove,
                        child: const Padding(
                          padding: EdgeInsets.only(right: 6),
                          child: Text(
                            "Remove",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ),

                    if (isAdd == true)
                      InkWell(
                        onTap: tapOnAdd,
                        child: const Text(
                          "+",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
