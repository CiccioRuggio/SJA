import 'package:flutter/cupertino.dart';
import '../app_colors.dart';
import '../app_router.dart';

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Recipe Explorer'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.pushNamed(context, AppRouter.info),
          child: const Icon(CupertinoIcons.info_circle),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: CupertinoDynamicColor.resolve(
                            sabbiaChiara,
                            context,
                          ),
                          border: Border.all(
                            color: CupertinoDynamicColor.resolve(
                              sabbiaBordo,
                              context,
                            ),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Icon(
                          CupertinoIcons.book,
                          size: 80,
                          color: CupertinoDynamicColor.resolve(sabbia, context),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Recipe Explorer',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Un semplice Recipe explorer basato su \'DummyJSON\'.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: CupertinoDynamicColor.resolve(
                            testoSecondario,
                            context,
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      CupertinoButton.filled(
                        onPressed:
                            () =>
                                Navigator.pushNamed(context, AppRouter.recipes),
                        child: const Text('Esplora le ricette'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Recipe Explorer • v1.0.1',
                style: TextStyle(
                  fontSize: 13,
                  color: CupertinoDynamicColor.resolve(
                    testoSecondario,
                    context,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
