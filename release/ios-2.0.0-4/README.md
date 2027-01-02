# Veryberries iOS 출시 인계 기록

2027-01-02 KST · 로컬 준비 완료 · 업로드, 심사 제출, 출시 미실행

## 어사이드에서 먼저 확인할 항목

1. App Store Connect에서 기존 앱의 번들 ID가 `com.lenayoo.veryberries`인지 확인합니다. 신규 앱을 만들지 않습니다.
2. 버전 `2.0.0`, 빌드 `4`가 이미 업로드됐거나 처리 중인지 확인합니다. 같은 빌드가 있다면 중복 업로드하지 않습니다. 신규 업로드 전에 현재 판매 버전과 등록 가능한 버전도 확인합니다.
3. 사용자 승인 후 아래의 배포 서명된 IPA만 업로드합니다. 처리 완료 후 해당 빌드를 선택합니다. 로컬의 Runner.app과 개발 서명된 xcarchive는 업로드 대상이 아닙니다.
4. 언어별 스크린샷을 기기별로 01~05 순서로 등록합니다. 기존 스토어 언어와 지역 설정을 유지합니다. 업데이트 문안은 metadata의 각 언어 파일에서 첫 줄 제목을 제외하고 사용합니다.
5. 기존 지원 URL, 개인정보 처리방침, 앱 개인정보, 수출 규정, 연령 등급, 심사 연락처, 출시 방식은 실제 계정에서 확인합니다. 심사 참고용 문안은 metadata/review-notes.txt에 있습니다. 제출과 공개는 별도 승인 후 진행합니다.

## 배포 파일

- 경로 `/Users/lena/verydays/veryberries/build/ios/ipa/veryberries.ipa`
- SHA-256 `cc338baa1c520dc919e67fc1dac98e5b7556f195604acd0a2e4ccdfcd32add55`
- IPA 내부 버전 2.0.0 (4), 최소 iOS 15.6, 팀 Q66CDC35HV
- 원본 pubspec과 아카이브의 빌드 번호는 3입니다. Xcode의 manageAppVersionAndBuildNumber 설정으로 내보낸 IPA는 4입니다. 다시 빌드하면 최종 번호와 체크섬을 재확인합니다.
- App Store Connect 방식으로 내보냈습니다. Apple Distribution 서명, 앱 ID, 프로비저닝 프로파일, get-task-allow=false 및 codesign 검증을 확인했습니다. 서버 측 유효성 검사는 아직 진행하지 않았습니다.
- flutter analyze 이상 없음, flutter test 15개 통과, flutter build ipa --release 성공.
- Flutter 경고로 기본 시작 이미지와 flutter_secure_storage의 Swift Package Manager 미지원이 표시됐습니다. 기존 포도 앱 아이콘과 서명 설정은 유지했습니다. CocoaPods로 빌드했습니다.

## 스크린샷

- screenshots/ko, screenshots/en, screenshots/ja 아래에 iPhone과 iPad 폴더가 있습니다.
- iPhone 6.9형은 1320 × 2868, iPad 13형은 2064 × 2752입니다. 모두 세로형 sRGB PNG이며 알파 채널을 제거했습니다.
- 각 세트는 오늘, 완료한 하루, 주간 플래너, 월간 플래너, 다짐 순입니다.
- 실제 앱 UI를 iOS 시뮬레이터에서 예시 일정으로 촬영했습니다. 임시 촬영 코드와 예시 데이터는 배포용 IPA에 포함되지 않습니다.
- 이 폴더에서 `shasum -a 256 -c screenshots.sha256`으로 파일 30개를 검증할 수 있습니다.
- Apple 규격 https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications/
