import 'package:flutter/material.dart';

import 'package:velocity_x/velocity_x.dart';

// Header Find
class CatalogHeader extends StatelessWidget {
  const CatalogHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        "Cataloge App".text.xl5.color(context.primaryColor).make(),
        "Trendin Products".text.xl2.color(context.primaryColor).make(),

        SizedBox(height: 8),
      ],
    ).box.py20.make();
  }
}
