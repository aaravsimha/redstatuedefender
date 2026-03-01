# Next Steps - Your Game is Ready!

## ✅ Rojo is Connected!

Now you need to sync your project files into Roblox Studio.

## Step 1: Sync Your Project

1. In Roblox Studio, make sure you're in the **Plugins** tab
2. Click **Rojo** → **Sync** (or look for a "Sync" button in the Rojo panel)
3. Wait for the sync to complete - you should see files appearing in the Explorer

## Step 2: What You Should See

After syncing, check the **Explorer** panel (right side of Studio). You should see:

- **ServerScriptService**:
  - EntitySpawner
  - CombatSystem
  - StatSystem

- **StarterGui**:
  - MainGUI (with GUIInit script)

- **ReplicatedStorage**:
  - Modules (StatLevels, EntityConfig)
  - Events (SpawnEntity RemoteEvent)

- **Workspace**:
  - SpawnPoints (folder - will be empty initially)
  - Entities (folder - will be empty initially)

## Step 3: Test Your Game!

1. Click the **Play** button (▶) in Studio
2. You should see a GUI appear with spawn buttons:
   - **Allies**: Weak, Medium, Strong buttons
   - **Enemies**: Weak, Medium, Strong buttons
3. Click any button to spawn entities!
4. Watch as allies and enemies automatically fight each other

## Step 4: Spawn Points

The spawn points will be created automatically when you first spawn an entity. You should see:
- **Blue spawn pads** on the left (for allies)
- **Red spawn pads** on the right (for enemies)

## Troubleshooting

**GUI doesn't appear:**
- Make sure you clicked **Play** (not just opened the place)
- Check the **Output** window for any errors
- Make sure GUIInit script is in StarterGui → MainGUI

**Entities don't spawn:**
- Check the **Output** window for error messages
- Make sure all scripts synced correctly
- Verify RemoteEvent exists in ReplicatedStorage → Events

**Combat not working:**
- Check Output window for errors
- Make sure CombatSystem script is running
- Verify entities are being created with stats

## What to Try

1. Spawn a few weak allies
2. Spawn a few weak enemies
3. Watch them automatically fight!
4. Try different combinations (strong vs weak, etc.)
5. Notice the health bars above each entity

## Making Changes

If you edit any Lua files:
1. Save the file
2. Click **Rojo** → **Sync** again in Studio
3. The changes will be updated automatically!

Enjoy your game! 🎮
