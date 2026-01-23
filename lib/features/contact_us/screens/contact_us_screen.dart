import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_sixvalley_ecommerce/features/contact_us/controllers/contact_us_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/contact_us/domain/models/contact_us_body.dart';
import 'package:flutter_sixvalley_ecommerce/features/support/screens/support_ticket_screen.dart';
import 'package:flutter_sixvalley_ecommerce/helper/velidate_check.dart';
import 'package:flutter_sixvalley_ecommerce/localization/language_constrants.dart';
import 'package:flutter_sixvalley_ecommerce/features/auth/controllers/auth_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/splash/controllers/splash_controller.dart';
import 'package:flutter_sixvalley_ecommerce/utill/dimensions.dart';
import 'package:flutter_sixvalley_ecommerce/utill/images.dart';
import 'package:flutter_sixvalley_ecommerce/common/basewidget/custom_app_bar_widget.dart';
import 'package:flutter_sixvalley_ecommerce/common/basewidget/custom_button_widget.dart';
import 'package:flutter_sixvalley_ecommerce/common/basewidget/custom_textfield_widget.dart';
import 'package:provider/provider.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController subjectController = TextEditingController();
  TextEditingController messageController = TextEditingController();
  final GlobalKey<FormState> contactFormKey = GlobalKey<FormState>();


  @override
  void initState() {
    super.initState();
    Provider.of<AuthController>(context, listen: false).setCountryCode(CountryCode.fromCountryCode(Provider.of<SplashController>(context, listen: false).configModel!.countryCode!).dialCode!, notify: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(centerTitle: true,title: '${getTranslated('contact_us', context)}'),
      body: Consumer<AuthController>(
        builder: (context, authProvider, _) {
          return Padding(padding: const EdgeInsets.symmetric(horizontal: Dimensions.homePagePadding),
            child: SingleChildScrollView(child: Form(
              key: contactFormKey,
              autovalidateMode: AutovalidateMode.disabled,
              child: Column(children: [
                const SizedBox(height: Dimensions.paddingSizeLarge),
                
                SizedBox(width: MediaQuery.of(context).size.width/2,child: Image.asset(Images.contactUsBg)),
                const SizedBox(height: Dimensions.paddingSizeLarge),
                
                // Modern Minimalist Contact Information Section
                if (Provider.of<SplashController>(context, listen: false).configModel?.companyPhone != null && 
                    Provider.of<SplashController>(context, listen: false).configModel!.companyPhone!.isNotEmpty ||
                    Provider.of<SplashController>(context, listen: false).configModel?.companyEmail != null && 
                    Provider.of<SplashController>(context, listen: false).configModel!.companyEmail!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeLarge),
                    child: Column(
                      children: [
                        // Phone Number - Minimalist Design
                        if (Provider.of<SplashController>(context, listen: false).configModel?.companyPhone != null && 
                            Provider.of<SplashController>(context, listen: false).configModel!.companyPhone!.isNotEmpty)
                          InkWell(
                            onTap: () {
                              launchUrl(Uri.parse('tel:${Provider.of<SplashController>(context, listen: false).configModel!.companyPhone}'));
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: Dimensions.paddingSizeSmall,
                                horizontal: Dimensions.paddingSizeDefault,
                              ),
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
                                    width: 1,
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          getTranslated('phone', context) ?? 'Phone',
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            color: Theme.of(context).hintColor,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          Provider.of<SplashController>(context, listen: false).configModel!.companyPhone ?? '',
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_outward,
                                    color: Theme.of(context).primaryColor,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        
                        // Email - Minimalist Design
                        if (Provider.of<SplashController>(context, listen: false).configModel?.companyEmail != null && 
                            Provider.of<SplashController>(context, listen: false).configModel!.companyEmail!.isNotEmpty)
                          InkWell(
                            onTap: () {
                              launchUrl(Uri.parse('mailto:${Provider.of<SplashController>(context, listen: false).configModel!.companyEmail}'));
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: Dimensions.paddingSizeSmall,
                                horizontal: Dimensions.paddingSizeDefault,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          getTranslated('email', context) ?? 'Email',
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            color: Theme.of(context).hintColor,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          Provider.of<SplashController>(context, listen: false).configModel!.companyEmail ?? '',
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_outward,
                                    color: Theme.of(context).primaryColor,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                
                const SizedBox(height: Dimensions.paddingSizeDefault),
                
                CustomTextFieldWidget(
                  prefixIcon: Images.user,
                  controller: fullNameController,
                  required: true,
                  labelText: getTranslated('full_name', context),
                  hintText: getTranslated('enter_full_name', context),
                  validator: (value)=> ValidateCheck.validateEmptyText(value, 'name_is_required'),
                ),
                const SizedBox(height: Dimensions.paddingSizeDefault),

                CustomTextFieldWidget(
                  hintText: getTranslated('email', context),
                    prefixIcon: Images.email,
                    required: true,
                    labelText: getTranslated('email', context),
                    controller: emailController,
                  validator: (value) =>ValidateCheck.validateEmail(value),

                ),
                const SizedBox(height: Dimensions.paddingSizeDefault),


                CustomTextFieldWidget(
                    hintText: getTranslated('enter_mobile_number', context),
                    labelText: getTranslated('enter_mobile_number', context),
                    controller: phoneController,
                    required: true,
                    showCodePicker: true,
                    countryDialCode: authProvider.countryDialCode,
                    onCountryChanged: (CountryCode countryCode) {
                      authProvider.countryDialCode = countryCode.dialCode!;
                      authProvider.setCountryCode(countryCode.dialCode!);
                    },
                    isAmount: true,
                    inputAction: TextInputAction.next,
                    inputType: TextInputType.phone,
                  validator: (value)=> ValidateCheck.validateEmptyText(value, 'phone_is_required'),

                ),
                const SizedBox(height: Dimensions.paddingSizeDefault),


                CustomTextFieldWidget(
                  required: true,
                  labelText: getTranslated('subject', context),
                  hintText: getTranslated('subject', context),
                  controller: subjectController,
                  validator: (value)=> ValidateCheck.validateEmptyText(value, 'subject_is_required'),

                ),
                const SizedBox(height: Dimensions.paddingSizeDefault),


                CustomTextFieldWidget(maxLines: 5,
                    required: true,
                    controller: messageController,
                    labelText: getTranslated('message', context),
                    hintText: getTranslated('message', context),
                  validator: (value)=> ValidateCheck.validateEmptyText(value, 'message_is_required'),

                ),
              ],),
            )),
          );
        }
      ),
      bottomNavigationBar: Consumer<ContactUsController>(
        builder: (context, profileProvider, _) {
          return Padding(
            padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
            child: CustomButton(
              isLoading: profileProvider.isLoading,
              buttonText: getTranslated('send_request', context),
              onTap: (){
                if(contactFormKey.currentState?.validate() ?? false) {

                  String name = fullNameController.text.trim();
                  String email = emailController.text.trim();
                  String phone = phoneController.text.trim();
                  String subject = subjectController.text.trim();
                  String message = messageController.text.trim();

                  ContactUsBody contactUsBody = ContactUsBody(name: name, email: email, phone: phone, subject: subject, message: message);

                   profileProvider.contactUs(contactUsBody).then((isSuccess){
                     if(isSuccess && context.mounted) {
                       Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const SupportTicketScreen()));

                     }


                  });
                }


              },
            ),
          );
        }
      ),
    );
  }
}
