import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_starter/app/constants/api_constants.dart';
import 'package:flutter_starter/app/router/app_router.dart';
import 'package:flutter_starter/core/network/graphql_client.dart';
import 'package:flutter_starter/core/network/http_client.dart';
import 'package:flutter_starter/features/auth/bloc/auth.bloc.dart';
import 'package:flutter_starter/features/auth/bloc/auth.event.dart';
import 'package:flutter_starter/features/auth/repository/auth_repository.dart';
import 'package:flutter_starter/features/auth/services/auth.dart';
import 'package:flutter_starter/features/cart/blocs/cart_bloc.dart';
import 'package:flutter_starter/features/catalog/repostories/product_repository.dart';
import 'package:flutter_starter/features/catalog/services/product_service.dart';
import 'package:flutter_starter/features/home/blocs/home.cubit.dart';
import 'package:flutter_starter/features/quiz/bloc/quiz_bloc.dart';
import 'package:flutter_starter/features/quiz/repository/quiz_repository.dart';
import 'package:flutter_starter/features/quiz/services/quiz_service.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dio = HttpClient.createClient(ApiConstants.baseUrl);
    final graphqlClient = GraphqlClient.createClient(ApiConstants.graphqlUrl);
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) {
          final bloc = AuthBloc(AuthRepository(AuthService(dio: dio)));
          bloc.add(RecoverSessionEvent());
          return bloc;
        }),
        BlocProvider(create: (context) => CartBloc()),
        BlocProvider(create: (context) {
          final homeCubit = HomeCubit(ProductRepository(ProductService(graphqlClient: graphqlClient)));
          homeCubit.initialize();
          return homeCubit;
        }),
        BlocProvider(create: (context) => QuizBloc(QuizRepository(quizService: QuizService()))),
      ],
      child: MaterialApp.router(
        routerConfig: goRouter,
        title: 'Flutter Starter',
        theme: ThemeData(primarySwatch: Colors.blue),
      ),
    );
  }
}
