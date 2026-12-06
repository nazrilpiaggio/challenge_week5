import 'package:flutter/material.dart';
import '../models/drink.dart';
import 'drink_detail_page.dart';

class HomePage extends StatefulWidget {
  final List<Drink> drinkList;
  final Function(Drink, int) onAddToCart;
  final void Function() onAdd;
  final void Function(Drink) onEdit;
  final void Function(String) onDelete;

  const HomePage({
    Key? key,
    required this.drinkList,
    required this.onAddToCart,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  String searchText = '';
  static const Color ink = Color(0xFF111111);
  static const Color paper = Color(0xFFF7F7F5);

  String _rupiah(int value) {
    final digits = value.toString();
    final result = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      result.write(digits[i]);
      final remaining = digits.length - i - 1;
      if (remaining > 0 && remaining % 3 == 0) result.write('.');
    }
    return 'Rp $result';
  }

  void _confirmDelete(Drink drink) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus produk?'),
        content: Text('Produk ${drink.name} akan dihapus dari katalog.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('BATAL'),
          ),
          TextButton(
            onPressed: () {
              widget.onDelete(drink.id);
              Navigator.pop(ctx);
            },
            child: const Text(
              'HAPUS',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredList = widget.drinkList
        .where((item) =>
            item.name.toLowerCase().contains(searchText.toLowerCase()))
        .toList();
    final width = MediaQuery.of(context).size.width;
    final columns = width >= 1000 ? 4 : width >= 650 ? 3 : 2;

    return Scaffold(
      backgroundColor: paper,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: widget.onAdd,
        backgroundColor: ink,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Produk'),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width < 500 ? 18 : 36, vertical: 18),
                child: Row(
                  children: [
                    const Text(
                      'SNS-B',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.5,
                        color: ink,
                      ),
                    ),
                    const Spacer(),
                    _navLabel('HOME'),
                    const SizedBox(width: 18),
                    _navLabel('SHOP'),
                    const SizedBox(width: 18),
                    IconButton(
                      tooltip: 'Cari produk',
                      onPressed: () => FocusScope.of(context)
                          .requestFocus(FocusNode()),
                      icon: const Icon(Icons.search, color: ink),
                    ),
                    IconButton(
                      tooltip: 'Tambah produk',
                      onPressed: widget.onAdd,
                      icon: const Icon(Icons.add_box_outlined, color: ink),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width < 500 ? 12 : 28),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Container(
                    height: width < 500 ? 320 : 440,
                    width: double.infinity,
                    color: const Color(0xFF202020),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/dashboard.png',
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFF080808),
                                  Color(0xFF444444)
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.checkroom_outlined,
                                size: 100,
                                color: Colors.white24,
                              ),
                            ),
                          ),
                        ),
                        Container(color: Colors.black.withOpacity(.38)),
                        Positioned(
                          left: 22,
                          right: 22,
                          bottom: 28,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'SNS-B WORLD',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(.8),
                                  letterSpacing: 4,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'BUILT FOR\\nTHE EVERYDAY.',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: width < 500 ? 34 : 54,
                                  height: .98,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -1.5,
                                ),
                              ),
                              const SizedBox(height: 18),
                              OutlinedButton(
                                onPressed: () => Scrollable.ensureVisible(
                                  context,
                                  duration: const Duration(milliseconds: 500),
                                ),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: const BorderSide(color: Colors.white),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 22, vertical: 14),
                                ),
                                child: const Text(
                                  '',
                                  style: TextStyle(
                                      fontSize: 11, letterSpacing: 1.2),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                    width < 500 ? 18 : 36,
                    30,
                    width < 500 ? 18 : 36,
                    16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'CURATED STREETWEAR',
                            style: TextStyle(
                              fontSize: 10,
                              letterSpacing: 2,
                              color: Colors.black54,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'NEW ARRIVALS',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -1,
                              color: ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${filteredList.length} ITEMS',
                      style: const TextStyle(
                        fontSize: 10,
                        letterSpacing: 1.2,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width < 500 ? 18 : 36),
                child: TextField(
                  onChanged: (value) =>
                      setState(() => searchText = value),
                  decoration: InputDecoration(
                    hintText: 'Cari koleksi...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 14),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(2),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                  width < 500 ? 12 : 28,
                  18,
                  width < 500 ? 12 : 28,
                  100),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final drink = filteredList[index];
                    return _productCard(drink);
                  },
                  childCount: filteredList.length,
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: width < 500 ? 10 : 18,
                  mainAxisSpacing: 18,
                  childAspectRatio: width < 500 ? .57 : .68,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navLabel(String label) => Text(
        label,
        style: const TextStyle(
          fontSize: 10,
          letterSpacing: 1.1,
          fontWeight: FontWeight.w600,
          color: ink,
        ),
      );

  Widget _productCard(Drink drink) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 350),
          pageBuilder: (_, animation, __) => FadeTransition(
            opacity: animation,
            child: DrinkDetailPage(
              drink: drink,
              onAddToCart: widget.onAddToCart,
            ),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  color: const Color(0xFFEAEAE8),
                  child: Image.asset(
                    drink.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Center(
                      child: Icon(
                        Icons.checkroom_outlined,
                        size: 48,
                        color: Colors.black26,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 7,
                  right: 7,
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(4),
                    child: const Icon(Icons.arrow_outward, size: 14),
                  ),
                ),
                Positioned(
                  left: 4,
                  bottom: 4,
                  child: Row(
                    children: [
                      _smallAction(
                        Icons.edit_outlined,
                        () => widget.onEdit(drink),
                      ),
                      const SizedBox(width: 4),
                      _smallAction(
                        Icons.delete_outline,
                        () => _confirmDelete(drink),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            drink.name.toUpperCase(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: .4,
              color: ink,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            _rupiah(drink.price),
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF555555),
            ),
          ),
          const SizedBox(height: 7),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                widget.onAddToCart(drink, 1);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        '${drink.name} ditambahkan ke keranjang'),
                    duration: const Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: ink,
                side: const BorderSide(color: ink, width: .8),
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero),
                padding:
                    const EdgeInsets.symmetric(vertical: 10),
              ),
              child: const Text(
                'ADD TO BAG  +',
                style: TextStyle(fontSize: 9, letterSpacing: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallAction(IconData icon, VoidCallback onTap) => Material(
        color: Colors.white.withOpacity(.94),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Icon(icon, size: 15, color: Colors.black),
          ),
        ),
      );
}