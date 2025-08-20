import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_go_router/modules/category/cubit/category_cubit.dart';
import '/ui_kit/ui_kit.dart' as U;

class CategoryFilterBtm extends StatelessWidget {
  //
  static void show(BuildContext context,
      {required CategoryCubit categoryCubit}) {
    U.BottomSheet.show(
      context,
      maxHeight: 450,
      builder: (context) {
        return BlocProvider.value(
          value: categoryCubit,
          child: CategoryFilterBtm(),
        );
      },
    );
  }

  const CategoryFilterBtm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, state) {
        final CategoryCubit=context.read<CategoryCubit>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [U.Image.icon(path: U.Icons.filter),
               U.Text("فیلتر محصولات ${state.category?.title ?? ''}",size: U.TextSize.s18,),
               const Spacer(),
               ],
              

            ),
             //divider
             U.Text("بر اساس امتیاز",size:U.TextSize.s16 ,),
             SizedBox(height: 12,),
             //slider
             SizedBox(height: 12,),
             //slider
             SizedBox(height: 12,),
             U.Text("به ترتیب",
             size: U.TextSize.s16,),
             Row(
              children: [
                const Spacer(),
                U.RadioButton(title: "قیمت", value: 1, groupValue: state.sort, onPressed: CategoryCubit.onSortChanged),
                const Spacer(),
                 U.RadioButton(
                    title: "امتیاز",
                    value: 1,
                    groupValue: state.sort,
                    onPressed: CategoryCubit.onSortChanged),
                    const Spacer(),
                    //divider
                    U.RadioButton(
                    title: "صعودی",
                    value: 0,
                    groupValue: state.order,
                    onPressed: CategoryCubit.onOrderChanged),
                const Spacer(),
                U.RadioButton(
                    title: "نزولی",
                    value: 1,
                    groupValue: state.order,
                    onPressed: CategoryCubit.onOrderChanged),
              ],
             ),
             const SizedBox(height: 12,),
             U.Button(title: "اعمال فیلتر", onPressed:CategoryCubit.onFilterApplyTapped)
          ],
        );
      },
    );
  }
}
