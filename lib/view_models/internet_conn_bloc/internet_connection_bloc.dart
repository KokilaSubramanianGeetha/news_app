import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'internet_connection_event.dart';
part 'internet_connection_state.dart';


/// internet connection bloc that streams the connection of
/// internet and lets know the connection is established or not
class InternetConnectionBloc extends
Bloc<InternetConnectionEvent, InternetConnectionState> {


  /// Initializes the [InternetConnectionBloc] and starts
  /// listening to connectivity changes.
  InternetConnectionBloc() : super(InternetConnectionInitial()) {
    // Handle connection state change event
    on<InternetConnectionChanged>((InternetConnectionChanged event,
        Emitter<InternetConnectionState> emit)
    {
      if (event.connectivityResult.hasConnectivity) {
        emit(InternetConnected());
      } else {
        emit(InternetDisconnected());
      }
    });


    _subscription = _connectivity.onConnectivityChanged
        .distinct((List<ConnectivityResult> prev,
        List<ConnectivityResult> next) =>
    prev.hasConnectivity == next.hasConnectivity)
        .listen((List<ConnectivityResult> result) {
      add(InternetConnectionChanged(result));
    });

    // Listen to connectivity changes
    _subscription = _connectivity.onConnectivityChanged.listen(
            (List<ConnectivityResult> result) {
          add(InternetConnectionChanged(result));
        });
  }
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _subscription;

  /// Cancels the connectivity subscription when the bloc is closed.
  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
