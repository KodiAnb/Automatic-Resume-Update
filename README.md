# Automatic-Resume-Update
TRIGGER ONLY WORKS ON MACOS
Clone clone-copy and use main as reference

Whenever I add something to my Resume, I have to download and add it to my Files folder on my computer and Google Drive. This fine for once in a while, but since I add to it every time I apply to jobs, it gets annoying.

My MVP is to rename my old Resume into the date it expires and rename the one in my Google Drive as well. I also want it to copied into my Google Drive. This is all triggered when I download my Resume which to me is name KodiResume.pdf

Stack:
- Bash
- For MacOS trigger: launchd

How to Use:
- Clone the repository
- Make sure you have Google Drive for Desktop installed
- Have a Resumes Folder in both your local machine and Google Drive
- Edit the archive_resume.sh code according to the comments
- Rename the plist script with com.YOURNAME.resume.plist
- Copy the plist into LaunchAgents
   - Run "mkdir -p ~/Library/LaunchAgents"
   - Copy the plist file "cp com.YOURNAME.resume.plist ~/Library/LaunchAgents/"
   - Open the file to edit the comments "open -e ~/Library/LaunchAgents/com.kodi.resume.plist"
- Run "plutil ~/Library/LaunchAgents/com.YOURNAME.resume.plist" terminal
- Should print ok
- Run "launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.YOURNAME.resume.plist" in your terminal
- launchctl list | grep YOURNAME
- Should list com.YOURNAME.resume.
- Grant Full Disk Access: On MacOS  - System Settings -> Privacy & Security -> Full Disk Access -> add /bin/bash
- Grant Notifications

[] Rename Old Resume Files to "Name" + Date
[] Replicate the Same in Google Drive
[x] Run when it goes into Resume Folder INSTEAD runs in Downloads
[x] Add to Linkedin
[x] Add to Github
