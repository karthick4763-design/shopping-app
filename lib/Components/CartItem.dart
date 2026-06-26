import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unknown/models/Cart.dart';
import 'package:unknown/models/Tshirts.dart';
import 'package:unknown/theme/app_theme.dart';
import 'package:unknown/theme/app_text_style.dart';
import 'package:unknown/utils/responsive.dart';

class CartItem extends StatefulWidget {
  Tshirts shirts;
  CartItem({super.key, required this.shirts});

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  void deleteShirt() {
    Provider.of<Cart>(context, listen: false).deleteShirt(widget.shirts);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.only(
        bottom: Responsive.smallSpace(context),
      ),
      child: Row(
        children: [
          Image.asset(
            widget.shirts.imagepath,
            height: Responsive.h(context) * 0.09,
            fit: BoxFit.contain,
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.shirts.name,
                      style: AppTextStyle.body,
                    ),
                    Text(
                      "\$${widget.shirts.price}",
                      style: AppTextStyle.subtitle,
                    ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Provider.of<Cart>(context, listen: false)
                            .increaseQuantity(widget.shirts);
                      },
                      icon: Icon(
                        Icons.add,
                        size: Responsive.icon(context),
                      ),
                    ),
                    Text(
                      widget.shirts.quantity.toString(),
                      style: AppTextStyle.body,
                    ),
                    IconButton(
                      onPressed: () {
                        Provider.of<Cart>(context, listen: false)
                            .decreaseQuantity(widget.shirts);
                      },
                      icon: Icon(
                        Icons.remove,
                        size: Responsive.icon(context),
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: Icon(
                    Icons.delete,
                    size: Responsive.icon(context),
                  ),
                  onPressed: () => deleteShirt(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}