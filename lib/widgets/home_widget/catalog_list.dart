import 'package:flutter/material.dart';
import 'package:flutter_catalouge/models/catalog.dart';
import 'package:flutter_catalouge/pages/home_details.dart';
import 'package:flutter_catalouge/utils/routes.dart';
import 'package:flutter_catalouge/widgets/home_widget/catalog_image.dart';
import 'package:flutter_catalouge/widgets/theme.dart';
import 'package:velocity_x/velocity_x.dart';

class CatalogList extends StatelessWidget {
  const CatalogList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: CatalogModel.items.length,

      itemBuilder: (context, index) {
        final catalog = CatalogModel.items[index];
        return InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HomeDetailsPage(catalog: catalog),
            ),
          ),

          child: CatalogItem(catalog: catalog),
        );
      },
    );
  }
}

class CatalogItem extends StatelessWidget {
  final Item catalog;
  const CatalogItem({Key? key, required this.catalog}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return VxBox(
          child: Row(
            children: [
              Hero(
                tag: Key(catalog.id.toString()),

                child: CatalogImage(image: catalog.image),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    catalog.name.text.lg
                        .color(context.primaryColor)
                        .bold
                        .make(),
                    catalog.desc.text
                        .color(context.primaryColor)
                        .textStyle(context.captionStyle)
                        .make(),
                    ButtonBar(
                      buttonPadding: Vx.mOnly(right: 16),
                      alignment: MainAxisAlignment.spaceBetween,
                      children: [
                        "\$${catalog.price}".text
                            .color(context.primaryColor)
                            .bold
                            .make(),
                        ElevatedButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, MyRoutes.cartRoute),
                          child: "Add to Cart".text
                              .color(context.primaryColor)
                              .make(),

                          style: ButtonStyle(
                            shape: MaterialStateProperty.all(StadiumBorder()),
                            backgroundColor: MaterialStateProperty.all(
                              context.canvasColor,
                            ),
                          ),
                        ),
                      ],
                    ).px8(),
                  ],
                ),
              ),
            ],
          ),
        )
        .color(context.cardColor)
        .roundedLg
        .square(120)
        .make()
        .py2()
        .wHalf(context);
  }
}
