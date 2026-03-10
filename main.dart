// main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Berita',
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LoginPage(),
    );
  }
}

class NewsModel {
  final String id;
  final String title;
  final String image;
  final String description;
  int likes;
  bool liked;

  NewsModel({
    required this.id,
    required this.title,
    required this.image,
    required this.description,
    this.likes = 0,
    this.liked = false,
  });
}

List<NewsModel> dummyNews = [
  NewsModel(
    id: '1',
    title: 'SpaceX Meluncurkan Roket Terbaru',
    image: 'https://picsum.photos/800/400',
    description: 'SpaceX berhasil meluncurkan roket terbarunya dengan misi membawa satelit komunikasi ke orbit bumi. Peluncuran ini menandai pencapaian baru dalam eksplorasi ruang angkasa.',
    likes: 150,
  ),
  NewsModel(
    id: '2',
    title: 'Penemuan Teknologi AI Terbaru',
    image: 'https://picsum.photos/800/401',
    description: 'Para peneliti mengembangkan sistem AI yang dapat memahami dan merespons emosi manusia dengan lebih akurat. Terobosan ini membuka peluang baru dalam interaksi manusia-komputer.',
    likes: 230,
  ),
  NewsModel(
    id: '3',
    title: 'Inovasi Energi Terbarukan',
    image: 'https://picsum.photos/800/402',
    description: 'Sebuah perusahaan startup berhasil mengembangkan panel surya dengan efisiensi 50% lebih tinggi dari teknologi yang ada saat ini.',
    likes: 180,
  ),
  NewsModel(
    id: '4',
    title: 'Perkembangan Vaksin COVID-19',
    image: 'https://picsum.photos/800/403',
    description: 'Tim peneliti internasional mengumumkan keberhasilan uji klinis tahap akhir vaksin COVID-19 generasi baru yang lebih efektif terhadap varian baru.',
    likes: 320,
  ),
  NewsModel(
    id: '5',
    title: 'Penemuan Spesies Baru',
    image: 'https://picsum.photos/800/404',
    description: 'Para ilmuwan menemukan spesies katak baru di hutan Amazon yang memiliki kemampuan bioluminesensi unik.',
    likes: 90,
  ),
  NewsModel(
    id: '6',
    title: 'Terobosan dalam Pengobatan Kanker',
    image: 'https://picsum.photos/800/405',
    description: 'Penelitian terbaru menunjukkan hasil menjanjikan dalam penggunaan terapi gen untuk mengobati berbagai jenis kanker.',
    likes: 275,
  ),
  NewsModel(
    id: '7',
    title: 'Perkembangan Mobil Listrik',
    image: 'https://picsum.photos/800/406',
    description: 'Produsen mobil listrik mengumumkan teknologi baterai baru yang dapat diisi ulang dalam waktu 5 menit.',
    likes: 200,
  ),
  NewsModel(
    id: '8',
    title: 'Ekspedisi ke Mars',
    image: 'https://picsum.photos/800/407',
    description: 'NASA mengungkapkan rencana detail untuk misi berawak pertama ke Mars yang dijadwalkan dalam dekade ini.',
    likes: 450,
  ),
  NewsModel(
    id: '9',
    title: 'Revolusi Quantum Computing',
    image: 'https://picsum.photos/800/408',
    description: 'Perusahaan teknologi mengumumkan keberhasilan dalam mengembangkan komputer quantum dengan 1000 qubit.',
    likes: 180,
  ),
  NewsModel(
    id: '10',
    title: 'Penemuan Arkeologi Terbaru',
    image: 'https://picsum.photos/800/409',
    description: 'Tim arkeolog menemukan kota kuno yang hilang di Amerika Selatan, memberikan wawasan baru tentang peradaban pra-Inka.',
    likes: 135,
  ),
];

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/upnLogo.png', 
              height: 100,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final username = _usernameController.text;
                final password = _passwordController.text;
                if (username == 'kurniasari' && password == '236') {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MainPage(username: username),
                    ),
                  );
                } else {
                  setState(() {
                    _errorMessage = 'Username atau password salah';
                  });
                }
              },
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  final String username;

  const MainPage({super.key, required this.username});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomePage(onNavigateToDetail: (news) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(news: news),
          ),
        ).then((_) => setState(() {}));
      }),
      ProfilePage(username: widget.username),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final Function(NewsModel) onNavigateToDetail;

  const HomePage({super.key, required this.onNavigateToDetail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('News App')),
      body: ListView.builder(
        itemCount: dummyNews.length,
        itemBuilder: (context, index) {
          final news = dummyNews[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            child: InkWell(
              onTap: () => onNavigateToDetail(news),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    news.image,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      news.title,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text('Likes: ${news.likes}'),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetailPage extends StatefulWidget {
  final NewsModel news;

  const DetailPage({super.key, required this.news});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('News Detail')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.news.image,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                widget.news.title,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(widget.news.description),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.favorite,
                      color: widget.news.liked ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      if (!widget.news.liked) {
                        setState(() {
                          widget.news.likes++;
                          widget.news.liked = true;
                        });
                      }
                    },
                  ),
                  Text('${widget.news.likes}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  final String username;

  const ProfilePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Text(
          'Selamat datang, $username!',
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}