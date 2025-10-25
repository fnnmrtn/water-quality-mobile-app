import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:water_quality_mobile/features/postcode_lookup/presentation/view/postcode_lookup_page.dart';

final router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const PostcodePage();
      },
    ),
  ],
);