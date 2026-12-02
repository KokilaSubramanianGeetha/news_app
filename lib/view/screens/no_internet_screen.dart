import 'package:material_ui/material_ui.dart';
import 'package:news/utils/text_widget.dart';


/// no internet screen to display
/// when the network connection is last
class NoInternetScreen extends StatelessWidget {
  /// constructor for no internet screen
  const NoInternetScreen({super.key,
  required this.onTapAction});

  /// Callback function for the second action button tap.
  final VoidCallback onTapAction;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const TextWidget(
            text: 'No Internet',
            fontSize: 20,
          ),


          actions: <Widget> [
            IconButton(
            onPressed: onTapAction,
            icon:const Icon(Icons.sync,
              color:Colors.black,size: 20),

            )]
        ),
        body:const Padding(
          padding:  EdgeInsets.only(bottom: 70.0),
          child: Center(
            child:  Icon(
              Icons.wifi_off_outlined,
              size: 100,
              
            ),
          ),
        )
    );
  }
}
