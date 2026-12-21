import 'package:material_ui/material_ui.dart';

const brown = Color(0xFF2B190F), dark = Color(0xFF170D08);
const gold = Color(0xFFE5B94F),
    cream = Color(0xFFFFF8EB),
    green = Color(0xFF657A37);

void main() => runApp(const KawaDaunApp());

class KawaDaunApp extends StatelessWidget {
  const KawaDaunApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Kawa Daun | Teh Daun Kopi',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: cream),
    home: const HomePage(),
  );
}

class Product {
  final String name, variant, detail, image, tag;
  const Product(this.name, this.variant, this.detail, this.image, this.tag);
}

const products = [
  Product(
    'Kawa Daun Celup',
    '10 Sachet + Gelas Batok Kelapa',
    'Format kantong teh praktis untuk penyajian yang mudah. Paket ini mencakup gelas batok kelapa.',
    'assets/images/produk_celup_10_sachet.jpeg',
    'CELUP',
  ),
  Product(
    'Kawa Daun Celup',
    '20 Sachet',
    'Teh daun kopi pilihan dalam bentuk celup yang praktis.',
    'assets/images/produk_celup_20_sachet.jpeg',
    'CELUP',
  ),
  Product(
    'Kawa Daun Bubuk',
    'Berat Bersih 100 Gram',
    'Teh daun kopi dalam bentuk bubuk. Katalog mencantumkan berat bersih 100 gram.',
    'assets/images/produk_bubuk_100g.jpeg',
    'BUBUK',
  ),
  Product(
    'Kawa Daun',
    'Pilihan Produk',
    'Materi katalog yang tersedia belum mencantumkan rincian produk ini.',
    'assets/images/produk_rempah_200g.jpeg',
    'KAWA DAUN',
  ),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final keys = List.generate(5, (_) => GlobalKey());
  void go(int i) {
    final c = keys[i].currentContext;
    if (c != null)
      Scrollable.ensureVisible(
        c,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _Header(onTap: go)),
        SliverToBoxAdapter(
          child: Container(
            key: keys[0],
            child: _Hero(onProducts: () => go(1), onContact: () => go(4)),
          ),
        ),
        SliverToBoxAdapter(child: _Products(key: keys[1])),
        SliverToBoxAdapter(child: _Knowledge(key: keys[3])),
        SliverToBoxAdapter(child: _About(key: keys[2])),
        SliverToBoxAdapter(child: _Contact(key: keys[4])),
        const SliverToBoxAdapter(child: _Footer()),
      ],
    ),
  );
}

class _Header extends StatelessWidget {
  final ValueChanged<int> onTap;
  const _Header({required this.onTap});
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final mobile = c.maxWidth < 850;
      return Container(
        color: dark,
        padding: EdgeInsets.symmetric(
          horizontal: mobile ? 16 : 55,
          vertical: 14,
        ),
        child: Row(
          children: [
            const Icon(Icons.eco, color: gold, size: 38),
            const SizedBox(width: 9),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'KAWA DAUN',
                  style: TextStyle(
                    color: gold,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                Text(
                  'TEH DAUN KOPI',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 9,
                    letterSpacing: 4,
                  ),
                ),
              ],
            ),
            const Spacer(),
            if (!mobile) ...[
              _Nav('Beranda', () => onTap(0), true),
              _Nav('Produk', () => onTap(1)),
              _Nav('Tentang Kami', () => onTap(2)),
              _Nav('Product Knowledge', () => onTap(3)),
              _Nav('Kontak', () => onTap(4)),
            ] else
              PopupMenuButton<int>(
                icon: const Icon(Icons.menu, color: gold),
                color: brown,
                onSelected: onTap,
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 0, child: Text('Beranda')),
                  PopupMenuItem(value: 1, child: Text('Produk')),
                  PopupMenuItem(value: 2, child: Text('Tentang Kami')),
                  PopupMenuItem(value: 3, child: Text('Product Knowledge')),
                  PopupMenuItem(value: 4, child: Text('Kontak')),
                ],
              ),
            if (mobile)
              IconButton(
                tooltip: 'Kontak',
                onPressed: () => onTap(4),
                icon: const Icon(Icons.chat, color: gold),
              )
            else
              OutlinedButton.icon(
                onPressed: () => onTap(4),
                icon: const Icon(Icons.chat, size: 16),
                label: const Text('Hubungi Kami'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: gold,
                  side: const BorderSide(color: gold),
                ),
              ),
          ],
        ),
      );
    },
  );
}

class _Nav extends StatelessWidget {
  final String label;
  final VoidCallback tap;
  final bool active;
  const _Nav(this.label, this.tap, [this.active = false]);
  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: tap,
    child: Text(label, style: TextStyle(color: active ? gold : Colors.white)),
  );
}

class _Hero extends StatelessWidget {
  final VoidCallback onProducts, onContact;
  const _Hero({required this.onProducts, required this.onContact});
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final mobile = c.maxWidth < 700;
      return Container(
        constraints: BoxConstraints(
          minHeight: mobile
              ? 400
              : c.maxWidth < 1200
              ? 360
              : 400,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: mobile ? 18 : 100,
          vertical: 40,
        ),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/banner_desktop_kawa_daun.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      dark.withValues(alpha: .28),
                      dark.withValues(alpha: .12),
                      Colors.transparent,
                    ],
                    stops: [0, .5, 1],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 650),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mengenal Kawa Daun',
                      style: TextStyle(
                        color: cream,
                        fontFamily: 'serif',
                        fontSize: mobile ? 32 : 36,
                        height: 1.05,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Warisan Kopi Indonesia',
                      style: TextStyle(
                        color: gold,
                        fontFamily: 'serif',
                        fontSize: mobile ? 21 : 24,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Teh daun kopi pilihan dengan karakter khas, '
                      'tersedia dalam bentuk celup dan bubuk.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: .9),
                        fontSize: mobile ? 14 : 16,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: gold,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.eco, color: brown, size: 18),
                          SizedBox(width: 8),
                          Text(
                            '100% DAUN KOPI PILIHAN',
                            style: TextStyle(
                              color: brown,
                              fontSize: mobile ? 11 : 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        FilledButton.icon(
                          onPressed: onProducts,
                          icon: const Icon(Icons.arrow_forward),
                          label: const Text('Jelajahi Produk'),
                          style: FilledButton.styleFrom(
                            backgroundColor: gold,
                            foregroundColor: brown,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 16,
                            ),
                          ),
                        ),
                        OutlinedButton(
                          onPressed: onContact,
                          child: const Text('Hubungi Kami'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: cream,
                            side: const BorderSide(color: gold),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _Products extends StatelessWidget {
  const _Products({super.key});
  @override
  Widget build(BuildContext context) => Container(
    color: cream,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 54),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1320),
        child: Column(
          children: [
            const _Heading(
              'Produk Kawa Daun',
              'Pilihan produk berdasarkan materi katalog yang tersedia',
            ),
            const SizedBox(height: 32),
            LayoutBuilder(
              builder: (context, c) {
                final n = c.maxWidth >= 1050
                    ? 4
                    : c.maxWidth >= 650
                    ? 2
                    : 1;
                final cardWidth = (c.maxWidth - 18 * (n - 1)) / n;
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: products.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: n,
                    mainAxisExtent: cardWidth + 210,
                    crossAxisSpacing: 18,
                    mainAxisSpacing: 18,
                  ),
                  itemBuilder: (_, i) => _ProductCard(products[i]),
                );
              },
            ),
          ],
        ),
      ),
    ),
  );
}

class _ProductCard extends StatelessWidget {
  final Product p;
  const _ProductCard(this.p);
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFE8DCC8)),
      boxShadow: [
        BoxShadow(
          color: brown.withValues(alpha: .08),
          blurRadius: 16,
          offset: const Offset(0, 7),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.asset(
              p.image,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFFF1E5D2),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.image_outlined, size: 48, color: brown),
                    const SizedBox(height: 8),
                    Text(
                      p.tag,
                      style: const TextStyle(
                        color: brown,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Foto produk 1080 × 1080 px',
                      style: TextStyle(fontSize: 11),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          p.name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: brown,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          p.variant,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 13),
        ),
        const SizedBox(height: 8),
        Text(
          p.detail,
          textAlign: TextAlign.center,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12,
            height: 1.4,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: () => showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: Text(p.name),
              content: Text('${p.variant}\n\n${p.detail}'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Tutup'),
                ),
              ],
            ),
          ),
          style: OutlinedButton.styleFrom(
            foregroundColor: brown,
            side: const BorderSide(color: Color(0xFFB78324)),
          ),
          child: const Text('Lihat Detail'),
        ),
      ],
    ),
  );
}

class _Knowledge extends StatelessWidget {
  const _Knowledge({super.key});
  @override
  Widget build(BuildContext context) => Container(
    color: const Color(0xFFF2E7D5),
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 54),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            const _Heading(
              'Product Knowledge',
              'Informasi produk berdasarkan katalog Kawa Daun',
            ),
            const SizedBox(height: 28),
            LayoutBuilder(
              builder: (context, c) {
                final compact = c.maxWidth < 700;
                final list = [
                  _Info(
                    Icons.eco,
                    '100% Daun Kopi Pilihan',
                    'Katalog menyebutkan bahan 100% daun kopi pilihan.',
                  ),
                  _Info(
                    Icons.local_cafe_outlined,
                    'Dua Bentuk Penyajian',
                    'Tersedia dalam bentuk celup dan bubuk.',
                  ),
                  _Info(
                    Icons.inventory_2_outlined,
                    'Pilihan Praktis',
                    'Bentuk celup menggunakan format kantong teh yang praktis.',
                  ),
                ];
                return compact
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: list
                            .map(
                              (e) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                child: e,
                              ),
                            )
                            .toList(),
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: list
                            .map(
                              (e) => Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: e,
                                ),
                              ),
                            )
                            .toList(),
                      );
              },
            ),
          ],
        ),
      ),
    ),
  );
}

class _Info extends StatelessWidget {
  final IconData icon;
  final String title, body;
  const _Info(this.icon, this.title, this.body);
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: const Color(0xFFE5D5BD)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: green, size: 34),
        const SizedBox(height: 14),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: brown,
          ),
        ),
        const SizedBox(height: 8),
        Text(body, style: const TextStyle(height: 1.6, color: Colors.black54)),
      ],
    ),
  );
}

class _About extends StatelessWidget {
  const _About({super.key});
  @override
  Widget build(BuildContext context) => Container(
    color: brown,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 58),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: LayoutBuilder(
          builder: (context, c) {
            const intro = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TENTANG KAMI',
                  style: TextStyle(
                    color: gold,
                    letterSpacing: 3,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 14),
                Text(
                  'Kawa Daun, Teh Daun Kopi',
                  style: TextStyle(
                    color: cream,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 14),
                Text(
                  'Kawa Daun menghadirkan teh daun kopi dalam pilihan bentuk celup dan bubuk. Produk dalam katalog diproduksi oleh PT. Bonang Bersaudara Indonesia yang berlokasi di Siteba, Kota Padang.',
                  style: TextStyle(
                    color: Colors.white70,
                    height: 1.8,
                    fontSize: 15,
                  ),
                ),
              ],
            );
            final panel = Container(
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF76582A)),
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Color(0xFF3A2617), dark],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.factory_outlined, color: gold, size: 38),
                  SizedBox(height: 12),
                  Text(
                    'PT. Bonang Bersaudara Indonesia',
                    style: TextStyle(
                      color: gold,
                      fontWeight: FontWeight.bold,
                      fontSize: 19,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Siteba — Kota Padang\nP-IRT 8081371020044-27',
                    style: TextStyle(color: Colors.white70, height: 1.8),
                  ),
                ],
              ),
            );
            return c.maxWidth < 700
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [intro, const SizedBox(height: 28), panel],
                  )
                : Row(
                    children: [
                      const Expanded(child: intro),
                      const SizedBox(width: 50),
                      Expanded(child: panel),
                    ],
                  );
          },
        ),
      ),
    ),
  );
}

class _Contact extends StatelessWidget {
  const _Contact({super.key});
  @override
  Widget build(BuildContext context) => Container(
    color: cream,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 52),
    child: Center(
      child: Column(
        children: [
          const _Heading(
            'Tertarik dengan Kawa Daun?',
            'Hubungi kami untuk informasi produk dan kerja sama.',
          ),
          const SizedBox(height: 22),
          FilledButton.icon(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Informasi Kontak'),
                content: const Text(
                  'Nomor atau alamat kontak resmi belum tercantum dalam materi yang tersedia.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Tutup'),
                  ),
                ],
              ),
            ),
            icon: const Icon(Icons.chat),
            label: const Text('Hubungi Kami'),
            style: FilledButton.styleFrom(
              backgroundColor: brown,
              foregroundColor: gold,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 17),
            ),
          ),
        ],
      ),
    ),
  );
}

class _Footer extends StatelessWidget {
  const _Footer();
  @override
  Widget build(BuildContext context) => Container(
    color: dark,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
    child: const Center(
      child: Column(
        children: [
          Text(
            'KAWA DAUN',
            style: TextStyle(
              color: gold,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
            ),
          ),
          SizedBox(height: 8),
          Text(
            '100% Daun Kopi Pilihan  •  Tersedia dalam bentuk celup dan bubuk',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
          SizedBox(height: 8),
          Text(
            'PT. Bonang Bersaudara Indonesia  •  Siteba, Kota Padang',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      ),
    ),
  );
}

class _Heading extends StatelessWidget {
  final String title, subtitle;
  const _Heading(this.title, this.subtitle);
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: brown,
          fontSize: 34,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 8),
      Text(
        subtitle,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.black54, fontSize: 15),
      ),
      const SizedBox(height: 16),
      Container(width: 120, height: 2, color: gold),
    ],
  );
}
