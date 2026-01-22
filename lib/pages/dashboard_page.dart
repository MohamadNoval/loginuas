import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  double totalSaldo = 1500000;
  double totalPemasukan = 2000000;
  double totalPengeluaran = 500000;

  // Contoh data grafik per bulan
  final List<FlSpot> grafikData = [
    FlSpot(1, 100000),
    FlSpot(2, 200000),
    FlSpot(3, 150000),
    FlSpot(4, 250000),
    FlSpot(5, 300000),
    FlSpot(6, 200000),
    FlSpot(7, 400000),
    FlSpot(8, 350000),
    FlSpot(9, 300000),
    FlSpot(10, 450000),
    FlSpot(11, 500000),
    FlSpot(12, 600000),
  ];

  // Contoh riwayat transaksi
  final List<Map<String, dynamic>> riwayatTransaksi = [
    {'judul': 'Beli Pulsa', 'nominal': -50000, 'tanggal': '2026-01-15'},
    {'judul': 'Gaji Bulanan', 'nominal': 2000000, 'tanggal': '2026-01-01'},
    {'judul': 'Makan Siang', 'nominal': -75000, 'tanggal': '2026-01-14'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// CARDS SALDO / PENGELUARAN / PEMASUKAN
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCard('Total Saldo', totalSaldo, Colors.green),
                _buildCard('Pemasukan', totalPemasukan, Colors.blue),
                _buildCard('Pengeluaran', totalPengeluaran, Colors.red),
              ],
            ),

            const SizedBox(height: 20),

            /// GRAFIK TRANSAKSI
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Grafik Transaksi Per Tahun',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 200,
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(show: true),
                        titlesData: FlTitlesData(
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: true),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                return Text('${value.toInt()}');
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(show: true),
                        lineBarsData: [
                          LineChartBarData(
                            spots: grafikData,
                            isCurved: true,
                            color: Colors.blue,
                            barWidth: 3,
                            dotData: FlDotData(show: true),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// RIWAYAT TRANSAKSI
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Riwayat Transaksi',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ...riwayatTransaksi.map((tx) {
                    return ListTile(
                      title: Text(tx['judul']),
                      subtitle: Text(tx['tanggal']),
                      trailing: Text(
                        'Rp ${tx['nominal'].toString()}',
                        style: TextStyle(
                          color: tx['nominal'] >= 0 ? Colors.green : Colors.red,
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// CARD HELPER
  Widget _buildCard(String title, double amount, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Rp ${amount.toStringAsFixed(0)}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
