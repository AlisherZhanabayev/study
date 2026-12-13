import 'package:flutter/material.dart';

void main() {
  // Заказ с промокодом
  var order = Order(baristaName: 'John', promoCode: 'COFFEE10');
  order.addDrink(
    Coffee(
      name: 'Латте',
      price: 1200.5,
      size: 'M',
      supplements: ['карамель', 'миндальное молоко'],
    ),
  );
  order.addDrink(Coffee(name: 'Эспрессо', price: 800.0));
  order.addDrink(Tea(name: 'Зеленый', price: 600.0, lemon: true));
  order.printCheck();

  Payment payment = CardPayment();
  payment.pay(order.getTotal());

  // Заказ без промокода
  var order2 = Order(baristaName: 'John');
  order2.addDrink(Coffee(name: 'Капучино', price: 1150.0, size: 'L'));
  order2.printCheck();

  Payment payment2 = CashPayment();
  payment2.pay(order2.getTotal());

  runApp(const MainApp());
}

// Общий напиток
abstract class Drink {
  String name;
  double price;
  String size;

  Drink({required this.name, required this.price, this.size = 'S'});

  // Надбавка за размер
  int sizeExtra() {
    switch (size) {
      case 'M':
        return 200;
      case 'L':
        return 400;
      default:
        return 0;
    }
  }

  double getPrice() {
    return price + sizeExtra();
  }

  String description();
}

class Coffee extends Drink {
  List<String> supplements;

  Coffee({
    required super.name,
    required super.price,
    super.size = 'S',
    this.supplements = const [],
  });

  // Добавки по 150 тг
  @override
  double getPrice() {
    return price + sizeExtra() + supplements.length * 150;
  }

  @override
  String description() {
    if (supplements.isEmpty) {
      return 'Кофе $name ($size) — ${getPrice()} тг';
    }
    return 'Кофе $name ($size) + ${supplements.join(', ')} — ${getPrice()} тг';
  }
}

class Tea extends Drink {
  bool lemon;

  Tea({
    required super.name,
    required super.price,
    super.size = 'S',
    this.lemon = false,
  });

  @override
  String description() {
    if (lemon) {
      return 'Чай $name ($size) с лимоном — ${getPrice()} тг';
    }
    return 'Чай $name ($size) — ${getPrice()} тг';
  }
}

// Заказ
class Order {
  String baristaName;
  String? promoCode;
  List<Drink> _drinks = [];

  Order({required this.baristaName, this.promoCode});

  void addDrink(Drink drink) {
    _drinks.add(drink);
  }

  double getSum() {
    double sum = 0;
    for (var drink in _drinks) {
      sum += drink.getPrice();
    }
    return sum;
  }

  // Скидка только если есть промокод
  int getDiscount() {
    if (promoCode == null) return 0;
    if (promoCode == 'COFFEE10') return 10;
    return 0;
  }

  double getTotal() {
    double sum = getSum();
    return sum - sum * getDiscount() / 100;
  }

  // от 5 чашек — подарок
  String checkCups() {
    if (_drinks.length >= 5) {
      return 'Подарок: печенье!';
    } else {
      return 'Возьмите 5 чашек, получите печенье';
    }
  }

  void printCheck() {
    print('=========== ЧЕК: Coffee Break ===========');
    print('Бариста: $baristaName');
    for (int i = 0; i < _drinks.length; i++) {
      print('${i + 1}. ${_drinks[i].description()}');
    }
    print('''
Количество чашек: ${_drinks.length}
${checkCups()}
Сумма: ${getSum()} тг
Промокод: ${promoCode ?? 'нет'}
Скидка: ${getDiscount()}%
Итого: ${getTotal()} тг
=========================================''');
  }
}

// Оплата
abstract class Payment {
  void pay(double sum);
}

class CardPayment implements Payment {
  @override
  void pay(double sum) {
    print('Оплата: картой — $sum тг');
  }
}

class CashPayment implements Payment {
  @override
  void pay(double sum) {
    print('Оплата: наличными — $sum тг');
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
