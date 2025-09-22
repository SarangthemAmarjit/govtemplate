import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:govtemplate/config/responsive.dart';
import 'package:govtemplate/pages/landing/controller/landing_controller.dart';
import 'package:govtemplate/pages/landing/widget/custombutton.dart';
import 'package:govtemplate/pages/landing/widget/topnavbar.dart';

class Menubarwidget extends StatelessWidget {
  const Menubarwidget({super.key});

  @override
  Widget build(BuildContext context) {
    final LandingController lancon = Get.put(LandingController());
    final gutterpadding = Responsive.getHorizontalPadding(context);
    return GetBuilder<LandingController>(
      builder: (_) {
        return Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(
            horizontal: gutterpadding,
            vertical: 12,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Logo + Ministry Name
              Row(
                children: [
                  Image.network(
                    "https://lh3.googleusercontent.com/aida-public/AB6AXuC271uEELZvm9Su7wvl3JeFz7NCiASXnsAMZwFEZsBhTZVDOw0SbETqnUosnENRSDLeKCqpQX_0yIXeqNMGzxHZ2AchqIzdpnPPWfMjJ8cyrluQeFiOrY-514IoSBbmEmZ_o7-9QVlB6fd1pUrJcF_1h1sItPYWfI8mWP6hrUFYe9lc0Hj0a636wimSPwrPbMLJ5lnjRFGOma1uN31YPiGToqbiDJiS_TgQ9RSlPMKIBIgkOKtCirIrLp8AdOheLmHsrL5lBG7Vbmg",
                    height: 40,
                    width: 40,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Ministry Name / Department",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              // Navigation
              TopNavWithModalMenu(),

              // CTA + Search
              Row(
                children: [
                  Custombutton(
                    horizontalpadding: 20,
                    verticalpadding: 14,
                    buttonname: 'CTA',
                    onPressed: () {
                      // lancon.setcurrentpage('Services');
                    },
                  ),
                  const SizedBox(width: 12),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
