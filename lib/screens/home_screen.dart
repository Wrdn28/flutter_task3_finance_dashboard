import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../widgets/atm_card.dart';
import '../models/transaction.dart';
import '../widgets/transaction_item.dart';
import '../widgets/service_item.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String formatRupiah(double amount) {
    final formatCurrency = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );
    return formatCurrency.format(amount);
  }

  @override
  Widget build(BuildContext context) {
    // Data transaksi
    List<TransactionModel> transactions = [
      TransactionModel(
        title: "Netflix Premium",
        category: "Langganan",
        amount: -54000,
        date: "03/11/2025",
        logoPath: "assets/image/netflix.png",
      ),
      TransactionModel(
        title: "Spotify Premium",
        category: "Makanan",
        amount: -53000,
        date: "12/11/2025",
        logoPath: "assets/image/spotify.png",
      ),
      TransactionModel(
        title: "GoFood",
        category: "Makanan",
        amount: -25000,
        date: "19/11/2025",
        logoPath: "assets/image/gofood.jpeg",
      ),
      TransactionModel(
        title: "Proyek Freelance",
        category: "Pemasukan",
        amount: 1200000,
        date: "20/11/2025",
        logoPath: "assets/image/freelance.jpeg",
      ),
    ];

    final quickActions = const [
      {'icon': Icons.sync_alt, 'label': 'Transfer'},
      {'icon': Icons.receipt_long, 'label': 'Pay Bill'},
      {'icon': Icons.account_balance, 'label': 'Bank'},
    ];

    final services = const [
      {'icon': Icons.phone_android, 'label': 'Pulsa'},
      {'icon': Icons.favorite_border, 'label': 'Donasi'},
      {'icon': Icons.wallet, 'label': 'Dompet'},
      {'icon': Icons.card_giftcard, 'label': 'Hadiah'},
      {'icon': Icons.health_and_safety, 'label': 'Asuransi'},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Finance App',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: AssetImage('assets/image/profile.jpg'),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_none, color: Colors.black87),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // atm card
            SizedBox(
              height: 210,
              child: PageView(
                controller: PageController(viewportFraction: 0.9),
                scrollDirection: Axis.horizontal,
                children: const [
                  AtmCard(
                    bankName: 'BCA',
                    cardNumber: '2345',
                    balance: 'Rp12.500.000',
                    holderName: 'Wendi Wardani',
                    color1: Color(0xFF4B6CB7),
                    color2: Color(0xFF182848),
                    chipAsset: "assets/image/chip.png",
                  ),
                  AtmCard(
                    bankName: 'BRI',
                    cardNumber: '8765',
                    balance: 'Rp5.350.000',
                    holderName: 'Wendi Wardani',
                    color1: Color(0xFF11998E),
                    color2: Color(0xFF38EF7D),
                    chipAsset: "assets/image/chip.png",
                  ),
                  AtmCard(
                    bankName: 'Mandiri',
                    cardNumber: '9868',
                    balance: 'Rp7.500.000',
                    holderName: 'Wendi Wardani',
                    color1: Color(0xFF4568DC),
                    color2: Color(0xFFB06AB3),
                    chipAsset: "assets/image/chip.png",
                  ),
                  AtmCard(
                    bankName: 'Dana',
                    cardNumber: '4768',
                    balance: 'Rp8.000.000',
                    holderName: 'Wendi Wardani',
                    color1: Color(0xFFFF5F6D),
                    color2: Color(0xFFFFC371),
                    chipAsset: "assets/image/chip.png",
                  ),
                ],
              ),
            ),
              const SizedBox(height: 24),

              // Quick Action
              const Text(
                'Quick Actions',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: quickActions.map((action) {
                  return Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Icon(action['icon'] as IconData,
                              color: Colors.blueAccent, size: 28),
                          const SizedBox(height: 8),
                          Text(
                            action['label'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 24),

              // Layanan Section
              ServicesItem(services: services),



              const SizedBox(height: 28),

              // History Transaksi
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Riwayat Transaksi',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Lihat Semua',
                    style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: transactions.length,
                itemBuilder: (context, index) {
                  return TransactionItem(transaction: transactions[index]);
                },
              ),
            ],
          ),
        ),
      ),

      // navbar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.swap_horiz), label: 'Transfer'),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: 'Scan'),
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart), label: 'Statistik'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Pengaturan'),
        ],
      ),
    );
  }
}
