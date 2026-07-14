import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import 'package:project4/core/themes/app_colors.dart';
import 'package:project4/feature/home/data/models/product_model.dart';
import 'package:project4/feature/home/presentation/cubit/products_cubit.dart';
import 'package:project4/feature/home/presentation/cubit/products_state.dart';
import 'package:project4/feature/home/presentation/widgets/product_item_widget.dart';
import 'package:project4/feature/home/presentation/widgets/products_shimmer_widget.dart';

class ShopBuilder extends StatefulWidget {
  const ShopBuilder({super.key});

  @override
  State<ShopBuilder> createState() => _ShopBuilderState();
}

class _ShopBuilderState extends State<ShopBuilder> {
  List<ProductModel> products = [];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductSCubit>().getAllProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductSCubit, ProductsState>(
      builder: (context, state) {

        // Loading
        if (state is ProductsLoadingState) {
          return SizedBox(
            height: 205.h,
            child: const Center(
              child: ProductShimmer(),
            ),
          );
        }


        // Error
        if (state is ProductsFailureState) {
          return SizedBox(
            height: 205.h,
            child: Center(
              child: Text(
                state.errorMessage,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.red,
                ),
              ),
            ),
          );
        }


        // Success
        if (state is ProductsSuccessState) {
          products = state.products.cast<ProductModel>();


          return SizedBox(
            height: 205.h,

            child: AnimationLimiter(
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),

                itemCount: products.length,

                separatorBuilder: (context, index) {
                  return SizedBox(width: 10.w);
                },

                itemBuilder: (context, index) {

                  return AnimationConfiguration.staggeredList(
                    position: index,
                    duration: const Duration(
                      milliseconds: 500,
                    ),

                    child: SlideAnimation(
                      horizontalOffset: 40,

                      child: FadeInAnimation(

                        child: SizedBox(
                          width: 145.w,

                          child: ProductItem(
                            product: products[index],
                          ),
                        ),

                      ),
                    ),
                  );
                },
              ),
            ),
          );
        }


        // Initial State
        return const SizedBox.shrink();
      },
    );
  }
}