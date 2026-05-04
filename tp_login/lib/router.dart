import 'package:go_router/go_router.dart';
import 'login_screen.dart';
import 'home_screen.dart';


final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [


    GoRoute(
      path: '/login',
      builder: (context, state) => LoginScreen(),
    ),


    GoRoute(
      path: '/home',
      builder: (context, state) => HomeScreen(),
    ),


  ],
);
