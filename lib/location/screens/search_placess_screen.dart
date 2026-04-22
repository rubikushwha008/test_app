import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/location/logic/current_location_lat_long/current_location_lat_long_cubit.dart';
import 'package:willcartfood/location/logic/fetch_address_suggestions_by_query/fetch_address_suggestions_by_query_cubit.dart';
import 'package:willcartfood/location/widgets/location_search_widget.dart';
import 'package:willcartfood/utility/constant/application_colours.dart';
import 'package:willcartfood/utility/constant/locale_keys.g.dart';
import 'package:willcartfood/widgets/common_text_widget.dart';
import 'package:willcartfood/widgets/search_text_field.dart';

class SearchLocationPlacessScreen extends StatefulWidget {
  final CurrentLocationServiceCubit extra;
  const SearchLocationPlacessScreen({super.key, required this.extra});
  static const routeName = 'search_location';

  @override
  State<SearchLocationPlacessScreen> createState() =>
      _SearchLocationPlacessScreenState();
}

class _SearchLocationPlacessScreenState
    extends State<SearchLocationPlacessScreen> {
  TextEditingController locationController = TextEditingController();
  final searchFocusNode = FocusNode();

  final fetchAddressSuggestionsByQueryCubit =
      FetchAddressSuggestionsByQueryCubit();

  @override
  void initState() {
    super.initState();
    searchFocusNode.requestFocus();
  }

  @override
  void dispose() {
    super.dispose();
    locationController.dispose();
    searchFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: ApplicationColours.whiteColor,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xffECECEC),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(
                  Icons.chevron_left,
                  color: ApplicationColours.blackColor,
                ),
              ),
            ),
          ),
          titleSpacing: 0,
          title: const CommonProximaNovaTextWidget(
            text: 'Search Location',
            color: ApplicationColours.blackColor,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          )),
      body: BlocBuilder<FetchAddressSuggestionsByQueryCubit,
          FetchAddressSuggestionsByQueryState>(
        bloc: fetchAddressSuggestionsByQueryCubit,
        builder: (context, state) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 5),
                child: SearchTextField(
                  focusNode: searchFocusNode,
                  dataLoading: state.isLoading,
                  hint: LocaleKeys.search,
                  onQuery: (query) {
                    if (query.isEmpty) {
                      fetchAddressSuggestionsByQueryCubit.showBlankScreen();
                    } else {
                      fetchAddressSuggestionsByQueryCubit
                          .getAddressSuggestions(query);
                    }
                  },
                ),
              ),
              Expanded(
                child: state.showBlankScreen
                    ? const SizedBox.shrink()
                    : (state.addressSugegstions.isEmpty)
                        ? const Center(
                            child: Text(
                              "No address found",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "SEARCH RESULT",
                                  style: TextStyle(
                                    color: Color(0xff4d4d4d),
                                    fontSize: 14,
                                  ),
                                ),
                                Expanded(
                                  child: ListView.builder(
                                    padding: EdgeInsets.zero,
                                    itemCount: state.addressSugegstions.length,
                                    itemBuilder: (context, index) {
                                      final address =
                                          state.addressSugegstions[index];
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10),
                                        child: GestureDetector(
                                          onTap: state.isLoading
                                              ? null
                                              : () async {
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                  fetchAddressSuggestionsByQueryCubit
                                                      .showLoader();

                                                  await context
                                                      .read<
                                                          CurrentLocationServiceCubit>()
                                                      .getLocationByPlaceId(
                                                          placeId: state
                                                              .addressSugegstions[
                                                                  index]
                                                              .placeId,
                                                          title: state
                                                              .addressSugegstions[
                                                                  index]
                                                              .title)
                                                      .then((location) {
                                                    if (mounted) {
                                                      Navigator.of(context)
                                                          .pop(location);
                                                    }
                                                  });
                                                },
                                          child: AbsorbPointer(
                                            child: LocationListTile(
                                              title: address.title,
                                              location: address.description,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
              )
            ],
          );
        },
      ),
    );
  }
}
