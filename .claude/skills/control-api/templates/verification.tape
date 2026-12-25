Output posting.mp4
Set Shell bash
Set Columns 160
Set Rows 48
Set FontSize 16
Set Framerate 10
Set TypingSpeed 1ms
Hide
Type "tmux -L {socket} attach-session -r -t verify"
Enter
Wait+Screen@15s /VERIFY READY/
Show
{cases}
Wait+Screen@60s /VERIFICATION COMPLETE|HALTED/
Sleep 500ms
Screenshot frames/summary.png
Sleep 2s
