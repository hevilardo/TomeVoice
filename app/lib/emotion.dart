enum Emotion {
  neutral,
  whisper,
  shout,
  sadness,
  anger,
  joy,
  fear,
  surprise,
  sarcasm,
}

final _emotionRules = <Emotion, String>{
  Emotion.whisper:
      r'sussurrou|sussurrei|sussurrava|cochichou|cochichei|murmurou|murmurei|em voz baixa|baixinho|aos sussurros',

  Emotion.shout:
      r'gritou|gritei|gritava|berrou|berrei|aos gritos|em voz alta',

  Emotion.anger:
      r'esbravejou|vociferou|rosnou|furioso|furiosa|com raiva|irritado|irritada|raivosamente|indignado|indignada',

  Emotion.sadness:
      r'soluçou|solucei|lamentou|lamentei|choramingou|chorando|tristemente|com tristeza|desolado|desolada|entre lágrimas',

  Emotion.joy:
      r'alegremente|animadamente|com alegria|entusiasmado|entusiasmada|radiante|eufórico|eufórica',

  Emotion.fear:
      r'assustado|assustada|aterrorizado|aterrorizada|com medo|apavorado|apavorada|temerosamente|voz trêmula',

  Emotion.surprise:
      r'exclamou|exclamei|espantado|espantada|surpreso|surpresa|perplexo|perplexa|com espanto',

  Emotion.sarcasm:
      r'ironicamente|sarcasticamente|com ironia|com sarcasmo|em tom de deboche|debochou|zombou',
};

final _emotionPatterns = {
  for (final entry in _emotionRules.entries)
    entry.key: RegExp(
      r'(?<![\p{L}])(?:' + entry.value + r')(?![\p{L}])',
      unicode: true,
      caseSensitive: false,
    ),
};

Emotion detectEmotion(String context) {
  for (final entry in _emotionPatterns.entries) {
    if (entry.value.hasMatch(context)) {
      return entry.key;
    }
  }
  return Emotion.neutral;
}


class EmotionProfile {
  const EmotionProfile({
    this.rate = 1.0,
    this.pitchSemitones = 0.0,
    this.gainDb = 0.0,
  });

  final double rate;
  final double pitchSemitones;
  final double gainDb;
}

EmotionProfile profileForEmotion(Emotion emotion) {
  return switch (emotion) {
    Emotion.neutral => const EmotionProfile(),
    Emotion.whisper => const EmotionProfile(
      rate: 0.88, pitchSemitones: -1, gainDb: -8),
    Emotion.shout => const EmotionProfile(
      rate: 1.08, pitchSemitones: 2, gainDb: 3),
    Emotion.sadness => const EmotionProfile(
      rate: 0.82, pitchSemitones: -2, gainDb: -3),
    Emotion.anger => const EmotionProfile(
      rate: 1.12, pitchSemitones: 1, gainDb: 2),
    Emotion.joy => const EmotionProfile(
      rate: 1.10, pitchSemitones: 2, gainDb: 1),
    Emotion.fear => const EmotionProfile(
      rate: 1.15, pitchSemitones: 2, gainDb: -2),
    Emotion.surprise => const EmotionProfile(
      rate: 1.05, pitchSemitones: 3, gainDb: 1),
    Emotion.sarcasm => const EmotionProfile(
      rate: 0.92, pitchSemitones: -1),
  };
}
