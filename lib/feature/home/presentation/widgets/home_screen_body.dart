import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project4/core/themes/app_colors.dart';
import 'package:project4/core/ui/primary_text_form_field.dart';
import 'package:project4/feature/home/presentation/widgets/custom_banner_slider.dart';
import 'package:project4/feature/home/presentation/widgets/see_all_widget.dart';
import 'package:project4/feature/home/presentation/widgets/shop_builder.dart';

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(25.r),
                  child: Icon(
                    Icons.person,
                    size: 50.sp,
                    color: AppColors.grayColor,
                  ),
                ),

                SizedBox(width: 12.w),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hello!",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.onSurfaceColor,
                      ),
                    ),

                    SizedBox(height: 4.h),

                    Text(
                      "Menna Gamal",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurfaceColor,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.notifications,
                    size: 28.sp,
                    color: AppColors.grayColor,
                  ),
                ),
              ],
            ),

            SizedBox(height: 16.h),

            /// Search
            AppTextFormField(
              hintText: "Search here",
              prefix: "assets/images/search.png",
            ),

            SizedBox(height: 16.h),

            /// Banner
            CustomBannerSlider(),

            SizedBox(height: 8.h),

            /// Featured
            const SeeAllWidget(
              title: "Featured",
              titleTextButton: "See All",
            ),

            // Remove const because it uses Bloc/Provider
            ShopBuilder(),

            SizedBox(height: 12.h),

            /// Most Popular
            const SeeAllWidget(
              title: "Most Popular",
              titleTextButton: "See All",
            ),

            ShopBuilder(),

            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}