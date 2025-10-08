/// Kelas `Menu` merepresentasikan menu dasar yang dapat berupa makanan atau minuman.
/// Konsep OOP yang digunakan di sini:
/// - **Encapsulation:** atribut dibuat private dan diakses melalui getter/setter
/// - **Inheritance:** `FoodMenu` dan `DrinkMenu` mewarisi `Menu`
/// - **Polymorphism:** setiap subclass memiliki versi `tampilkanInfo()` yang berbeda

class Menu {
  String _name; // private field untuk enkapsulasi
  String _image; // private field untuk mengatur akses aman
  int _price;
  String _desc;
  bool _isAsset;

  Menu({
    required String name,
    required String image,
    required int price,
    required String desc,
    bool isAsset = false,
  }) : _name = name,
       _image = image,
       _price = price,
       _desc = desc,
       _isAsset = isAsset;

  // ===== Getter dan Setter (ENCAPSULATION) =====
  String get name => _name;
  set name(String value) {
    if (value.isNotEmpty) _name = value;
  }

  String get image => _image;
  set image(String value) {
    if (value.isNotEmpty) _image = value;
  }

  int get price => _price;
  set price(int value) {
    if (value > 0) _price = value;
  }

  String get desc => _desc;
  set desc(String value) {
    if (value.isNotEmpty) _desc = value;
  }

  bool get isAsset => _isAsset;
  set isAsset(bool value) => _isAsset = value;

  // Format tampilan harga
  String get displayPrice => "Rp${_price.toString()}";

  // ===== Method umum untuk semua menu =====
  String tampilkanInfo() {
    return "Nama: $_name\nDeskripsi: $_desc\nHarga: $displayPrice";
  }
}

// =====================================================
// TURUNAN 1: Makanan
// =====================================================
class FoodMenu extends Menu {
  final bool isSpicy;

  FoodMenu({
    required super.name,
    required super.image,
    required super.price,
    required super.desc,
    super.isAsset,
    this.isSpicy = false,
  });

  // POLYMORPHISM: Override method tampilkanInfo()
  @override
  String tampilkanInfo() {
    return "🍽️ Makanan: ${super.name} "
        "${isSpicy ? '(Pedas)' : ''}\nDeskripsi: ${super.desc}\nHarga: ${super.displayPrice}";
  }
}

// =====================================================
// TURUNAN 2: Minuman
// =====================================================
class DrinkMenu extends Menu {
  final bool isCold;

  DrinkMenu({
    required super.name,
    required super.image,
    required super.price,
    required super.desc,
    super.isAsset,
    this.isCold = true,
  });

  // POLYMORPHISM: Override method tampilkanInfo()
  @override
  String tampilkanInfo() {
    return "🥤 Minuman ${isCold ? 'Dingin' : 'Hangat'}: ${super.name}\n"
        "Deskripsi: ${super.desc}\nHarga: ${super.displayPrice}";
  }
}
