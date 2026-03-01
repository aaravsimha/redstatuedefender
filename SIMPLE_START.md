# Simple Rojo Server Start Guide

## Quick Start

The server needs to be running in a **visible window** so you can see if there are any errors.

## Method 1: Use the Batch File (Easiest)

1. **Double-click** `start-rojo.bat` in the `roblox-game` folder
2. A window will open showing the server status
3. You should see: `Rojo server listening on 127.0.0.1:34872`
4. **Keep this window open!**
5. In Studio, connect to: `localhost:34872`

## Method 2: Manual Start (PowerShell)

1. Open PowerShell
2. Run these commands:
   ```powershell
   cd "C:\Sangram Coding\Copy Helper\roblox-game"
   C:\Users\sangr\AppData\Local\rojo\rojo.exe serve
   ```
3. **Keep this window open!**
4. In Studio, connect to: `localhost:34872`

## What You Should See

When the server starts successfully, you'll see:
```
Rojo server listening on 127.0.0.1:34872
```

If you see an error instead, that tells us what's wrong!

## Connecting in Studio

1. Open Roblox Studio
2. Go to **Plugins** tab
3. Click **Rojo** → **Connect**
4. Enter: `localhost:34872`
5. Click **Connect**
6. Once connected, click **Rojo** → **Sync**

## Common Issues

**"Connection refused"**
- Make sure the server window is still open
- Check that you see "listening on..." in the server window
- Try `127.0.0.1:34872` instead of `localhost:34872`

**Server window closes immediately**
- There's an error in the project file
- Check the error message before it closes
- Verify you're in the `roblox-game` folder

**"Port already in use"**
- Another Rojo server might be running
- Close all Rojo server windows
- Try a different port: `rojo serve --port 34873`

## Need Help?

Check `TROUBLESHOOTING.md` for more detailed help.
