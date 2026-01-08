import 'package:flutter/material.dart';

void main() {
  runApp(const GoldCalculatorApp());
}

class GoldCalculatorApp extends StatelessWidget {
  const GoldCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'স্বর্ণ হিসাব',
      theme: ThemeData(
        primarySwatch: Colors.amber,
        scaffoldBackgroundColor: const Color(0xFFFBC02D), // Deep Yellow background
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFF4E342E)), // Dark Brown Text
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// ==========================================
// 1. HOME SCREEN (DASHBOARD)
// ==========================================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("স্বর্ণ হিসাব", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          children: [
            _buildMenuCard(
              context,
              icon: Icons.swap_horiz,
              title: "গ্রাম → ভরি\nহিসাব",
              page: const GramToVoriScreen(),
            ),
            _buildMenuCard(
              context,
              icon: Icons.swap_vert,
              title: "ভরি → গ্রাম\nহিসাব",
              page: const VoriToGramScreen(),
            ),
            _buildMenuCard(
              context,
              icon: Icons.calculate,
              title: "ভরি\nযোগ/বিয়োগ",
              page: const VoriAddSubtractScreen(),
            ),
            _buildMenuCard(
              context,
              icon: Icons.exposure,
              title: "গ্রাম\nযোগ/বিয়োগ",
              page: const GramAddSubtractScreen(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, {required IconData icon, required String title, required Widget page}) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => page)),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFDD835), // Lighter Yellow Card
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 5, offset: const Offset(0, 3)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: const Color(0xFF3E2723)),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF3E2723)),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 2. GRAM TO VORI CONVERTER
// ==========================================
class GramToVoriScreen extends StatefulWidget {
  const GramToVoriScreen({super.key});

  @override
  State<GramToVoriScreen> createState() => _GramToVoriScreenState();
}

class _GramToVoriScreenState extends State<GramToVoriScreen> {
  final TextEditingController _gramController = TextEditingController();

  // Results
  String vori = "0";
  String ana = "0";
  String roti = "0";
  String point = "0";

  void calculate() {
    double totalGram = double.tryParse(_gramController.text) ?? 0.0;

    // Logic: 1 Vori = 11.664 Grams
    double v = totalGram / 11.664;
    int vInt = v.floor();
    double remGram = totalGram - (vInt * 11.664);

    // 1 Vori = 16 Ana (1 Ana = 0.729g)
    double anaVal = remGram / 0.729;
    int aInt = anaVal.floor();
    remGram = remGram - (aInt * 0.729);

    // 1 Ana = 4 Roti (1 Roti = 0.18225g)
    double rotiVal = remGram / 0.18225;
    int rInt = rotiVal.floor();
    remGram = remGram - (rInt * 0.18225);

    // 1 Roti = 10 Point
    double pointVal = remGram / 0.018225;

    setState(() {
      vori = vInt.toString();
      ana = aInt.toString();
      roti = rInt.toString();
      point = pointVal.toStringAsFixed(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("গ্রাম থেকে ভরি কনভার্টার"), backgroundColor: Colors.transparent, elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildInputCard(
              title: "ওজন (গ্রাম)",
              controller: _gramController,
              hint: "e.g. 11.664",
            ),
            const SizedBox(height: 20),
            _buildCalculateButton(onTap: calculate),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(20)),
              child: Column(
                children: [
                  const Text("ফলাফল", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildResultItem("ভরি", vori),
                      _buildResultItem("আনা", ana),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildResultItem("রতি", roti),
                      _buildResultItem("পয়েন্ট", point),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 3. VORI TO GRAM CONVERTER
// ==========================================
class VoriToGramScreen extends StatefulWidget {
  const VoriToGramScreen({super.key});

  @override
  State<VoriToGramScreen> createState() => _VoriToGramScreenState();
}

class _VoriToGramScreenState extends State<VoriToGramScreen> {
  final _vController = TextEditingController();
  final _aController = TextEditingController();
  final _rController = TextEditingController();
  final _pController = TextEditingController();

  String totalGram = "০.০০";

  void calculate() {
    double v = double.tryParse(_vController.text) ?? 0;
    double a = double.tryParse(_aController.text) ?? 0;
    double r = double.tryParse(_rController.text) ?? 0;
    double p = double.tryParse(_pController.text) ?? 0;

    double result = (v * 11.664) + (a * 0.729) + (r * 0.18225) + (p * 0.018225);

    setState(() {
      totalGram = result.toStringAsFixed(3);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("স্বর্ণ ক্যালকুলেটর"), backgroundColor: Colors.transparent, elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(20)),
          child: Column(
            children: [
              const Text("ওজন রূপান্তর করুন", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: _buildSmallInput("ভরি", _vController)),
                  const SizedBox(width: 10),
                  Expanded(child: _buildSmallInput("আনা", _aController)),
                ],
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: _buildSmallInput("রতি", _rController)),
                  const SizedBox(width: 10),
                  Expanded(child: _buildSmallInput("পয়েন্ট", _pController)),
                ],
              ),
              const SizedBox(height: 20),
              _buildCalculateButton(onTap: calculate),
              const SizedBox(height: 30),
              const Text("মোট গ্রাম:", style: TextStyle(fontSize: 16)),
              Text("$totalGram গ্রাম", style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF3E2723))),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 4. VORI ADDITION / SUBTRACTION
// ==========================================
class VoriAddSubtractScreen extends StatefulWidget {
  const VoriAddSubtractScreen({super.key});

  @override
  State<VoriAddSubtractScreen> createState() => _VoriAddSubtractScreenState();
}

class _VoriAddSubtractScreenState extends State<VoriAddSubtractScreen> {
  // Input Set 1
  final _v1 = TextEditingController(); final _a1 = TextEditingController();
  final _r1 = TextEditingController(); final _p1 = TextEditingController();

  // Input Set 2
  final _v2 = TextEditingController(); final _a2 = TextEditingController();
  final _r2 = TextEditingController(); final _p2 = TextEditingController();

  bool isAddition = true;
  String resV = "0", resA = "0", resR = "0", resP = "0";

  void calculate() {
    double getGram(TextEditingController v, TextEditingController a, TextEditingController r, TextEditingController p) {
      return ((double.tryParse(v.text)??0) * 11.664) +
          ((double.tryParse(a.text)??0) * 0.729) +
          ((double.tryParse(r.text)??0) * 0.18225) +
          ((double.tryParse(p.text)??0) * 0.018225);
    }

    double g1 = getGram(_v1, _a1, _r1, _p1);
    double g2 = getGram(_v2, _a2, _r2, _p2);

    double finalGram = isAddition ? (g1 + g2) : (g1 - g2);
    if(finalGram < 0) finalGram = 0; // Prevent negative for simplicity

    // Convert back to Vori/Ana/Roti/Point
    double v = finalGram / 11.664;
    int vInt = v.floor();
    double rem = finalGram - (vInt * 11.664);

    double aVal = rem / 0.729;
    int aInt = aVal.floor();
    rem = rem - (aInt * 0.729);

    double rVal = rem / 0.18225;
    int rInt = rVal.floor();
    rem = rem - (rInt * 0.18225);

    double pVal = rem / 0.018225;

    setState(() {
      resV = vInt.toString(); resA = aInt.toString();
      resR = rInt.toString(); resP = pVal.toStringAsFixed(1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ভরি হিসাব"), backgroundColor: Colors.transparent, elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            _buildSection("প্রথম মান", _v1, _a1, _r1, _p1),
            const SizedBox(height: 15),
            // Toggle Switch
            Container(
              decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(30)),
              child: Row(
                children: [
                  Expanded(child: _buildToggleButton("যোগ", true)),
                  Expanded(child: _buildToggleButton("বিয়োগ", false)),
                ],
              ),
            ),
            const SizedBox(height: 15),
            _buildSection("দ্বিতীয় মান", _v2, _a2, _r2, _p2),
            const SizedBox(height: 20),
            _buildCalculateButton(onTap: calculate),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(20)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildResultItem("ভরি", resV),
                  _buildResultItem("আনা", resA),
                  _buildResultItem("রতি", resR),
                  _buildResultItem("পয়েন্ট", resP),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildToggleButton(String txt, bool isAdd) {
    bool isSelected = isAddition == isAdd;
    return GestureDetector(
      onTap: () => setState(() => isAddition = isAdd),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFBCAAA4) : Colors.transparent, // Highlight color
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(txt, style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.black)
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, TextEditingController v, TextEditingController a, TextEditingController r, TextEditingController p) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(children: [Expanded(child: _buildSmallInput("ভরি", v)), SizedBox(width: 10), Expanded(child: _buildSmallInput("আনা", a))]),
          const SizedBox(height: 10),
          Row(children: [Expanded(child: _buildSmallInput("রতি", r)), SizedBox(width: 10), Expanded(child: _buildSmallInput("পয়েন্ট", p))]),
        ],
      ),
    );
  }
}

// ==========================================
// 5. GRAM ADDITION / SUBTRACTION
// ==========================================
class GramAddSubtractScreen extends StatefulWidget {
  const GramAddSubtractScreen({super.key});

  @override
  State<GramAddSubtractScreen> createState() => _GramAddSubtractScreenState();
}

class _GramAddSubtractScreenState extends State<GramAddSubtractScreen> {
  final _g1 = TextEditingController();
  final _g2 = TextEditingController();
  bool isAddition = true;
  String result = "০.০০";

  void calculate() {
    double v1 = double.tryParse(_g1.text) ?? 0;
    double v2 = double.tryParse(_g2.text) ?? 0;
    double res = isAddition ? (v1 + v2) : (v1 - v2);
    setState(() {
      result = res.toStringAsFixed(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("গ্রাম যোগ/বিয়োগ করুন"), backgroundColor: Colors.transparent, elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildInputCard(title: "প্রথম গ্রামের পরিমাণ", controller: _g1, hint: "0.00"),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: isAddition ? Colors.orange : Colors.amber.shade200),
                    onPressed: () => setState(() => isAddition = true), child: const Text("যোগ (+)", style: TextStyle(color: Colors.black)))),
                const SizedBox(width: 10),
                Expanded(child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: !isAddition ? Colors.orange : Colors.amber.shade200),
                    onPressed: () => setState(() => isAddition = false), child: const Text("বিয়োগ (-)", style: TextStyle(color: Colors.black)))),
              ],
            ),
            const SizedBox(height: 15),
            _buildInputCard(title: "দ্বিতীয় গ্রামের পরিমাণ", controller: _g2, hint: "0.00"),
            const SizedBox(height: 25),
            _buildCalculateButton(onTap: calculate),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFFAB8C1F), borderRadius: BorderRadius.circular(20)),
              child: Column(
                children: [
                  const Text("মোট পরিমাণ", style: TextStyle(color: Colors.white70)),
                  Text("$result গ্রাম", style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ==========================================
// COMMON WIDGETS
// ==========================================

Widget _buildInputCard({required String title, required TextEditingController controller, required String hint}) {
  return Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: const Color(0xFFFDD835), borderRadius: BorderRadius.circular(20)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFFDF0B0),
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
          ),
        )
      ],
    ),
  );
}

Widget _buildSmallInput(String label, TextEditingController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(fontSize: 12)),
      const SizedBox(height: 5),
      TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: "0",
          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
        ),
      ),
    ],
  );
}

Widget _buildCalculateButton({required VoidCallback onTap}) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFAF8614), // Darker Gold/Brown
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: const Text("হিসাব করুন", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
    ),
  );
}

Widget _buildResultItem(String label, String value) {
  return Column(
    children: [
      Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      Text(label, style: const TextStyle(color: Colors.grey)),
    ],
  );
}