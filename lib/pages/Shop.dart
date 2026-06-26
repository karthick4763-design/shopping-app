import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import "package:unknown/Components/ShopTiles.dart";
import 'package:unknown/models/Cart.dart';
import 'package:unknown/models/Tshirts.dart';
import 'package:unknown/theme/app_theme.dart';
import 'package:unknown/theme/app_text_style.dart';
import 'package:unknown/utils/responsive.dart';
class Shop extends StatefulWidget {
  const Shop({super.key});

  @override
  State<Shop> createState() => _ShopState();
}

class _ShopState extends State<Shop> {
  List<Tshirts> filtershirt = [];
  TextEditingController search = TextEditingController();

  @override
  void initState() {
    super.initState();
    filtershirt =
        Provider.of<Cart>(context, listen: false).getShirtCart();
  }

  void searchShirt(String Stext) {
    final allshirts =
        Provider.of<Cart>(context, listen: false).getShirtCart();

    setState(() {
      filtershirt = allshirts
          .where((tshirt) =>
              tshirt.name.toLowerCase().contains(
                    Stext.toLowerCase(),
                  ))
          .toList();
    });
  }

  void addShirt(Tshirts tshirt) {
    Provider.of<Cart>(context, listen: false).addShirt(tshirt);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Successfully added!',
          style: AppTextStyle.heading,
        ),
        content: Text(
          'Check your cart',
          style: AppTextStyle.body,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: Responsive.smallSpace(context),
              vertical: Responsive.smallSpace(context),
            ),
            padding: EdgeInsets.only(
              top: Responsive.smallSpace(context),
              left: 2,
            ),
            decoration: BoxDecoration(
              color: AppTheme.card,
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextField(
              controller: search,
              onChanged: searchShirt,
              decoration: InputDecoration(
                hintText: "Search",
                hintStyle: AppTextStyle.subtitle,
                prefixIcon: Icon(
                  Icons.search,
                  size: Responsive.icon(context),
                ),
                suffixIcon: search.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          search.clear();
                          setState(() {
                            filtershirt = Provider.of<Cart>(
                              context,
                              listen: false,
                            ).getShirtCart();
                          });
                        },
                        icon: Icon(
                          Icons.clear,
                          size: Responsive.icon(context),
                        ),
                      )
                    : null,
                border: InputBorder.none,
              ),
            ),
          ),

          SizedBox(
            height: Responsive.mediumSpace(context),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Top Picks 🔥",
                  style: AppTextStyle.heading,
                ),
                Text(
                  "See all",
                  style: AppTextStyle.body,
                ),
              ],
            ),
          ),

          SizedBox(
            height: Responsive.smallSpace(context),
          ),

          Expanded(
            child: filtershirt.isEmpty
                ? Center(
                    child: Text(
                      "No products found",
                      style: AppTextStyle.body,
                    ),
                  )
                : ListView.builder(
                    itemCount: filtershirt.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      Tshirts shirts = filtershirt[index];

                      return Shoptiles(
                        shirts: shirts,
                        onTap: () => addShirt(shirts),
                      );
                    },
                  ),
          ),

          Padding(
            padding: EdgeInsets.only(top: 1),
            child: Divider(
              color: AppTheme.background,
            ),
          ),
        ],
      ),
    );
  }
}