import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

    await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyAl8Rr7Ki9lUWPmNl25Rn436hbEYcozD0M",
      authDomain: "elvlvlproject.firebaseapp.com",
      databaseURL: "https://elvlvlproject-default-rtdb.europe-west1.firebasedatabase.app", 
      projectId: "elvlvlproject",
      storageBucket: "elvlvlproject.firebasestorage.app",
      messagingSenderId: "780340348240",
      appId: "1:780340348240:web:2cbd89062d4053d1275855",
      measurementId: "G-CH7522SL18",
    ),
  );


  runApp(const CounterApp());
}

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FCM Demo',
      initialRoute: '/',
      routes: {
        '/': (context) => const CounterPage(title: 'Flutter FCM Web'),
        '/second': (context) => const SecondScreen(),
      },
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key, required this.title});
  final String title;

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;
  String _fcmStatus = 'Нажмите кнопку, чтобы разрешить уведомления';
  String? _token;
  late Future<String> _statusFuture;

  @override
  void initState() {
    super.initState();
    _statusFuture = _fetchGreeting();
    // Слушаем входящие сообщения, когда вкладка открыта
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.notification != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Пуш: ${message.notification!.title} — ${message.notification!.body}',
            ),
            backgroundColor: Colors.deepPurple,
          ),
        );
      }
    });
  }
  Future<String> _fetchGreeting() async {
  await Future.delayed(const Duration(seconds: 2));
  return 'Данные успешно загружены!';
  }

    Future<void> _setupPushNotifications() async {
    try {
      FirebaseMessaging messaging = FirebaseMessaging.instance;

      NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        String? token = await messaging.getToken(
          vapidKey: "BNIEyNdbX2fXWocwwDwMZ815IcSWCuEh_iaBSNO17w_h3qYAWnPsZDxeufLxETYfl7VdjeY7Z26lo56D5zMaWeA",
        );

        setState(() {
          _token = token;
          _fcmStatus = 'Разрешение получено!';
        });
      } else {
        setState(() {
          _fcmStatus = 'Пользователь отклонил уведомления';
        });
      }
    } catch (e) {
      setState(() {
        _fcmStatus = 'Ошибка: $e';
      });
    }
  }


  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              FutureBuilder<String>(
                future: _statusFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    return Text('Ошибка: ${snapshot.error}');
                  } else if (snapshot.hasData) {
                    return Text(
                      snapshot.data!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
              const SizedBox(height: 20),
              Text(
                _fcmStatus,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              if (_token != null) ...[
                const SizedBox(height: 10),
                SelectableText(
                  'Ваш токен (скопируйте для теста):\n$_token',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _setupPushNotifications,
                icon: const Icon(Icons.notifications_active),
                label: const Text('Включить пуш-уведомления'),
              ),
              const SizedBox(height: 20),
              Text('Счетчик: $_counter', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => Navigator.pushNamed(context, '/second'),
                child: const Text('Перейти на второй экран'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Второй экран')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Вернуться назад'),
        ),
      ),
    );
  }
}
