import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../saglaticilar/oyun_yoneticisi_saglaticisi.dart';
import '../servisler/kayit_yukleme_servisi.dart';
import 'oyun_ekrani.dart';

const _parchment  = Color(0xFF1A130A);
const _parchmentL = Color(0xFF221A0F);
const _gold       = Color(0xFFC9A84C);
const _goldBright = Color(0xFFFFE49A);
const _goldDark   = Color(0xFF3D2800);
const _ink        = Color(0xFFD4C9B0);
const _inkDim     = Color(0xFF7A6F5A);

class CharacterCreationScreen extends ConsumerStatefulWidget {
  const CharacterCreationScreen({super.key});

  @override
  ConsumerState<CharacterCreationScreen> createState() => _CharacterCreationScreenState();
}

class _CharacterCreationScreenState extends ConsumerState<CharacterCreationScreen> {
  final TextEditingController _nameController = TextEditingController();
  int _selectedAvatarIndex = 0;
  int? _hoveredAvatarIndex;

  final List<String> _avatars = [
    'assets/images/avatars/avatar_1.jpg',
    'assets/images/avatars/avatar_2.jpg',
    'assets/images/avatars/avatar_3.jpg',
    'assets/images/avatars/avatar_4.jpg',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _startGame() {
    final name = _nameController.text.trim();
    final finalName = name.isEmpty ? 'İsimsiz Savaşçı' : name;

    final game = ref.read(gameManagerProvider);
    game.player.name = finalName;
    game.player.avatarPath = _avatars[_selectedAvatarIndex];

    // Oyunu kaydet, böylece isim ve avatar kayıt dosyasına yazılsın
    SaveLoadService.saveGame(game);

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, anim, __) => const GameScreen(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _parchment,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'KİMLİĞİNİ BELİRLE',
                  style: GoogleFonts.cinzel(
                    color: _gold,
                    fontSize: 32,
                    letterSpacing: 6,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Maceraya atılacak kahramanın adını ve yüzünü seç',
                  style: GoogleFonts.crimsonText(
                    color: _inkDim,
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 56),

                // İsmi gir
                TextField(
                  controller: _nameController,
                  style: GoogleFonts.cinzel(color: _ink, fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    hintText: 'İsimsiz Savaşçı',
                    hintStyle: GoogleFonts.cinzel(color: _inkDim.withValues(alpha: 0.5), fontSize: 20, fontWeight: FontWeight.normal),
                    filled: true,
                    fillColor: _parchmentL,
                    contentPadding: const EdgeInsets.symmetric(vertical: 20),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: _goldDark),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: _gold, width: 2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 48),

                // Avatar seçimi
                Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: List.generate(_avatars.length, (index) {
                    final isSelected = _selectedAvatarIndex == index;
                    final isHovered = _hoveredAvatarIndex == index;
                    return MouseRegion(
                      onEnter: (_) => setState(() => _hoveredAvatarIndex = index),
                      onExit: (_) => setState(() => _hoveredAvatarIndex = null),
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedAvatarIndex = index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 140,
                          height: 200,
                          transform: Matrix4.identity()..scale(isHovered ? 1.05 : 1.0),
                          transformAlignment: Alignment.center,
                          decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected ? _goldBright : _goldDark,
                            width: isSelected ? 3 : 1,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: _gold.withValues(alpha: 0.4),
                                    blurRadius: 16,
                                    spreadRadius: 2,
                                  )
                                ]
                              : [],
                          image: DecorationImage(
                            image: AssetImage(_avatars[index]),
                            fit: BoxFit.cover,
                            alignment: const Alignment(0, -0.6), // Kafaların kesilmemesi için yukarıya hizala
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                ),
                const SizedBox(height: 64),

                // Devam butonu
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _startGame,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2D1800),
                      side: const BorderSide(color: _gold, width: 2.0),
                      padding: const EdgeInsets.symmetric(vertical: 22),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      elevation: 10,
                    ),
                    child: Text(
                      'MACERAYA BAŞLA',
                      style: GoogleFonts.cinzel(
                        color: _gold,
                        fontSize: 18,
                        letterSpacing: 6,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
