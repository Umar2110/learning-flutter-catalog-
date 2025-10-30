// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';

import 'package:flutter_catalouge/models/catalog.dart';
import 'package:flutter_catalouge/utils/routes.dart';
import 'package:flutter_catalouge/widgets/theme.dart';
import 'package:velocity_x/velocity_x.dart';

class HomeDetailsPage extends StatelessWidget {
  final Item catalog;
  const HomeDetailsPage({Key? key, required this.catalog}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: context.primaryColor,
      ),
      bottomNavigationBar: ButtonBar(
        buttonPadding: Vx.mOnly(right: 16),
        alignment: MainAxisAlignment.spaceBetween,
        children: [
          "\$${catalog.price}".text.bold.xl3.make(),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, MyRoutes.cartRoute),
            child: "Add to Cart".text.color(context.primaryColor).xl.make(),

            style: ButtonStyle(
              shape: MaterialStateProperty.all(StadiumBorder()),
              backgroundColor: MaterialStateProperty.all(context.cardColor),
            ),
          ).w40(context),
        ],
      ).px8(),

      backgroundColor: context.cardColor,
      body: SafeArea(
        left: false,
        right: false,
        bottom: false,
        child: Column(
          children: [
            Hero(
              tag: Key(catalog.id.toString()),
              child: Image.network(catalog.image).h32(context).centered(),
            ),
            Expanded(
              child: VxArc(
                height: 30.0,

                arcType: VxArcType.convey,
                edge: VxEdge.top,
                child: Container(
                  // width: wFull(context),
                  child: Column(
                    children: [
                      catalog.name.text.lg
                          .color(context.primaryColor)
                          .xl3
                          .bold
                          .make(),
                      catalog.desc.text
                          .color(context.primaryColor)
                          .textStyle(context.captionStyle)
                          .xs
                          .make()
                          .px16(),

                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum."
                          .text
                          .textStyle(context.captionStyle)
                          .make()
                          .px16(),
                    ],
                  ).py32(),
                  color: context.canvasColor,
                ).wFull(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
