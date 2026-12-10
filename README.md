# FFmpeg Recorder

I got bored testing different addons in regard to downloading videos in kodi, as none of them seems to work the way i want.  
so i decided to make use of ffmpeg configured as an external player.  
By doing that it will be avaliable for all addons that has playable links, and the download for most part goes on in the 
background, so i can continue to use kodi while it is ongoing.

You can even start multiple downloads at the same time if you wish, depending on what source you use.  
Added option is now that you can watch while you are downloading, this is especially useful on livestreams.  
This is done thru a "pipe", so no extra bandwidth is being consumed.

So here's how i do it:

Download ffmpeg from here: [ffmpeg download](https://www.gyan.dev/ffmpeg/builds/ffmpeg-release-essentials.zip) <sup>Permalink</sup>

It's a zip archive, so no installation required, just extract ffmpeg.exe, ffplay.exe & ffprobe.exe to a location of your choice.  
They all have to be in the same folder.  
Also copy [yt-dlp.exe](https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe) <sup>Permalink</sup> and the JavaScript runtime [deno.exe](https://github.com/denoland/deno/releases/latest/download/deno-x86_64-pc-windows-msvc.zip) <sup>Permalink</sup> into the same folder.  
yt-dlp.exe is used for download alternative 4, Changing options for yt-dlp is done with the config file yt-dl-config.txt  
that is located in the install folder.

For this purpose i have made a custom program to simplify, called FFMPEG_Recorder.exe that you can find a link to at the bottom.

Download it and put in the same folder as ffmpeg.exe,
or some other permanent location from where it will work as a "dummy player" before running it.

Now start FFMPEG_Recorder.exe, and point to the location of ffmpeg.exe, 
after that you will be prompted for a download location for the videos.  
After execution, 2 xml files will be created in the same folder as FFMPEG_Recorder.exe, 
that is playercorefactory.xml & playercorefactory2.xml.

Copy those to the %APPDATA%\Kodi\userdata\ folder.

On the desktop a shortcut will be created called "FFMPEG_Recorder Default Change" that 
toggles between the 2 xml files, making FFMPEG_Recorder.exe default player.

This is sometimes necessary, as **some addons don't respect the "Play using.." context menu** 
and will revert to the default player, and others wont display a context menu at all.

Press `Q` to stop an ongoing recording/download.   
Press `Esc` to exit the download dialog. 

Default container format is mp4, but you can change it by editing the Options   
section in ffmpeg.ini to any of the formats supported by ffmpeg, and there are plenty.

In the Options section you can also edit the timestamp switch to off, 
if you don't like it in the view window.  
Recorded video don't have a timestamp.  
If a stream offers subtitles* they will be downloaded, to turn this off change  
subs=yes to subs=no in ffmpeg.ini      
<sub>*(Downloading of subtitles uses ffprobe so there can be a small delay before the download starts as the stream needs to be analyzed)</sub>

Created in Autohotkey

_Update 2026-12-06 **v1.6**_  
 - _Added download with **yt-dlp**_
 - _Added download of **subtitles** if available_
 - _Added switch playercorefactory.xml option to external player menu, (As it's own player)_
 - _Added press `Esc` to exit the download dialog_
 - _Updated information how to download videos from the You Tube add-on_
 - _Player string sent to FFmpeg or yt-dlp copied to clipboard, (Can be pasted into notepad)_

If you have installed it before, simply overwrite the old exe with the new one and delete ffmpeg.ini to restart setup.    
If playercorefactory.xml, playercorefactory2.xml or Instructions.txt are present in the install folder, have them removed    
so new ones can be written before executing FFMPEG_Recorder.exe the first time.

Download here: [FFMPEG_Recorder.zip](https://github.com/dobbelina/Playground/releases/latest/download/FFMPEG_Recorder.zip)  

![GitHub release (latest by date)](https://img.shields.io/github/downloads/dobbelina/Playground/latest/total)
![GitHub Releases (by Release)](https://img.shields.io/github/downloads/dobbelina/Playground/v1.5-Windows/total)

## Screenshot

<p align="center"><img src="FFmpeg_Recorder.png" width="600" /></p> 

---

# Auto-Resume Livestreams In Kodi

So what does it do?

It checks the colour on 2 different coordinates every 2 seconds on the screen.

As soon as a video or stream cuts of or ends it hits p, (Play) resuming whatever you are watching,

as the colour of your 2 screen coordinates will match.

When executed the first time the user can input what command to send to kodi,(p = play)

and an appropriate shortcut key to toggle the function on and off.

After that you get prompted to click twice on 2 different coordinates in the

skin, when the player is idle.

Preferably in an area that is consistent among the different addons.

When setup is finished you hear 2 short beeps.

All settings get saved in the file 2-Coordinates.ini that gets created in the same folder as the exe.

To re-run the setup, simply delete the ini file.

Confluence skin recommended.

Created in Autohotkey

Download here: https://github.com/dobbelina/Playground/releases/download/v1.0-Windows/Replay.zip

![GitHub Releases (by Release)](https://img.shields.io/github/downloads/dobbelina/Playground/v1.0-Windows/total)
