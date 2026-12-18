# arknights-PC-software-cursor-switcher-script
For Arknights PC, Windows. Cmd & Powershell script for personal use, to disable/enable software cursor by renaming cursor file, with backup and restore functionality.

# Whats this about
Arknights PC client has this PRTS-hand software cursor, that is both big, lags on any loads, gets into your screenshots...
<img width="685" height="366" alt="{5BA7EFF2-D2ED-4B18-9603-9EC12C9B94A4}" src="https://github.com/user-attachments/assets/dcc470a2-63c3-4dc2-aeac-89edb7caeb7c" />

And its just asset file that can be removed and you get your normal windows cursor back.

But each rare app update with Yostar launcher or running files check with launcher returns its back.
After several such updates it looks like file actually never changes, so script is to stop doing all remembering filename, checking if its still identical, going into folders for file and renaming it manually. Contains several powershell commands to do all that.

# How to use
1. Download raw arknights-PC-software-cursor-switcher.cmd file.
2. Put it near your Arknights or Yostar directories or into them.
3. Run it - cursor file will be found, checked and option will be given to disable it.
<img width="865" height="290" alt="{08929072-76F5-4620-8D85-7A7A7B522F9D}" src="https://github.com/user-attachments/assets/8a25d9b0-b687-4f5a-9ad2-8177cc6edccf" />
4. to restore it back, run script again, restore and restart Arknights
<img width="929" height="291" alt="{46EDBE1A-0F5E-4AAC-B430-8AC9D97EFFEE}" src="https://github.com/user-attachments/assets/6a5b0c10-73ce-4179-bb95-2515fd8b3e8b" />

# Obligatory - Use on own risk warning
It is still 1 game asset modification by renaming it. But overall risk is almost non-existent. Players used this way to remove cursor since PC version release and nothing happened, and there shouldn't even be any checks to detect such small and not important thing, except normal integrity check for corrupted/updated files by launcher and big updates with launcher, and it will simply redownload file and return it. 
