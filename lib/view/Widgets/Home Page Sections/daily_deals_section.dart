// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:ezkrt/Bloc/Daily%20Deals/daily_deals_bloc.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
// import 'package:sizer/sizer.dart';

// import '../../../Utils/app_images.dart';
// import '../../screens/product_detail_screen.dart';
// import '../Home Screen Widgets/product_widget.dart';

// class TimerSection extends StatefulWidget {
//   final String api_url_slug;
//   final PersistentTabController controller;
//   const TimerSection({
//     super.key,
//     required this.api_url_slug,
//     required this.controller,
//   });

//   @override
//   State<TimerSection> createState() => _TimerSectionState();
// }

// class _TimerSectionState extends State<TimerSection> {
//   DailyDealsBloc dailyDealsBloc = DailyDealsBloc();
//   @override
//   void initState() {
//     dailyDealsBloc.add(DailyDealsFetchEvent(widget.api_url_slug));

//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<DailyDealsBloc, DailyDealsState>(
//       bloc: dailyDealsBloc,
//       builder: (context, state) {
//         if (state is DailyDealsSuccess) {
//           return SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 5.w),
//               child: Row(
//                 children: [
//                   for (int i = 0;
//                       i <
//                           state.dailyDealsResponseModel.data!.productListHook!
//                               .length;
//                       i++)
//                     ProductWidget(
//                       omaDiscount: state.dailyDealsResponseModel.data!.productListHook,
//                       carouselSlider: SizedBox(
//                         width: 35.w,
//                         child: CarouselSlider(
//                           options: CarouselOptions(
//                             viewportFraction: 0.9,
//                             autoPlay: false,
//                             aspectRatio: 1.0,
//                             enableInfiniteScroll: false,
//                             enlargeCenterPage: true,
//                             onPageChanged: (index, reason) {},
//                           ),
//                           items: [
//                             for (int imageIndex = 0;
//                                 imageIndex <
//                                     state
//                                         .dailyDealsResponseModel
//                                         .data!
//                                         .productListHook![i]
//                                         .allImageUrls!
//                                         .length;
//                                 imageIndex++)
//                               Image.network(
//                                 state
//                                     .dailyDealsResponseModel
//                                     .data!
//                                     .productListHook![i]
//                                     .allImageUrls![imageIndex]
//                                     .toString(),
//                                 errorBuilder: (context, error, stackTrace) {
//                                   return Image.asset(
//                                     Appimages.no_image,
//                                     width: 35.w,
//                                   );
//                                 },
//                                 // fit: BoxFit.contain,
//                                 // height: 3.5.h,
//                                 // width: 60.w,
//                               )
//                           ],
//                         ),
//                       ),
//                       dotsIndicator: const SizedBox(),
//                       discount: state.dailyDealsResponseModel.data!
//                           .productListHook![i].specificPrices!.reduction,
//                       discountPrice: state.dailyDealsResponseModel.data!
//                           .productListHook![i].originalPrice
//                           .toString(),
//                       imageString: state.dailyDealsResponseModel.data!
//                           .productListHook![i].coverImageUrl!
//                           .toString(),
//                       hasDiscount: state.dailyDealsResponseModel.data!
//                           .productListHook![i].hasDiscount!,
//                       title: state.dailyDealsResponseModel.data!
//                           .productListHook![i].name!
//                           .toString(),
//                       price: state.dailyDealsResponseModel.data!
//                           .productListHook![i].price
//                           .toString(),
//                       discountType: state.dailyDealsResponseModel.data!
//                           .productListHook![i].specificPrices!.reductionType
//                           .toString(),
//                       dileveryMessage: state.dailyDealsResponseModel.data!
//                           .productListHook![i].deliveryMessage
//                           .toString(),
//                       ontap: () {
//                         pushScreen(
//                           context,
//                           screen: ProductDetailScreen(
//                               controller: widget.controller,
//                               productID: state.dailyDealsResponseModel.data!
//                                   .productListHook![i].productId
//                                   .toString(),
//                               body: {
//                                 'id_product': state.dailyDealsResponseModel
//                                     .data!.productListHook![i].productId
//                                     .toString(),
//                                 'id_customization': "0",
//                               }),

//                           withNavBar: true, // OPTIONAL VALUE. True by default.
//                           // pageTransitionAnimation:
//                           //     PageTransitionAnimation.cupertino,
//                         );
//                       },
//                     ),
//                 ],
//               ),
//             ),
//           );
//         }
//         return const SizedBox();
//       },
//     );
//   }
// }
