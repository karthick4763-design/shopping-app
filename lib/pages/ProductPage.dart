import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unknown/models/Cart.dart';
import 'package:unknown/models/Tshirts.dart';
import 'package:unknown/theme/app_theme.dart';
import 'package:unknown/theme/app_text_style.dart';
import 'package:unknown/utils/responsive.dart';

class ProductPage extends StatefulWidget {
  final Tshirts shirts;

  const ProductPage({super.key, required this.shirts});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  String selectedSize = "M";
  double screenheight = 0, screenwidth = 0;
  bool status = true;

  @override
  Widget sizeButton(String size) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor:
            selectedSize == size ? AppTheme.primary : AppTheme.card,
      ),
      onPressed: () {
        setState(() {
          selectedSize = size;
        });
      },
      child: Text(
        size,
        style: AppTextStyle.heading.copyWith(
          color: selectedSize == size
              ? AppTheme.card
              : AppTheme.primary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (status == true) {
      screenheight = MediaQuery.of(context).size.height;
      screenwidth = MediaQuery.of(context).size.width;
      status = false;
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: AppTheme.onPrimary,
            size: Responsive.icon(context),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "Shirt Details",
          style: AppTextStyle.heading.copyWith(
            color: AppTheme.onPrimary,
          ),
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(tag:widget.shirts.name,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        widget.shirts.imagepath,
                        height: Responsive.h(context) * 0.38,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  height: Responsive.mediumSpace(context),
                ),

                Text(
                  widget.shirts.name,
                  style: AppTextStyle.title,
                ),

                Text(
                  '\$${widget.shirts.price}',
                  style: AppTextStyle.heading,
                ),

                SizedBox(
                  height: Responsive.mediumSpace(context),
                ),

                Text(
                  widget.shirts.desc,
                  style: AppTextStyle.body,
                ),

                SizedBox(
                  height: Responsive.mediumSpace(context),
                ),

                Text(
                  "Rating",
                  style: AppTextStyle.body,
                ),

                Row(
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: Responsive.icon(context),
                        ),
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: Responsive.icon(context),
                        ),
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: Responsive.icon(context),
                        ),
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: Responsive.icon(context),
                        ),
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: Responsive.icon(context),
                        ),
                      ],
                    ),
                    Text(
                      "4.8",
                      style: AppTextStyle.body,
                    ),
                    Text(
                      "(Reviews)",
                      style: AppTextStyle.subtitle,
                    ),
                  ],
                ),

                SizedBox(
                  height: Responsive.mediumSpace(context),
                ),

                Text(
                  "Size",
                  style: AppTextStyle.body,
                ),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    sizeButton("S"),
                    sizeButton("M"),
                    sizeButton("L"),
                    sizeButton("XL"),
                  ],
                ),

                SizedBox(
                  height: Responsive.largeSpace(context),
                ),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Provider.of<Cart>(
                        context,
                        listen: false,
                      ).addShirt(widget.shirts);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Added to cart",
                            style: AppTextStyle.body,
                          ),
                          duration: Duration(seconds: 1),
                        ),
                      );

                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.card,
                      elevation: 0,
                    ),
                    child: Text(
                      "Add To Cart",
                      style: AppTextStyle.button.copyWith(
                        color: AppTheme.primary,
                      ),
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