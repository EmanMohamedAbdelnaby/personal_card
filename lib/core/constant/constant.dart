import 'package:flutter/material.dart';
import 'package:exam/core/models/items_model';
List<Map<String, dynamic>> list = [
  {
    "iconLeading": Icons.favorite_border_outlined,
    "iconTrailing": Icons.arrow_forward_ios_outlined,
    "text": "Favourites"
  },
  {
    "iconLeading": Icons.file_download,
    "iconTrailing": Icons.arrow_forward_ios_outlined,
    "text": "Downloads"
  },
  {
    "iconLeading": Icons.language,
    "iconTrailing": Icons.arrow_forward_ios_outlined,
    "text": "Languages"
  },
  {
    "iconLeading": Icons.location_on,
    "iconTrailing": Icons.arrow_forward_ios_outlined,
    "text": "Locations"
  },
  {
    "iconLeading": Icons.subscriptions_rounded,
    "iconTrailing": Icons.arrow_forward_ios_outlined,
    "text": "Subscrebtion"
  },
  {
    "iconLeading": Icons.display_settings,
    "iconTrailing": Icons.arrow_forward_ios_outlined,
    "text": "Display"
  },
  {
    "iconLeading": Icons.clear,
    "iconTrailing": Icons.arrow_forward_ios_outlined,
    "text": "Clear Cache"
  },
  {
    "iconLeading": Icons.history,
    "iconTrailing": Icons.arrow_forward_ios_outlined,
    "text": "Clear History"
  },
  {
    "iconLeading": Icons.logout,
    "iconTrailing": Icons.arrow_forward_ios_outlined,
    "text": "Log Out"
  },
];


List<ItemsModel> listItems=[
      ItemsModel(iconLeading: Icons.favorite_border_outlined,
       iconTrailing: Icons.arrow_forward_ios_outlined, text: "Favourites"),
      ItemsModel(iconLeading: Icons.file_download,
    iconTrailing: Icons.arrow_forward_ios_outlined,
    text: "Downloads" ),
      ItemsModel(iconLeading: Icons.language,
    iconTrailing: Icons.arrow_forward_ios_outlined,
    text: "Languages" ),
      ItemsModel(iconLeading: Icons.location_on,
    iconTrailing: Icons.arrow_forward_ios_outlined,
    text: "Locations" ),
      ItemsModel(iconLeading: Icons.subscriptions_rounded,
    iconTrailing: Icons.arrow_forward_ios_outlined,
    text: "Subscrebtion" ),
      ItemsModel(iconLeading: Icons.display_settings,
    iconTrailing: Icons.arrow_forward_ios_outlined,
    text: "Display" ),
      ItemsModel(iconLeading: Icons.clear,
    iconTrailing: Icons.arrow_forward_ios_outlined,
    text: "Clear Cache" ),
      ItemsModel(iconLeading: Icons.history,
    iconTrailing: Icons.arrow_forward_ios_outlined,
    text: "Clear History"),
      ItemsModel(iconLeading: Icons.logout,
    iconTrailing: Icons.arrow_forward_ios_outlined,
    text: "Log Out")
    ];  
