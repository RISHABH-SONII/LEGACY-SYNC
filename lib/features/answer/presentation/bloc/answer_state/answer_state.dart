import 'package:legacy_sync/features/answer/data/model/answer.dart';

enum RecordingType { none, voice, video }

enum RecordingState { idle, recording, paused, completed, playing }

class AnswerState {
  final bool isLoading;
  final bool isSpeaking;
  final List<AnswerData> answers;
  final String? errorMessage;
  final int currentQuestionId;
  final bool hasSelectedAnswers;

  // Recording states
  final RecordingType recordingType;
  final RecordingState recordingState;
  final String transcribedText;
  final String audioFilePath;
  final String videoFilePath;
  final Duration recordingDuration;
  final bool isRecordingPaused;

  // UI states
  final bool showContinueButton;
  final bool showRetakeButton;

  // Audio waveform samples (normalized 0..1)
  final List<double> waveform;

  // New properties for audio_waveforms
  final bool cameraInitialized;
  final bool permissionsGranted;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? videoPath;
  final bool isAudioPlaying;
  final bool isVideoPlaying;
  final bool isFlashOn;
  final double playbackSpeed;

  const AnswerState({
    required this.isLoading,
    required this.isSpeaking,
    required this.answers,
    this.errorMessage,
    required this.currentQuestionId,
    required this.hasSelectedAnswers,
    required this.recordingType,
    required this.recordingState,
    required this.transcribedText,
    required this.audioFilePath,
    required this.videoFilePath,
    required this.recordingDuration,
    required this.isRecordingPaused,
    required this.showContinueButton,
    required this.showRetakeButton,
    required this.waveform,
    required this.cameraInitialized,
    required this.permissionsGranted,
    this.startTime,
    this.endTime,
    this.videoPath,
    required this.isAudioPlaying,
    required this.isVideoPlaying,
    required this.isFlashOn,
    required this.playbackSpeed,
  });

  factory AnswerState.initial() => const AnswerState(
    isLoading: false,
    isSpeaking: false,
    answers: [],
    currentQuestionId: 1,
    hasSelectedAnswers: false,
    recordingType: RecordingType.none,
    recordingState: RecordingState.idle,
    transcribedText: '',
    audioFilePath: '',
    videoFilePath: '',
    recordingDuration: Duration.zero,
    isRecordingPaused: false,
    showContinueButton: false,
    showRetakeButton: false,
    waveform: [],
    cameraInitialized: false,
    permissionsGranted: false,
    isAudioPlaying: false,
    isVideoPlaying: false,
    isFlashOn: false,
    playbackSpeed: 1.0,
  );

  AnswerState copyWith({
    bool? isLoading,
    bool? isSpeaking,
    List<AnswerData>? answers,
    String? errorMessage,
    int? currentQuestionId,
    bool? hasSelectedAnswers,
    RecordingType? recordingType,
    RecordingState? recordingState,
    String? transcribedText,
    String? audioFilePath,
    String? videoFilePath,
    Duration? recordingDuration,
    bool? isRecordingPaused,
    bool? showContinueButton,
    bool? showRetakeButton,
    List<double>? waveform,
    bool? cameraInitialized,
    bool? permissionsGranted,
    DateTime? startTime,
    DateTime? endTime,
    String? videoPath,
    bool? isAudioPlaying,
    bool? isVideoPlaying,
    bool? isFlashOn,
    double? playbackSpeed,
  }) {
    return AnswerState(
      isLoading: isLoading ?? this.isLoading,
      isSpeaking: isSpeaking ?? this.isSpeaking,
      answers: answers ?? this.answers,
      errorMessage: errorMessage ?? this.errorMessage,
      currentQuestionId: currentQuestionId ?? this.currentQuestionId,
      hasSelectedAnswers: hasSelectedAnswers ?? this.hasSelectedAnswers,
      recordingType: recordingType ?? this.recordingType,
      recordingState: recordingState ?? this.recordingState,
      transcribedText: transcribedText ?? this.transcribedText,
      audioFilePath: audioFilePath ?? this.audioFilePath,
      videoFilePath: videoFilePath ?? this.videoFilePath,
      recordingDuration: recordingDuration ?? this.recordingDuration,
      isRecordingPaused: isRecordingPaused ?? this.isRecordingPaused,
      showContinueButton: showContinueButton ?? this.showContinueButton,
      showRetakeButton: showRetakeButton ?? this.showRetakeButton,
      waveform: waveform ?? this.waveform,
      cameraInitialized: cameraInitialized ?? this.cameraInitialized,
      permissionsGranted: permissionsGranted ?? this.permissionsGranted,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      videoPath: videoPath ?? this.videoPath,
      isAudioPlaying: isAudioPlaying ?? this.isAudioPlaying,
      isVideoPlaying: isVideoPlaying ?? this.isVideoPlaying,
      isFlashOn: isFlashOn ?? this.isFlashOn,
      playbackSpeed: playbackSpeed ?? this.playbackSpeed,
    );
  }

  List<AnswerData> get selectedAnswers =>
      answers.where((answer) => answer.isSelected).toList();
  bool get canProceed =>
      selectedAnswers.isNotEmpty || transcribedText.isNotEmpty;

  // Recording state getters
  bool get isVoiceRecording =>
      recordingType == RecordingType.voice &&
      recordingState == RecordingState.recording;
  bool get isVideoRecording =>
      recordingType == RecordingType.video &&
      recordingState == RecordingState.recording;
  bool get isRecording => recordingState == RecordingState.recording;
  bool get isPaused => recordingState == RecordingState.paused;
  bool get isCompleted => recordingState == RecordingState.completed;
  bool get isPlaying => recordingState == RecordingState.playing;

  // Duration formatting
  String get formattedDuration {
    final minutes = recordingDuration.inMinutes;
    final seconds = recordingDuration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  String get speedLabel {
    switch (playbackSpeed) {
      case 0.5:
        return '0.5x';
      case 1.0:
        return '1x';
      case 1.5:
        return '1.5x';
      case 2.0:
        return '2x';
      default:
        return '1x';
    }
  }
}
