import 'package:equatable/equatable.dart';
import '../models/menu.dart';

abstract class OrderState extends Equatable {
  const OrderState();
  @override
  List<Object> get props => [];
}

class OrderInitial extends OrderState {}

class OrderLoaded extends OrderState {
  final List<Menu> orders;
  const OrderLoaded(this.orders);

  @override
  List<Object> get props => [orders];
}
