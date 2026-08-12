import 'package:flutter/material.dart';
import 'package:tasky/core/widgets/custom_text_form_field.dart';
import '../core/services/preferences.dart';
import '../core/theme/custom_svg_pic.dart';
import 'Main_Screens.dart';

class welcomePage extends StatelessWidget {
  welcomePage({super.key});

  final TextEditingController controller = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  // todo: done
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // SizedBox(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 16, top: 16),
                      child: CustomSvgPic(
                        path: "lib/assist/logo.svg",
                        withColorFiltter: false,
                        height: 42,
                        width: 42,
                      ),
                    ),
                    Text(
                      "Tasky",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 118),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Text(
                      "Welcome To Tasky",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 7),
                      child: CustomSvgPic.withoutColor(
                        path: "lib/assist/hand.svg",
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                Text(
                  "Your productivity journey starts here.",
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(fontSize: 16),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    right: 12,
                    top: 24,
                    bottom: 30,
                  ),
                  child: CustomSvgPic.withoutColor(
                    path: "lib/assist/start_img.svg",
                    width: 215,
                    height: 200,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CustomTextFormField(
                    maxlines: 1,
                    maxLength: 10,

                    controller: controller,
                    hintText: "omar mohd",
                    titleText: "Your Name",
                    validator: (String? value) {
                      if (value == null || value.trim().isEmpty) {
                        return "please enter your name";
                      }
                      return null;
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ElevatedButton(
                    onPressed: () async {
                      await PreferencesManager().setString(
                        "username",
                        controller.value.text,
                      );

                      _key.currentState?.validate();
                      if (_key.currentState?.validate() ?? false) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) {
                              return Mainscreens();
                            },
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "please enter your name",
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        );
                      }
                    },
                    child: Text(
                      "Let’s Get Started",
                      style: TextStyle(color: Color(0xffFFFCFC)),
                    ),
                    style: ElevatedButton.styleFrom(
                      fixedSize: Size(MediaQuery.of(context).size.width, 40),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
