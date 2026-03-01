# How to Know Rojo is Syncing

## Visual Indicators

### 1. Rojo Plugin Panel
- Look at the **Rojo panel** (usually on the right side or in Plugins tab)
- When syncing, you'll see:
  - A **loading/spinning indicator**
  - Status text like "Syncing..." or "Connected"
  - The connection status will show as **green/active**

### 2. Explorer Panel Changes
- Watch the **Explorer** panel (right side of Studio)
- During sync, you'll see:
  - **New items appearing** (scripts, folders, etc.)
  - Items **updating** (if you made changes)
  - Scripts being added to ServerScriptService, StarterGui, etc.

### 3. Output Window
- Open the **Output** window (View → Output, or press `F9`)
- Look for messages like:
  - `"Syncing project..."`
  - `"Files updated"`
  - Or any error messages if something went wrong

### 4. File Changes
- If you **edit a Lua file** and save it:
  - The corresponding script in Studio should update
  - You might see the script "refresh" in the Explorer

## How to Sync

### Method 1: Manual Sync
1. Go to **Plugins** tab
2. Click **Rojo** → **Sync**
3. Wait a few seconds
4. Check Explorer for new/updated items

### Method 2: Auto-Sync (if enabled)
- Some Rojo setups auto-sync when files change
- Check Rojo settings for auto-sync option

## What You Should See After Syncing

After a successful sync, in the **Explorer** you should see:

- **ServerScriptService**:
  - ✅ EntitySpawner (Script)
  - ✅ CombatSystem (Script)
  - ✅ StatSystem (Script)

- **StarterGui**:
  - ✅ MainGUI (ScreenGui)
    - ✅ GUIInit (LocalScript)

- **ReplicatedStorage**:
  - ✅ Modules (Folder)
    - ✅ StatLevels (ModuleScript)
    - ✅ EntityConfig (ModuleScript)
  - ✅ Events (Folder)
    - ✅ SpawnEntity (RemoteEvent)

- **Workspace**:
  - ✅ SpawnPoints (Folder)
  - ✅ Entities (Folder)

## Troubleshooting

**Nothing happens when clicking Sync:**
- Make sure Rojo server is still running (check the terminal window)
- Make sure you're connected (green indicator in Rojo panel)
- Try disconnecting and reconnecting

**Scripts don't appear:**
- Check the Output window for errors
- Verify the file paths in `default.project.json` are correct
- Make sure files exist in the `src` folder

**Scripts appear but have errors:**
- Check the Output window for error messages
- Make sure all required files are synced
- Verify module paths are correct

## Quick Test

1. **Edit a file** (like add a comment to any .lua file)
2. **Save the file**
3. **Click Rojo → Sync** in Studio
4. **Check Explorer** - the script should update
5. **Check Output** - should show sync activity

If you see your scripts appearing/updating in the Explorer, syncing is working! ✅
