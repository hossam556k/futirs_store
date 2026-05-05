abstract class Failurs {
  final String message;

  Failurs({required this.message});
}

class ServerFailure extends Failurs{
  ServerFailure({required super.message});

}