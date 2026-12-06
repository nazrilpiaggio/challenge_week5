import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartPage extends StatefulWidget {
  final List<CartItem> cartItems;
  final Function(String) onRemoveFromCart;
  final VoidCallback onClearCart;

  const CartPage({
    super.key,
    required this.cartItems,
    required this.onRemoveFromCart,
    required this.onClearCart,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _addressController = TextEditingController();
  final _apartmentController = TextEditingController();
  final _cityController = TextEditingController();
  final _provinceController = TextEditingController();
  final _postalCodeController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _receiveOffers = false;

  String _formatRupiah(int price) {
    final digits = price.toString();
    final result = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      result.write(digits[i]);
      final remaining = digits.length - i - 1;

      if (remaining > 0 && remaining % 3 == 0) {
        result.write('.');
      }
    }

    return 'Rp$result';
  }

  @override
  void dispose() {
    _emailController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _addressController.dispose();
    _apartmentController.dispose();
    _cityController.dispose();
    _provinceController.dispose();
    _postalCodeController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalPrice = widget.cartItems.fold<int>(
      0,
      (sum, item) => sum + item.drink.price * item.quantity,
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Checkout',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: widget.cartItems.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.shopping_bag_outlined,
                    size: 70,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Keranjang kamu masih kosong.',
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: Form(
                    key: _formKey,
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        // LOGO DAN JUDUL
                        const Text(
                          'SNS-B',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1,
                            color: Colors.black,
                          ),
                        ),

                        const SizedBox(height: 6),

                        const Text(
                          'Complete your order',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // RINGKASAN PRODUK
                        const Text(
                          'Your Order',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 14),

                        ...widget.cartItems.map((item) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: const Color(0xFFE5E5E5),
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Container(
                                    width: 76,
                                    height: 82,
                                    color: const Color(0xFFF2F2F2),
                                    child: Image.asset(
                                      item.drink.imageUrl,
                                      fit: BoxFit.contain,
                                      errorBuilder: (
                                        context,
                                        error,
                                        stackTrace,
                                      ) {
                                        return const Icon(
                                          Icons.checkroom_outlined,
                                          size: 35,
                                          color: Colors.grey,
                                        );
                                      },
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.drink.name,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      const SizedBox(height: 6),

                                      Text(
                                        'Jumlah: ${item.quantity}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.black54,
                                        ),
                                      ),

                                      const SizedBox(height: 5),

                                      Text(
                                        _formatRupiah(
                                          item.drink.price *
                                              item.quantity,
                                        ),
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                IconButton(
                                  tooltip: 'Hapus produk',
                                  onPressed: () {
                                    widget.onRemoveFromCart(
                                      item.drink.id,
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),

                        const SizedBox(height: 24),

                        // INFORMASI KONTAK
                        const Text(
                          'Contact',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 14),

                        _buildField(
                          controller: _emailController,
                          label: 'Email',
                          hint: 'nama@email.com',
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Email tidak boleh kosong';
                            }

                            if (!RegExp(
                              r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                            ).hasMatch(value.trim())) {
                              return 'Masukkan alamat email yang valid';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 10),

                        InkWell(
                          onTap: () {
                            setState(() {
                              _receiveOffers = !_receiveOffers;
                            });
                          },
                          child: Row(
                            children: [
                              Checkbox(
                                value: _receiveOffers,
                                activeColor: Colors.black,
                                onChanged: (value) {
                                  setState(() {
                                    _receiveOffers = value ?? false;
                                  });
                                },
                              ),
                              const Expanded(
                                child: Text(
                                  'Saya ingin menerima berita dan penawaran SNS-B',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // ALAMAT PENGIRIMAN
                        const Text(
                          'Delivery',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Country / Region',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 15,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: const Color(0xFFDADADA),
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Indonesia',
                                  style: TextStyle(fontSize: 14),
                                ),
                              ),
                              Icon(
                                Icons.keyboard_arrow_down,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 14),

                        // NAMA DEPAN
                        _buildField(
                          controller: _firstNameController,
                          label: 'First name',
                          hint: 'Nama depan',
                          validator: _requiredValidator,
                        ),

                        const SizedBox(height: 12),

                        // NAMA BELAKANG
                        _buildField(
                          controller: _lastNameController,
                          label: 'Last name',
                          hint: 'Nama belakang',
                          validator: _requiredValidator,
                        ),

                        const SizedBox(height: 12),

                        // ALAMAT
                        _buildField(
                          controller: _addressController,
                          label: 'Address',
                          hint: 'Nama jalan, nomor rumah, dan alamat',
                          icon: Icons.location_on_outlined,
                          validator: _requiredValidator,
                        ),

                        const SizedBox(height: 12),

                        // DETAIL ALAMAT TAMBAHAN
                        _buildField(
                          controller: _apartmentController,
                          label: 'Apartment, suite, etc. (optional)',
                          hint: 'Apartemen, unit, patokan, dan lainnya',
                        ),

                        const SizedBox(height: 12),

                        // KOTA
                        _buildField(
                          controller: _cityController,
                          label: 'City',
                          hint: 'Nama kota atau kabupaten',
                          validator: _requiredValidator,
                        ),

                        const SizedBox(height: 12),

                        // PROVINSI
                        _buildField(
                          controller: _provinceController,
                          label: 'Province',
                          hint: 'Contoh: Jawa Barat',
                          validator: _requiredValidator,
                        ),

                        const SizedBox(height: 12),

                        // KODE POS
                        _buildField(
                          controller: _postalCodeController,
                          label: 'Postal code',
                          hint: 'Kode pos',
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Kode pos tidak boleh kosong';
                            }

                            if (!RegExp(r'^[0-9]{5}$')
                                .hasMatch(value.trim())) {
                              return 'Masukkan kode pos 5 digit';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 12),

                        // NOMOR TELEPON
                        _buildField(
                          controller: _phoneController,
                          label: 'Phone',
                          hint: 'Contoh: 081234567890',
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Nomor telepon tidak boleh kosong';
                            }

                            final phone = value.trim();

                            if (!RegExp(r'^[0-9+ -]{9,16}$')
                                .hasMatch(phone)) {
                              return 'Masukkan nomor telepon yang valid';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 28),
                      ],
                    ),
                  ),
                ),

                // RINGKASAN PEMBAYARAN
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      top: BorderSide(
                        color: Color(0xFFE5E5E5),
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Subtotal',
                            style: TextStyle(fontSize: 14),
                          ),
                          Text(
                            _formatRupiah(totalPrice),
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),

                      const SizedBox(height: 9),

                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Pengiriman',
                            style: TextStyle(fontSize: 14),
                          ),
                          Text(
                            'Dihitung kemudian',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),

                      const Divider(height: 24),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _formatRupiah(totalPrice),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            FocusScope.of(context).unfocus();

                            if (_formKey.currentState!.validate()) {
                              _showCheckoutDialog(totalPrice);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Periksa kembali data checkout kamu.',
                                  ),
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                          ),
                          child: const Text(
                            'CHECKOUT',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Kolom ini tidak boleh kosong';
    }

    return null;
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: icon == null ? null : Icon(icon, size: 20),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 17,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xFFDADADA),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xFFDADADA),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Colors.black,
            width: 1.3,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),
      ),
    );
  }

  void _showCheckoutDialog(int totalPrice) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Checkout Berhasil'),
        content: Text(
          'Terima kasih, '
          '${_firstNameController.text.trim()} '
          '${_lastNameController.text.trim()}!\n\n'
          'Pesanan kamu berhasil dibuat.\n\n'
          'Alamat pengiriman:\n'
          '${_addressController.text.trim()}\n'
          '${_apartmentController.text.trim().isEmpty ? '' : '${_apartmentController.text.trim()}\n'}'
          '${_cityController.text.trim()}, '
          '${_provinceController.text.trim()}\n'
          '${_postalCodeController.text.trim()}\n\n'
          'Total belanja: ${_formatRupiah(totalPrice)}\n'
          'Biaya pengiriman belum dihitung.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              widget.onClearCart();
            },
            child: const Text(
              'OK',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}