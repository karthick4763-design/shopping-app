import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unknown/Components/CartItem.dart';
import 'package:unknown/models/Cart.dart';
import 'package:unknown/models/Tshirts.dart';
import 'package:unknown/pages/Checkout.dart';
import 'package:unknown/theme/app_theme.dart';
import 'package:unknown/theme/app_text_style.dart';
import 'package:unknown/utils/responsive.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Padding(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "My Cart",
              style: AppTextStyle.heading,
            ),
            SizedBox(
              height: Responsive.mediumSpace(context),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: value.getUserCart().length,
                itemBuilder: (context, index) {
                  Tshirts shirts = value.getUserCart()[index];
                  return CartItem(
                    shirts: shirts,
                  );
                },
              ),
            ),
            Container(
              padding: EdgeInsets.all(8),
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppTheme.card,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Subtotal",
                        style: AppTextStyle.body,
                      ),
                      Text(
                        '\$' + value.getTotalPrice(),
                        style: AppTextStyle.body,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: Responsive.smallSpace(context),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Delivery",
                        style: AppTextStyle.body,
                      ),
                      Text(
                        "FREE",
                        style: AppTextStyle.body,
                      ),
                    ],
                  ),
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total",
                        style: AppTextStyle.body,
                      ),
                      Text(
                        '\$' + value.getTotalPrice(),
                        style: AppTextStyle.body,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: Responsive.smallSpace(context),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Checkout()));
                    },
                    icon: Icon(
                      Icons.shopping_cart_checkout,
                      color: AppTheme.subtitle2,
                      size: Responsive.icon(context),
                    ),
                    label: Text(
                      "Checkout",
                      style: AppTextStyle.body,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}