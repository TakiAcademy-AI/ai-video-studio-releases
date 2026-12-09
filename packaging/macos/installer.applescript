-- "Cài đặt AI Video Studio.app": app cài đặt đã ký + notarize, nằm trong file .dmg.
-- Mã nguồn đi kèm trong Contents/Resources/payload (macOS chạy app tải về ở vị trí tạm,
-- nên không đọc thư mục bên cạnh app được). launch.sh mở Terminal chạy setup-unix.sh.
on run
	set sh to quoted form of (POSIX path of (path to me) & "Contents/Resources/launch.sh")
	try
		do shell script "/bin/bash " & sh
	on error msg number n
		if n is not -128 then display dialog msg with title "Cài đặt AI Video Studio" buttons {"OK"} default button "OK" with icon caution
	end try
end run
