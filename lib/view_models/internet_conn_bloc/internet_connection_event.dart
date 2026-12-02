part of 'internet_connection_bloc.dart';

@immutable
/// Base class for all internet connection events.
abstract class InternetConnectionEvent {
  /// constructor for internet connection event
  const InternetConnectionEvent();
  /// props for internet connection if any
  List<Object> get props => <Object>[];
}



/// [InternetConnectionChanged] is emitted when the
/// internet connection status changes.
class InternetConnectionChanged extends InternetConnectionEvent {

  /// Constructor for [InternetConnectionChanged].
  const InternetConnectionChanged(this.connectivityResult);
  /// The [connectivityResult] represents the current network status.
  final List<ConnectivityResult> connectivityResult;

  @override
  /// the props defines the list of connectivity results
  List<Object> get props => <Object>[connectivityResult];
}
