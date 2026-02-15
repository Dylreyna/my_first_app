import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:math' as math;

void main() async {
  await Hive.initFlutter();
  await Hive.openBox('userProgress');
  runApp(const YokaiLearnApp());
}

class YokaiLearnApp extends StatelessWidget {
  const YokaiLearnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YōkaiLearn RPG',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFE91E63),
        scaffoldBackgroundColor: const Color(0xFF0A0E27),
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData(brightness: Brightness.dark).textTheme),
      ),
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    const UltimateHomeScreen(),
    const UltimateLearnScreen(),
    const UltimateYokaiScreen(),
    const UltimateMapScreen(),
    const UltimateProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white12, width: 1.0)),
          boxShadow: [BoxShadow(color: const Color(0xFFE91E63).withAlpha(50), blurRadius: 10.0)],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF0A0E27),
          selectedItemColor: Theme.of(context).primaryColor,
          unselectedItemColor: Colors.grey,
          elevation: 0.0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Learn'),
            BottomNavigationBarItem(icon: Icon(Icons.psychology), label: 'Yōkai'),
            BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

// ==================== ULTIMATE HOME SCREEN ====================
class UltimateHomeScreen extends StatelessWidget {
  const UltimateHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("YōkaiLearn RPG", style: GoogleFonts.poppins(fontSize: 32.0, fontWeight: FontWeight.bold, color: const Color(0xFFE91E63))),
                    Text("Master Japanese & Defeat Yōkai", style: GoogleFonts.poppins(fontSize: 12.0, color: Colors.grey)),
                  ],
                ),
                Container(
                  width: 50.0,
                  height: 50.0,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(25.0), color: const Color(0xFFE91E63).withAlpha(100)),
                  child: const Center(child: Text("🧑", style: TextStyle(fontSize: 28.0))),
                )
              ],
            ),
            const SizedBox(height: 32.0),
            _buildDailyRewardCard(),
            const SizedBox(height: 24.0),
            Text("📊 Advanced Stats", style: GoogleFonts.poppins(fontSize: 16.0, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12.0),
            _buildAdvancedStatGrid(),
            const SizedBox(height: 24.0),
            Text("⚔️ Daily Challenges", style: GoogleFonts.poppins(fontSize: 16.0, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12.0),
            _buildChallengeCard("Challenge 1: Vocabulary", "Learn 5 new words", 0.60, Colors.blue),
            _buildChallengeCard("Challenge 2: Grammar", "Complete 3 grammar lessons", 0.20, Colors.green),
            _buildChallengeCard("Challenge 3: Battles", "Win 2 battles today", 0.00, Colors.red),
            const SizedBox(height: 24.0),
            Text("🎯 Weekly Quests (3/8)", style: GoogleFonts.poppins(fontSize: 16.0, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12.0),
            _buildQuestWidget("Hokkaido Explorer", "Visit all Hokkaido prefectures", 0.25, Colors.purple),
            _buildQuestWidget("Yōkai Collector", "Collect 5 yōkai this week", 0.40, Colors.pink),
            const SizedBox(height: 24.0),
            Text("🔥 Streaks & Bonuses", style: GoogleFonts.poppins(fontSize: 16.0, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12.0),
            _buildStreakCard("Current Streak", "2 Days", "🔥🔥", Colors.orange),
            _buildStreakCard("Login Bonus", "+50 XP Daily", "🎁", Colors.yellow),
            _buildStreakCard("Multiplier", "2.5x XP Bonus", "⭐", Colors.amber),
            const SizedBox(height: 32.0),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyRewardCard() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        gradient: LinearGradient(
          colors: [const Color(0xFFE91E63).withAlpha(100), const Color(0xFF6F1B4F).withAlpha(100)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0xFFE91E63).withAlpha(150), width: 2.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("🎁 Daily Reward", style: GoogleFonts.poppins(fontSize: 14.0, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 8.0),
          Text("Available in 18h 32m", style: GoogleFonts.poppins(fontSize: 11.0, color: Colors.grey)),
          const SizedBox(height: 12.0),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(6.0), color: Colors.white.withAlpha(100)),
            child: Text("🏆 75 XP + 25 Gold + 5 Gems", style: GoogleFonts.poppins(fontSize: 12.0, fontWeight: FontWeight.bold, color: Colors.white)),
          )
        ],
      ),
    );
  }

  Widget _buildAdvancedStatGrid() {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.0), color: Colors.grey.withAlpha(50)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatBox("Level", "1", Colors.blue),
              _buildStatBox("XP", "250/500", Colors.green),
              _buildStatBox("Gold", "180", Colors.yellow),
              _buildStatBox("Gems", "5", Colors.cyan),
            ],
          ),
          const SizedBox(height: 12.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatBox("Rank", "Novice", Colors.purple),
              _buildStatBox("Battles", "5W 2L", Colors.red),
              _buildStatBox("Quests", "3/8", Colors.orange),
              _buildStatBox("Streak", "2 Days", Colors.amber),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatBox(String label, String value, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4.0),
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0), border: Border.all(color: color.withAlpha(100), width: 1.0)),
        child: Column(
          children: [
            Text(label, style: GoogleFonts.poppins(fontSize: 9.0, color: Colors.grey)),
            const SizedBox(height: 2.0),
            Text(value, style: GoogleFonts.poppins(fontSize: 11.0, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }

  Widget _buildChallengeCard(String title, String description, double progress, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0), border: Border.all(color: color.withAlpha(100), width: 1.0), color: color.withAlpha(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(title, style: GoogleFonts.poppins(fontSize: 12.0, fontWeight: FontWeight.bold, color: Colors.white)), Text("${(progress.clamp(0.0, 1.0) * 100.0).toStringAsFixed(0)}%", style: GoogleFonts.poppins(fontSize: 11.0, fontWeight: FontWeight.bold, color: color))]),
          const SizedBox(height: 4.0),
          Text(description, style: GoogleFonts.poppins(fontSize: 10.0, color: Colors.grey)),
          const SizedBox(height: 8.0),
          LinearProgressIndicator(value: progress.clamp(0.0, 1.0), minHeight: 4.0, backgroundColor: Colors.grey.withAlpha(100), valueColor: AlwaysStoppedAnimation<Color>(color)),
        ],
      ),
    );
  }

  Widget _buildQuestWidget(String title, String description, double progress, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0), border: Border.all(color: color.withAlpha(100), width: 1.0), color: color.withAlpha(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(title, style: GoogleFonts.poppins(fontSize: 12.0, fontWeight: FontWeight.bold, color: Colors.white)), Text("${(progress.clamp(0.0, 1.0) * 100.0).toStringAsFixed(0)}%", style: GoogleFonts.poppins(fontSize: 11.0, fontWeight: FontWeight.bold, color: color))]),
          const SizedBox(height: 4.0),
          Text(description, style: GoogleFonts.poppins(fontSize: 10.0, color: Colors.grey)),
          const SizedBox(height: 8.0),
          LinearProgressIndicator(value: progress.clamp(0.0, 1.0), minHeight: 4.0, backgroundColor: Colors.grey.withAlpha(100), valueColor: AlwaysStoppedAnimation<Color>(color)),
        ],
      ),
    );
  }

  Widget _buildStreakCard(String label, String value, String emoji, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0), border: Border.all(color: color.withAlpha(100), width: 1.0), color: color.withAlpha(15)),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: GoogleFonts.poppins(fontSize: 11.0, color: Colors.grey)), Text(value, style: GoogleFonts.poppins(fontSize: 13.0, fontWeight: FontWeight.bold, color: color))]), Text(emoji, style: const TextStyle(fontSize: 24.0))]),
    );
  }
}

// ==================== ULTIMATE LEARN SCREEN ====================
class UltimateLearnScreen extends StatelessWidget {
  const UltimateLearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24.0),
            Text("Learn Japanese", style: GoogleFonts.poppins(fontSize: 28.0, fontWeight: FontWeight.bold, color: const Color(0xFFE91E63))),
            Text("2000+ lessons • Expert instructors • 99.2% completion rate", style: GoogleFonts.poppins(fontSize: 12.0, color: Colors.grey)),
            const SizedBox(height: 24.0),
            _buildLearningStats(),
            const SizedBox(height: 24.0),
            _buildCategorySection("🔤 Characters (Level 1-5)", "Complete", Colors.blue),
            _buildEnhancedLessonTile("Hiragana Basics", "ひらがな", 100.0, Colors.blue, "Expert"),
            _buildEnhancedLessonTile("Hiragana Advanced", "ひらがな", 50.0, Colors.blue, "In Progress"),
            _buildEnhancedLessonTile("Katakana Basics", "カタカナ", 0.0, Colors.cyan, "Not Started"),
            const SizedBox(height: 24.0),
            _buildCategorySection("🔤 Kanji (Level 6-15)", "Not Started", Colors.green),
            _buildEnhancedLessonTile("100 Essential Kanji", "漢字", 0.0, Colors.green, "Not Started"),
            _buildEnhancedLessonTile("Numbers & Counters", "数字", 0.0, Colors.yellow, "Not Started"),
            _buildEnhancedLessonTile("Kanji Radicals", "部首", 0.0, Colors.lime, "Not Started"),
            const SizedBox(height: 24.0),
            _buildCategorySection("📝 Grammar (Level 16-30)", "Not Started", Colors.orange),
            _buildEnhancedLessonTile("Basic Particles (は/が)", "助詞", 0.0, Colors.orange, "Not Started"),
            _buildEnhancedLessonTile("Verb Conjugation", "動詞", 0.0, Colors.orange, "Not Started"),
            const SizedBox(height: 24.0),
            _buildCategorySection("🗣️ Conversation (Level 31-50)", "Not Started", Colors.purple),
            _buildEnhancedLessonTile("Greetings & Introductions", "挨拶", 0.0, Colors.purple, "Not Started"),
            _buildEnhancedLessonTile("Daily Conversations", "日常会話", 0.0, Colors.purple, "Not Started"),
            const SizedBox(height: 32.0),
          ],
        ),
      ),
    );
  }

  Widget _buildLearningStats() {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0), color: Colors.grey.withAlpha(50)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Total Lessons", style: GoogleFonts.poppins(fontSize: 10.0, color: Colors.grey)), Text("1", style: GoogleFonts.poppins(fontSize: 14.0, fontWeight: FontWeight.bold, color: Colors.blue))]),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("In Progress", style: GoogleFonts.poppins(fontSize: 10.0, color: Colors.grey)), Text("1", style: GoogleFonts.poppins(fontSize: 14.0, fontWeight: FontWeight.bold, color: Colors.green))]),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Time Spent", style: GoogleFonts.poppins(fontSize: 10.0, color: Colors.grey)), Text("2h 15m", style: GoogleFonts.poppins(fontSize: 14.0, fontWeight: FontWeight.bold, color: Colors.orange))]),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Accuracy", style: GoogleFonts.poppins(fontSize: 10.0, color: Colors.grey)), Text("95.2%", style: GoogleFonts.poppins(fontSize: 14.0, fontWeight: FontWeight.bold, color: Colors.green))]),
        ],
      ),
    );
  }

  Widget _buildCategorySection(String title, String status, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(title, style: GoogleFonts.poppins(fontSize: 14.0, fontWeight: FontWeight.bold, color: Colors.white)), Container(padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0), decoration: BoxDecoration(borderRadius: BorderRadius.circular(4.0), color: color.withAlpha(100)), child: Text(status, style: GoogleFonts.poppins(fontSize: 9.0, fontWeight: FontWeight.bold, color: Colors.white)))]),
    );
  }

  Widget _buildEnhancedLessonTile(String title, String kanji, double progress, Color color, String status) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0), border: Border.all(color: color.withAlpha(100), width: 1.0), color: color.withAlpha(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(title, style: GoogleFonts.poppins(fontSize: 12.0, fontWeight: FontWeight.bold, color: Colors.white)), Row(children: [Text(kanji, style: GoogleFonts.poppins(fontSize: 14.0, fontWeight: FontWeight.bold, color: color)), const SizedBox(width: 8.0), Container(padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 2.0), decoration: BoxDecoration(borderRadius: BorderRadius.circular(3.0), color: color.withAlpha(100)), child: Text(status, style: GoogleFonts.poppins(fontSize: 8.0, fontWeight: FontWeight.bold, color: Colors.white)))])]),
          if (progress.clamp(0.0, 1.0) > 0.0) ...[
            const SizedBox(height: 8.0),
            LinearProgressIndicator(value: progress.clamp(0.0, 1.0), minHeight: 4.0, backgroundColor: Colors.grey.withAlpha(100), valueColor: AlwaysStoppedAnimation<Color>(color)),
          ]
        ],
      ),
    );
  }
}

// ==================== ULTIMATE YŌKAI SCREEN ====================
class UltimateYokaiScreen extends StatelessWidget {
  const UltimateYokaiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24.0),
            Text("Yōkai Collection", style: GoogleFonts.poppins(fontSize: 28.0, fontWeight: FontWeight.bold, color: const Color(0xFFE91E63))),
            Text("Collected: 0/47 • Completion: 0% • Rarity: -", style: GoogleFonts.poppins(fontSize: 12.0, color: Colors.grey)),
            const SizedBox(height: 24.0),
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0), color: Colors.grey.withAlpha(50)),
              child: LinearProgressIndicator(value: 0.0, minHeight: 10.0, backgroundColor: Colors.grey.withAlpha(100), valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFE91E63))),
            ),
            const SizedBox(height: 24.0),
            _buildYokaiRegionHeader("🔴 Hokkaido Region (0/8)", "Common", Colors.red),
            _buildRarityYokaiCard("👨 Kitsune", "Fox Spirit", "Hokkaido", "Intelligent shapeshifter", Colors.purple, "🟡 RARE"),
            _buildRarityYokaiCard("🦝 Tanuki", "Raccoon Dog", "Hokkaido", "Playful trickster", Colors.brown, "🟢 COMMON"),
            _buildRarityYokaiCard("🔥 Kitsunebi", "Fox Fire", "Hokkaido", "Mystical flames", Colors.orange, "🔵 EPIC"),
            _buildRarityYokaiCard("🌾 Oinari", "Rice Deity", "Hokkaido", "Blessing of harvest", Colors.yellow, "⚪ LEGENDARY"),
            const SizedBox(height: 24.0),
            _buildYokaiRegionHeader("🟠 Honshu Region (0/15)", "Mixed", Colors.orange),
            _buildRarityYokaiCard("👹 Oni", "Demon", "Honshu", "Powerful horned creature", Colors.red, "🔵 EPIC"),
            _buildRarityYokaiCard("🐓 Tengu", "Heavenly Dog", "Honshu", "Mountain guardian", Colors.deepOrange, "🟡 RARE"),
            _buildRarityYokaiCard("👻 Yūrei", "Ghost", "Honshu", "Vengeful spirit", Colors.blue, "🟢 COMMON"),
            const SizedBox(height: 24.0),
            _buildYokaiRegionHeader("🟡 Shikoku Region (0/10)", "Legendary", Colors.yellow),
            _buildRarityYokaiCard("🐕 Inugami", "Dog Spirit", "Shikoku", "Loyal beast", Colors.amber, "⚪ LEGENDARY"),
            _buildRarityYokaiCard("😺 Nekomata", "Cat Demon", "Shikoku", "Two-tailed cat", Colors.lime, "🔵 EPIC"),
            const SizedBox(height: 24.0),
            _buildYokaiRegionHeader("🟢 Kyushu Region (0/14)", "Mythic", Colors.green),
            _buildRarityYokaiCard("🐉 Ryū", "Dragon", "Kyushu", "Water deity", Colors.cyan, "⚪ LEGENDARY"),
            _buildRarityYokaiCard("⚡ Raijin", "Thunder God", "Kyushu", "Lightning master", Colors.yellow, "⚪ LEGENDARY"),
            const SizedBox(height: 32.0),
          ],
        ),
      ),
    );
  }

  Widget _buildYokaiRegionHeader(String title, String rarity, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(title, style: GoogleFonts.poppins(fontSize: 14.0, fontWeight: FontWeight.bold, color: Colors.white)), Container(padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0), decoration: BoxDecoration(borderRadius: BorderRadius.circular(4.0), color: color.withAlpha(100)), child: Text(rarity, style: GoogleFonts.poppins(fontSize: 9.0, fontWeight: FontWeight.bold, color: Colors.white)))]),
    );
  }

  Widget _buildRarityYokaiCard(String name, String type, String location, String description, Color color, String rarity) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0), border: Border.all(color: color.withAlpha(100), width: 1.5), color: color.withAlpha(15)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [Text(name, style: GoogleFonts.poppins(fontSize: 12.0, fontWeight: FontWeight.bold, color: Colors.white)), const SizedBox(width: 8.0), Text(rarity, style: GoogleFonts.poppins(fontSize: 8.0, fontWeight: FontWeight.bold, color: Colors.white))]),
                Text(type, style: GoogleFonts.poppins(fontSize: 9.0, color: color)),
                Text(description, style: GoogleFonts.poppins(fontSize: 9.0, color: Colors.grey), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: 8.0),
          Container(padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0), decoration: BoxDecoration(borderRadius: BorderRadius.circular(4.0), color: color.withAlpha(100)), child: Text("?", style: GoogleFonts.poppins(fontSize: 12.0, fontWeight: FontWeight.bold, color: Colors.white)))
        ],
      ),
    );
  }
}

// ==================== ULTIMATE MAP SCREEN ====================
class UltimateMapScreen extends StatefulWidget {
  const UltimateMapScreen({super.key});

  @override
  State<UltimateMapScreen> createState() => _UltimateMapScreenState();
}

class _UltimateMapScreenState extends State<UltimateMapScreen> {
  late Box userBox;
  late TransformationController _transformationController;

  @override
  void initState() {
    super.initState();
    userBox = Hive.box('userProgress');
    _transformationController = TransformationController();
  }

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("🗾 Interactive Japan Map", style: GoogleFonts.poppins(fontSize: 18.0, fontWeight: FontWeight.bold, color: const Color(0xFFE91E63))),
                Text("0/47 Prefectures Visited • Zoom to explore", style: GoogleFonts.poppins(fontSize: 11.0, color: Colors.grey)),
              ],
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.0), border: Border.all(color: const Color(0xFFE91E63).withAlpha(100), width: 2.0)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18.0),
                child: InteractiveViewer(
                  transformationController: _transformationController,
                  minScale: 0.3,
                  maxScale: 4.0,
                  boundaryMargin: const EdgeInsets.all(200.0),
                  child: CustomPaint(painter: UltimateMapPainter(), child: const SizedBox.expand()),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8.0),
        ],
      ),
    );
  }
}

class UltimateMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Rect.fromLTWH(0.0, 0.0, size.width, size.height), Paint()..shader = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [const Color(0xFF0d2a3a), const Color(0xFF081820)]).createShader(Rect.fromLTWH(0.0, 0.0, size.width, size.height)));

    _drawWaterSystem(canvas, size);
    _drawIslands(canvas, size);
    _drawClouds(canvas, size);
    _drawShips(canvas, size);
    _drawJapanFlag(canvas, size);
  }

  void _drawWaterSystem(Canvas canvas, Size size) {
    for (int layer = 0; layer < 8; layer++) {
      final layerDouble = layer.toDouble();
      final waveOpacity = ((70.0 - (layerDouble * 8.0)).clamp(10.0, 70.0)).toInt();
      final wavePaint = Paint()..color = Colors.blue.withAlpha(waveOpacity)..strokeWidth = (2.5 - (layerDouble * 0.2))..style = PaintingStyle.stroke;

      for (int wave = 0; wave < 14; wave++) {
        final waveDouble = wave.toDouble();
        final yOffset = (size.height / 2.0) + ((waveDouble - 6.5) * (85.0 + (layerDouble * 5.0)));
        final xOffset = (size.width / 2.0) + (layerDouble * 25.0) - ((layerDouble * layerDouble) * 3.0);
        canvas.drawOval(Rect.fromCenter(center: Offset(xOffset, yOffset), width: size.width * (1.1 + (layerDouble * 0.12)), height: size.height * (0.80 + (layerDouble * 0.08))), wavePaint);
      }
    }

    for (int i = 0; i < 45; i++) {
      final iDouble = i.toDouble();
      final x = (((iDouble * 0.27) + (math.sin(iDouble * 0.5) * 50.0)) % size.width);
      final y = (((iDouble * 0.39) + (math.cos(iDouble * 0.7) * 80.0)) % size.height);
      final foamSize = 2.5 + ((iDouble % 5.0) * 1.2);
      canvas.drawOval(Rect.fromCenter(center: Offset(x, y), width: foamSize * 1.3, height: foamSize * 0.7), Paint()..color = Colors.white.withAlpha(70));
    }
  }

  void _drawIslands(Canvas canvas, Size size) {
    final hokX = size.width * 0.5;
    final hokY = size.height * 0.08;
    final hokScale = 68.0;

    canvas.drawOval(Rect.fromCenter(center: Offset(hokX + 9.0, hokY + 9.0), width: hokScale * 1.8, height: hokScale * 1.8), Paint()..color = Colors.black.withAlpha(170));
    canvas.drawOval(Rect.fromCenter(center: Offset(hokX, hokY), width: hokScale * 1.8, height: hokScale * 1.8), Paint()..shader = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.green.shade400, Colors.green.shade800]).createShader(Rect.fromCenter(center: Offset(hokX, hokY), width: hokScale * 1.8, height: hokScale * 1.8)));
    canvas.drawOval(Rect.fromCenter(center: Offset(hokX, hokY), width: hokScale * 1.8, height: hokScale * 1.8), Paint()..color = Colors.white.withAlpha(35)..strokeWidth = 3.0..style = PaintingStyle.stroke);

    final honX = size.width * 0.58;
    final honY = size.height * 0.40;
    canvas.drawOval(Rect.fromCenter(center: Offset(honX + 9.0, honY + 9.0), width: 120.0, height: 200.0), Paint()..color = Colors.black.withAlpha(170));
    canvas.drawOval(Rect.fromCenter(center: Offset(honX, honY), width: 120.0, height: 200.0), Paint()..shader = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.green.shade300, Colors.green.shade800]).createShader(Rect.fromCenter(center: Offset(honX, honY), width: 120.0, height: 200.0)));
    canvas.drawOval(Rect.fromCenter(center: Offset(honX, honY), width: 120.0, height: 200.0), Paint()..color = Colors.white.withAlpha(35)..strokeWidth = 3.0..style = PaintingStyle.stroke);

    final shikX = size.width * 0.50;
    final shikY = size.height * 0.64;
    canvas.drawOval(Rect.fromCenter(center: Offset(shikX + 7.0, shikY + 7.0), width: 100.0, height: 80.0), Paint()..color = Colors.black.withAlpha(165));
    canvas.drawOval(Rect.fromCenter(center: Offset(shikX, shikY), width: 100.0, height: 80.0), Paint()..shader = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.green.shade400, Colors.green.shade700]).createShader(Rect.fromCenter(center: Offset(shikX, shikY), width: 100.0, height: 80.0)));
    canvas.drawOval(Rect.fromCenter(center: Offset(shikX, shikY), width: 100.0, height: 80.0), Paint()..color = Colors.white.withAlpha(30)..strokeWidth = 2.5..style = PaintingStyle.stroke);

    final kYuX = size.width * 0.45;
    final kYuY = size.height * 0.70;
    canvas.drawOval(Rect.fromCenter(center: Offset(kYuX + 7.0, kYuY + 7.0), width: 90.0, height: 150.0), Paint()..color = Colors.black.withAlpha(165));
    canvas.drawOval(Rect.fromCenter(center: Offset(kYuX, kYuY), width: 90.0, height: 150.0), Paint()..shader = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.green.shade400, Colors.green.shade700]).createShader(Rect.fromCenter(center: Offset(kYuX, kYuY), width: 90.0, height: 150.0)));
    canvas.drawOval(Rect.fromCenter(center: Offset(kYuX, kYuY), width: 90.0, height: 150.0), Paint()..color = Colors.white.withAlpha(30)..strokeWidth = 2.5..style = PaintingStyle.stroke);

    final okinX = size.width * 0.45;
    final okinY = size.height * 0.85;
    canvas.drawOval(Rect.fromCenter(center: Offset(okinX + 7.0, okinY + 7.0), width: 50.0, height: 40.0), Paint()..color = Colors.black.withAlpha(140));
    canvas.drawOval(Rect.fromCenter(center: Offset(okinX, okinY), width: 50.0, height: 40.0), Paint()..shader = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.green.shade400, Colors.green.shade700]).createShader(Rect.fromCenter(center: Offset(okinX, okinY), width: 50.0, height: 40.0)));
    canvas.drawOval(Rect.fromCenter(center: Offset(okinX, okinY), width: 50.0, height: 40.0), Paint()..color = Colors.white.withAlpha(30)..strokeWidth = 2.5..style = PaintingStyle.stroke);
  }

  void _drawClouds(Canvas canvas, Size size) {
    _drawCloud(canvas, size.width * 0.16, size.height * 0.11);
    _drawCloud(canvas, size.width * 0.78, size.height * 0.14);
    _drawCloud(canvas, size.width * 0.10, size.height * 0.54);
    _drawCloud(canvas, size.width * 0.84, size.height * 0.70);
    _drawCloud(canvas, size.width * 0.52, size.height * 0.33);
  }

  void _drawCloud(Canvas canvas, double x, double y) {
    for (double l = 0.0; l < 12.0; l = l + 1.0) {
      final op = (230.0 * (1.0 - (l / 12.0 * 0.85))).toInt();
      final p = Paint()..color = Colors.white.withAlpha(op);
      canvas.drawOval(Rect.fromCenter(center: Offset(x, y - 5.0), width: 90.0 - (l * 3.0), height: 70.0 - (l * 2.5)), p);
      canvas.drawOval(Rect.fromCenter(center: Offset(x - 40.0, y + 15.0), width: 70.0 - (l * 2.0), height: 60.0 - (l * 2.0)), p);
      canvas.drawOval(Rect.fromCenter(center: Offset(x + 40.0, y + 15.0), width: 70.0 - (l * 2.0), height: 60.0 - (l * 2.0)), p);
    }
  }

  void _drawShips(Canvas canvas, Size size) {
    _drawShip(canvas, size.width * 0.08, size.height * 0.72, 0.314, const Color(0xFFCC0000), const Color(0xFFFF9900), 6);
    _drawShip(canvas, size.width * 0.24, size.height * 0.84, 0.087, const Color(0xFFDD3333), const Color(0xFFFFB700), 4);
    _drawShip(canvas, size.width * 0.90, size.height * 0.64, -0.209, const Color(0xFFCC6600), const Color(0xFFFFFF00), 2);
    _drawShip(canvas, size.width * 0.97, size.height * 0.80, 0.279, const Color(0xFF994400), const Color(0xFF00CC00), 1);
  }

  void _drawShip(Canvas canvas, double x, double y, double angle, Color hullColor, Color containerColor, int stacks) {
    canvas.save();
    canvas.translate(x, y);
    canvas.rotate(angle);
    
    canvas.drawLine(const Offset(-28.0, 0.0), const Offset(28.0, 0.0), Paint()..color = Colors.blue.withAlpha(240)..strokeWidth = 2.8);

    final hullPath = Path();
    hullPath.moveTo(-22.0, 0.0);
    hullPath.lineTo(22.0, 0.0);
    hullPath.quadraticBezierTo(24.0, 12.0, 22.0, 22.0);
    hullPath.lineTo(-22.0, 22.0);
    hullPath.quadraticBezierTo(-24.0, 12.0, -22.0, 0.0);
    hullPath.close();

    canvas.drawPath(hullPath, Paint()..color = Colors.black.withAlpha(170));
    canvas.drawPath(hullPath, Paint()..color = hullColor.withAlpha(220));
    canvas.drawPath(hullPath, Paint()..color = const Color(0xFF660000)..strokeWidth = 2.0..style = PaintingStyle.stroke);

    for (int stack = 0; stack < stacks; stack++) {
      final stackDouble = stack.toDouble();
      final stackX = -16.0 + (stackDouble * 9.0);
      for (int h = 0; h < (6 - stack); h++) {
        final hDouble = h.toDouble();
        final containerY = -8.0 - (hDouble * 6.5);
        canvas.drawRect(Rect.fromCenter(center: Offset(stackX, containerY), width: 6.5, height: 5.5), Paint()..color = containerColor.withAlpha(215));
        canvas.drawRect(Rect.fromCenter(center: Offset(stackX, containerY), width: 6.5, height: 5.5), Paint()..color = Colors.black.withAlpha(120)..strokeWidth = 0.6..style = PaintingStyle.stroke);
      }
    }

    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: const Offset(17.0, -14.0), width: 10.0, height: 8.0), const Radius.circular(1.8)), Paint()..color = Colors.grey.withAlpha(240));
    canvas.drawLine(const Offset(17.0, -18.0), const Offset(17.0, 3.0), Paint()..color = Colors.grey.shade500..strokeWidth = 1.5);
    
    canvas.restore();
  }

  void _drawJapanFlag(Canvas canvas, Size size) {
    final x = size.width * 0.25;
    final y = size.height * 0.20;
    canvas.drawRect(Rect.fromLTWH(x, y, 100.0, 65.0), Paint()..color = Colors.white);
    canvas.drawCircle(Offset(x + 50.0, y + 32.0), 25.0, Paint()..color = const Color(0xFFBC002D));
    canvas.drawLine(Offset(x, y + 65.0), Offset(x, y + 95.0), Paint()..color = Colors.brown..strokeWidth = 3.0);
  }

  @override
  bool shouldRepaint(UltimateMapPainter oldDelegate) => false;
}

// ==================== ULTIMATE PROFILE SCREEN ====================
class UltimateProfileScreen extends StatefulWidget {
  const UltimateProfileScreen({super.key});

  @override
  State<UltimateProfileScreen> createState() => _UltimateProfileScreenState();
}

class _UltimateProfileScreenState extends State<UltimateProfileScreen> {
  late Box userBox;

  @override
  void initState() {
    super.initState();
    userBox = Hive.box('userProgress');
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24.0),
            Text("Player Profile", style: GoogleFonts.poppins(fontSize: 28.0, fontWeight: FontWeight.bold, color: const Color(0xFFE91E63))),
            const SizedBox(height: 24.0),
            _buildEnhancedProfileCard(),
            const SizedBox(height: 24.0),
            Text("📊 Complete Statistics", style: GoogleFonts.poppins(fontSize: 16.0, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12.0),
            _buildStatisticRow("Playtime", "2h 15m 32s", Colors.blue),
            _buildStatisticRow("Active Days", "1 Day", Colors.green),
            _buildStatisticRow("Total XP Gained", "250 XP", Colors.purple),
            _buildStatisticRow("Gold Earned", "180 Gold", Colors.yellow),
            _buildStatisticRow("Gems Collected", "5 Gems", Colors.cyan),
            _buildStatisticRow("Battles Fought", "5 Battles", Colors.orange),
            _buildStatisticRow("Win/Loss Ratio", "3W-2L (60%)", Colors.red),
            const SizedBox(height: 24.0),
            Text("🏆 Prestigious Achievements (3/50)", style: GoogleFonts.poppins(fontSize: 16.0, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12.0),
            _buildAchievementCard("🎮 First Steps", "Complete your first quest", true, 10.0),
            _buildAchievementCard("📚 Eager Learner", "Complete 5 lessons", false, 0.0),
            _buildAchievementCard("⚔️ Battle Novice", "Win 10 battles", false, 0.0),
            _buildAchievementCard("🗾 Explorer", "Visit 10 prefectures", false, 0.0),
            const SizedBox(height: 24.0),
            Text("🎯 Weekly Progression", style: GoogleFonts.poppins(fontSize: 16.0, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12.0),
            _buildProgressionCard("XP Progress", 250.0, 500.0, Colors.blue),
            _buildProgressionCard("Quests Completed", 3.0, 8.0, Colors.green),
            _buildProgressionCard("Battles Won", 3.0, 10.0, Colors.red),
            const SizedBox(height: 24.0),
            Text("🎖️ Rank & Badges", style: GoogleFonts.poppins(fontSize: 16.0, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12.0),
            _buildRankBadge("Current Rank", "🟢 Novice Adventurer", Colors.green),
            _buildRankBadge("Title", "Student of Japanese", Colors.blue),
            _buildRankBadge("Special Badge", "Early Adopter", Colors.purple),
            const SizedBox(height: 32.0),
          ],
        ),
      ),
    );
  }

  Widget _buildEnhancedProfileCard() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        gradient: LinearGradient(
          colors: [const Color(0xFFE91E63).withAlpha(100), const Color(0xFF6F1B4F).withAlpha(100)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0xFFE91E63).withAlpha(150), width: 2.0),
      ),
      child: Row(
        children: [
          Container(width: 80.0, height: 80.0, decoration: BoxDecoration(borderRadius: BorderRadius.circular(40.0), color: Colors.white.withAlpha(100)), child: const Center(child: Text("🧑", style: TextStyle(fontSize: 48.0)))),
          const SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Adventurer", style: GoogleFonts.poppins(fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.white)),
                Text("Level 1 • 250/500 XP", style: GoogleFonts.poppins(fontSize: 12.0, color: Colors.grey)),
                const SizedBox(height: 8.0),
                LinearProgressIndicator(value: 0.5, minHeight: 4.0, backgroundColor: Colors.grey.withAlpha(100), valueColor: const AlwaysStoppedAnimation<Color>(Colors.white)),
                const SizedBox(height: 4.0),
                Text("Next Level in 250 XP", style: GoogleFonts.poppins(fontSize: 9.0, color: Colors.grey, fontStyle: FontStyle.italic)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStatisticRow(String label, String value, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0), border: Border.all(color: color.withAlpha(100), width: 1.0), color: color.withAlpha(15)),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: GoogleFonts.poppins(fontSize: 12.0, color: Colors.grey)), Text(value, style: GoogleFonts.poppins(fontSize: 12.0, fontWeight: FontWeight.bold, color: color))]),
    );
  }

  Widget _buildAchievementCard(String title, String description, bool unlocked, double reward) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0), color: unlocked ? Colors.green.withAlpha(50) : Colors.grey.withAlpha(20), border: Border.all(color: unlocked ? Colors.green.withAlpha(100) : Colors.grey.withAlpha(50), width: 1.0)),
      child: Row(children: [Text(unlocked ? "✅" : "🔒", style: const TextStyle(fontSize: 18.0)), const SizedBox(width: 12.0), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: GoogleFonts.poppins(fontSize: 12.0, fontWeight: FontWeight.bold, color: Colors.white)), Text(description, style: GoogleFonts.poppins(fontSize: 10.0, color: Colors.grey))])), if (unlocked) Text("+${reward.toStringAsFixed(0)} XP", style: GoogleFonts.poppins(fontSize: 11.0, fontWeight: FontWeight.bold, color: Colors.green))]),
    );
  }

  Widget _buildProgressionCard(String label, double current, double max, Color color) {
    final progressValue = (current / max).clamp(0.0, 1.0);
    return Container(
      margin: const EdgeInsets.only(bottom: 8.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0), border: Border.all(color: color.withAlpha(100), width: 1.0), color: color.withAlpha(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: GoogleFonts.poppins(fontSize: 12.0, fontWeight: FontWeight.bold, color: Colors.white)), Text("${current.toStringAsFixed(0)}/${max.toStringAsFixed(0)}", style: GoogleFonts.poppins(fontSize: 11.0, fontWeight: FontWeight.bold, color: color))]),
          const SizedBox(height: 6.0),
          LinearProgressIndicator(value: progressValue, minHeight: 4.0, backgroundColor: Colors.grey.withAlpha(100), valueColor: AlwaysStoppedAnimation<Color>(color)),
        ],
      ),
    );
  }

  Widget _buildRankBadge(String category, String value, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0), border: Border.all(color: color.withAlpha(100), width: 1.0), color: color.withAlpha(15)),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(category, style: GoogleFonts.poppins(fontSize: 12.0, color: Colors.grey)), Text(value, style: GoogleFonts.poppins(fontSize: 12.0, fontWeight: FontWeight.bold, color: color))]),
    );
  }
}