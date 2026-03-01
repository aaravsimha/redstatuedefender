# Rojo Connection Troubleshooting

## Server Status

I've started the Rojo server in a new PowerShell window. You should see a window that says "Rojo Server Starting..." with the server output.

## Connection Steps

1. **Check the server window** - You should see output like:
   ```
   Rojo server listening on 127.0.0.1:34872
   ```

2. **In Roblox Studio:**
   - Go to **Plugins** tab
   - Click **Rojo** → **Connect**
   - Try these connection URLs (one at a time):
     - `localhost:34872`
     - `127.0.0.1:34872`
     - `0.0.0.0:34872`

## Common Issues

### Issue: "Connection refused" or "Unable to connect"

**Solutions:**
1. Make sure the server window is still open and running
2. Check the port number in the server window matches what you're connecting to
3. Try closing and reopening the server:
   - Close the server window
   - Run `start-rojo.bat` from the roblox-game folder
4. Check Windows Firewall - it might be blocking the connection
5. Try a different port:
   ```powershell
   cd "C:\Sangram Coding\Copy Helper\roblox-game"
   C:\Users\sangr\AppData\Local\rojo\rojo.exe serve --port 34873
   ```
   Then connect to `localhost:34873` in Studio

### Issue: Server window closes immediately

**This means there's an error. Check:**
1. Make sure you're in the correct directory (roblox-game folder)
2. Verify `default.project.json` exists
3. Check for syntax errors in the project file

### Issue: "Project file not found"

**Solution:**
- Make sure you're running the server from the `roblox-game` folder
- Verify `default.project.json` exists in that folder

### Issue: Files sync but scripts don't work

**Solutions:**
1. Make sure you clicked **Play** in Studio (not just opened the place)
2. Check the **Output** window in Studio for errors
3. Verify all file paths in `default.project.json` are correct

## Manual Server Start

If the automatic start didn't work, manually start the server:

1. Open PowerShell or Command Prompt
2. Navigate to the project:
   ```powershell
   cd "C:\Sangram Coding\Copy Helper\roblox-game"
   ```
3. Start the server:
   ```powershell
   C:\Users\sangr\AppData\Local\rojo\rojo.exe serve
   ```
4. Keep this window open and connect from Studio

## Alternative: Use the Batch File

Double-click `start-rojo.bat` in the roblox-game folder. This will:
- Show you any error messages
- Keep the window open so you can see the server status

## Still Having Issues?

1. Check the server window for error messages
2. Try restarting both the server and Roblox Studio
3. Make sure no other program is using port 34872
4. Check Windows Firewall settings
