import "package:flutter/material.dart";
import "package:unknown/models/Tshirts.dart";
import "package:unknown/pages/ProductPage.dart";
import "package:unknown/theme/app_theme.dart";
import "package:unknown/theme/app_text_style.dart";
import "package:unknown/utils/responsive.dart";

class Shoptiles extends StatelessWidget {
  final Tshirts shirts;
  final void Function()? onTap;

  const Shoptiles({
    super.key,
    required this.shirts,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Responsive.w(context) * 0.68,

      child: Container(
          decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              spreadRadius: 1,
              offset: const Offset(0, 4),
      ),
    ],
  ),
        child: Material(
          color: AppTheme.card,
          elevation: 2,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductPage(shirts: shirts),
                ),
              );
            },
            child: Column(
              children: [
                Expanded(
                  flex: 6,
                  child: Hero(tag:shirts.name,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(14),
                      ),
                      child: Image.asset(
                        shirts.imagepath,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: EdgeInsets.all(
                      Responsive.smallSpace(context),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                shirts.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyle.heading,
                              ),
                            ),
                            SizedBox(
                              width: Responsive.smallSpace(context),
                            ),
                            GestureDetector(
                              onTap: onTap,
                              child: Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: AppTheme.primary,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  Icons.add,
                                  color: AppTheme.onPrimary,
                                  size: Responsive.icon(context),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: Responsive.smallSpace(context),
                        ),
                        Text(
                          shirts.desc,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.subtitle,
                        ),
                        const Spacer(),
                        Text(
                          "\$${shirts.price}",
                          style: AppTextStyle.body.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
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
