# Automatic-Resume-Update
TRIGGER ONLY WORKS ON MACOS

Whenever I add something to my Resume, I have to download and add it to my Files folder on my computer and Google Drive. This fine for once in a while, but since I add to it every time I apply to jobs, it gets annoying.

My MVP is to rename my old Resume into the date it expires and rename the one in my Google Drive as well. I also want it to copied into my Google Drive. This is all triggered when I download my Resume which to me is name KodiResume.pdf

Stack:
- Bash
- For MacOS trigger: launchd

How to Use:
- Clone the repository
- Make sure you have Google Drive for Desktop installed
- Have a Resumes Folder in both your local machine and Google Drive
- Replace lines 4 and 6 to the paths of the folders
- Run "~/Library/LaunchAgents/com.YOURNAME.resume.plist" in your terminal to open up background jobs
- 
- Run "./archive_resume.sh" in your Vscode terminal pointing to the parent folder
