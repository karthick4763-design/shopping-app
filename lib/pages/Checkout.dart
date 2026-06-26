import 'package:flutter/material.dart';
import 'package:unknown/Components/Navigationbars.dart';
import 'package:unknown/theme/app_text_style.dart';
import 'package:unknown/theme/app_theme.dart';
import 'package:unknown/utils/responsive.dart';
import 'package:provider/provider.dart';
import 'package:unknown/models/Cart.dart';

class Checkout extends StatelessWidget {
  const Checkout({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(builder: (context, value, child) {
      return Scaffold(
        backgroundColor: AppTheme.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            "CheckOut",
            style: AppTextStyle.heading
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(Responsive.mediumSpace(context)),
                          decoration: BoxDecoration(
                            color: AppTheme.card,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.pin_drop_sharp),
                                  SizedBox(width: Responsive.smallSpace(context)),
                                  Text("Shipping Address", style: AppTextStyle.body),
                                ],
                              ),
                              SizedBox(height: Responsive.smallSpace(context)),
                              Text("Karthick selvam", style: AppTextStyle.subtitle),
                              Text("12,anna nagar", style: AppTextStyle.subtitle),
                              Text("chennai-600001", style: AppTextStyle.subtitle),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                    onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: Text("Shipping Address"),
                                        content: Text(
                                          "12, Anna Nagar\nChennai - 600001",
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: Text("Close"),
                                          ),
                                        ],
                                      ),
                                    );
                                    },
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppTheme.text,
                                  ),
                                  child: Text("Change"),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: Responsive.smallSpace(context)),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(Responsive.mediumSpace(context)),
                          decoration: BoxDecoration(
                            color: AppTheme.card,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.payment),
                                  SizedBox(width: Responsive.smallSpace(context)),
                                  Text("Payment Method", style: AppTextStyle.body),
                                ],
                              ),
                              Text("Cash on Delivery", style: AppTextStyle.subtitle),
                              SizedBox(height: Responsive.smallSpace(context)),
                            ],
                          ),
                        ),
                        SizedBox(height: Responsive.smallSpace(context)),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(Responsive.mediumSpace(context)),
                          decoration: BoxDecoration(
                            color: AppTheme.card,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.shopping_bag),
                                  SizedBox(width: Responsive.smallSpace(context)),
                                  Text("Order Summary", style: AppTextStyle.body),
                                ],
                              ),
                              SizedBox(height: Responsive.smallSpace(context)),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Subtotal", style: AppTextStyle.subtitle),
                                  Text("\$"+value.getTotalPrice(), style: AppTextStyle.subtitle),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Delivery", style: AppTextStyle.subtitle),
                                  Text("Free", style: AppTextStyle.subtitle),
                                ],
                              ),
                              Divider(color: AppTheme.divider),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Total", style: AppTextStyle.subtitle),
                                  Text("\$"+value.getTotalPrice(), style: AppTextStyle.subtitle),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                   onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Row(
                                  children: [
                                    Icon(Icons.check_circle,
                                        color: AppTheme.primary),
                                    SizedBox(width: 8),
                                    Text("Success"),
                                  ],
                                ),
                                content: Text(
                                  "Order placed successfully!",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Provider.of<Cart>(context,listen: false,
                                    ).clearCart();
                                    Navigator.pushAndRemoveUntil(context,MaterialPageRoute(builder: (_) => Navigationbars(),),(route) => false,
                                    );  
                                    },
                                    child: Text("OK",style:TextStyle(color:AppTheme.subtitle)),
                                  ),
                                ],
                              ),
                            );
                          },
                    icon: Icon(Icons.shopping_bag, color: AppTheme.text),
                    label: Text("Place Order", style: TextStyle(color: AppTheme.text)),
                    style: ElevatedButton.styleFrom(backgroundColor: AppTheme.card, elevation: 0),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
