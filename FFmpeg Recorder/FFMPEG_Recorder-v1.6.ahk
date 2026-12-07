;@Ahk2Exe-SetCopyright    Dobbelina
;@Ahk2Exe-SetDescription  FFmpeg Recorder for Kodi
;@Ahk2Exe-SetFileVersion   1.6.0.0
;@Ahk2Exe-SetProductName   FFMPEG_Recorder.exe
;@Ahk2Exe-SetProductVersion   1.6.0.0

#NoEnv
#SingleInstance force
SetWorkingDir %A_ScriptDir%
IniName = ffmpeg.ini
Incoming0 := A_Args[1]
Incoming := UrlDecode(Incoming0)
Clipboard := Incoming
FormatTime, Datefile,, yyyy-MM-dd_HH-mm-ss.
Drawtext := "-vf " . chr(34) . "drawtext=text='%{pts\:hms}':box=1:x=(w-tw)/2:y=h-(2*lh):fontsize=(h/30)" . chr(34)
if (A_ScriptDir = A_AppData . "\Kodi\userdata")
{
MsgBox, 48, Attention!, Do Not Run From The Userdata Folder!
ExitApp
}
if !FileExist(IniName)
{
FileSelectFile, SelectedFile, 3, , Select ffmpeg.exe, ffmpeg (*.exe)
if (SelectedFile = "")
{
MsgBox, 48, Attention!, The user didn't select anything.
ExitApp
}
SplitPath, SelectedFile, exename
if (exename != "ffmpeg.exe")
{
MsgBox, 48, Attention!, Wrong file!
ExitApp
}
IniWrite, %SelectedFile%, %IniName%, Init, ffmpeg
SplitPath, SelectedFile,, binpath
if !FileExist(binpath . "\ffplay.exe")
{
MsgBox, 48, Attention!, ffplay.exe is missing in %binpath%
FileDelete, %IniName%
ExitApp
}
if !FileExist(binpath . "\ffprobe.exe")
{
MsgBox, 48, Attention!, ffprobe.exe is missing in %binpath%
FileDelete, %IniName%
ExitApp
}
if !FileExist(binpath . "\yt-dlp.exe")
{
MsgBox, 48, Attention!, yt-dlp.exe is missing in %binpath%
FileDelete, %IniName%
ExitApp
}
IniWrite, %binpath%\ffplay.exe, %IniName%, Init, ffplay
IniWrite, %binpath%\yt-dlp.exe, %IniName%, Init, ytdlp
IniWrite, %A_ScriptDir%\yt-dl-config.txt, %IniName%, Init, ytdlpconfig
FileSelectFolder, OutputVar, , 3, Choose Output Folder
if OutputVar =
{
MsgBox, 48, Attention!, You didn't select a folder.
FileDelete, %IniName%
ExitApp
}
IniWrite, %OutputVar%, %IniName%, Init, outputfolder
IniWrite, mp4, %IniName%, Options, container
IniWrite, -c copy, %IniName%, Options, ffcommand
IniWrite, on, %IniName%, Options, timestamp
IniWrite, yes, %IniName%, Options, subs
FileInstall, playercorefactory.xml, playercorefactory.xml
FileInstall, playercorefactory2.xml, playercorefactory2.xml
FileInstall, Switch.ico, Switch.ico
FileInstall, Instructions.txt, Instructions.txt
FileInstall, yt-dl-config.txt, yt-dl-config.txt
if FileExist("C:\Program Files (x86)\Kodi\kodi.exe")
FileInstall, default.bat, default.bat
else
FileInstall, default32.bat, default.bat
filePath := "playercorefactory.xml"
lineNumToReplace := 4
lineNumToReplace2 := 8
newLine := " <filename>" . A_ScriptDir . "\FFMPEG_Recorder.exe" . "</filename>"
newLine2 := " <filename>" . A_ScriptDir . "\default.bat" . "</filename>"
ReplaceLine(filePath, lineNumToReplace, newLine)
ReplaceLine(filePath, lineNumToReplace2, newLine2)
filePath := "playercorefactory2.xml"
ReplaceLine(filePath, lineNumToReplace, newLine)
ReplaceLine(filePath, lineNumToReplace2, newLine2)
filePath := "Instructions.txt"
lineNumToReplace := 3
newLine := A_AppData . "\Kodi\userdata"
ReplaceLine(filePath, lineNumToReplace, newLine)
FileCreateShortcut, %A_ScriptDir%\default.bat, %A_Desktop%\FFMPEG_Recorder Default Change.lnk, %A_ScriptDir%, , FFMPEG_Recorder Default Change, %A_ScriptDir%\Switch.ico
Run, Instructions.txt
ExitApp
}
IniRead, ffmpeg, ffmpeg.ini, Init, ffmpeg
IniRead, ffplay, ffmpeg.ini, Init, ffplay
IniRead, outputfolder, ffmpeg.ini, Init, outputfolder
IniRead, container, ffmpeg.ini, Options, container
IniRead, ffcommand, ffmpeg.ini, Options, ffcommand
IniRead, timestamp, ffmpeg.ini, Options, timestamp
IniRead, subs, ffmpeg.ini, Options, subs
RegExMatch(Incoming, "^[a-zA-Z]{1,5}:.*?(?=[|]|$)", Link0)
Link:= chr(34) . Link0 . chr(34)
RegExMatch(Incoming, "(?i)(?<=user-agent=)(.*?)(?=&|$)", Uagent0)
if (Uagent0)
Uagent:= "-user_agent " . chr(34) . Uagent0 . chr(34)
RegExMatch(Incoming, "(?i)(?<=Referer=)(.*?)(?=&|$)", Referer0)
if (Referer0)
Referer:= "-referer " . chr(34) . Referer0 . chr(34)
RegExMatch(Incoming, "(?i)(?<=Cookie=)(.*?)(?=&|$)", Cookie0)
if (Cookie0)
Cookie:= "-cookies " . chr(34) . Cookie0 . chr(34)
if (timestamp <> "on")
Drawtext =
PathFile := chr(34) . outputfolder . "\" . Datefile . container . chr(34)
Recorder := chr(34) . ffmpeg . chr(34)
Mplayer := chr(34) . ffplay . chr(34)
Progress,B2 fs16 c0 zh0  w340 h105 cbBlack,Press "1" Download Only`nPress "2" Download + Watch`nPress "3" Watch Only`nPress "4" Download with yt-dlp
Loop {
If (getKeyState("1", "P")) or (getKeyState("Numpad1", "P"))
gosub, Label1
else if (getKeyState("2", "P")) or (getKeyState("Numpad2", "P"))
gosub, Label2
else if (getKeyState("3", "P")) or (getKeyState("Numpad3", "P"))
gosub, Label3
else if (getKeyState("4", "P")) or (getKeyState("Numpad4", "P"))
gosub, Label4
else if (GetKeyState("Escape", "P")) {
Progress, off
return
}
Sleep 50
}

label1:
Progress, off
gosub, GetSubs
Cmd := Recorder . " " . Uagent . " " . Referer . " " . Cookie . " -i " . Link . " " . ffcommand . " " . PathFile . " " . SubsFile
Clipboard := Cmd
Run, %Cmd%
ExitApp
label2:
Progress, off
gosub, GetSubs
Run, %comspec% /c "%Recorder% %Uagent% %Referer% %Cookie% -i %Link% %ffcommand% %PathFile% %SubsFile% -c copy -f mpegts - | %Mplayer% -fs %Drawtext% -autoexit -"
WinWait, ahk_exe cmd.exe, , 2
WinWaitClose, ahk_exe cmd.exe
ExitApp
label3:
Progress, off
Run, %Mplayer% -fs -autoexit %Uagent% %Referer% %Cookie% -i %Link%
WinWait, ahk_exe ffplay.exe, , 2
WinWaitClose, ahk_exe ffplay.exe
ExitApp

label4:
Progress, off
q := chr(34)
IniRead, ytdlp, %IniName%, Init, ytdlp
IniRead, ytcfg, %IniName%, Init, ytdlpconfig
if !FileExist(ytdlp) or !FileExist(ytcfg)
{
MsgBox, 48, Attention!, yt-dlp.exe or its config file was not found.`nDelete %IniName% and run the setup again.
ExitApp
}
SplitPath, ffmpeg,, ffdir
YtArgs := " --config-locations " . q . ytcfg . q . " --ffmpeg-location " . q . ffdir . q
if (Uagent0 != "")
YtArgs .= " --user-agent " . q . Uagent0 . q
if (Referer0 != "")
YtArgs .= " --referer " . q . Referer0 . q
if (Cookie0 != "")
YtArgs .= " --add-header " . q . "Cookie:" . Cookie0 . q
; Output folder and file name are added only if the config doesn't set them
FileRead, cfgtxt, %ytcfg%
if !RegExMatch(cfgtxt, "m)^\s*(-P|--paths)[\s=]")
YtArgs .= " -P " . q . outputfolder . q
if !RegExMatch(cfgtxt, "m)^\s*(-o|--output)[\s=]")
YtArgs .= " -o " . q . Datefile . "%(ext)s" . q
YtCmd := q . ytdlp . q . YtArgs . " " . Link
Clipboard := YtCmd
Run, %comspec% /c "%YtCmd% || pause"
ExitApp

GetSubs:
SubsFile := ""
if (subs = "yes")
{
SplitPath, ffmpeg,, ffdir
SubIdx := FindTextSubtitle(ffdir . "\ffprobe.exe", Link0, Uagent, Referer, Cookie)
if (SubIdx != "")
SubsFile := "-map 0:s:" . SubIdx . " " . chr(34) . outputfolder . "\" . Datefile . "srt" . chr(34)
}
return

; Returns the position (0,1,2...) of the first TEXT-based subtitle track, i.e. the
; N to use in "-map 0:s:N". Returns "" if the stream has no usable text subtitles OR if
; anything goes wrong (ffprobe missing, error, timeout), so SubsFile is cleared and the
; recording still works. Bitmap tracks (dvb_subtitle, PGS, dvd_subtitle) and teletext
; are skipped because ffmpeg can't convert them to srt.
FindTextSubtitle(ffprobeExe, url, ua := "", ref := "", cookie := "", timeoutMs := 15000) {
    if !FileExist(ffprobeExe)
        return ""

    q   := Chr(34)
    tmp := A_Temp . "\ffprobe_subs_" . A_TickCount . ".txt"
    FileDelete, %tmp%

    ; The "__OK__" marker is appended only if ffprobe exits successfully, so a
    ; failed or killed run can never be mistaken for "no subtitles".
    cmd := q . ffprobeExe . q . " -v error -rw_timeout 15000000"
         . " -select_streams s -show_entries stream=index,codec_name -of csv=p=0 "
         . ua . " " . ref . " " . cookie . " -i " . q . url . q
         . " > " . q . tmp . q . " 2>nul && echo __OK__>> " . q . tmp . q

    Run, % ComSpec . " /c " . q . cmd . q, , Hide, pid

    start := A_TickCount
    Loop {
        Process, Exist, %pid%
        if !ErrorLevel
            break
        if (A_TickCount - start > timeoutMs) {
            RunWait, taskkill /PID %pid% /T /F, , Hide
            FileDelete, %tmp%
            return ""
        }
        Sleep, 100
    }

    FileRead, out, %tmp%
    FileDelete, %tmp%

    if !InStr(out, "__OK__")
        return ""

    pos := 0
    Loop, Parse, out, `n, `r
    {
        if (A_LoopField = "" || A_LoopField = "__OK__")
            continue
        codec := ""
        if RegExMatch(A_LoopField, "^\d+,(\w+)", m)
            codec := m1
        if RegExMatch(codec, "i)^(webvtt|mov_text|subrip|srt|ass|ssa|text|microdvd|subviewer1?|sami|jacosub|mpl2|pjs|realtext|stl|vplayer)$")
            return pos
        pos++
    }
    return ""
}

UrlDecode(str) {
    pos := 1
    while (pos := RegExMatch(str, "i)%([\da-f]{2})", m, pos)) {
        char := Chr("0x" . m1)
        str := SubStr(str, 1, pos - 1) . char . SubStr(str, pos + 3)
        pos += StrLen(char)
    }
    return str
}

ReplaceLine(filePath, lineNum, text) {
   oFile := FileOpen(filePath, "rw")
   start := oFile.Pos
   Loop % lineNum {
      line := oFile.ReadLine()
      if (A_Index = lineNum - 1)
         linePos := oFile.Pos
      if (A_Index = lineNum && notEOF := true)
         rest := oFile.Read()
   } until oFile.AtEOF
   if notEOF {
      oFile.Pos := linePos
      oFile.Write( text . RegExReplace(line, "[^`r`n]+") )
      oFile.Write(rest)
      oFile.Length := oFile.Pos
   }
   oFile.Close()
}
