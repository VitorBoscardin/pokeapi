import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pokeapi/main.dart'; 

void main() {
  testWidgets('Carrega a lista de Pokémon', (WidgetTester tester) async {
    
    await tester.pumpWidget(const MaterialApp(
      home: PokemonListScreen(),
    ));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsWidgets);
  });
}
