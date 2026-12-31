import 'package:tomevoice_spike/dialogue.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tomevoice_spike/emotion.dart';

void main() {

  test('Emotion persists across several sentences', () {
    const paragraph =
        '— Não vá embora. Eu preciso de você. '
        'Não me deixe aqui — disse Maria entre lágrimas.';

    for (final phrase in [
      'Não vá embora',
      'Eu preciso',
      'Não me deixe',
    ]) {
      expect(
        emotionAtOffset(paragraph, paragraph.indexOf(phrase)),
        Emotion.sadness,
      );
    }

    expect(
      emotionAtOffset(paragraph, paragraph.indexOf('disse Maria')),
      Emotion.neutral,
    );
  });

  test('Different spoken stretches have different emotions', () {
    const paragraph =
        '— Silêncio — sussurrou Maria. '
        '— Saia daqui! — gritou João.';

    expect(
      emotionAtOffset(paragraph, paragraph.indexOf('Silêncio')),
      Emotion.whisper,
    );

    expect(
      emotionAtOffset(paragraph, paragraph.indexOf('Saia daqui')),
      Emotion.shout,
    );
  });

  test('Invalid emotional offsets remain neutral', () {
    expect(emotionAtOffset('', 0), Emotion.neutral);
    expect(emotionAtOffset('Olá', -1), Emotion.neutral);
    expect(emotionAtOffset('Olá', 99), Emotion.neutral);
  });


  test('Whisper belongs to the character', () {
    expect(
      dialogueEmotions(splitDialogue(
        '— Não conte a ninguém — sussurrou Maria.',
      )),
      [Emotion.whisper, Emotion.neutral],
    );
  });

  test('Shout belongs to the character', () {
    expect(
      dialogueEmotions(splitDialogue(
        '— Saia daqui! — gritou Pedro.',
      )),
      [Emotion.shout, Emotion.neutral],
    );
  });

  test('Emotion before quoted speech', () {
    expect(
      dialogueEmotions(splitDialogue(
        'Maria sussurrou: “Não faça barulho.”',
      )),
      [Emotion.neutral, Emotion.whisper],
    );
  });

  test('Ordinary narration remains neutral', () {
    expect(
      dialogueEmotions(splitDialogue(
        'Maria chorou durante a noite.',
      )),
      [Emotion.neutral],
    );
  });

  test('Spoken emotion words are not acting instructions', () {
    expect(
      dialogueEmotions(splitDialogue(
        '— Ele gritou ontem — disse Maria.',
      )),
      [Emotion.neutral, Emotion.neutral],
    );
  });

  final examples = <String, Emotion>{
    'sussurrou Maria.': Emotion.whisper,
    'cochichei baixinho.': Emotion.whisper,
    'disse João em voz baixa.': Emotion.whisper,
    'gritou Pedro.': Emotion.shout,
    'berrei desesperadamente.': Emotion.shout,
    'respondeu aos gritos.': Emotion.shout,
    'esbravejou Antônio.': Emotion.anger,
    'respondeu furiosa.': Emotion.anger,
    'disse com raiva.': Emotion.anger,
    'soluçou Ana.': Emotion.sadness,
    'respondeu entre lágrimas.': Emotion.sadness,
    'disse tristemente.': Emotion.sadness,
    'respondeu alegremente.': Emotion.joy,
    'disse entusiasmada.': Emotion.joy,
    'falou com alegria.': Emotion.joy,
    'respondeu assustada.': Emotion.fear,
    'disse com medo.': Emotion.fear,
    'falou com voz trêmula.': Emotion.fear,
    'exclamou Maria.': Emotion.surprise,
    'respondeu espantado.': Emotion.surprise,
    'disse perplexa.': Emotion.surprise,
    'respondeu ironicamente.': Emotion.sarcasm,
    'disse sarcasticamente.': Emotion.sarcasm,
    'falou em tom de deboche.': Emotion.sarcasm,
    'disse João.': Emotion.neutral,
    'respondeu Maria.': Emotion.neutral,
    '': Emotion.neutral,
    'SUSSURROU ANA.': Emotion.whisper,
    'gritou furioso.': Emotion.shout,
    'sussurrou com medo.': Emotion.whisper,
  };

  for (final entry in examples.entries) {
    test('Emotion: \${entry.key}', () {
      expect(detectEmotion(entry.key), entry.value);
    });
  }
}
