import 'package:flutter/material.dart';
import 'package:l2m2/widgets/promo_slide.dart';
import 'package:l2m2/theme/app_colors.dart';
import 'package:l2m2/widgets/page_dots.dart';

const _slides = [
    PromoSlide(
      title: "Скидка 20%", 
      description: "Фрукты со скидкой 20%", 
      text: "Любимые фрукты по вкусным ценам!", 
      color: AppColors.green,),

    PromoSlide(
      title: "Скидка 30%", 
      description: "-30% на все овощи",   
    text: "Витамины и польза каждый день!",
      color: AppColors.mint,),

    PromoSlide(title: "Скидка 40%", 
    description: "На молочные продукты 40% скидки", 
    text: "Натуральные молочные продукты по выгодным ценам", 
    color: AppColors.red)
      
];


class PromoTab extends StatefulWidget {
  const PromoTab({super.key});

  @override
  State<PromoTab> createState() => _PromoTabState();
}



class _PromoTabState extends State<PromoTab> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView(
            onPageChanged: (index) {
              setState(() {
                _page = index;
              });
            },
            children: _slides,
          ),
        ),
        PageDots(count: _slides.length, current: _page),
        const SizedBox(height: 24),
      ],
    );
  }
}
