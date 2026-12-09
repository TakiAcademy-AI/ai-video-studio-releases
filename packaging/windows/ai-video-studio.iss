; Trình cài AI Video Studio cho Windows 10/11 (Inno Setup 6).
; Build:  ISCC.exe /DAppVer=2026.12.09 /DSrc=<thư mục ai-video-studio đã giải nén> /O<thư mục ra> ai-video-studio.iss
; Bộ cài chép app vào C:\AI\ai-video-studio rồi chạy install.cmd -Yes: tự cài ffmpeg/Node.js/Python bằng winget,
; thư viện Python, dự án clip mẫu, lối tắt Desktop + Start Menu. Không cần quyền quản trị.

#ifndef AppVer
  #define AppVer "0.0.0"
#endif
#ifndef Src
  #define Src "..\..\src\ai-video-studio"
#endif

[Setup]
AppId={{0016EAE4-DFD3-4944-88CE-97775B61422E}
AppName=AI Video Studio
AppVersion={#AppVer}
AppVerName=AI Video Studio {#AppVer}
AppPublisher=Nguyễn Tất Kiểm
AppPublisherURL=https://nguyentatkiem.com.vn/aiplusntk/
AppSupportURL=https://github.com/TakiAcademy-AI/ai-video-studio-releases
AppUpdatesURL=https://github.com/TakiAcademy-AI/ai-video-studio-releases/releases/latest
AppCopyright=© Nguyễn Tất Kiểm · Giấy phép MIT
DefaultDirName=C:\AI\ai-video-studio
DisableProgramGroupPage=yes
; Thư mục cố định: gỡ cài đặt xoá cả thư mục này (gồm thư viện cài thêm), nên không cho chọn nơi khác.
DisableDirPage=yes
UsePreviousAppDir=yes
DirExistsWarning=no
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputBaseFilename=AI-Video-Studio-{#AppVer}-win-x64-setup
SetupIconFile={#Src}\scripts\app\icon.ico
UninstallDisplayIcon={app}\scripts\app\icon.ico
UninstallDisplayName=AI Video Studio
LicenseFile={#Src}\LICENSE
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ShowLanguageDialog=no
LanguageDetectionMethod=none
CloseApplications=no

[Languages]
#if FileExists(AddBackslash(SourcePath) + "Vietnamese.isl")
Name: "vi"; MessagesFile: "Vietnamese.isl"
#endif
Name: "en"; MessagesFile: "compiler:Default.isl"

[Messages]
WelcomeLabel1=Chào mừng đến với AI Video Studio
WelcomeLabel2=Phần mềm edit video bằng AI chạy ngay trên máy của bạn.%n%nTác giả: Nguyễn Tất Kiểm%nTặng khoá học AI miễn phí: nguyentatkiem.com.vn/aiplusntk%n%nSau khi chép tệp, một cửa sổ đen sẽ mở để cài ffmpeg, Node.js, Python (nếu máy chưa có) và thư viện AI. Lần đầu mất khoảng 5–15 phút tuỳ tốc độ mạng. Đừng đóng cửa sổ đó cho tới khi báo "Cài xong".
FinishedLabel=Đã cài xong AI Video Studio.%n%nMở bằng lối tắt "AI Video Studio" ngoài Desktop. Giữ cửa sổ đen (máy chủ) mở trong lúc dùng.%n%nBật tính năng AI: cài Claude Code (docs.claude.com/claude-code) rồi chạy "claude" một lần để đăng nhập.

[CustomMessages]
RunDeps=Đang cài ffmpeg, Node.js, Python và thư viện AI (cửa sổ đen)…
OpenNow=Mở AI Video Studio ngay

[Files]
Source: "{#Src}\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs ignoreversion

[Run]
; Cửa sổ đen hiện tiến độ; install.cmd dừng ở cuối để người dùng đọc kết quả.
Filename: "{cmd}"; Parameters: "/c """"{app}\install.cmd"" -Yes"""; WorkingDir: "{app}"; StatusMsg: "{cm:RunDeps}"; Flags: waituntilterminated; Check: not WizardSilent
; Cài im lặng (/VERYSILENT, dùng cho kiểm thử tự động): chạy thẳng install.ps1, không dừng, ghi log ra install-log.txt.
Filename: "{cmd}"; Parameters: "/c powershell.exe -NoProfile -ExecutionPolicy Bypass -File ""{app}\install.ps1"" -Yes > ""{app}\install-log.txt"" 2>&1"; WorkingDir: "{app}"; Flags: waituntilterminated runhidden; Check: WizardSilent
Filename: "{app}\studio.cmd"; Description: "{cm:OpenNow}"; Flags: postinstall nowait skipifsilent shellexec unchecked

[UninstallRun]
; Gỡ liên kết skill Claude Code (rmdir chỉ xoá liên kết, không xoá thư mục thật nếu có nội dung)
Filename: "{cmd}"; Parameters: "/c rmdir ""%USERPROFILE%\.claude\skills\ai-video-studio"""; Flags: runhidden; RunOnceId: "RmSkill"

[UninstallDelete]
Type: files; Name: "{userdesktop}\AI Video Studio.lnk"
Type: files; Name: "{userprograms}\AI Video Studio.lnk"
Type: filesandordirs; Name: "{app}"
