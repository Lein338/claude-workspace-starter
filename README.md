# claude-workspace-starter

AI 코딩 도구(**Claude Code**, **Antigravity CLI**)를 쓸 때 작업과 코드가 뒤섞이지 않게 하는 **폴더 구조와 공통 규칙** 시작 템플릿입니다. Windows 기준입니다.

## 무엇이 설치되나
```
C:\Users\<이름>\Claude\
 ├ README.md            지도 (프로젝트 위치를 직접 채움)
 ├ install-log.md       설치·등록한 것 장부
 ├ work\                작업 기록. 작업 하나 = 폴더 하나
 │   ├ INDEX.md         작업 목록
 │   └ moves-log.md     폴더 이동 기록
 └ code\                계속 고치는 코드(git 저장소)

C:\Users\<이름>\.claude\CLAUDE.md     Claude Code 전역 지침
C:\Users\<이름>\.gemini\GEMINI.md     Antigravity CLI 전역 지침 (-Agy 옵션을 줬을 때만)
```
- 기록은 `work\`, 코드는 `code\`에 둡니다. 도구가 켜질 때 규칙을 읽고, 파일을 만드는 작업이면 알아서 `work\<작업명>`을 만들고 `INDEX.md`에 한 줄을 적습니다.
- 이미 있는 파일은 **덮어쓰지 않습니다.** 규칙 파일이 이미 있으면 묻고, 덮어쓰기 전에 백업(`.bak-날짜`)을 만듭니다.

## 한 줄 설치 (PowerShell에 붙여 넣기)
```powershell
$u='https://github.com/Lein338/claude-workspace-starter/archive/refs/heads/main.zip'; $z="$env:TEMP\cws.zip"; $d="$env:TEMP\cws"; Invoke-WebRequest $u -OutFile $z; Remove-Item $d -Recurse -Force -ErrorAction SilentlyContinue; Expand-Archive $z $d; powershell -ExecutionPolicy Bypass -File "$d\claude-workspace-starter-main\install.ps1" -Agy
```
저장소를 ZIP으로 받아 임시 폴더에 풀고 설치 스크립트를 실행합니다. `-Agy`를 빼면 Claude Code만 설치합니다. 기존 파일은 덮어쓰기 전에 묻고 백업합니다. 먼저 내용을 보고 싶으면 아래 "설치"의 방법으로 직접 받아 확인한 뒤 실행하세요.

## 설치 (직접 받아서, PowerShell)
1. 이 저장소를 받습니다(`git clone` 또는 ZIP 다운로드 후 압축 풀기).
2. 저장소 폴더에서 PowerShell을 열고 실행합니다.
   ```powershell
   # Claude Code만
   powershell -ExecutionPolicy Bypass -File .\install.ps1
   # Claude Code + Antigravity CLI
   powershell -ExecutionPolicy Bypass -File .\install.ps1 -Agy
   ```
   `-ExecutionPolicy Bypass`는 이 실행 한 번에만 적용되는 옵션이며 시스템 설정은 바뀌지 않습니다.
3. 설치 후 `~\.claude\CLAUDE.md`의 "사용자와 작업 선호" 절을 본인에게 맞게 고칩니다.

> Claude Code가 이미 있다면 이렇게 시켜도 됩니다: "이 저장소 README를 읽고 설치해줘. 기존 파일은 덮어쓰기 전에 나한테 물어봐."

## 사용
```powershell
cd ~/Claude
claude          # 또는 agy
```
- 질문만 하면 폴더를 만들지 않습니다.
- 파일을 만드는 작업이면 `work\<작업명>\`을 만들고 README와 `INDEX.md`를 적습니다.
- 코드 작업은 그 저장소 폴더(`~/Claude/code/...`)에서 새 세션을 켭니다. 계획은 `work`에 있고, 저장소의 연결 파일(`CLAUDE.local.md`, `.agents/rules/local.md`)이 그걸 자동으로 읽게 합니다.
- 끝날 때 "마무리해줘"라고 하면 README의 상태·다음 할 일과 `INDEX.md`를 갱신합니다.

## 알아 둘 점
- 이 템플릿은 맥에서 만들었고 **Windows에서는 아직 시험하지 않았습니다.** 설치 스크립트는 Windows PowerShell 5.1과 PowerShell 7 문법으로 썼고, 이상이 있으면 이슈로 알려 주세요.
- **herdr(터미널 화면 분할 도구)는 필수가 아닙니다.** Windows에서는 베타로 지원되며([안내](https://herdr.dev/tui/docs/windows-beta/)), 원하면 직접 설치해 쓸 수 있습니다. 이 템플릿은 herdr 없이 일반 터미널(Windows Terminal, PowerShell)에서 `claude`나 `agy`를 켜는 것을 기본으로 합니다. herdr 새 패널 자동 열기 같은 규칙은 넣지 않았습니다.
- 규칙 안의 `~/Claude` 경로를 도구가 못 풀면 `C:/Users/<이름>/Claude/...`로 바꾸세요.
- 개인 정보(이름, 선호, 경로)는 들어 있지 않습니다. 선호는 설치 후 직접 채웁니다.
