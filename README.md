# chris_core

A lightweight, modular framework for FiveM servers, written in Lua.

**Features**
- Automatic player loading and creation (keyed by Rockstar license)
- Cash and bank accounts
- Jobs with grades and automatic paychecks
- Persistent metadata and last position
- Autosave, save-on-disconnect, save-on-resource-stop
- Admin commands and a clean export API for your other resources

## Requirements
- [oxmysql](https://github.com/overextended/oxmysql)
- `spawnmanager` (ships with FiveM)
- OneSync enabled (needed to save player position server-side)

## Installation
1. Drop the `chris_core` folder into your `resources` directory.
2. The table `chris_players` is created automatically on first start (or import `sql/chris.sql` manually).
3. Add to `server.cfg`, **after** `oxmysql`:

```cfg
ensure oxmysql
ensure chris_core

# Admin permission for chris_core commands
add_ace group.admin chris.admin allow
add_principal identifier.license:YOUR_LICENSE_HERE group.admin
```

## Configuration
Everything lives in `config.lua`: starting money, default job/spawn, save and paycheck intervals, and the job list.

## Commands
| Command | Who | Description |
|---|---|---|
| `/money` | Everyone | Show your cash and bank |
| `/job` | Everyone | Show your job and pay |
| `/setjob [id] [job] [grade]` | Admin | Set a player's job |
| `/givemoney [id] [cash\|bank] [amount]` | Admin | Add money |
| `/setmoney [id] [cash\|bank] [amount]` | Admin | Set money |
| `/saveall` | Admin | Save all online players |

## Server exports
```lua
exports.chris_core:GetPlayerData(src)
exports.chris_core:IsLoaded(src)
exports.chris_core:GetPlayers()
exports.chris_core:GetMoney(src, 'cash')
exports.chris_core:AddMoney(src, 'bank', 500, 'reason')
exports.chris_core:RemoveMoney(src, 'cash', 100, 'reason')   -- returns false if insufficient
exports.chris_core:SetMoney(src, 'cash', 1000)
exports.chris_core:GetJob(src)
exports.chris_core:SetJob(src, 'police', 1)
exports.chris_core:GetMetadata(src, 'hunger')
exports.chris_core:SetMetadata(src, 'hunger', 80)
exports.chris_core:Notify(src, 'Hello!', 'info')
```

## Client exports
```lua
exports.chris_core:GetPlayerData()
exports.chris_core:IsLoaded()
```

## Events
Server (listen with `AddEventHandler`):
- `chris:playerLoaded` `(src, data)`
- `chris:playerDropped` `(src)`
- `chris:moneyChanged` `(src, account, amount, action, reason)`
- `chris:jobChanged` `(src, job)`

Client:
- `chris:playerLoaded` `(data)`
- `chris:dataUpdated` `(data)`

## Example
```lua
RegisterCommand('buycoffee', function(src)
    if exports.chris_core:RemoveMoney(src, 'cash', 5, 'coffee') then
        exports.chris_core:Notify(src, 'Enjoy your coffee!', 'success')
    else
        exports.chris_core:Notify(src, 'Not enough cash.', 'error')
    end
end)
```

## Push to GitHub
```bash
cd chris_core
git init
git add .
git commit -m "Initial commit: chris_core framework"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/chris_core.git
git push -u origin main
```

## License
MIT
