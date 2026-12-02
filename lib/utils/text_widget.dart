
import 'package:material_ui/material_ui.dart';

/// MwText class to display common data
class TextWidget extends StatelessWidget {

  /// Constructors for Text
  const TextWidget({
    required this.text, super.key,
    this.fontSize = 16.0,
    this.color,
    this.fontWeight = FontWeight.w400,
    this.textAlign = TextAlign.start,
    this.softWrap = false,
    this.overflow,this.maxLines
  });
  /// text string for display
  final String text;
  /// display fontSize
  final double fontSize;

  /// display text color
  final Color? color;
  /// text fontWeight
  final FontWeight fontWeight;
  /// Alignment of the text
  final TextAlign textAlign;

  /// soft wrap - true or false
  final bool softWrap;

  /// number of lines
  final int? maxLines;

/// to control overflow of text
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final Color? defaultStyle = Theme.of(context).textTheme.bodyMedium!.color;

    return Text(
      text,
      softWrap: softWrap,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
        fontSize: fontSize,
        color: color ?? defaultStyle,            // Use theme's text color
        fontFamily: 'Roboto',
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
    );
  }
}