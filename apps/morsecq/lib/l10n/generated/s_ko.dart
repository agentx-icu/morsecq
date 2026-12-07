// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 's.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class SKo extends S {
  SKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'MorseCQ';

  @override
  String get navLearn => '학습';

  @override
  String get navMe => '내 정보';

  @override
  String get navReference => '참고';

  @override
  String get navLearnDescription => 'Koch 방식 강의, 송신 연습과 수신 받아쓰기 연습.';

  @override
  String get navReferenceDescription => '문자표, 절차 부호, Q 부호, 약어와 양방향 변환기.';

  @override
  String get actionCancel => '취소';

  @override
  String get actionSave => '저장';

  @override
  String get actionDelete => '삭제';

  @override
  String get actionRetry => '다시 시도';

  @override
  String get actionClose => '닫기';

  @override
  String get languageTitle => '언어';

  @override
  String get languageSystemDefault => '시스템 기본값';

  @override
  String get languageSaveFailed => '언어 설정을 저장할 수 없습니다. 다시 시도하세요.';

  @override
  String learnLessonOf(int lesson, int total) {
    return '강의 $lesson / $total';
  }

  @override
  String learnCharsLearned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 문자 학습 완료',
    );
    return '$_temp0';
  }

  @override
  String learnDailyGoalProgress(int done, int goal) {
    return '$done / $goal개 문자';
  }

  @override
  String learnStreakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days일 연속 연습',
    );
    return '$_temp0';
  }

  @override
  String learnReviewDueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '복습할 문자 $count개',
      zero: '복습할 문자가 없습니다',
    );
    return '$_temp0';
  }

  @override
  String learnRoundScore(int correct, int total) {
    return '$total개 중 $correct개 정답';
  }

  @override
  String learnRoundOf(int round) {
    return '라운드 $round';
  }

  @override
  String learnAccuracyPercent(int percent) {
    return '$percent%';
  }

  @override
  String learnCharsHeard(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 문자 수신',
    );
    return '$_temp0';
  }

  @override
  String learnLessonUnlocked(String char) {
    return '다음 문자가 열렸습니다: $char';
  }

  @override
  String learnConfusedMissed(String target) {
    return '$target을 놓쳤습니다';
  }

  @override
  String learnConfusedAs(String target, String answered) {
    return '$target을 $answered로 잘못 들었습니다';
  }

  @override
  String learnWpmValue(String wpm) {
    return '$wpm WPM';
  }

  @override
  String learnHzValue(String hz) {
    return '$hz Hz';
  }

  @override
  String learnCharsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '문자 $count개',
    );
    return '$_temp0';
  }

  @override
  String statsLessonOf(int lesson, int total) {
    return '$lesson / $total';
  }

  @override
  String statsCharsLearned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 문자 학습 완료',
    );
    return '$_temp0';
  }

  @override
  String statsPercent(String percent) {
    return '$percent%';
  }

  @override
  String statsCharsCopied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '누적 연습 문자 $count개',
    );
    return '$_temp0';
  }

  @override
  String statsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '연습 $count회',
    );
    return '$_temp0';
  }

  @override
  String statsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0';
  }

  @override
  String statsBestStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '최장 $count일 연속',
    );
    return '$_temp0';
  }

  @override
  String statsGoalProgress(int done, int goal) {
    return '$done / $goal개 문자';
  }

  @override
  String statsGoalRemaining(int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: '$remaining개 문자 남음',
    );
    return '$_temp0';
  }

  @override
  String statsTrendSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '최근 $count회 연습',
      one: '지난 연습',
    );
    return '$_temp0';
  }

  @override
  String statsTooltipSession(int index, int total) {
    return '연습 $index / $total';
  }

  @override
  String statsTooltipCopied(int correct, int total) {
    return '$correct / $total 정답';
  }

  @override
  String statsTooltipLesson(int lesson) {
    return '강의 $lesson';
  }

  @override
  String statsAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회 시도',
    );
    return '$_temp0';
  }

  @override
  String statsCorrectOf(int correct, int attempts) {
    return '$attempts회 중 $correct회 정답';
  }

  @override
  String statsLessonIntroduced(int lesson) {
    return '강의 $lesson에서 처음 학습';
  }

  @override
  String statsSrsBox(int box, int maxBox) {
    return '상자 $box / $maxBox';
  }

  @override
  String statsSrsDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days일 후 복습',
      one: '내일 복습',
    );
    return '$_temp0';
  }

  @override
  String statsTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
    );
    return '$_temp0';
  }

  @override
  String statsHeatmapCell(String target, String answered, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
    );
    return '$target을 $answered로 응답, $_temp0';
  }

  @override
  String statsCalendarDay(String date, int chars) {
    String _temp0 = intl.Intl.pluralLogic(
      chars,
      locale: localeName,
      other: '문자 $chars개',
      zero: '연습 없음',
    );
    return '$date: $_temp0';
  }

  @override
  String statsActiveDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '연습한 날 $count일',
    );
    return '$_temp0';
  }

  @override
  String referenceEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 항목',
    );
    return '$_temp0';
  }

  @override
  String referenceWpmValue(String wpm) {
    return '$wpm WPM';
  }

  @override
  String referenceHzValue(String hz) {
    return '$hz Hz';
  }

  @override
  String referenceSkippedChars(String chars) {
    return '건너뜀(모스 부호 없음): $chars';
  }

  @override
  String referenceKochPositionValue(int position) {
    return 'Koch 학습 순서: $position';
  }

  @override
  String referenceEstimatedSpeed(String wpm) {
    return '추정 $wpm WPM';
  }

  @override
  String get accountSectionTraining => '훈련';

  @override
  String get accountSectionAbout => '앱 정보';

  @override
  String get accountTrainingDefaults => '재생 및 훈련 기본 설정';

  @override
  String get accountTrainingDefaultsSubtitle => '속도, 음높이, Farnsworth 간격';

  @override
  String get accountAboutLicence => '라이선스';

  @override
  String get accountAboutLicenceValue => 'GPL-3.0';

  @override
  String get accountAboutSource => '소스 코드';

  @override
  String get accountAboutSourceCopied => '소스 코드 링크를 복사했습니다';

  @override
  String get chatSend => '보내기';

  @override
  String get learnLessonCardTitle => 'Koch 강의';

  @override
  String get learnCourseComplete => '과정 완료! 계속 실력을 다듬어 보세요.';

  @override
  String get learnDailyGoalTitle => '오늘';

  @override
  String get learnDailyGoalMet => '일일 목표 달성';

  @override
  String get learnNoStreak => '오늘부터 매일 연습해 보세요';

  @override
  String get learnContinueLesson => '강의 계속하기';

  @override
  String get learnReceivePractice => '수신 연습';

  @override
  String get learnSendPractice => '송신 연습';

  @override
  String get learnReviewDue => '복습할 문자';

  @override
  String get learnSettings => '훈련 설정';

  @override
  String get learnLoading => '학습 진도 불러오는 중…';

  @override
  String get learnLoadFailed => '저장된 진도를 읽을 수 없습니다. 처음부터 시작합니다. 기존 파일은 .corrupt로 보관되었습니다.';

  @override
  String get learnProgressSaveFailed => '진행 상황을 저장하지 못했습니다. MorseCQ를 닫기 전까지는 이번 결과가 유지됩니다.';

  @override
  String get learnChooseDrill => '연습 선택';

  @override
  String get learnDrillGroups => '무작위 문자 묶음';

  @override
  String get learnDrillWords => '단어';

  @override
  String get learnDrillCallsigns => '콜사인';

  @override
  String get learnDrillQso => '교신(QSO)';

  @override
  String get learnDrillCharacters => '한 문자씩';

  @override
  String get learnDrillAbbreviations => '약어와 Q 부호';

  @override
  String get learnDrillNumbers => '숫자 묶음';

  @override
  String get learnDrillConfusables => '혼동하기 쉬운 문자';

  @override
  String get learnDrillContest => '대회 교환 정보';

  @override
  String get learnDrillGroupsHint => '학습한 문자로 구성한 무작위 문자 묶음';

  @override
  String get learnDrillCharactersHint => '한 번에 한 문자씩 듣고 바로 답하세요';

  @override
  String get learnDrillWordsHint => '자주 쓰는 영어 단어';

  @override
  String get learnDrillAbbreviationsHint => 'TNX, FB, QTH, QSL 등 무선 교신 약어';

  @override
  String get learnDrillNumbersHint => '전문과 일련번호에 쓰이는 다섯 자리 숫자 묶음';

  @override
  String get learnDrillCallsignsHint => '전 세계 아마추어 무선 콜사인';

  @override
  String get learnDrillConfusablesHint => 'S/H, U/V 등 혼동하기 쉬운 문자를 짝지어 연습';

  @override
  String get learnDrillQsoHint => '전체 교신에 쓰이는 문장';

  @override
  String get learnDrillContestHint => '대회 속도로 콜사인, 5NN과 일련번호 또는 구역 번호 수신';

  @override
  String get learnDrillReviewHint => '복습할 때가 된 문자';

  @override
  String get toolsTitle => '무선 도구';

  @override
  String get toolsGridTitle => '그리드 로케이터';

  @override
  String get toolsGridHint => '좌표를 로케이터로 변환하고 거리와 안테나 방위각 확인';

  @override
  String get toolsBandsTitle => '주파수 대역과 안테나';

  @override
  String get toolsBandsHint => '주파수가 속한 대역, 파장과 다이폴 길이 확인';

  @override
  String get toolsSpeedTitle => 'CW 속도';

  @override
  String get toolsSpeedHint => 'WPM을 단점 길이, 간격과 분당 문자 수로 변환';

  @override
  String get toolsRstTitle => 'RST 신호 보고';

  @override
  String get toolsRstHint => '신호 보고를 구성하고 각 숫자의 의미 확인';

  @override
  String get toolsClockTitle => 'UTC 시계';

  @override
  String get toolsClockHint => '로그에 쓰는 UTC 시간과 현지 시간을 함께 표시';

  @override
  String get toolsGridFromCoordinates => '좌표로 계산';

  @override
  String get toolsGridLatitude => '위도';

  @override
  String get toolsGridLongitude => '경도';

  @override
  String get toolsGridCoordinatesHelp => '십진수 도 단위로 입력하세요. 남위와 서경은 음수입니다';

  @override
  String get toolsGridInvalidCoordinates => '위도는 -90~90, 경도는 -180~180';

  @override
  String get toolsGridLocator => '로케이터';

  @override
  String get toolsGridDistanceSection => '거리와 방위각';

  @override
  String get toolsGridMine => '내 로케이터';

  @override
  String get toolsGridTheirs => '상대방 로케이터';

  @override
  String get toolsGridInvalidLocator => '2, 4, 6 또는 8자로 입력하세요. 예: OM89ex';

  @override
  String get toolsGridCenter => '그리드 중심';

  @override
  String get toolsGridDistance => '거리';

  @override
  String get toolsGridShortPath => '단경로 방위각';

  @override
  String get toolsGridLongPath => '장경로 방위각';

  @override
  String get toolsBandsFrequency => '주파수(MHz)';

  @override
  String get toolsBandsInvalidFrequency => '0보다 큰 주파수를 입력하세요';

  @override
  String toolsBandsRegionLabel(int number) {
    return '제$number지역';
  }

  @override
  String get toolsBandsRegionHelp => '1: 유럽, 아프리카, 중동 — 2: 아메리카 — 3: 아시아·태평양';

  @override
  String toolsBandsInBand(String band) {
    return '$band 아마추어 무선 대역에 포함';
  }

  @override
  String get toolsBandsOutOfBand => '아마추어 무선 대역 밖';

  @override
  String get toolsBandsWavelength => '파장';

  @override
  String get toolsBandsDipole => '반파장 다이폴(전체 길이)';

  @override
  String get toolsBandsQuarterWave => '1/4파장 수직 안테나';

  @override
  String get toolsBandsAntennaNote => '길이에 0.95 단축 계수가 반영되어 있습니다. 공진하도록 길이를 조정하세요.';

  @override
  String get toolsBandsTable => '주파수 대역 경계';

  @override
  String toolsBandsQrp(String frequency) {
    return 'QRP CW $frequency';
  }

  @override
  String get toolsBandsDisclaimer => 'ITU의 주파수 분배입니다. 면허와 국가별 주파수 계획에 따라 허용 범위가 더 좁을 수 있습니다.';

  @override
  String get toolsSpeedCharacter => '문자 속도';

  @override
  String get toolsSpeedFarnsworth => 'Farnsworth 간격';

  @override
  String get toolsSpeedOverall => '전체 속도';

  @override
  String get toolsSpeedDit => '단점';

  @override
  String get toolsSpeedDah => '장점';

  @override
  String get toolsSpeedCharGap => '문자 사이 간격';

  @override
  String get toolsSpeedWordGap => '단어 사이 간격';

  @override
  String get toolsSpeedCpm => '분당 문자 수';

  @override
  String get toolsSpeedParis => 'PARIS 한 단어 송신 시간';

  @override
  String get toolsRstReadability => '명료도(R)';

  @override
  String get toolsRstStrength => '신호 강도(S)';

  @override
  String get toolsRstTone => '음질(T)';

  @override
  String get toolsRstReport => '보고';

  @override
  String get toolsRstCut => '대회용 약식 표기';

  @override
  String get toolsRstPhone => '음성 통신(음질 항목 없음)';

  @override
  String get toolsRstR1 => '알아들을 수 없음';

  @override
  String get toolsRstR2 => '겨우 알아들을 수 있으며 가끔 단어가 들림';

  @override
  String get toolsRstR3 => '상당히 어렵지만 알아들을 수 있음';

  @override
  String get toolsRstR4 => '거의 어려움 없이 알아들을 수 있음';

  @override
  String get toolsRstR5 => '완전히 알아들을 수 있음';

  @override
  String get toolsRstS1 => '미약하여 겨우 감지됨';

  @override
  String get toolsRstS2 => '매우 약함';

  @override
  String get toolsRstS3 => '약함';

  @override
  String get toolsRstS4 => '보통';

  @override
  String get toolsRstS5 => '비교적 양호함';

  @override
  String get toolsRstS6 => '양호함';

  @override
  String get toolsRstS7 => '비교적 강함';

  @override
  String get toolsRstS8 => '강함';

  @override
  String get toolsRstS9 => '매우 강함';

  @override
  String get toolsRstT1 => '매우 거칠고 폭이 넓은 미정류 교류음';

  @override
  String get toolsRstT2 => '매우 거칠고 날카로우며 폭이 넓은 교류음';

  @override
  String get toolsRstT3 => '거친 음, 정류되었으나 평활화되지 않음';

  @override
  String get toolsRstT4 => '거친 음이나 약간의 평활화 흔적이 있음';

  @override
  String get toolsRstT5 => '평활화되었으나 리플 변조가 심함';

  @override
  String get toolsRstT6 => '평활화되었으나 뚜렷한 리플이 있음';

  @override
  String get toolsRstT7 => '거의 순수한 음이나 약간의 리플이 있음';

  @override
  String get toolsRstT8 => '거의 완벽한 음으로 아주 약한 변조 흔적이 있음';

  @override
  String get toolsRstT9 => '완벽한 음으로 리플이 전혀 없음';

  @override
  String get toolsClockUtc => 'UTC';

  @override
  String get toolsClockLocal => '현지 시간';

  @override
  String get toolsClockNote => '로그와 QSL 카드에는 UTC를 사용합니다.';

  @override
  String get learnReceiveTitle => '수신';

  @override
  String get learnReviewTitle => '복습';

  @override
  String get learnListen => '재생 중';

  @override
  String get learnReady => '준비 완료';

  @override
  String get learnReplay => '다시 재생';

  @override
  String get learnAnswerHint => '들은 내용을 입력하세요';

  @override
  String get learnSubmit => '정답 확인';

  @override
  String get learnNext => '다음';

  @override
  String get learnFinish => '종료';

  @override
  String get learnDone => '완료';

  @override
  String get learnBackspace => '삭제';

  @override
  String get learnSpace => '공백';

  @override
  String get learnSent => '송신 내용';

  @override
  String get learnYourCopy => '받아쓴 내용';

  @override
  String get learnRoundPerfect => '모두 정확히 받아썼습니다!';

  @override
  String get learnSessionSummary => '연습 요약';

  @override
  String get learnLessonPassed => '강의 통과';

  @override
  String learnLessonNotPassed(String accuracy) {
    return '전체 정확도 $accuracy 미만';
  }

  @override
  String get learnReviewRecorded => '복습이 기록되었습니다';

  @override
  String get learnWeakChars => '더 연습할 문자';

  @override
  String get learnConfusions => '혼동한 문자';

  @override
  String get learnNoFeedbackWarning => '소리, 화면 깜박임과 진동이 모두 꺼져 있습니다. 대신 화면을 깜박입니다.';

  @override
  String get learnSendTitle => '송신';

  @override
  String get learnSendThis => '이 내용을 송신하세요';

  @override
  String get learnCopyFromMemory => '기억으로';

  @override
  String get learnHiddenTarget => '숨김 — 기억으로 송신하세요';

  @override
  String get learnDecoded => '해독 결과';

  @override
  String get learnWaitingForKey => '준비되면 송신을 시작하세요';

  @override
  String get learnRestart => '다시 시작';

  @override
  String get learnTryAnother => '다른 문제 풀기';

  @override
  String get learnKeyerStraight => '수동 전건';

  @override
  String get learnKeyerIambicA => '아이앰빅 A';

  @override
  String get learnKeyerIambicB => '아이앰빅 B';

  @override
  String get learnLegendStraight => '스페이스 키 = 전건';

  @override
  String get learnLegendPaddles => '왼쪽 Ctrl = 단점, 오른쪽 Ctrl = 장점';

  @override
  String get learnSendClean => '깔끔한 송신입니다. 고칠 부분이 없습니다.';

  @override
  String get learnSendIssues => '리듬 조언';

  @override
  String get learnYourSending => '해독된 내용';

  @override
  String get learnStraightKeyLabel => '전건';

  @override
  String get learnDitLabel => '단점';

  @override
  String get learnDahLabel => '장점';

  @override
  String get learnSettingsTitle => '훈련 설정';

  @override
  String get learnCharacterSpeed => '문자 속도';

  @override
  String get learnFarnsworth => 'Farnsworth 간격';

  @override
  String get learnFarnsworthHelp => '문자는 빠르게 유지하고 문자 사이 간격을 이 속도에 맞춰 늘립니다.';

  @override
  String get learnEffectiveSpeed => '실효 속도';

  @override
  String get learnTone => '음높이';

  @override
  String get learnPlaySample => '예시 재생';

  @override
  String get learnSessionLength => '연습 길이';

  @override
  String get learnFeedback => '피드백';

  @override
  String get learnSound => '소리';

  @override
  String get learnFlash => '화면 깜박임';

  @override
  String get learnHaptic => '진동';

  @override
  String get learnKeyer => '전건 모드';

  @override
  String get learnDailyGoal => '일일 목표';

  @override
  String get referenceReferenceTitle => '모스 부호 참고 자료';

  @override
  String get referenceTranslatorTitle => '변환기';

  @override
  String get referencePlay => '재생';

  @override
  String get referenceStop => '정지';

  @override
  String get referenceClear => '지우기';

  @override
  String get referenceClose => '닫기';

  @override
  String get referenceEmptyOutput => '—';

  @override
  String get referenceSearchHint => '문자, 절차 부호, Q 부호 검색…';

  @override
  String get referenceClearSearch => '검색 지우기';

  @override
  String get referenceNoResults => '검색과 일치하는 항목이 없습니다.';

  @override
  String get referenceSectionAlphabet => '글자와 숫자';

  @override
  String get referenceSectionPunctuation => '문장 부호';

  @override
  String get referenceSectionProsigns => '절차 부호';

  @override
  String get referenceSectionQCodes => 'Q 부호';

  @override
  String get referenceSectionAbbreviations => 'CW 약어';

  @override
  String get referenceSectionKoch => 'Koch 학습 순서';

  @override
  String get referenceAlphabetHint => '카드를 탭하면 소리를 들을 수 있습니다. 길게 누르면 암기법을 볼 수 있습니다.';

  @override
  String get referenceKochHint => 'Koch 방식으로 문자를 배우는 순서입니다(LCWO 순서). K와 M으로 시작하고 받아쓰기 정답률이 90%에 도달하면 문자를 하나 추가합니다.';

  @override
  String get referenceMnemonicTitle => '암기법';

  @override
  String get referenceMeaningLabel => '의미';

  @override
  String get referencePlaybackSettings => '재생 설정';

  @override
  String get referenceCharacterSpeed => '문자 속도';

  @override
  String get referenceFarnsworth => 'Farnsworth 간격';

  @override
  String get referenceFarnsworthHelp => '문자 속도는 유지하고 간격을 실효 속도에 맞춰 늘립니다.';

  @override
  String get referenceEffectiveSpeed => '실효 속도';

  @override
  String get referenceTone => '음높이';

  @override
  String get referenceModeTextToMorse => '텍스트 → 모스 부호';

  @override
  String get referenceModeMorseToText => '모스 부호 → 텍스트';

  @override
  String get referenceModeKey => '전건 송신';

  @override
  String get referenceTextInputLabel => '텍스트';

  @override
  String get referenceTextInputHint => '부호로 변환할 텍스트 입력…';

  @override
  String get referencePatternOutputLabel => '모스 부호';

  @override
  String get referenceCopyPattern => '부호 복사';

  @override
  String get referencePatternCopied => '부호를 복사했습니다';

  @override
  String get referencePatternInputLabel => '모스 부호';

  @override
  String get referencePatternInputHint => '.과 -를 입력하고 문자 사이는 공백, 단어 사이는 /로 구분하세요';

  @override
  String get referenceTextOutputLabel => '텍스트';

  @override
  String get referenceCopyText => '텍스트 복사';

  @override
  String get referenceTextCopied => '텍스트를 복사했습니다';

  @override
  String get referenceUnknownPatternHelp => '대응하는 문자가 없는 부호는 <pattern>으로 표시됩니다.';

  @override
  String get referenceKeypadDit => '단점';

  @override
  String get referenceKeypadDah => '장점';

  @override
  String get referenceKeypadCharGap => '문자 간격';

  @override
  String get referenceKeypadWordGap => '단어 간격';

  @override
  String get referenceKeypadBackspace => '백스페이스';

  @override
  String get referenceKeyHint => '전건을 길게 눌러 송신하세요. 키보드에서는 스페이스 키를 길게 누르세요.';

  @override
  String get referenceKeyLabel => '전건';

  @override
  String get referenceKeyDecodedLabel => '해독 결과';

  @override
  String get referenceKeyPendingLabel => '송신 중';

  @override
  String get statsTitle => '통계';

  @override
  String get statsLoading => '통계 불러오는 중…';

  @override
  String get statsLoadFailed => '학습 진도를 불러올 수 없습니다. 아래로 당기거나 다시 열어 재시도하세요.';

  @override
  String get statsRetry => '다시 시도';

  @override
  String get statsEmptyTitle => '아직 연습 기록이 없습니다';

  @override
  String get statsEmptyBody => '첫 수신 또는 송신 연습을 마치면 정답률 추이, 문자별 숙련도와 연습 달력이 여기에 표시됩니다.';

  @override
  String get statsEmptyCallToAction => '학습으로 이동';

  @override
  String get statsOverviewTitle => '개요';

  @override
  String get statsTileLesson => 'Koch 강의';

  @override
  String get statsTileAccuracy => '정답률';

  @override
  String get statsNoData => '--';

  @override
  String get statsTilePractice => '보관된 연습 시간';

  @override
  String get statsTileStreak => '연속 일수';

  @override
  String get statsTileDailyGoal => '일일 목표';

  @override
  String get statsGoalMet => '오늘 달성';

  @override
  String get statsSummaryTitle => '내 통계';

  @override
  String get statsSummaryOpen => '통계 보기';

  @override
  String get statsTrendTitle => '정답률 추이';

  @override
  String get statsTrendHint => '데이터 점을 탭하면 해당 연습을 확인할 수 있습니다.';

  @override
  String get statsSeriesReceive => '수신';

  @override
  String get statsSeriesSend => '송신';

  @override
  String get statsAxisSessions => '연습';

  @override
  String get statsCharsTitle => '문자';

  @override
  String get statsCharsSubtitle => 'Koch 순서입니다. 작은 숫자는 시도 횟수입니다. 문자를 누르면 자세히 볼 수 있습니다.';

  @override
  String get statsCharsNotStarted => '아직 연습하지 않았습니다';

  @override
  String get statsNotInCourse => 'Koch 과정에 포함되지 않습니다';

  @override
  String get statsSrsTitle => '간격 반복 학습';

  @override
  String get statsSrsNotTracked => '아직 예정되지 않았습니다';

  @override
  String get statsSrsDueNow => '지금 복습';

  @override
  String get statsConfusionsTitle => '자주 혼동하는 문자';

  @override
  String get statsConfusionsNone => '혼동 기록이 없습니다';

  @override
  String get statsConfusionMissed => '놓침';

  @override
  String get statsBucketLegendTitle => '정답률';

  @override
  String get statsBucketNone => '없음';

  @override
  String get statsBucketWeak => '< 70%';

  @override
  String get statsBucketFair => '70-89%';

  @override
  String get statsBucketGood => '90-97%';

  @override
  String get statsBucketStrong => '>= 98%';

  @override
  String get statsHeatmapTitle => '혼동 행렬';

  @override
  String get statsHeatmapSubtitle => '행은 송신된 문자, 열은 응답한 문자입니다. 색이 진할수록 횟수가 많습니다.';

  @override
  String get statsHeatmapEmpty => '아직 혼동 기록이 없습니다. 틀린 응답이 여기에 표시됩니다.';

  @override
  String get statsHeatmapLegendLow => '적음';

  @override
  String get statsHeatmapLegendHigh => '많음';

  @override
  String get statsHeatmapAxisTarget => '송신 문자';

  @override
  String get statsHeatmapAxisAnswered => '응답 문자';

  @override
  String get statsCalendarTitle => '연습 달력';

  @override
  String get statsCalendarSubtitle => '최근 12주';

  @override
  String get statsCalendarLegendLess => '적음';

  @override
  String get statsCalendarLegendMore => '많음';

  @override
  String get statsStreakExplanation => '하루에 한 번 이상 연습한 날이 연속으로 이어지면 연속 일수로 계산합니다. 하루를 통째로 쉬면 초기화됩니다. 하루에 두 번 연습해도 하루로 계산합니다.';

  @override
  String get learnStatistics => '통계';

  @override
  String get listenTitle => '듣기';

  @override
  String get listenStart => '시작';

  @override
  String get listenStop => '정지';

  @override
  String get listenStarting => '마이크 시작 중…';

  @override
  String get listenClear => '텍스트 지우기';

  @override
  String get listenCopy => '텍스트 복사';

  @override
  String get listenCopied => '해독된 텍스트를 복사했습니다';

  @override
  String get listenSettings => '듣기 설정';

  @override
  String get listenDecoded => '해독 결과';

  @override
  String get listenEmptyHint => '마이크를 모스 부호 소리 쪽으로 향하게 하세요. 해독된 텍스트가 여기에 표시됩니다.';

  @override
  String get listenIdleHint => '「시작」을 탭하여 모스 부호 소리를 들어 보세요.';

  @override
  String get listenPending => '수신 중';

  @override
  String get listenSpeed => '추정 속도';

  @override
  String get listenSpeedUnknown => '-- WPM';

  @override
  String get listenLevel => '신호';

  @override
  String get listenToneOn => '소리 감지';

  @override
  String get listenTone => '음 주파수';

  @override
  String get listenToneLocked => '주파수 고정';

  @override
  String get listenToneSearching => '탐색 중';

  @override
  String get listenToneManual => '수동';

  @override
  String get listenAutoTune => '자동 동조';

  @override
  String get listenAutoTuneHelp => '400–1000 Hz 범위에서 가장 강한 음을 추적합니다. 슬라이더를 움직이면 수동으로 동조할 수 있습니다.';

  @override
  String get listenRetune => '자동';

  @override
  String get listenBlockSize => '분석 블록';

  @override
  String get listenBlockSizeHelp => '블록이 작을수록 단점과 장점의 경계를 정확히 찾지만 잡음에 더 민감해집니다. 256샘플(5.3 ms)은 5–40 WPM에 적합합니다.';

  @override
  String get listenMinElement => '최소 부호 요소 길이';

  @override
  String get listenMinElementHelp => '이 길이보다 짧은 음과 간격은 잡음이나 순간 끊김으로 보고 무시합니다.';

  @override
  String get listenPermissionDenied => '마이크 접근이 거부되었습니다. 시스템 설정에서 허용한 후 다시 시도하세요.';

  @override
  String get listenPermissionRetry => '다시 시도';

  @override
  String get listenStartFailed => '마이크를 시작할 수 없습니다.';

  @override
  String get listenNoInput => '마이크를 찾을 수 없습니다. 연결한 후 다시 시도하세요.';

  @override
  String get listenStreamFailed => '마이크가 예기치 않게 중지되었습니다. 다시 시도하세요.';

  @override
  String listenWpmValue(int wpm) {
    return '$wpm WPM';
  }

  @override
  String listenHzValue(int hz) {
    return '$hz Hz';
  }

  @override
  String listenBlockSamples(int samples, String ms) {
    return '$samples샘플($ms ms)';
  }

  @override
  String listenMsValue(int ms) {
    return '$ms ms';
  }

  @override
  String get listenStoppedInBackground => '앱이 백그라운드로 이동하여 듣기를 중지했습니다.';

  @override
  String get learnWpmUnknown => '-- WPM';

  @override
  String get learnTipDitTooLongTitle => '단점이 너무 깁니다';

  @override
  String get learnTipDahTooShortTitle => '장점이 너무 짧습니다';

  @override
  String get learnTipIntraGapTooLongTitle => '부호 요소 간격이 너무 넓습니다';

  @override
  String get learnTipCharGapTooShortTitle => '문자 간격이 너무 좁습니다';

  @override
  String get learnTipWordGapTooShortTitle => '단어 간격이 너무 좁습니다';

  @override
  String get learnTipSpeedUnsteadyTitle => '속도가 일정하지 않습니다';

  @override
  String get learnSeverityMinor => '경미';

  @override
  String get learnSeverityModerate => '뚜렷함';

  @override
  String get learnSeveritySevere => '심함';

  @override
  String learnNewestCharIs(String char) {
    return '이번 강의의 새 문자: $char';
  }

  @override
  String learnCharNewSemantics(String char) {
    return '$char, 새 문자';
  }

  @override
  String learnPendingPattern(String pattern) {
    return '송신 중: $pattern';
  }

  @override
  String learnIssueHeadline(String title, String severity) {
    return '$title($severity)';
  }

  @override
  String learnRatioTimes(String ratio) {
    return '$ratio배';
  }

  @override
  String learnTipDitTooLong(String ratio) {
    return '단점이 너무 깁니다(단점 길이의 약 $ratio). \'다아\'가 아니라 \'딧\'처럼 짧게 내세요. 단점은 길게 누르지 않고 가볍게 톡 누릅니다.';
  }

  @override
  String learnTipDahTooShort(String ratio) {
    return '장점이 너무 짧습니다(단점 길이의 약 $ratio, 목표는 3배). 단점 세 개 길이만큼 누르세요.';
  }

  @override
  String learnTipIntraGapTooLong(String ratio) {
    return '문자 안의 간격이 너무 넓습니다(단점 길이의 약 $ratio). 한 문자의 부호 요소를 촘촘하게 이어 송신하세요.';
  }

  @override
  String learnTipCharGapTooShort(String ratio) {
    return '문자들이 붙어 있습니다(간격이 단점 길이의 약 $ratio, 목표는 3배). 문자마다 뚜렷한 쉼을 두세요.';
  }

  @override
  String learnTipWordGapTooShort(String ratio) {
    return '단어들이 너무 가깝습니다(간격이 단점 길이의 약 $ratio, 목표는 7배). 단어 사이에는 긴 쉼을 두세요.';
  }

  @override
  String learnTipSpeedUnsteady(int percent) {
    return '속도가 흔들립니다(변동 $percent%). 일정한 박자를 정하고 한 줄 내내 유지하세요.';
  }

  @override
  String learnIssueDetailDitTooLong(int offending, int total, String ratio) {
    return '단점 $total개 중 $offending개가 너무 깁니다(평균: 단점 길이의 $ratio)';
  }

  @override
  String learnIssueDetailDahTooShort(int offending, int total, String ratio) {
    return '장점 $total개 중 $offending개가 너무 짧습니다(평균: 단점 길이의 $ratio)';
  }

  @override
  String learnIssueDetailIntraGapTooLong(int offending, int total, String ratio) {
    return '문자 안 간격 $total개 중 $offending개가 너무 깁니다(평균: 단점 길이의 $ratio)';
  }

  @override
  String learnIssueDetailCharGapTooShort(int offending, int total, String ratio) {
    return '문자 간격 $total개 중 $offending개가 너무 짧습니다(평균: 단점 길이의 $ratio)';
  }

  @override
  String learnIssueDetailWordGapTooShort(int offending, int total, String ratio) {
    return '단어 간격 $total개 중 $offending개가 너무 짧습니다(평균: 단점 길이의 $ratio)';
  }

  @override
  String learnIssueDetailSpeedUnsteady(String cv) {
    return '송신 속도가 일정하지 않습니다(변동 계수 $cv)';
  }

  @override
  String statsAccuracyDetail(String allTime) {
    return '최근 7일 / 보관된 기록 $allTime';
  }

  @override
  String statsDurationHoursMinutes(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String statsDurationMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String statsDurationSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String desktopTrayShow(String app) {
    return '$app 표시';
  }

  @override
  String desktopTrayHide(String app) {
    return '$app 숨기기';
  }

  @override
  String get desktopTraySoundOn => '소리 켜짐';

  @override
  String get desktopTraySoundOff => '소리 꺼짐';

  @override
  String desktopTrayQuit(String app) {
    return '$app 종료';
  }

  @override
  String get listenStateOn => '켜짐';

  @override
  String get listenStateOff => '꺼짐';

  @override
  String referenceTelegraphCodes(String codes) {
    return '중국어 전신 부호: $codes';
  }

  @override
  String get referenceTelegraphMainland => '중국 본토(1983)';

  @override
  String get referenceTelegraphTaiwan => '대만 / 홍콩';

  @override
  String get referenceTelegraphNone => '이 부호표에 없음';

  @override
  String get appearanceTitle => '화면 모양';

  @override
  String get appearanceStyles => '인터페이스 스타일';

  @override
  String get appearanceChoose => '스타일을 선택하고 미리 본 후 적용하세요';

  @override
  String get appearanceMode => '밝기';

  @override
  String get appearancePreview => '미리 보기';

  @override
  String get appearanceApply => '스타일 적용';

  @override
  String get appearanceRestore => '기본값 복원';

  @override
  String get appearanceApplied => '화면 모양을 저장했습니다';

  @override
  String get appearanceSaveFailed => '화면 모양을 저장할 수 없습니다. 다시 시도하세요.';

  @override
  String get appearanceClassic => '황동 핸드북';

  @override
  String get appearanceWhite => '미니멀 화이트';

  @override
  String get appearanceRadio => '밤의 무선국';

  @override
  String get appearanceCartoon => '산뜻한 만화';

  @override
  String get appearanceLight => '밝게';

  @override
  String get appearanceDark => '어둡게';

  @override
  String learnShowAllChars(int count) {
    return '문자 $count개 모두 보기';
  }

  @override
  String get learnShowFewerChars => '문자 접기';

  @override
  String get learnLeaveDrillTitle => '이 세션을 나가시겠습니까?';

  @override
  String get learnLeaveDrillBody => '이 세션에서 진행한 라운드는 저장되지 않습니다.';

  @override
  String get learnLeaveDrillConfirm => '나가기';

  @override
  String get learnReplayAssistedNote => '다시 들음: 연습으로는 집계되지만 레슨 해제나 복습 갱신에는 반영되지 않습니다.';

  @override
  String get learnRoundInterrupted => '앱이 백그라운드로 전환되어 재생이 멈췄습니다. \"다시 재생\"을 눌러 이번 라운드를 다시 들으세요. 도움으로 계산되지 않습니다.';

  @override
  String get learnPlanTitle => '오늘의 계획';

  @override
  String learnPlanSummary(int minutes, int done, int total) {
    return '약 $minutes분 · $total단계 중 $done단계 완료';
  }

  @override
  String get learnPlanBudget => '계획 길이';

  @override
  String learnPlanBudgetMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String get learnPlanStart => '계획 시작';

  @override
  String get learnPlanContinue => '계획 계속';

  @override
  String get learnPlanStepReview => '복습할 문자';

  @override
  String get learnPlanStepFocus => '집중 연습';

  @override
  String learnPlanStepCourse(int lesson) {
    return '레슨 $lesson';
  }

  @override
  String get learnPlanStepSend => '송신 연습';

  @override
  String learnPlanReasonDueReview(String symbols) {
    return '복습 차례: $symbols';
  }

  @override
  String learnPlanReasonConfusions(String symbols) {
    return '자주 헷갈림: $symbols';
  }

  @override
  String learnPlanReasonWeak(String symbols) {
    return '정확도 90% 미만: $symbols';
  }

  @override
  String learnPlanReasonChallenge(int count) {
    return '$count자: 다음 레슨을 열 수 있음';
  }

  @override
  String learnPlanReasonExtended(int count) {
    return '다음 레슨을 열 수 있도록 $count자로 늘렸습니다';
  }

  @override
  String get learnPlanReasonConsolidate => '짧은 연습: 이번 레슨을 다지며 다음 레슨은 열리지 않습니다';

  @override
  String learnPlanReasonOutdated(int lesson) {
    return '코스가 진행됨: 레슨 $lesson을 연습하지만 해제하지 않습니다';
  }

  @override
  String learnPlanReasonSend(int count) {
    return '짧은 목표 $count개 송신';
  }

  @override
  String learnPlanStepDonePercent(int percent) {
    return '완료 · $percent%';
  }

  @override
  String get learnPlanStepDone => '완료';

  @override
  String learnPlanSendProgress(int done, int total) {
    return '$total개 중 $done개 송신';
  }

  @override
  String get learnPlanStale => '레슨 또는 속도가 바뀌었습니다. 시작하지 않은 단계를 갱신할까요?';

  @override
  String get learnPlanUpdate => '단계 갱신';

  @override
  String get learnPlanComplete => '오늘 계획 완료';

  @override
  String learnPlanNeedsWork(String symbols) {
    return '더 연습할 문자: $symbols';
  }

  @override
  String get learnPlanAllGood => '이 계획에 기록된 수신 결과에는 취약한 문자가 없습니다.';

  @override
  String get learnPlanTomorrow => '내일 새 계획이 만들어집니다. 자유 연습은 언제든 가능합니다.';

  @override
  String learnPlanEarlier(int done, int total) {
    return '이전 계획은 $total단계 중 $done단계에서 멈췄으며 오늘에는 반영되지 않습니다.';
  }

  @override
  String learnSpeedAdviceRaise(int wpm) {
    return '유효 속도 $wpm WPM으로 올릴 준비가 되었습니다';
  }

  @override
  String learnSpeedAdviceRaiseBoth(int wpm) {
    return '$wpm WPM으로 올릴 준비가 되었습니다';
  }

  @override
  String learnSpeedAdviceLower(int wpm) {
    return '이 속도에서는 수신이 어렵습니다. 유효 속도 $wpm WPM 또는 집중 연습을 해 보세요.';
  }

  @override
  String learnSpeedAdviceBody(int count, int percent) {
    return '최근 보조 없는 연습 $count회($percent%) 기준입니다. 적용하기 전에는 아무것도 바뀌지 않습니다.';
  }

  @override
  String get learnSpeedAdviceApply => '적용';

  @override
  String get learnSpeedAdviceDismiss => '나중에';

  @override
  String get learnSpeedAdviceInsufficient => '속도 조언에는 현재 속도에서 50자 이상의 보조 없는 연습 3회가 필요합니다.';

  @override
  String get learnQsoAction => 'QSO 시뮬레이터';

  @override
  String learnQsoLocked(int lesson) {
    return '레슨 $lesson부터';
  }

  @override
  String get learnQsoTitle => 'QSO 시뮬레이터';

  @override
  String get learnQsoRespond => 'CQ에 응답';

  @override
  String get learnQsoRespondHint => '한 국이 CQ를 냅니다. 응답하고 리포트를 교환하세요.';

  @override
  String get learnQsoCall => 'CQ 내기';

  @override
  String get learnQsoCallHint => 'CQ를 내면 한 국이 응답합니다.';

  @override
  String get learnQsoYourCall => '내 호출부호';

  @override
  String get learnQsoYourName => '내 이름';

  @override
  String get learnQsoYourQth => '내 QTH';

  @override
  String get learnQsoInvalidCall => 'BD1XYZ 같은 호출부호를 입력하세요';

  @override
  String get learnQsoInvalidWord => '한 단어, A–Z 문자만';

  @override
  String get learnQsoOffline => '이 기기에서만 동작하며 아무것도 전송하지 않습니다.';

  @override
  String get learnQsoStart => 'QSO 시작';

  @override
  String get learnQsoResume => '중단된 QSO 이어하기';

  @override
  String get learnQsoStageCallCq => '내 호출부호로 CQ 내기';

  @override
  String get learnQsoStageCallConfirm => '응답: 상대 부호, DE, 내 부호';

  @override
  String get learnQsoStageExchange => '리포트, 이름, QTH 보내기';

  @override
  String get learnQsoStageConfirmInfo => '상대 정보 확인';

  @override
  String get learnQsoStageClosing => '73과 <SK>로 마무리';

  @override
  String get learnQsoStageDone => 'QSO 완료';

  @override
  String learnQsoSpeed(int wpm) {
    return '상대는 유효 $wpm WPM으로 송신';
  }

  @override
  String learnQsoRemote(String call) {
    return '$call 송신';
  }

  @override
  String get learnQsoRemoteHidden => '귀로 받아 적으세요. 텍스트는 숨겨져 있습니다.';

  @override
  String get learnQsoShowText => '텍스트 보기(도움)';

  @override
  String get learnQsoListen => '듣기';

  @override
  String get learnQsoAccepted => '통과';

  @override
  String get learnQsoRejected => '통과하지 못함';

  @override
  String get learnQsoRemoteSending => '상대 국이 송신 중…';

  @override
  String get learnQsoYourTurn => '내 차례: 응답을 키잉한 뒤 보내기를 누르세요.';

  @override
  String get learnQsoDecoded => '내 송신 내용';

  @override
  String get learnQsoNothingKeyed => '아직 키잉하지 않음';

  @override
  String get learnQsoPlayAgain => '반복 요청(AGN)';

  @override
  String get learnQsoSlower => '속도 낮춤 요청(QRS)';

  @override
  String get learnQsoHint => '힌트';

  @override
  String learnQsoHintLabel(String example) {
    return '예: $example';
  }

  @override
  String get learnQsoPause => '일시정지';

  @override
  String get learnQsoSend => '보내기';

  @override
  String get learnQsoClear => '지우기';

  @override
  String get learnQsoIssueEmpty => '키잉한 내용이 없습니다.';

  @override
  String get learnQsoIssueMissingCq => 'CQ로 시작하세요.';

  @override
  String get learnQsoIssueMissingDe => '호출부호 사이에 DE를 넣으세요.';

  @override
  String get learnQsoIssueWrongLocalCall => '내 호출부호가 없거나 틀렸습니다.';

  @override
  String get learnQsoIssueWrongRemoteCall => '상대 국의 호출부호가 틀렸습니다.';

  @override
  String get learnQsoIssueReversedCalls => '순서가 반대입니다: 상대, DE, 내 부호 순입니다.';

  @override
  String get learnQsoIssueMissingEnding => 'K 또는 KN으로 끝내세요.';

  @override
  String get learnQsoIssueMissingRst => '리포트를 주세요. 예: UR RST 599';

  @override
  String get learnQsoIssueInvalidRst => 'RST 범위를 벗어났습니다(R 1–5, S 1–9, T 1–9).';

  @override
  String get learnQsoIssueMissingName => 'NAME과 이름을 보내세요.';

  @override
  String get learnQsoIssueWrongName => '이번 QSO의 내 이름이 아닙니다.';

  @override
  String get learnQsoIssueMissingQth => 'QTH와 위치를 보내세요.';

  @override
  String get learnQsoIssueWrongQth => '이번 QSO의 내 QTH가 아닙니다.';

  @override
  String get learnQsoIssueMissingAck => 'R 또는 QSL로 확인하세요.';

  @override
  String get learnQsoIssueWrongRemoteName => '상대 운용자 이름을 확인하세요.';

  @override
  String get learnQsoIssueMissing73 => '73을 넣으세요.';

  @override
  String get learnQsoIssueMissingSk => '<SK>로 교신을 끝내세요.';

  @override
  String learnQsoSummaryFields(int count, int total) {
    return '한 번에 통과: $total단계 중 $count';
  }

  @override
  String learnQsoSummaryRepeats(int count) {
    return '상대 송신 다시 듣기 횟수: $count';
  }

  @override
  String learnQsoSummaryHints(int count) {
    return '힌트 또는 원문 보기 횟수: $count';
  }

  @override
  String learnQsoSummaryRhythm(int wpm) {
    return '내 송신: 약 $wpm WPM';
  }

  @override
  String get learnQsoSummaryNote => 'QSO 결과는 수신 정확도와 따로 집계되며 레슨을 열지 않습니다.';

  @override
  String get learnTipDahTooLongTitle => '장점이 너무 김';

  @override
  String learnTipDahTooLong(String ratio) {
    return '장점이 깁니다(단점의 약 $ratio, 목표는 3배). 단점 세 개 길이가 지나면 떼세요.';
  }

  @override
  String learnIssueDetailDahTooLong(int offending, int total, String ratio) {
    return '장점 $total개 중 $offending개가 너무 김(평균 $ratio 단점)';
  }

  @override
  String get learnRhythmTitle => '리듬';

  @override
  String get learnRhythmMine => '내 리듬';

  @override
  String get learnRhythmStandard => '표준 리듬(목표 속도)';

  @override
  String learnRhythmNormalizedNote(int ms) {
    return '문제는 내 단점 길이($ms ms)를 기준으로 판단하므로 느려도 고르면 괜찮습니다. 표준 줄은 목표 속도입니다.';
  }

  @override
  String get learnRhythmNotLocated => '키잉을 문자 단위로 맞추지 못했습니다. 목표 전체를 연습하세요.';

  @override
  String get learnRhythmPlayMine => '내 것 재생';

  @override
  String get learnRhythmPlayStandard => '표준 재생';

  @override
  String learnRhythmPracticePart(int count) {
    return '이것 연습($count회)';
  }

  @override
  String get learnRhythmPracticeWhole => '목표 전체 연습';

  @override
  String get learnRhythmSymbolOk => '좋음';

  @override
  String get learnRhythmZoomIn => '확대';

  @override
  String get learnRhythmZoomOut => '축소';

  @override
  String get workbenchTitle => '녹음 작업대';

  @override
  String get workbenchOpen => '녹음';

  @override
  String get workbenchImport => '녹음 가져오기';

  @override
  String get workbenchEmpty => 'WAV 녹음을 가져와 반복 재생, 해독, 직접 받아 적기를 할 수 있습니다. 마이크는 필요 없습니다.';

  @override
  String get workbenchFormats => 'WAV, 16비트 PCM, 모노 또는 스테레오, 8/16/44.1/48 kHz, 최대 50MB·20분.';

  @override
  String get workbenchBackupNote => '다시 가져올 수 있도록 처음 선택한 WAV 원본 파일을 보관하세요. 학습 데이터를 지우면 앱 내 녹음 복사본과 저장한 구간이 삭제됩니다. 앱을 제거해도 삭제될 수 있습니다.';

  @override
  String workbenchInfo(String rate, String channels, String duration) {
    return '$rate kHz · $channels · $duration';
  }

  @override
  String get workbenchMono => '모노';

  @override
  String get workbenchStereo => '스테레오';

  @override
  String get workbenchErrorNotWav => 'WAV 파일이 아닙니다.';

  @override
  String get workbenchErrorFormat => '현재는 16비트 PCM WAV만 지원합니다(MP3, AAC, 부동소수점 WAV 불가).';

  @override
  String get workbenchErrorChannels => '모노 또는 스테레오 녹음만 지원합니다.';

  @override
  String get workbenchErrorRate => '지원하지 않는 샘플레이트입니다. 8, 16, 44.1, 48kHz를 사용하세요.';

  @override
  String get workbenchErrorDamaged => '파일이 손상되었거나 불완전합니다.';

  @override
  String get workbenchErrorTooLarge => '파일이 50MB를 넘습니다.';

  @override
  String get workbenchErrorTooLong => '녹음이 20분을 넘습니다.';

  @override
  String get workbenchErrorIo => '파일을 읽을 수 없습니다.';

  @override
  String get workbenchErrorMissing => '녹음 파일이 없습니다.';

  @override
  String get workbenchStart => '시작(초)';

  @override
  String get workbenchEnd => '끝(초)';

  @override
  String get workbenchSelectAll => '전체 선택';

  @override
  String get workbenchPlay => '선택 구간 재생';

  @override
  String get workbenchStop => '정지';

  @override
  String get workbenchLoop => '반복';

  @override
  String get workbenchPlayLimit => '긴 구간은 처음 5분만 재생합니다.';

  @override
  String get workbenchAutoTune => '톤 자동 찾기';

  @override
  String workbenchManualTone(int hz) {
    return '톤: $hz Hz';
  }

  @override
  String get workbenchDecode => '선택 구간 해독';

  @override
  String get workbenchCancel => '취소';

  @override
  String workbenchDecoding(int percent) {
    return '해독 중… $percent%';
  }

  @override
  String workbenchResultStats(int hz, int wpm) {
    return '톤 ${hz}Hz · 약 $wpm WPM';
  }

  @override
  String get workbenchToneNotLocked => '안정된 톤을 찾지 못했습니다. 수동 조정을 해 보세요.';

  @override
  String get workbenchNoText => '이 구간에서 해독된 내용이 없습니다.';

  @override
  String workbenchUnknown(String patterns) {
    return '알 수 없는 패턴: $patterns';
  }

  @override
  String get workbenchEdgeCut => '구간 가장자리의 문자가 잘려 틀릴 수 있습니다.';

  @override
  String get workbenchToneNote => '톤 고정은 신뢰도가 아닙니다. 귀로 텍스트를 확인하세요.';

  @override
  String get workbenchModeDecoder => '디코더';

  @override
  String get workbenchModeCopy => '직접 받아 적기';

  @override
  String get workbenchDecoderHidden => '받아 적는 동안 디코더 텍스트는 숨겨집니다.';

  @override
  String get workbenchShowDecoder => '해독 텍스트 보기(보조)';

  @override
  String get workbenchReference => '기준 텍스트(선택)';

  @override
  String get workbenchReferenceHelp => '보낸 텍스트를 붙여 넣으세요. 없으면 디코더 출력과 비교합니다.';

  @override
  String get workbenchAgainstDecoder => '디코더 출력과 비교했으며, 출력 자체가 틀릴 수 있습니다.';

  @override
  String get workbenchSave => '구간 저장';

  @override
  String get workbenchSaveTitle => '제목';

  @override
  String get workbenchSaveNote => '메모';

  @override
  String get workbenchSaved => '구간을 저장했습니다';

  @override
  String get workbenchSaveFailed => '구간을 저장할 수 없습니다.';

  @override
  String get workbenchLibrary => '저장한 구간';

  @override
  String get workbenchLibraryEmpty => '아직 저장한 구간이 없습니다.';

  @override
  String get workbenchMissing => '녹음 파일이 없습니다. 다시 선택하거나 항목을 삭제하세요.';

  @override
  String get workbenchRelink => '파일 다시 선택';

  @override
  String get workbenchDelete => '삭제';

  @override
  String get materialsTitle => '내 자료';

  @override
  String get materialsNew => '새 자료';

  @override
  String get materialsEdit => '편집';

  @override
  String get materialsSave => '저장';

  @override
  String get materialsSaveFailed => '자료를 저장하지 못했습니다.';

  @override
  String get materialsTitleField => '제목';

  @override
  String get materialsTagsField => '태그';

  @override
  String get materialsTagsHelper => '태그는 쉼표로 구분하세요';

  @override
  String get materialsTextField => '텍스트';

  @override
  String get materialsListField => '한 줄에 한 항목';

  @override
  String get materialsKindText => '텍스트';

  @override
  String get materialsKindWords => '단어 목록';

  @override
  String get materialsKindCallsigns => '호출부호';

  @override
  String get materialsPreview => '미리 보기';

  @override
  String materialsPreviewCounts(int items, int symbols, int prosigns) {
    return '$items개 항목 · $symbols자 · 절차 신호 $prosigns개';
  }

  @override
  String materialsPreviewUnsupported(String chars) {
    return '모스 부호가 없어 연습에서 제외: $chars';
  }

  @override
  String materialsPreviewDuplicates(int count) {
    return '중복 항목 $count개는 한 번만 유지';
  }

  @override
  String get materialsProblemEmpty => '먼저 텍스트를 입력하세요.';

  @override
  String get materialsProblemTooLarge => '너무 큽니다. 자료는 1 MiB까지입니다.';

  @override
  String materialsProblemTooManyEntries(int count) {
    return '항목이 너무 많습니다(최대 $count).';
  }

  @override
  String materialsProblemEntryTooLong(int count) {
    return '너무 긴 항목이 있습니다(항목당 $count자까지).';
  }

  @override
  String get materialsProblemNothingTrainable => '모스 부호로 표현할 수 있는 문자, 숫자 또는 절차 부호를 하나 이상 입력하세요. 한자 연습은 학습 → 추가 연습 → 중국 전신 부호에서 할 수 있습니다.';

  @override
  String get materialsSearch => '자료 검색';

  @override
  String get materialsFavoritesOnly => '즐겨찾기';

  @override
  String get materialsFavorite => '즐겨찾기에 추가';

  @override
  String get materialsUnfavorite => '즐겨찾기에서 제거';

  @override
  String get materialsEmpty => '아직 자료가 없습니다. 텍스트, 단어 목록이나 호출 부호를 추가하세요.';

  @override
  String materialsItems(int count) {
    return '$count개 항목';
  }

  @override
  String get materialsActions => '자료 작업';

  @override
  String get materialsPractise => '연습';

  @override
  String get materialsDelete => '삭제';

  @override
  String get materialsDeleteTitle => '자료를 삭제할까요?';

  @override
  String materialsDeleteBody(String title) {
    return '‘$title’을(를) 이 기기에서 삭제합니다. 연습 기록은 남습니다.';
  }

  @override
  String get materialsImport => 'TXT 또는 JSON 가져오기';

  @override
  String get materialsImportDialogTitle => '자료 파일 선택';

  @override
  String get materialsSaveDialogTitle => '자료 저장';

  @override
  String get materialsImportFailed => '가져오지 못했습니다. 보관함은 바뀌지 않았습니다. TXT 또는 JSON 가져오기를 열고 파일을 다시 선택하세요.';

  @override
  String get materialsImportNotUtf8 => 'UTF-8 텍스트만 가져올 수 있습니다. TXT 또는 MorseCQ 자료 JSON을 UTF-8로 저장한 뒤 다시 선택하세요.';

  @override
  String get materialsImportInvalid => '올바른 MorseCQ 자료 JSON이 아닙니다. 아무것도 가져오지 않았습니다. MorseCQ에서 내보낸 JSON을 선택해 다시 시도하세요.';

  @override
  String materialsImported(int count) {
    return '자료 $count개를 가져왔습니다.';
  }

  @override
  String get materialsDuplicateTitle => '일부 자료가 이미 있습니다';

  @override
  String get materialsDuplicateOverwrite => '바꾸기';

  @override
  String get materialsDuplicateKeepCopy => '둘 다 유지(사본으로)';

  @override
  String get materialsDuplicateSkip => '건너뛰기';

  @override
  String get materialsExportJson => '표시된 자료를 JSON으로 내보내기';

  @override
  String materialsExported(int count) {
    return '자료 $count개를 내보냈습니다.';
  }

  @override
  String get materialsExportFailed => '내보내지 못했습니다. 같은 내보내기 작업을 다시 선택해 시도하세요.';

  @override
  String get materialsExportWav => '오디오 내보내기(WAV)';

  @override
  String materialsWavCharSpeed(int wpm) {
    return '문자 속도: $wpm WPM';
  }

  @override
  String materialsWavEffSpeed(int wpm) {
    return '유효 속도: $wpm WPM';
  }

  @override
  String materialsWavTone(int hz) {
    return '톤: $hz Hz';
  }

  @override
  String get materialsWavWithAnswer => '정답 텍스트 포함(.txt)';

  @override
  String get materialsWavFormat => '16비트 모노 WAV, 48kHz.';

  @override
  String materialsWavParts(int count) {
    return '10분이 넘어 파일 $count개로 내보냅니다.';
  }

  @override
  String materialsWavExported(int count) {
    return '오디오 파일 $count개를 저장했습니다.';
  }

  @override
  String get materialsPracticeMode => '연습 범위';

  @override
  String get materialsPracticeLearned => '배운 문자만';

  @override
  String materialsPracticeLearnedPartial(int count) {
    return '배운 문자만(아직 배우지 않은 문자가 있어 $count개 항목 제외)';
  }

  @override
  String get materialsPracticeAll => '모든 모스 문자';

  @override
  String get materialsPracticeNothing => '이 모드에서 연습할 항목이 없습니다.';

  @override
  String get guestClearConfirm => '삭제';

  @override
  String get placementTitle => '내 수준 확인';

  @override
  String get placementCheckLevel => '현재 수준 확인';

  @override
  String get placementKeepCurrent => '현재 레슨 유지';

  @override
  String get placementFromZero => '소개 건너뛰기: 레슨 1 도전';

  @override
  String get placementOfferTitle => '모스가 처음인가요, 이미 받아 적을 수 있나요?';

  @override
  String get placementOfferBody => '짧은 확인으로 시작 위치를 제안할 수 있습니다. 선택 사항이며 고르기 전에는 아무것도 바뀌지 않습니다.';

  @override
  String get placementIntro => '약 3~5분, 5단계로 받아 적습니다. 속도를 높여 가며 코흐 순서 문자 묶음, 마지막에 짧은 단어. 적은 표본에 따른 대략적 안내이며 인증이 아닙니다. 언제든 멈출 수 있습니다.';

  @override
  String get placementStart => '시작';

  @override
  String get placementSkip => '건너뛰기';

  @override
  String get placementStop => '중지';

  @override
  String placementTierProgress(int step, int total, int wpm) {
    return '$total단계 중 $step · 유효 $wpm WPM';
  }

  @override
  String get placementTierPassed => '잘 받아 적었습니다. 다음 단계는 더 빠릅니다.';

  @override
  String get placementTierStopped => '이 단계가 90% 미만이라 확인을 마칩니다.';

  @override
  String get placementNextTier => '다음 단계';

  @override
  String placementSuggestion(int lesson) {
    return '추천 시작: 레슨 $lesson';
  }

  @override
  String placementVerified(int count, int total) {
    return '코흐 순서 문자 $total개 중 $count개를 차례로 확인했습니다.';
  }

  @override
  String get placementLimits => '짧은 표본 기준입니다. 확인하지 않은 문자는 미확인으로 남고 습득으로 표시되지 않습니다. 레슨은 언제든 바꿀 수 있습니다.';

  @override
  String placementAdopt(int lesson) {
    return '레슨 $lesson부터 시작';
  }

  @override
  String materialsImportConfirm(int count) {
    return '자료 $count개를 가져올까요?';
  }

  @override
  String get materialsExportTxt => '텍스트로 내보내기(TXT)';

  @override
  String get conditionsTitle => '수신 환경';

  @override
  String get conditionsClear => '깨끗함';

  @override
  String get conditionsLight => '약한 간섭';

  @override
  String get conditionsRadio => '실전 무선';

  @override
  String get conditionsClearHint => '깨끗하고 일정한 톤: 일반 연습입니다.';

  @override
  String get conditionsLightHint => '잔잔한 배경 잡음과 약한 페이딩. 결과는 깨끗한 연습과 따로 기록됩니다.';

  @override
  String get conditionsRadioHint => '잡음, 깊은 페이딩, 가까운 다른 국, 약간 고르지 않은 타이밍. 결과는 깨끗한 연습과 따로 기록됩니다.';

  @override
  String get conditionsPreview => '미리 듣기';

  @override
  String conditionsActive(String name) {
    return '수신 환경: $name';
  }

  @override
  String get conditionsNeedSound => '무선 환경은 눈이 아니라 귀로 듣는 것입니다. 연습 설정에서 소리를 켜거나 깨끗한 환경으로 연습하세요.';

  @override
  String get conditionsCleanReplay => '효과 없이 재생';

  @override
  String conditionsComparable(int count, int accuracy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이 환경과 속도에서 $count회: 평균 $accuracy%',
    );
    return '$_temp0';
  }

  @override
  String get conditionsSeparateNote => '무선 환경 연습은 활동으로 기록되지만 레슨, 복습 일정, 속도 추천은 바뀌지 않습니다.';

  @override
  String get keysTitle => '키와 외부 키어';

  @override
  String get keysMeSubtitle => '키 할당, 패들, USB 키어 어댑터';

  @override
  String get keysIntro => '모스를 키잉할 키를 고르세요. 키보드처럼 동작하는 USB 키·패들 어댑터는 키보드와 같으니 여기서 키를 지정하세요. 앱은 어떤 기기가 키를 보냈는지 알 수 없으므로 프로필은 키 할당 묶음입니다.';

  @override
  String get keysStandardProfile => '기본';

  @override
  String get keysUnnamed => '이름 없는 프로필';

  @override
  String get keysEdit => '편집';

  @override
  String get keysNewProfile => '새 프로필';

  @override
  String get keysLimitations => 'MIDI·시리얼·블루투스 키어, 어댑터 펌웨어 설정, 송신기 제어는 지원하지 않습니다. 검증된 어댑터는 문서에 있습니다.';

  @override
  String get keysEditTitle => '키 프로필';

  @override
  String get keysName => '프로필 이름';

  @override
  String get keysActionStraight => '스트레이트 키';

  @override
  String get keysActionDit => '점 패들';

  @override
  String get keysActionDah => '선 패들';

  @override
  String get keysPressKey => '키를 누르세요…';

  @override
  String get keysNone => '설정 안 됨';

  @override
  String get keysSet => '지정';

  @override
  String keysReserved(String key) {
    return '$key은(는) 시스템이나 앱이 사용하는 키입니다. 다른 키를 고르세요.';
  }

  @override
  String keysConflict(String key, String action) {
    return '$key은(는) 이미 $action에 쓰이고 있습니다.';
  }

  @override
  String keysConflictSave(String keys) {
    return '키 하나에는 동작 하나만 지정할 수 있습니다: $keys이(가) 중복되었습니다.';
  }

  @override
  String get keysSaveFailed => '키 프로필 변경 사항을 저장하지 못했습니다. 다시 시도하세요.';

  @override
  String get keysMissing => '이 키어 모드에 필요한 키를 지정하세요(아이앰빅은 두 패들 모두).';

  @override
  String get keysSwapPaddles => '패들 바꾸기(왼손잡이)';

  @override
  String get keysKeyerMode => '키어 모드';

  @override
  String get keysIambicA => '아이앰빅 A';

  @override
  String get keysIambicB => '아이앰빅 B';

  @override
  String get keysAdapterKeyer => '어댑터가 직접 부호를 만듦';

  @override
  String get keysAdapterKeyerHint => '자체 키어가 있는 어댑터용: 어댑터가 타이밍을 맞춘 눌림·뗌을 그대로 쓰며 앱에서 아이앰빅을 한 번 더 만들지 않습니다.';

  @override
  String get keysAppSidetone => '키잉할 때 앱 사이드톤';

  @override
  String get keysAppSidetoneHint => '어댑터가 자체 사이드톤을 낼 때 끄세요. 해독에는 영향이 없습니다.';

  @override
  String get keysTestTitle => '테스트';

  @override
  String get keysTestNote => '테스트 전용: 아무것도 전송하거나 연습 기록에 더하지 않습니다.';

  @override
  String get keysTestRelease => '키 놓기';

  @override
  String get keysAdapterActive => '어댑터의 키어를 사용 중: 패들 키는 스트레이트 키로 동작합니다.';

  @override
  String keysHintCustom(String keys) {
    return '키: $keys';
  }

  @override
  String get telegraphTitle => '중국어 전신 부호';

  @override
  String get telegraphIntro => '한자는 한 글자씩 네 자리 숫자로 보냅니다. 숫자를 듣는 연습과, 어떤 부호가 어떤 글자인지 기억하는 연습을 따로 합니다.';

  @override
  String get telegraphCodebook => '부호표';

  @override
  String get telegraphCodebookMainland => '중국 대륙';

  @override
  String get telegraphCodebookTaiwan => '대만';

  @override
  String get telegraphDigitsTitle => '부호 묶음 받아쓰기';

  @override
  String get telegraphDigitsHint => '실제 부호의 네 자리 묶음을 듣고 숫자를 입력합니다.';

  @override
  String telegraphDigitsResults(int count, int accuracy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회: 숫자 정확도 $accuracy%',
    );
    return '$_temp0';
  }

  @override
  String get telegraphRecallTitle => '부호 떠올리기';

  @override
  String get telegraphRecallHint => '글자→부호, 부호→글자. 모스 진도와 따로 기록합니다.';

  @override
  String telegraphRecallResults(int count, int accuracy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count장 답함: $accuracy% 정답',
    );
    return '$_temp0';
  }

  @override
  String get telegraphSeparateNote => '부호 기억은 모스 레슨을 열거나 속도 추천을 바꾸지 않습니다. 숫자 받아쓰기는 다른 모스 수신과 똑같이 집계됩니다.';

  @override
  String get telegraphRecallCharPrompt => '이 글자의 부호를 입력하세요';

  @override
  String get telegraphRecallCodePrompt => '이 부호의 글자를 고르세요';

  @override
  String get telegraphReveal => '정답 보기';

  @override
  String get telegraphRevealAssisted => '표시함: 이 카드는 도움 받은 것으로 기록됩니다.';

  @override
  String get telegraphCorrect => '정답';

  @override
  String get telegraphIncorrect => '오답';

  @override
  String telegraphRecallSummary(int correct, int total) {
    return '$total개 중 $correct개 정답';
  }

  @override
  String telegraphRecallAssisted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '정답을 본 카드 $count장',
    );
    return '$_temp0';
  }

  @override
  String get conditionsAudioFailed => '이 기기에서 오디오를 시작하지 못했습니다. 깨끗한 환경으로 연습하세요.';

  @override
  String get aboutPrivacyPolicy => '개인정보 처리방침';

  @override
  String get aboutTermsOfUse => '이용약관';

  @override
  String get aboutSupport => '기술 지원';

  @override
  String get offlineClearData => '학습 데이터 지우기';

  @override
  String get offlineClearDataBody => '기기의 학습 데이터와 앱에 저장된 녹음 및 구간을 삭제합니다.';

  @override
  String get offlineCleared => '학습 데이터를 지웠습니다.';

  @override
  String get offlineClearFailed => '학습 데이터를 지우지 못했습니다.';

  @override
  String get learnStorageUnavailable => '이 기기에서 훈련 데이터를 열 수 없습니다. 다시 시도하세요.';

  @override
  String get materialsImportedSource => '가져온 출처';

  @override
  String get learnStartHereTitle => '처음이신가요? 3분짜리 첫 레슨부터 시작하세요';

  @override
  String get learnStartHereBody => '소리를 듣고 K와 M을 익힌 뒤 쉬운 문제 몇 개에 답합니다. 점수는 매기지 않습니다.';

  @override
  String get learnStartHere => '여기서 시작';

  @override
  String get learnReplayFirstLesson => '첫 레슨 다시 보기';

  @override
  String learnCharsIntroducedMastered(int introduced, int mastered) {
    return '도입 $introduced개 · 현재 속도에서 숙달 $mastered개';
  }

  @override
  String statsCharsIntroducedMastered(int introduced, int mastered) {
    return '도입 $introduced개 · 전체 기록 기준 숙달 $mastered개';
  }

  @override
  String get learnChipNew => '새 문자';

  @override
  String get learnChipPractising => '연습 중';

  @override
  String get learnChipMastered => '숙달';

  @override
  String get learnChipWeak => '90% 미만';

  @override
  String get learnChipDue => '복습 예정';

  @override
  String get learnTapChipHint => '문자를 탭하면 소리를 들을 수 있습니다';

  @override
  String learnHearChar(String char) {
    return '$char 듣기';
  }

  @override
  String learnPractiseNewChar(String char) {
    return '새 문자 $char 연습하기';
  }

  @override
  String learnCompareWith(String a, String b) {
    return '$a vs $b';
  }

  @override
  String get learnGuidedPractice => '짧은 연습 (10개 문자)';

  @override
  String learnChallengeHint(int count, int min, String accuracy) {
    return '전체 $count자 이상과 정확도 $accuracy가 필요합니다. 각 새 문자는 최소 $min회, 정확도 $accuracy가 필요합니다. 통과하면 다음 문자가 열립니다.';
  }

  @override
  String get learnAllUnlockedNotPassed => '모든 문자가 열렸습니다. 마지막 도전을 통과하면 과정이 완료됩니다.';

  @override
  String get learnGoalFirstUse => '지금 목표: 귀로 K와 M을 구별하기. 다음: 레슨 1 도전.';

  @override
  String learnGoalRecognition(String chars, int min, int lesson) {
    return '지금 목표: $chars을(를) 확실히 알아듣기 ($min회, 90%). 다음: 레슨 $lesson 도전.';
  }

  @override
  String learnGoalCopying(int lesson, String next) {
    return '지금 목표: 레슨 $lesson 도전 통과. 다음: $next.';
  }

  @override
  String learnGoalNextChar(String char) {
    return '문자 $char';
  }

  @override
  String get learnGoalNextOperating => '단어, 호출부호, 완전한 QSO';

  @override
  String get learnGoalOperating => '지금 목표: 실제 메시지 — 단어, 호출부호, QSO. 다음: 유효 속도를 한 단계씩 올리기.';

  @override
  String get learnMorePractice => '더 많은 연습';

  @override
  String get learnQsoReady => '준비됨';

  @override
  String get learnQsoPractiseFirst => '먼저 교신문 연습';

  @override
  String learnQsoSymbolsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 문자 더 필요',
    );
    return '$_temp0';
  }

  @override
  String get learnGlossaryTitle => '이 용어들은 무슨 뜻인가요?';

  @override
  String get glossaryKoch => '코흐 방법: 문자를 처음부터 실제 속도로 배우고, 두 개로 시작해 레슨마다 하나씩 추가합니다. 90% 정확도면 다음으로 넘어갑니다.';

  @override
  String get glossaryWpm => 'WPM: 분당 단어 수, 표준 단어 PARIS 기준. 문자 속도는 각 문자 자체가 들리는 빠르기입니다.';

  @override
  String get glossaryFarnsworth => '판즈워스: 문자는 빠르게 유지하고 문자 사이 간격만 늘려 생각할 시간을 줍니다. 유효 속도는 그 간격까지 포함한 속도입니다.';

  @override
  String get glossaryQso => 'QSO: 두 국 사이의 한 번의 양방향 교신. CQ = 아무나 응답 바람, DE = ~로부터, K = 송신 바람.';

  @override
  String get glossaryRst => 'RST: 신호 보고 — 가독도, 신호 세기, 음조. 599는 완벽. 73은 안부 인사.';

  @override
  String get learnVerdictNotCredited => '기록 없음: 답한 문자가 없습니다.';

  @override
  String get learnVerdictAssisted => '도움 받은 연습';

  @override
  String get learnVerdictAssistedHint => '다시 듣기나 정답 보기를 사용했으므로 이번 시도는 연습으로만 기록됩니다. 잠금 해제와 복습 갱신은 없습니다. 다음에는 다시 듣기 없이 해 보세요.';

  @override
  String get learnVerdictPractice => '연습 기록됨';

  @override
  String get learnVerdictPracticeHint => '자유 연습은 통계와 복습에 반영됩니다. 다음으로 가려면 현재 단원의 독립 도전을 통과하세요.';

  @override
  String get learnVerdictGuidedPracticeHint => '안내 연습은 통계와 복습에 반영됩니다. 다음으로 가려면 현재 단원의 독립 도전을 통과하세요.';

  @override
  String get learnVerdictCourseComplete => '마지막 도전 통과: 문자 과정을 모두 마쳤습니다.';

  @override
  String learnVerdictTooShort(int count, int min) {
    return '완전한 도전이 아님: $min개 중 $count개';
  }

  @override
  String learnVerdictTooShortHint(int min) {
    return '도전은 최소 $min개 문자입니다. 학습 홈에서 레슨을 시작하거나 훈련 설정에서 세션 길이를 늘리세요.';
  }

  @override
  String learnVerdictUncovered(String chars) {
    return '$chars 횟수 부족';
  }

  @override
  String learnVerdictUncoveredHint(int min) {
    return '도전은 새 문자를 각각 최소 $min회 포함해야 합니다. 다시 해 보세요. 도전에는 일부러 포함되어 있습니다.';
  }

  @override
  String learnVerdictNewSymbolWeak(String chars) {
    return '새 문자 90% 미만: $chars';
  }

  @override
  String get learnVerdictNewSymbolWeakHint => '나머지는 괜찮습니다. 새 문자가 레슨을 결정합니다. 비슷한 문자와 비교해 듣고 연습한 뒤 다시 도전하세요.';

  @override
  String get learnVerdictBelowAccuracyHint => '새 문자는 각각 기준을 충족해야 합니다. 아래에서 최소 시도 횟수와 정확도를 확인한 뒤 어려운 문자를 연습하고 다시 도전하세요.';

  @override
  String get learnDrillWeak => '약한 문자 연습';

  @override
  String get learnRetryChallenge => '다시 도전';

  @override
  String get learnTakeChallenge => '레슨 도전 시작';

  @override
  String learnChallengeTitle(int lesson) {
    return '레슨 $lesson 도전';
  }

  @override
  String get learnPracticeTitle => '연습';

  @override
  String get learnMeaningsTitle => '뜻';

  @override
  String get firstLessonTitle => '첫 레슨';

  @override
  String firstLessonStep(int step, int total) {
    return '$total단계 중 $step';
  }

  @override
  String get firstLessonHearTitle => '신호가 느껴지나요?';

  @override
  String get firstLessonHearBody => '재생을 누르세요. 기기에서 켠 소리, 화면 깜박임 또는 진동으로 신호를 확인하세요.';

  @override
  String get firstLessonHeard => '신호를 느꼈어요';

  @override
  String get firstLessonNotHeard => '신호를 느끼지 못했어요';

  @override
  String get firstLessonNoSoundTitle => '소리가 안 나나요?';

  @override
  String get firstLessonNoSoundBody => '볼륨을 올리고 무음 스위치나 방해 금지 모드를 확인하세요. 소리 대신 화면 깜박임이나 진동을 사용할 수도 있습니다.';

  @override
  String get firstLessonUseFlash => '화면도 깜박이기';

  @override
  String get firstLessonUseVibration => '진동도 켜기';

  @override
  String get firstLessonPlay => '재생';

  @override
  String get firstLessonSoundsTitle => '짧은 소리와 긴 소리';

  @override
  String get firstLessonSoundsBody => '모스 부호의 소리는 두 가지입니다. 짧은 \"딧\"과 세 배 긴 \"다\". 문자는 이들의 조합이고, 문자 사이에는 짧은 침묵이 있습니다. 각각 탭해서 들어 보세요.';

  @override
  String get firstLessonDit => '딧 (짧게)';

  @override
  String get firstLessonDah => '다 (길게)';

  @override
  String get firstLessonWorkedTitle => '예시 풀이';

  @override
  String get firstLessonWorkedBody => '먼저 들어 보세요. 소리가 끝나면 정답이 나타납니다. 아직 답할 필요는 없습니다.';

  @override
  String firstLessonWorkedReveal(String char) {
    return '방금 것은 $char였습니다';
  }

  @override
  String firstLessonPauseDemo(String a, String b) {
    return '$a, 잠깐 쉬고 $b';
  }

  @override
  String firstLessonWorkedPlay(int number) {
    return '$number번째 소리 재생';
  }

  @override
  String get firstLessonTrialsTitle => 'K일까요, M일까요?';

  @override
  String get firstLessonTrialsBody => '듣고 나서 들린 문자를 탭하세요. 원하는 만큼 다시 들어도 됩니다. 시험이 아닙니다.';

  @override
  String firstLessonTrialRound(int round, int total) {
    return '$total회 중 $round회';
  }

  @override
  String firstLessonTrialCorrect(String char) {
    return '맞아요, $char였습니다';
  }

  @override
  String firstLessonTrialWrong(String char, String answer) {
    return '방금 것은 $answer가 아니라 $char였습니다. 나란히 들어 보세요.';
  }

  @override
  String get firstLessonTooFast => '이후 여러 문자 연습에 입문용 간격 사용';

  @override
  String get firstLessonNextTitle => '다음 단계';

  @override
  String firstLessonNextBody(int correct, int total) {
    return '$total개 중 $correct개 정답입니다. 다음 단계를 선택하고 자신의 속도로 계속하세요.';
  }

  @override
  String get firstLessonNextGuided => '짧은 연습: 문자 하나씩 10개';

  @override
  String get firstLessonNextSend => '송신해 보기';

  @override
  String get firstLessonSendGuide => '송신: 짧게 누르면 딧, 길게 누르면 다. 패들은 한쪽이 딧, 다른 쪽이 다입니다. 떼고, 문자 사이에 잠깐 쉬세요. 스트레이트 키나 아이앰빅 A/B는 나중에 바꿔도 됩니다. 지금은 중요하지 않아요.';

  @override
  String get firstLessonReplayAnytime => '이 레슨은 학습 홈에서 언제든 다시 볼 수 있습니다.';

  @override
  String get firstLessonContinue => '계속';

  @override
  String get firstLessonTrialNext => '다음 문제';

  @override
  String get sendFirstUseTitle => '처음 키잉하시나요?';

  @override
  String get sendFirstUseStraight => '키를 짧게 누르면 딧, 약 세 배 길게 누르면 다. 문자 사이는 잠깐, 단어 사이는 더 길게 쉬세요.';

  @override
  String get sendFirstUsePaddles => '점으로 표시된 패들을 눌러 점을, 선으로 표시된 패들을 눌러 선을 보냅니다. 키어가 길이를 맞춥니다. 문자 사이에는 짧게, 단어 사이에는 더 길게 쉽니다.';

  @override
  String get sendFirstUseDismiss => '알겠어요';

  @override
  String get learnSpeedPresets => '속도 프리셋';

  @override
  String get learnPresetBeginner => '초보자 20 / 6';

  @override
  String get learnPresetStandard => '표준 20 / 8';

  @override
  String get learnPresetHelp => '두 설정 모두 문자 속도는 20 WPM입니다. 문자 사이 간격에 따라 유효 속도는 초보자 6 WPM, 표준 8 WPM입니다.';

  @override
  String get learnPlanStepIntro => '첫 레슨';

  @override
  String get learnPlanStepRecognition => '문자 하나씩';

  @override
  String get learnPlanReasonFirstLesson => '소리를 듣고 K와 M 구별하기';

  @override
  String learnPlanReasonRecognition(String symbols) {
    return '한 번에 한 문자: $symbols';
  }

  @override
  String learnPlanReasonGuided(int count) {
    return '$count개 문자의 짧은 혼합 그룹. 50개 문자 도전은 나중에';
  }

  @override
  String learnPlanReasonSendOptional(int count) {
    return '선택: 모범을 듣고 짧은 목표 $count개 키잉';
  }

  @override
  String get learnQsoReadyTitle => 'QSO 준비 완료';

  @override
  String get learnQsoNotReadyTitle => '아직 배우지 않은 문자가 있습니다';

  @override
  String get learnQsoMissingBody => 'QSO에는 아직 배우지 않은 이 문자들이 나옵니다. 탭하면 들을 수 있습니다. 그래도 체험해 볼 수 있으며 키패드에 모든 문자가 표시됩니다.';

  @override
  String get learnQsoShorthandHint => '먼저 약어(CQ, DE, UR, RST, TNX, 73)를 연습하면 교신문이 이해됩니다.';

  @override
  String get learnQsoPractiseShorthand => '약어 연습';

  @override
  String get learnQsoHowTitle => 'QSO 진행 방식';

  @override
  String get learnQsoHowBody => 'CQ는 모든 국에 대한 호출, DE는 발신, K는 응답 요청입니다. 짧은 QSO는 호출부호와 신호 보고(RST)를 교환하고 73(인사)과 <SK>(종료)로 마칩니다. 전체 QSO는 이름과 QTH(위치)도 교환합니다.';

  @override
  String get learnQsoExploreLabel => '배우지 않은 문자 포함';

  @override
  String get statsCoursePassed => '과정 통과';

  @override
  String get firstLessonPlayAgain => '다시 재생';

  @override
  String firstLessonNextChallenge(int lesson, int count, String char) {
    return '레슨 $lesson 도전: $count개 문자, 90%면 $char 해제';
  }

  @override
  String firstLessonNextChallengeLast(int lesson, int count) {
    return '레슨 $lesson 도전: $count개 문자 90%면 과정 완료';
  }

  @override
  String get learnQsoShorthandTitle => '먼저 약어를 연습하세요';

  @override
  String get learnQsoExchangeTitle => '먼저 QSO 교신문을 연습하세요';

  @override
  String get learnQsoExchangeHint => '시뮬레이터에서 전체 QSO를 하기 전에 교신문을 한 줄씩(한 번의 교환씩) 받아 적어 보세요.';

  @override
  String get sendGuideTitle => '송신 따라 배우기';

  @override
  String sendGuideStep(int step, int total) {
    return '총 $total 단계 중 $step 단계';
  }

  @override
  String get sendGuideHear => '먼저 시범 듣기';

  @override
  String get sendGuideListening => '전체 리듬을 들어 보세요…';

  @override
  String get sendGuideTry => '이제 송신하기';

  @override
  String get sendGuideRetry => '같은 목표 다시 연습';

  @override
  String get sendGuidePassed => '정확하게 해독됐습니다. 다음 목표로 진행하세요.';

  @override
  String get sendGuideComplete => '두 문자와 그룹을 정확하게 송신했습니다. 자유 송신 연습으로 진행하세요.';

  @override
  String get sendGuideRhythm => '시범에 맞추세요: 점은 짧게, 선은 3 배 길게, 문자 사이에는 분명한 간격을 둡니다.';

  @override
  String get learnContinueToday => '오늘의 학습 계속하기';

  @override
  String get learnPlanDetails => '학습 계획 자세히 보기';

  @override
  String get learnGuidedSingle => '한 글자씩 · 10글자';

  @override
  String get learnGuidedShort => '3글자 짧은 묶음 · 15글자';

  @override
  String get learnGuidedGroups => '5글자 묶음 · 20글자';

  @override
  String get learnGuidedRecommended => '추천하는 다음 단계';

  @override
  String get learnGuidedProgressHint => '통과하면 짧은 묶음과 5글자 묶음으로 이어집니다. 안내 연습은 실력을 다지고, 과정 도전을 통과하면 다음 수업이 열립니다.';

  @override
  String get learnGuidedContinue => '안내 연습 계속하기';

  @override
  String get learnGuidedRetry => '이 단계 다시 연습하기';

  @override
  String get firstLessonZeroHint => '아직 정답이 없어도 괜찮아요. K와 M의 차이를 다시 듣고 시도해 보세요.';

  @override
  String get firstLessonPartialHint => '일부를 정확히 들었어요. K와 M을 다시 비교하고 자신의 속도로 계속하세요.';

  @override
  String get firstLessonPerfectHint => '이번 라운드는 모두 정답이에요. 다음에는 선택지 없는 받아쓰기 연습으로 다져 보세요.';

  @override
  String get firstLessonPaceLocked => '답변을 시작했으므로 이번 라운드들이 끝날 때까지 속도가 유지됩니다. 나중에 설정에서 바꿀 수 있어요.';

  @override
  String get learnRecentEvidenceHint => '학습 단계는 최근 14일간 같은 속도로 도움 없이 받아쓴 기록으로 판단합니다.';

  @override
  String get learnQsoConsolidateTitle => '배운 문자 다지기';

  @override
  String get learnQsoConsolidateHint => '잠금 해제와 숙달은 다릅니다. 한 글자씩 받아쓰며 최근의 독립적인 성적을 남기세요.';

  @override
  String get learnQsoPractiseSymbols => '이 문자들 연습하기';

  @override
  String get learnQsoProtocolTitle => '교신 용어 이해하기';

  @override
  String get learnQsoProtocolHint => '짧은 교신을 시작하기 전에 CQ, DE, RST, 73의 뜻을 확인하세요.';

  @override
  String get learnQsoProtocolStart => '용어 이해 확인하기';

  @override
  String learnQsoProtocolQuestion(String token) {
    return '교신에서 $token은 무엇을 뜻하나요?';
  }

  @override
  String get learnQsoGeneralCall => '아무 무선국이나 호출';

  @override
  String get learnQsoFromStation => '이 무선국으로부터';

  @override
  String get learnQsoSignalReport => '신호 보고';

  @override
  String get learnQsoBestRegards => '인사와 작별';

  @override
  String get learnQsoProtocolCorrect => '정답입니다';

  @override
  String learnQsoProtocolWrong(String meaning) {
    return '올바른 뜻: $meaning';
  }

  @override
  String get learnQsoProtocolPass => '네 용어를 모두 도움 없이 맞혔어요. 짧은 교신을 시도할 수 있습니다.';

  @override
  String get learnQsoProtocolPractice => '이 뜻들을 복습한 뒤 다시 확인하세요.';

  @override
  String get learnQsoProtocolRetry => '다시 확인하기';

  @override
  String get learnQsoShortExchange => '짧은 교신 연습하기';

  @override
  String get learnQsoShortExchangeHint => '호출부호 확인, 신호 보고 교환, 작별을 도움 없이 마친 뒤 전체 교신으로 진행하세요.';

  @override
  String get learnQsoExplorePending => '전체 교신 체험 · 아직 연습할 항목이 있어요';

  @override
  String get learnQsoReadyHint => '최근 독립적인 연습 기록을 갖췄습니다. 전체 모의 교신을 시작할 수 있어요.';

  @override
  String get goalsTitle => '학습 목표';

  @override
  String get goalsFirstQso => '첫 교신';

  @override
  String get goalsConversation => '일상 교신과 머릿속 수신';

  @override
  String get goalsContest => '콘테스트 교신';

  @override
  String get goalsExplanation => 'CW Academy를 참고했습니다. 각 이정표에는 표시된 유효 속도 이상과 90% 이상의 정확도로 독립 연습 2회가 필요합니다. 기록은 28일간 유효합니다.';

  @override
  String get goalsBeginner => '먼저 문자 과정을 완료하세요. 이후 일일 계획에 목표에 맞는 듣기와 교신 연습이 추가됩니다.';

  @override
  String get goalsComplete => '현재 모든 단계 달성';

  @override
  String get goalsPractice => '다음 능력 연습';

  @override
  String get goalsCopying => '문자 수신';

  @override
  String get goalsSending => '명확한 송신';

  @override
  String get goalsWords => '단어 듣기';

  @override
  String get goalsPhrases => '짧은 문장 이해';

  @override
  String get goalsInformation => '교신 정보 파악';

  @override
  String get goalsStory => '짧은 이야기 듣기';

  @override
  String get goalsQso => '교신 완료';

  @override
  String get goalsCompetition => '콘테스트 운용';

  @override
  String get goalsPlanListening => '목표에 필요한 정보를 듣고 파악하세요.';

  @override
  String get goalsPlanExchange => '목표에 맞는 대화형 교신을 연습하세요.';

  @override
  String get mistakesTitle => '오답 노트';

  @override
  String get mistakesPending => '복습 대기';

  @override
  String get mistakesRecovered => '숙달 완료';

  @override
  String get mistakesHint => '원래 속도와 수신 조건으로 원래 문제를 다시 연습하세요. 서로 다른 두 날짜에 도움 없이 완전히 맞히면 숙달로 표시됩니다. 다시 듣거나 답을 확인한 경우에는 숙달 근거로 인정되지 않습니다.';

  @override
  String get mistakesEmptyPending => '복습할 오답이 없습니다. 연습 중 틀린 원래 문제가 여기에 저장됩니다.';

  @override
  String get mistakesEmptyRecovered => '아직 숙달한 문제가 없습니다. 서로 다른 두 날짜에 도움 없이 맞혀 보세요.';

  @override
  String get mistakesOriginalCopy => '첫 오답';

  @override
  String get mistakesLastCopy => '최근 답안';

  @override
  String get mistakesNoAnswer => '답 없음';

  @override
  String get mistakesFailures => '오답 횟수';

  @override
  String get mistakesFirstFailure => '첫 오답 날짜';

  @override
  String get mistakesLastFailure => '최근 오답 날짜';

  @override
  String get mistakesCorrectDays => '도움 없이 맞힌 날짜 수';

  @override
  String get mistakesRecoveredOn => '숙달 날짜';

  @override
  String get mistakesRetry => '원래 문제 다시 연습';

  @override
  String get qsoAdvancedContestTitle => '대회 교환';

  @override
  String get qsoAdvancedContestHint => '호출부호, RST, 일련번호를 교환하고 수정된 번호를 확인합니다.';

  @override
  String get qsoAdvancedPotaTitle => 'POTA 공원 간 교신';

  @override
  String get qsoAdvancedPotaHint => '호출부호, RST, 공원 번호를 교환하고 수정된 공원을 확인합니다.';

  @override
  String get qsoAdvancedSerialLabel => '내 일련번호';

  @override
  String get qsoAdvancedParkLabel => '내 공원 번호';

  @override
  String get qsoAdvancedInvalidSerial => '1~9999의 일련번호를 입력하세요.';

  @override
  String get qsoAdvancedInvalidPark => '공원 접두어와 4~5자리 숫자를 사용하세요. 예: US-1234.';

  @override
  String get qsoAdvancedRepeatTitle => '한 항목만 재전송';

  @override
  String get qsoAdvancedRepeatHint => '놓친 정보만 요청하며 현재 교신 단계는 유지됩니다.';

  @override
  String get qsoAdvancedTypedMode => '텍스트로 응답 (보조 연습)';

  @override
  String get qsoAdvancedKeyedMode => '전건으로 전환';

  @override
  String get qsoAdvancedTypedReply => '내 문자 답장';

  @override
  String get qsoAdvancedContestStage => 'RST와 내 일련번호 보내기';

  @override
  String get qsoAdvancedPotaStage => 'RST와 내 공원 번호 보내기';

  @override
  String get qsoAdvancedCorrectionStage => '수정 정보 확인';

  @override
  String get qsoAdvancedCorrectionHint => 'CORR를 들으면 상대 RST와 수정된 번호 또는 공원을 확인하세요. 속도를 올리기 전에 명확하게 송신하세요.';

  @override
  String get qsoAdvancedIssueMissingSerial => 'NR와 내 일련번호를 보내세요.';

  @override
  String get qsoAdvancedIssueInvalidSerial => '일련번호는 0보다 큰 1~4자리 숫자여야 합니다.';

  @override
  String get qsoAdvancedIssueWrongSerial => '일련번호가 확인할 번호와 다릅니다.';

  @override
  String get qsoAdvancedIssueMissingPark => 'PARK와 공원 번호를 보내세요.';

  @override
  String get qsoAdvancedIssueInvalidPark => '전체 공원 접두어와 4~5자리 숫자를 사용하세요.';

  @override
  String get qsoAdvancedIssueWrongPark => '공원 번호가 확인할 공원과 다릅니다.';

  @override
  String get qsoAdvancedIssueWrongRemoteRst => '상대에게서 들은 RST를 확인하세요.';

  @override
  String get qsoAdvancedContestSummary => '대회 연습: 호출부호, 리포트, 번호, 수정 내용을 확인했습니다.';

  @override
  String get qsoAdvancedPotaSummary => 'POTA 연습: 호출부호, 리포트, 공원, 수정 내용을 확인했습니다.';

  @override
  String get comprehensionTitle => '단어와 문장 듣기';

  @override
  String get comprehensionIntro => '전체 메시지를 듣고 의미를 기억한 뒤 답하세요. 모든 자료는 독창적으로 제작되었으며 오프라인으로 사용할 수 있습니다.';

  @override
  String get comprehensionModeLabel => '연습 모드';

  @override
  String get comprehensionWords => '단어 듣기';

  @override
  String get comprehensionPhrases => '단어 부분과 짧은 문장';

  @override
  String get comprehensionQso => 'QSO 정보';

  @override
  String get comprehensionPota => 'POTA 교환';

  @override
  String get comprehensionStory => '짧은 이야기';

  @override
  String get comprehensionWordsHelp => '글자마다 받아 적지 않고 소리로 단어 전체를 인식합니다.';

  @override
  String get comprehensionPhrasesHelp => '익숙한 단어 부분부터 짧은 구절과 문장 듣기로 나아갑니다.';

  @override
  String get comprehensionQsoHelp => '호출부호, 이름, 위치, 신호 보고를 기억하세요.';

  @override
  String get comprehensionPotaHelp => '양쪽 호출부호, 공원 번호, 신호 보고를 기억하세요. 첫 호출부호는 호출받는 방송국입니다.';

  @override
  String get comprehensionStoryHelp => '받아 적지 않고 인물, 장소, 시간, 목적을 기억하세요. 메시지의 영어 단어로 답하세요.';

  @override
  String get comprehensionSpeedLabel => '실효 속도';

  @override
  String comprehensionSpeed(String character, String effective) {
    return '문자 $character / 실효 $effective WPM';
  }

  @override
  String comprehensionPreviewMissing(String symbols) {
    return '아직 배우지 않은 기호가 있습니다: $symbols. 도움받는 미리듣기로 연습할 수 있습니다.';
  }

  @override
  String get comprehensionAssisted => '도움받은 연습 · 재생, 텍스트 보기 또는 미학습 기호';

  @override
  String get comprehensionIndependent => '독립 시도 · 한 번 듣고 텍스트를 보지 않음';

  @override
  String get comprehensionReveal => '텍스트 보기 (도움)';

  @override
  String get comprehensionTarget => '송신 텍스트';

  @override
  String get comprehensionAnswer => '단어 또는 문장';

  @override
  String get comprehensionCallsign => '호출받는 방송국 / 호출부호';

  @override
  String get comprehensionOtherCallsign => '송신 방송국 / 호출부호';

  @override
  String get comprehensionName => '운용자 이름';

  @override
  String get comprehensionQth => '위치 (QTH)';

  @override
  String get comprehensionRst => '신호 보고 (RST)';

  @override
  String get comprehensionPark => '공원 번호';

  @override
  String get comprehensionPerson => '누구?';

  @override
  String get comprehensionDestination => '어디로 갔나요?';

  @override
  String get comprehensionTime => '언제?';

  @override
  String get comprehensionAction => '무엇을 하러 갔나요?';

  @override
  String comprehensionScore(int correct, int total) {
    return '정보 $total개 중 $correct개 정답';
  }

  @override
  String get comprehensionNext => '다음 메시지';

  @override
  String get comprehensionDone => '완료';

  @override
  String get comprehensionSaveFailed => '결과를 저장하지 못했습니다. 나가기 전에 다시 시도하세요.';

  @override
  String get comprehensionAudioFailed => '오디오를 사용할 수 없습니다. 출력 장치를 확인하고 다시 시도하세요.';

  @override
  String get comprehensionAudioRequired => '다른 연습 설정에서 소리를 꺼도 이 듣기 연습은 소리를 사용합니다.';

  @override
  String comprehensionHistory(int count, int percent) {
    return '최근 독립 시도: $count회 · 정보 정확도 $percent%';
  }

  @override
  String get comprehensionEmptyHistory => '독립 듣기 결과가 여기에 표시됩니다. 도움받은 연습은 별도로 저장됩니다.';

  @override
  String get comprehensionFieldCorrect => '정답';

  @override
  String get comprehensionFieldWrong => '이 항목 복습';

  @override
  String get comprehensionListen => '듣기';

  @override
  String get desktopCloseToTray => '창을 닫아도 트레이에서 계속 실행';

  @override
  String get desktopCloseToTrayDescription => '끄면 창을 닫을 때 앱이 종료됩니다. 사용 가능한 시스템 트레이가 필요합니다.';

  @override
  String get learnFlashNotice => '작은 표시등이 깜박입니다. 광과민성이 있으면 사용하지 마세요. 동작 줄이기 설정에서는 계속 켜집니다.';

  @override
  String get learnHapticUnavailable => '이 기기에서는 진동을 사용할 수 없습니다.';

  @override
  String get listenMissingCaptureTool => 'Linux에서 마이크를 사용하려면 pulseaudio-utils를 설치하세요.';

  @override
  String get diagnosticsCopy => '로컬 진단 정보 복사';

  @override
  String get learnNewerData => '더 최신 MorseCQ에서 저장한 학습 데이터입니다. 앱을 업데이트하세요. 원본 파일은 보존됩니다.';

  @override
  String get diagnosticsCopied => '로컬 진단 정보 복사됨';

  @override
  String get learnSettingsSaveFailed => '훈련 설정을 저장할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get accountSectionPrivacy => '개인정보 및 권한';

  @override
  String get accountPersonalInfoList => '수집하는 개인정보';

  @override
  String get accountThirdPartyShareList => '제3자 제공';

  @override
  String get accountPermissionList => '권한';

  @override
  String get technicalSupportText => '마이크\n듣기를 시작할 수 없다면 시스템 설정에서 MorseCQ에 마이크 권한이 있는지, 마이크를 사용할 수 있는지 확인하세요. 해독이 잘 되지 않으면 소리가 나는 곳을 마이크 가까이 옮겨 보세요.\n\n문제 보고\n기기, 운영체제, 알고 있는 경우 앱 버전, 문제를 재현하는 단계를 적어 두세요. 진단 정보를 함께 제공하려면 ‘내 정보 → 앱 정보’에서 ‘로컬 진단 정보 복사’를 선택하세요.';

  @override
  String get privacyConsentTitle => 'MorseCQ에 오신 것을 환영합니다';

  @override
  String get privacyConsentSummary => 'MorseCQ는 계정 없이 오프라인에서 작동합니다. 개인정보를 수집하거나 업로드하지 않습니다. 계속하기 전에 개인정보 처리방침과 이용약관을 확인해 주세요.';

  @override
  String get privacyConsentAccept => '동의하고 계속';

  @override
  String get privacyConsentDecline => '동의하지 않고 종료';

  @override
  String get privacyConsentSaving => '저장 중…';

  @override
  String get privacyConsentSaveFailed => '선택을 저장하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get privacyConsentStorageFailed => '기기의 저장 공간을 열 수 없습니다. 다시 시도해 주세요.';

  @override
  String get listenMicPurposeTitle => '마이크 접근';

  @override
  String get listenMicPurposeBody => 'MorseCQ는 ‘듣기’ 화면에서 모스 부호를 해독하는 데만 마이크를 사용합니다. 오디오는 기기에서 처리되며 업로드되지 않습니다.';

  @override
  String get listenMicPurposeContinue => '계속';

  @override
  String get privacyPolicyText => 'MorseCQ는 계정 없이 오프라인에서 사용하는 모스 부호 연습 앱입니다. 개인정보를 수집, 업로드 또는 공유하지 않습니다.\n\n마이크\n‘듣기’ 화면에서 실시간 해독을 시작할 때만 마이크 권한(RECORD_AUDIO)을 요청합니다. 오디오는 기기에서 처리되며 업로드되지 않습니다. 다른 기능은 이 권한 없이 사용할 수 있습니다.\n\n로컬 데이터\n학습 진도, 학습 자료, 가져온 녹음과 앱 설정은 기기에 저장됩니다. ‘내 정보 → 학습 데이터 지우기’에서 학습 데이터와 MorseCQ가 관리하는 녹음을 삭제할 수 있습니다. 앱 설정은 유지됩니다. 시스템 설정에 따라 Android 또는 iOS에서 학습 데이터와 설정을 백업할 수 있습니다.\n\n제3자 구성 요소 및 제공\nMorseCQ는 Flutter와 오디오, 파일 선택, 공유 및 로컬 저장용 플러그인을 사용합니다. 사용자가 열거나 공유하기로 선택한 파일는 운영체제에서 처리합니다. MorseCQ는 개인정보를 제3자에게 판매하거나 제공하지 않습니다. 광고 또는 분석용 SDK는 포함되어 있지 않습니다.\n\n진단 로그\nMorseCQ는 민감한 정보를 제외한 오류 로그를 기기에 저장합니다. 로그에는 오류 유형과 코드 위치가 포함됩니다. 예외 메시지와 학습 내용은 기록하지 않습니다. ‘나 → 정보’에서 ‘로컬 진단 정보 복사’를 선택해 직접 복사할 수 있습니다.\n\n아동\nMorseCQ는 아동을 주요 대상으로 하지 않으며 누구의 개인정보도 고의로 수집하지 않습니다.\n\n변경\n중요한 변경이 있는 경우 Android 배포 버전에서 다시 동의를 요청합니다.\n\n시행일: 2026년 11월 13일';

  @override
  String get termsOfUseText => '이 약관은 MorseCQ 이용에 적용됩니다.\n\n목적\nMorseCQ는 오프라인으로 모스 부호를 배우는 앱입니다. 메시지, 계정 또는 클라우드 서비스를 제공하지 않습니다.\n\n데이터\n학습 데이터는 기기에 저장됩니다. 필요한 파일은 직접 백업해 주세요. 학습 데이터를 지우거나 앱을 삭제하면 기기의 데이터가 삭제될 수 있습니다.\n\n라이선스\nMorseCQ는 GPL-3.0 라이선스를 따르는 자유 소프트웨어입니다. 소스 코드는 ‘내 정보 → 앱 정보’에서 확인할 수 있습니다.\n\n보증\n앱은 현 상태로 제공되며 어떠한 보증도 제공하지 않습니다.\n\n도움말\n궁금한 점이 있으면 ‘내 정보 → 개인정보 및 권한 → 기술 지원’를 이용해 주세요.';

  @override
  String get personalInfoListText => 'MorseCQ는 개인정보를 수집하지 않습니다. 학습 진도, 앱 설정, 가져온 학습 자료와 녹음은 기기에 저장됩니다. ‘내 정보 → 학습 데이터 지우기’에서 학습 데이터와 MorseCQ가 관리하는 녹음을 삭제할 수 있습니다. 앱 설정은 유지됩니다.';

  @override
  String get thirdPartyShareText => 'MorseCQ는 개인정보를 제3자에게 제공하지 않습니다. Flutter와 오디오, 파일 선택, 공유용 플러그인을 사용합니다. 사용자가 선택한 파일은 운영체제에서 처리합니다. 광고 또는 분석용 SDK는 포함되어 있지 않습니다.';

  @override
  String get permissionListText => '마이크(RECORD_AUDIO)\n‘듣기’ 화면에서 실시간으로 모스 부호를 해독하는 데 사용합니다. 오디오는 기기에서 처리되며 업로드되지 않습니다. MorseCQ는 다른 민감한 권한을 요청하지 않습니다.';

  @override
  String get learnPlanPracticeOnly => '오늘 연습을 마쳤습니다. 이 계획에는 문자별 수신 결과가 기록되지 않았습니다.';

  @override
  String get learnPlanCourseEvidence => '연습과 과정 숙련도는 별도로 기록됩니다. 계획 완료만으로 수업을 통과하지는 않습니다.';

  @override
  String get learnRoundHeard => '이번 신호 재생 완료';

  @override
  String get learnReplayTurnsToPractice => '보조 연습으로 다시 듣기';

  @override
  String get learnFinishListeningBeforeCheck => '들으면서 입력하고 신호가 끝나면 확인하세요.';

  @override
  String get learnSkipRound => '건너뛰기 (누락으로 기록)';

  @override
  String get offlineClearScope => '실행 취소할 수 없습니다. 이 기기의 진도, 연습 기록, 계획, 자료, 앱에 저장된 녹음과 구간이 삭제됩니다.';

  @override
  String get offlineClearKeeps => '앱 환경설정과 MorseCQ 외부의 원본 파일은 유지됩니다.';

  @override
  String get offlineClearPartial => '학습 데이터나 녹음이 일부 삭제되었을 수 있습니다. 남은 항목을 지우려면 다시 시도하세요.';

  @override
  String get offlineClearRetry => '삭제 다시 시도';

  @override
  String get materialsIncomingVersion => '가져올 항목';

  @override
  String get materialsLocalVersion => '이 기기의 항목';

  @override
  String get materialsPreviousImportVersion => '이 파일의 이전 항목';

  @override
  String get materialsReplaceConflicts => '충돌 항목 바꾸기';

  @override
  String get materialsChangedReview => '자료가 변경되었습니다. 다시 가져와 충돌을 확인하세요.';

  @override
  String get learnChallengeOverall => '전체 정확도';

  @override
  String get learnChallengeReached => '충족';

  @override
  String get learnChallengeNotReached => '미충족';

  @override
  String get learnChallengeSamples => '시도 횟수';

  @override
  String get learnRoundDifferences => '복습 항목';

  @override
  String learnRoundExtra(String symbol) {
    return '추가 입력: $symbol';
  }

  @override
  String learnRoundCorrect(String symbol) {
    return '정답: $symbol';
  }

  @override
  String learnRoundReplaySymbol(String symbol) {
    return '$symbol 듣기';
  }

  @override
  String get learnGuidedReplayNote => '필요하면 다시 들을 수 있습니다. 이 연습으로는 다음 수업이 열리지 않습니다.';

  @override
  String get keysTestWaiting => '입력 대기';

  @override
  String get keysTestOn => '신호 유지 중';

  @override
  String get keysTestReleased => '키를 놓았습니다';

  @override
  String get listenWaitingPermission => '마이크 권한 대기 중';

  @override
  String get listenMicNext => '계속을 누르면 시스템 권한을 요청합니다. 마이크 없이도 녹음 작업대에서 WAV를 열 수 있습니다.';

  @override
  String get workbenchEstimateBasis => '비교 기준: 추정 해독';

  @override
  String get workbenchReferenceBasis => '비교 기준: 입력한 참조 답안';

  @override
  String workbenchEstimateMatch(String accuracy) {
    return '추정 해독과 일치: $accuracy';
  }

  @override
  String workbenchReferenceMatch(String accuracy) {
    return '참조 답안과 일치: $accuracy';
  }

  @override
  String appearanceActive(String style, String mode) {
    return '사용 중: $style · $mode';
  }

  @override
  String get appearancePending => '미리보기 · 적용 대기';

  @override
  String get appearanceRetryApply => '적용 다시 시도';

  @override
  String get workbenchRelinkFormat => '원본 WAV 파일을 선택하여 구간을 다시 연결하세요.';

  @override
  String get firstLessonSignalReceived => '신호를 느꼈어요. 계속';

  @override
  String get firstLessonNoSoundDesktop => '볼륨, 음소거, 방해 금지 모드를 확인하세요. 화면 점멸을 사용할 수도 있습니다.';

  @override
  String get learnQsoFirstTryAccepted => '첫 시도 통과';

  @override
  String get learnQsoFirstTryRejected => '첫 응답에 수정 필요';

  @override
  String get learnQsoStagePractice => '이 응답 다시 연습';

  @override
  String get learnQsoPracticeNoRecord => '이 확인으로 완료 결과는 바뀌지 않습니다.';

  @override
  String get learnQsoRemoteStation => '상대국';

  @override
  String get listenToneIdle => '자동 조율 · 대기 중';

  @override
  String get keysTestActiveProfile => '선택한 프로필 테스트';

  @override
  String get learnDecodedAccuracy => '해독 정확도';

  @override
  String learnPlanCopyCounts(int count, int group) {
    return '총 $count자 · 라운드당 최대 $group자';
  }

  @override
  String get learnPlanReplayNote => '끝까지 들은 신호를 다시 재생하면 보조 사용으로 표시됩니다.';

  @override
  String get learnPlanNoUnlock => '이 단계는 과정 진도에 반영되지 않습니다.';

  @override
  String learnChallengeHintLast(int count, int min, String accuracy) {
    return '전체 정확도 $accuracy로 $count자 이상을 받아쓰세요. 새 문자마다 $min회 이상 시도하고 정확도 $accuracy를 달성해야 합니다. 합격하면 과정이 끝납니다.';
  }

  @override
  String learnReferenceSelection(String char) {
    return '선택한 문자: $char';
  }

  @override
  String get comprehensionFieldUnanswered => '응답 없음';

  @override
  String get comprehensionSendingCallsign => '송신국 호출부호(DE 뒤)';

  @override
  String comprehensionYourAnswer(String answer) {
    return '내 답: $answer';
  }

  @override
  String comprehensionExpectedAnswer(String answer) {
    return '정답: $answer';
  }

  @override
  String get firstLessonSlowReplay => '이 신호를 더 느리게 재생';

  @override
  String get learnQsoTextRevealed => '텍스트 표시됨 · 이 단계는 도움 사용으로 기록';

  @override
  String learnBeginGuided(String level) {
    return '가이드 연습 시작: $level';
  }

  @override
  String goalsSamples(int count) {
    return '시도당 최소 $count개';
  }

  @override
  String get workbenchYourCopy => '내 수신 기록';

  @override
  String get workbenchNewCopy => '새 수신 연습 시작';

  @override
  String get workbenchDeleteTitle => '저장된 구간을 삭제할까요?';

  @override
  String workbenchDeleteSelection(String title) {
    return '“$title”의 제목, 메모, 저장 범위를 삭제합니다. 원본 WAV 파일은 유지됩니다.';
  }

  @override
  String workbenchDeleteWithCopy(String title) {
    return '“$title”의 제목, 메모, 저장 범위와 앱 내 WAV 복사본을 삭제합니다. 원본 WAV는 유지됩니다.';
  }

  @override
  String get workbenchRelinkMismatch => '이 WAV가 일부 저장 구간보다 짧거나 샘플링 주파수 또는 채널 수가 다릅니다. 처음 가져온 WAV 파일을 선택하세요.';

  @override
  String workbenchRelinkTooShort(String minimum, String actual) {
    return 'WAV 길이가 최소 $minimum초여야 합니다. 선택한 WAV는 $actual초입니다.';
  }

  @override
  String workbenchRelinkSampleRate(String expected, String actual) {
    return '저장된 샘플링 주파수: $expected Hz. 선택한 WAV: $actual Hz.';
  }

  @override
  String workbenchRelinkChannels(String expected, String actual) {
    return '저장된 채널 수: $expected. 선택한 WAV: $actual.';
  }

  @override
  String workbenchRelinkShared(int count) {
    return '이 WAV는 저장된 구간 $count개에서 공유합니다. 다시 연결하면 모두 복원됩니다.';
  }

  @override
  String get learnQsoReplayAssisted => '다시 듣기(보조)';

  @override
  String get learnQsoStageAssisted => '이 단계에서 보조 기능을 사용함';

  @override
  String get learnQsoYourTypedTurn => '문자 답장을 편집하고 보내기를 누르세요(보조 연습).';

  @override
  String get statsReceiveAccuracy => '수신 필기 정확도';

  @override
  String get listenWaitingToReceive => '시작 대기 중';

  @override
  String get workbenchAlignedEstimate => '추정 해독 결과';

  @override
  String get workbenchAlignedReference => '참고 정답';

  @override
  String get workbenchAlignmentLegend => '강조된 칸은 차이가 있는 부분입니다. 점은 해당 줄의 누락 문자를 뜻합니다.';

  @override
  String materialsImportUpdated(String stamp) {
    return '수정: $stamp';
  }

  @override
  String get localWriteRetry => '변경 사항을 저장할 수 없습니다. 기기의 저장 공간을 확인한 후 다시 시도하세요.';

  @override
  String get statsChooseSession => '연습 선택';

  @override
  String get statsChooseDate => '날짜 선택';

  @override
  String get statsChoosePair => '문자 쌍 선택';

  @override
  String get keysChangeBindings => '키 설정 변경';
}
