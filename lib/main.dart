import 'package:flutter/material.dart';

void main() {
  runApp(const BazarDoBebecaApp());
}

class BazarDoBebecaApp extends StatelessWidget {
  const BazarDoBebecaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bazar do Bebeca',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        primaryColor: const Color(0xFFE11D2A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE11D2A),
          secondary: Color(0xFFE11D2A),
          surface: Color(0xFF141414),
        ),
      ),
      home: const BoasVindasScreen(),
    );
  }
}

class BoasVindasScreen extends StatelessWidget {
  const BoasVindasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 210,
                height: 210,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFE11D2A), width: 3),
                  color: const Color(0xFF141414),
                ),
                alignment: Alignment.center,
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_bag, size: 44, color: Color(0xFFE11D2A)),
                    SizedBox(height: 8),
                    Text(
                      'BAZAR DO\nBEBECÁ',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'CALÇADOS & DIVERSOS',
                      style: TextStyle(
                        fontSize: 10,
                        letterSpacing: 1.1,
                        color: Color(0xFFE11D2A),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              const Text.rich(
                TextSpan(
                  text: 'Os melhores produtos\n',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                  children: [
                    TextSpan(
                      text: 'para o seu estilo!',
                      style: TextStyle(color: Color(0xFFE11D2A)),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                'Calçados, roupas, acessórios e muito mais, com qualidade e preço justo.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Colors.white70),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE11D2A),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    );
                  },
                  child: const Text('Começar', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white24),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    );
                  },
                  child: const Text('Entrar', style: TextStyle(fontSize: 15)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Produto {
  final String id;
  final String nome;
  final String categoria;
  final int precoNumero;
  final String descricao;
  final List<String> cores;
  final List<String> tamanhos;
  final bool emEstoque;

  const Produto({
    required this.id,
    required this.nome,
    required this.categoria,
    required this.precoNumero,
    required this.descricao,
    required this.cores,
    required this.tamanhos,
    this.emEstoque = true,
  });

  String get precoFormatado => 'Kz ${_formatarMilhares(precoNumero)}';
}

class ItemCarrinho {
  final Produto produto;
  final String cor;
  final String tamanho;
  int quantidade;

  ItemCarrinho({
    required this.produto,
    required this.cor,
    required this.tamanho,
    required this.quantidade,
  });

  int get subtotal => produto.precoNumero * quantidade;
}

class PedidoResumo {
  final String codigo;
  final String data;
  final String estado;
  final int total;

  const PedidoResumo({
    required this.codigo,
    required this.data,
    required this.estado,
    required this.total,
  });
}

String _formatarMilhares(int valor) {
  final str = valor.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    if (i > 0 && (str.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(str[i]);
  }
  return buffer.toString();
}

const List<Produto> _catalogoProdutos = [
  Produto(
    id: 'p1',
    nome: 'Nike Air Max 270',
    categoria: 'Calçados',
    precoNumero: 34900,
    descricao:
        'Conforto máximo e estilo urbano num só ténis. Ideal para o dia a dia e para todos os momentos, com ótimo amortecimento e leveza.',
    cores: ['Preto / Vermelho', 'Branco', 'Preto / Branco', 'Preto'],
    tamanhos: ['39', '40', '41', '42', '43', '44'],
  ),
  Produto(
    id: 'p2',
    nome: 'Adidas Forum',
    categoria: 'Calçados',
    precoNumero: 28900,
    descricao:
        'Visual clássico com presença marcante, estrutura resistente e palmilha confortável para uso diário.',
    cores: ['Branco', 'Preto', 'Cinza'],
    tamanhos: ['38', '39', '40', '41', '42'],
  ),
  Produto(
    id: 'p3',
    nome: 'Chinelo Nike Victori One',
    categoria: 'Calçados',
    precoNumero: 9900,
    descricao:
        'Leve, confortável e perfeito para qualquer ocasião. Solado macio e resistente, que proporciona segurança e durabilidade.',
    cores: ['Preto / Branco', 'Branco', 'Preto', 'Azul'],
    tamanhos: ['38', '39', '40', '41', '42', '43'],
  ),
  Produto(
    id: 'p4',
    nome: 'Camiseta Streetwear Red',
    categoria: 'Roupas',
    precoNumero: 8500,
    descricao: 'Algodão encorpado de toque macio, corte moderno e estampa resistente.',
    cores: ['Preto', 'Vermelho', 'Branco'],
    tamanhos: ['S', 'M', 'L', 'XL'],
  ),
  Produto(
    id: 'p5',
    nome: 'Boné Urban Classic',
    categoria: 'Acessórios',
    precoNumero: 6500,
    descricao: 'Ajuste traseiro regulável e acabamento respirável para combinar com o teu visual.',
    cores: ['Preto / Vermelho', 'Preto'],
    tamanhos: ['Único'],
  ),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _termoPesquisa = '';
  String? _categoriaFiltro;

  final List<ItemCarrinho> _carrinho = [
    ItemCarrinho(
      produto: _catalogoProdutos[0],
      cor: 'Preto / Vermelho',
      tamanho: '41',
      quantidade: 1,
    ),
  ];

  final Set<String> _favoritosIds = {'p1', 'p3'};

  final List<PedidoResumo> _pedidos = [
    const PedidoResumo(
      codigo: '#BB-1024',
      data: '02/12/2026',
      estado: 'Entregue',
      total: 34900,
    ),
    const PedidoResumo(
      codigo: '#BB-1019',
      data: '25/11/2026',
      estado: 'Concluído',
      total: 9900,
    ),
  ];

  final List< _categorias = [
    {'nome': 'Calçados', 'icone': Icons.directions_run},
    {'nome': 'Roupas', 'icone': Icons.checkroom},
    {'nome': 'Acessórios', 'icone': Icons.shopping_bag_outlined},
    {'nome': 'Diversos', 'icone': Icons.local_mall},
  ];

  int get _totalItensCarrinho =>
      _carrinho.fold(0, (soma, item) => soma + item.quantidade);

  void _alternarFavorito(String produtoId) {
    setState(() {
      if (_favoritosIds.contains(produtoId)) {
        _favoritosIds.remove(produtoId);
      } else {
        _favoritosIds.add(produtoId);
      }
    });
  }

  Future<void> _abrirDetalhes(Produto produto) async {
    final resultado = await Navigator.push>(
      context,
      MaterialPageRoute(
        builder: (_) => DetalheProdutoScreen(
          produto: produto,
          isFavorito: _favoritosIds.contains(produto.id),
          onToggleFavorito: () => _alternarFavorito(produto.id),
        ),
      ),
    );

    if (resultado != null && (resultado['quantidade'] as int) > 0) {
      final int qtd = resultado['quantidade'] as int;
      final String cor = resultado['cor'] as String;
      final String tamanho = resultado['tamanho'] as String;

      setState(() {
        final indexExistente = _carrinho.indexWhere(
          (item) =>
              item.produto.id == produto.id &&
              item.cor == cor &&
              item.tamanho == tamanho,
        );
        if (indexExistente >= 0) {
          _carrinho[indexExistente].quantidade += qtd;
        } else {
          _carrinho.add(
            ItemCarrinho(
              produto: produto,
              cor: cor,
              tamanho: tamanho,
              quantidade: qtd,
            ),
          );
        }
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF1A1A1A),
          content: Text('Adicionado ${qtd}x ${produto.nome} ($tamanho) ao carrinho.'),
        ),
      );
    }
  }

  Future<void> _abrirCarrinho() async {
    final bool? pedidoConcluido = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => CarrinhoScreen(itens: _carrinho),
      ),
    );

    if (pedidoConcluido == true && _carrinho.isNotEmpty) {
      final totalPedido =
          _carrinho.fold(0, (soma, item) => soma + item.subtotal);
      setState(() {
        _pedidos.insert(
          0,
          PedidoResumo(
            codigo: '#BB-${1025 + _pedidos.length}',
            data: '04/12/2026',
            estado: 'Confirmado',
            total: totalPedido,
          ),
        );
        _carrinho.clear();
        _selectedIndex = 3;
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFF1A1A1A),
          content: Text('Pedido registado com sucesso!'),
        ),
      );
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF111111),
        selectedItemColor: const Color(0xFFE11D2A),
        unselectedItemColor: Colors.white54,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Categorias'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favoritos'),
          BottomNavigationBarItem(icon: Icon(Icons.inventory_2_outlined), label: 'Pedidos'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil'),
        ],
      ),
      body: SafeArea(
        child: _buildAbaAtual(),
      ),
    );
  }

  Widget _buildAbaAtual() {
    switch (_selectedIndex) {
      case 1:
        return _buildCategoriasTab();
      case 2:
        return _buildFavoritosTab();
      case 3:
        return _buildPedidosTab();
      case 4:
        return _buildPerfilTab();
      default:
        return _buildInicioTab();
    }
  }

  Widget _buildCabecalhoComCarrinho(String titulo, String subtitulo) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titulo, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text(
              subtitulo,
              style: const TextStyle(fontSize: 12, color: Colors.white60),
            ),
          ],
        ),
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            ),
            Stack(
              children: [
                IconButton(
                  onPressed: _abrirCarrinho,
                  icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
                ),
                if (_totalItensCarrinho > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Color(0xFFE11D2A),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '$_totalItensCarrinho',
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInicioTab() {
    final produtosFiltrados = _catalogoProdutos.where((p) {
      final batePesquisa = _termoPesquisa.trim().isEmpty ||
          p.nome.toLowerCase().contains(_termoPesquisa.toLowerCase()) ||
          p.categoria.toLowerCase().contains(_termoPesquisa.toLowerCase());
      return batePesquisa;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCabecalhoComCarrinho(
            'Olá, Bebeca! 👋',
            'Encontre os melhores produtos\nem um só lugar.',
          ),
          const SizedBox(height: 14),
          TextField(
            onChanged: (valor) => setState(() => _termoPesquisa = valor),
            decoration: InputDecoration(
              hintText: 'Buscar produtos...',
              hintStyle: const TextStyle(color: Colors.white54, fontSize: 14),
              prefixIcon: const Icon(Icons.search, color: Colors.white54),
              suffixIcon: const Icon(Icons.qr_code_scanner, color: Colors.white54),
              filled: true,
              fillColor: const Color(0xFF161616),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.white12),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.white12),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFF2B070A), Color(0xFF121212)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'LANÇAMENTOS\nEXCLUSIVOS',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, height: 1.1),
                ),
                const SizedBox(height: 8),
                const SizedBox(
                  width: 190,
                  child: Text(
                    'Estilo que te acompanha em qualquer lugar!',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE11D2A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () => _abrirDetalhes(_catalogoProdutos.first),
                  child: const Text('Ver agora', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Categorias', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              GestureDetector(
                onTap: () => setState(() {
                  _categoriaFiltro = null;
                  _selectedIndex = 1;
                }),
                child: const Text('Ver todas', style: TextStyle(fontSize: 12, color: Color(0xFFE11D2A))),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _categorias.map((cat) {
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() {
                    _categoriaFiltro = cat['nome'] as String;
                    _selectedIndex = 1;
                  }),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF151515),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Column(
                      children: [
                        Icon(cat['icone'] as IconData, color: const Color(0xFFE11D2A), size: 26),
                        const SizedBox(height: 8),