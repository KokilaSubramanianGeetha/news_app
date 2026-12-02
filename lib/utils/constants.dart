

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:material_ui/material_ui.dart';

/// the url link for fetching of data
String url = dotenv.env['ARTICLES_BASE_API']!;

/// dark grey for text
Color darkGrey = Colors.grey.shade700;

/// Black Color
Color blackColor = const Color(0xFF000000);

///dash grey
Color dashGrey = const Color(0xFFBDBDBD);