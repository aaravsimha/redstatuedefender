# Fix Rojo Permission Error

## Error Message
"Plugin 'Rojo' was denied script injection permission. You can grant this permission in the Plugin Manager."

## Solution: Grant Script Injection Permission

### Step 1: Open Plugin Manager
1. In Roblox Studio, go to the **Home** tab (or any tab)
2. Click **Plugin Manager** (usually in the top toolbar, or go to **File** → **Plugin Manager**)
   - Alternatively, press `Ctrl + Shift + P` and search for "Plugin Manager"

### Step 2: Find Rojo Plugin
1. In the Plugin Manager window, look for **Rojo** in the list of plugins
2. You should see it listed with version 7.6.1

### Step 3: Enable Script Injection
1. Find the **Rojo** plugin in the list
2. Look for a checkbox or toggle for **"Script Injection"** or **"Allow Script Injection"**
3. **Check/Enable** this permission
4. You may see a warning - click **Allow** or **Yes** to confirm

### Step 4: Try Connecting Again
1. Go back to **Plugins** tab
2. Click **Rojo** → **Connect**
3. Enter: `localhost:34872`
4. Click **Connect**
5. Then click **Rojo** → **Sync**

## Alternative: Plugin Security Settings

If you don't see the option in Plugin Manager:

1. Go to **File** → **Settings** → **Security** (or **Studio Settings** → **Security**)
2. Look for **Plugin Security** or **Script Injection** settings
3. Enable **"Allow Script Injection"** for plugins
4. You may need to restart Studio

## Still Having Issues?

- Make sure you're using the latest Rojo plugin
- Try restarting Roblox Studio after enabling the permission
- Check if Windows Defender or antivirus is blocking Roblox Studio

## Why This Permission is Needed

Rojo needs script injection permission to sync your Lua files from your computer into Roblox Studio. This is a security feature to prevent malicious plugins from running unauthorized code.
