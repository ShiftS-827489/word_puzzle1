import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:word_puzzle/helper_function.dart';
import 'package:word_puzzle/hurdle_provider.dart';
import 'package:word_puzzle/keyboard_view.dart';
import 'package:word_puzzle/wordle_view.dart';

class WordHordle extends StatefulWidget {
  const WordHordle({super.key});

  @override
  State<WordHordle> createState() => _WordHordleState();
}

class _WordHordleState extends State<WordHordle> {
  @override
  void didChangeDependencies() {
    Provider.of<HurdleProvider>(context, listen: false).init();
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Word Hurdle')),
      body: Center(
        child: Column(
          children: [
            hardelBoard(context),
            keyBoard(),
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: Consumer<HurdleProvider>(
                builder: (context, provider, child) => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        provider.deleteLetter();
                      },
                      child: const Text('DELETE'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if(provider.rowInputs.length == provider.letterPerRow){
                          if (!provider.isAvalidWord) {
                            showMsg(context, 'Not a word in my dictionary');
                            //return;
                          }
                          if (provider.shouldCheckForAnswer) {
                            provider.checkAnswer();
                          }
                          if (provider.wins) {
                            showResult(
                              context: context,
                              title: 'You Win!!!',
                              body: 'The word was ${provider.targetWord}',
                              onPlayAgain: () {
                                Navigator.pop(context);
                                provider.reset();
                              },
                              onCancel: () {
                                Navigator.pop(context);
                              },
                            );
                          } else if (provider.noAttemptsLeft) {
                            showResult(
                              context: context,
                              title: 'You lost!!',
                              body: 'The word was ${provider.targetWord}',
                              onPlayAgain: () {
                                Navigator.pop(context);
                                provider.reset();
                              },
                              onCancel: () {
                                Navigator.pop(context);
                              },
                            );
                          }
                        }
                      },
                      child: const Text('SUMMIT'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Consumer<HurdleProvider> keyBoard() {
    return Consumer<HurdleProvider>(
            builder: (context, provider, child) => KeyboardView(
              excludedLetters: provider.excludedLetter,
              onPressed: (value) {
                provider.inputLetter(value);
              },
            ),
          );
  }

  Expanded hardelBoard(BuildContext context) {
    return Expanded(
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.70,
              child: Consumer<HurdleProvider>(
                builder: (context, provider, child) => GridView.builder(
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        mainAxisSpacing: 4,
                        crossAxisSpacing: 4,
                      ),
                  itemCount: provider.hurdleBoard.length,
                  itemBuilder: (context, index) {
                    final wordle = provider.hurdleBoard[index];
                    return WordleView(wordle: wordle);
                  },
                ),
              ),
            ),
          );
  }
}
