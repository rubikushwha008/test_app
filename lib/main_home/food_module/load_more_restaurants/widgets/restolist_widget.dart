import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/Load_more_restaurants/logic/test_resto_cubit.dart';
import 'package:willcartfood/main_home/food_module/Load_more_restaurants/logic/test_resto_state.dart';
import 'package:willcartfood/widgets/theme_spinner.dart';

class BusinessListBuilder extends StatelessWidget {
  const BusinessListBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(padding: EdgeInsets.zero, children: [
      BlocBuilder<BusinessListCubit, TestRestoListState>(
        builder: (context, restoListState) {
          final logs = restoListState.restResponseModel;
          if (restoListState.error != null) {
            return Text(restoListState.error!);
          } else if (restoListState.dataLoading) {
            return const ThemeSpinner();
          } else if (restoListState.restResponseModel == null) {
            return const SizedBox.shrink();
          } else {
            return logs!.results.isEmpty
                ? const Padding(
                    padding: EdgeInsets.only(top: 10),
                    child: Text('EMPTY'),
                  )
                : GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(5),
                    shrinkWrap: true,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisSpacing: 5,
                      mainAxisSpacing: 8,
                      crossAxisCount: 2,
                      childAspectRatio: 1.2,
                    ),
                    itemCount: logs.results.length + 1,
                    itemBuilder: (context, index) {
                      if (index < logs.results.length) {
                        final business = logs.results[index];
                        return Card(
                          child: Text(business.displayAddress),
                        );
                      } else if (logs.paginationModel.isLastPage) {
                        return const SizedBox.shrink();
                      } else {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          child: ThemeSpinner(),
                        );
                      }
                    },
                  );
          }
        },
      ),
    ]);
  }
}
