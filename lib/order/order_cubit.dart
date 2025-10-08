import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/menu.dart';
import 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(OrderInitial());

  final List<Menu> _orders = [];

  void addOrder(Menu menu) {
    _orders.add(menu);
    emit(OrderLoaded(List<Menu>.from(_orders)));
  }

  void removeOrder(Menu menu) {
    _orders.remove(menu);
    emit(OrderLoaded(List<Menu>.from(_orders)));
  }

  void clearOrders() {
    _orders.clear();
    emit(OrderLoaded(List<Menu>.from(_orders)));
  }

  List<Menu> get orders => List.unmodifiable(_orders);
}
