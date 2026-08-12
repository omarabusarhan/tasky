import 'package:flutter/material.dart';
import '../core/services/preferences.dart';
import '../core/widgets/custom_text_form_field.dart';
import 'Main_Screens.dart';

class EditUserDetails extends StatefulWidget {
  const EditUserDetails({
    super.key,
    required this.MotivationQuote,
    required this.UserName,
  });

  final String MotivationQuote;
  final String UserName;

  @override
  State<EditUserDetails> createState() => _EditUserDetailsState();
}

class _EditUserDetailsState extends State<EditUserDetails> {
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  //todo: dispose
  final TextEditingController UserNameController = TextEditingController();

  final TextEditingController MotivationQuoteController =
      TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    UserNameController.text = widget.UserName;
    MotivationQuoteController.text = widget.MotivationQuote;
  }

  @override
  Widget build(BuildContext context) {
    // UserNameController.text=widget.UserName;
    // MotivationQuoteController.text=widget.MotivationQuote;

    return Scaffold(
      appBar: AppBar(

        title: Text("User Details"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(
            key: _key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextFormField(
                          maxLength: 10,
                          titleText: "User Name",
                          hintText: "Omar Abu Sarhan",
                          controller: UserNameController,
                          validator: (String? value) {
                            if (value == null || value.trim().isEmpty) {
                              return "please enter your  name";
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: 20),
                        CustomTextFormField(
                          titleText: "Motivation Quote",
                          hintText: "One task at a time. One step closer.",
                          controller: MotivationQuoteController,
                          maxlines: 5,
                          validator: (String? value) {
                            if (value == null || value.trim().isEmpty) {
                              return "please enter your Motivation Quote";
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(MediaQuery.of(context).size.width, 40),
                  ),
                  onPressed: () async {
                    if (_key.currentState!.validate()) {
                      await PreferencesManager().setString(
                        "username",
                        UserNameController.value.text,
                      );
                      await PreferencesManager().setString(
                        "motivationQuote",
                        MotivationQuoteController.value.text,
                      );

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (BuildContext context) {
                            return Mainscreens(index: 3);
                          },
                        ),
                      );
                    }
                  },
                  child: Text(
                    "Save Changes",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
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
