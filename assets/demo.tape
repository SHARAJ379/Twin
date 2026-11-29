# Twin README demo. Regenerate from the repo root with:
#   vhs assets/demo.tape
# Needs vhs (https://github.com/charmbracelet/vhs), ttyd and ffmpeg on PATH,
# PowerShell, `twin` on PATH (npm install -g @sharaj379/twin) and `npm ci`
# already run in examples/broken-express and examples/fixed-express.
#
# The hidden setup below drops the two INFO lines that print local paths (the
# report directory and a temp-directory note, both of which include the user's
# home path) so no local path ever appears in the GIF, forces UTF-8 so the
# check marks render, and prints the exit code after each run.

Output assets/demo.gif

Set Shell "powershell"
Set FontSize 15
Set Width 1500
Set Height 820
Set Padding 20
Set Theme "Catppuccin Mocha"
Set TypingSpeed 35ms
Set PlaybackSpeed 2
Set CursorBlink false

Hide
Type `function prompt { '$ ' }; [Console]::OutputEncoding = [Text.Encoding]::UTF8; $env:FORCE_COLOR = '1'; Remove-Item Env:CLAUDE_CODE_CHILD_NOTES_DIR -ErrorAction SilentlyContinue; function twin { & (Get-Command twin.cmd -CommandType Application).Source @args 2>$null | Where-Object { $_ -notmatch 'report saved|note:' }; Write-Host "exit code: $LASTEXITCODE" }; Clear-Host`
Enter
Sleep 1s
Show

# 1. The broken app: sessions live in one server's memory
Type "cd examples/broken-express"
Enter
Sleep 400ms
Type "twin run"
Enter
Wait+Screen@90s /exit code/
Sleep 4s

# 2. The fixed app: sessions signed with a shared secret
Hide
Type "Clear-Host"
Enter
Sleep 300ms
Show
Type "cd ../fixed-express"
Enter
Sleep 400ms
Type "twin run"
Enter
Wait+Screen@90s /exit code/
Sleep 4s

Hide
Type "cd ../..; Remove-Item -Recurse -Force examples/*/.twin"
Enter
Sleep 300ms
