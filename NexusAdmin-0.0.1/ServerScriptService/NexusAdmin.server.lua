local Players = game:GetService('Players')
local RS = game:GetService('ReplicatedStorage')
local remote = Instance.new('RemoteFunction')
remote.Name = 'NexusAdminCommand'
remote.Parent = RS
local ADMINS = {} -- Add trusted numeric Roblox user IDs here.
local last = {}
local function allowed(p)
 return (game.CreatorType == Enum.CreatorType.User and p.UserId == game.CreatorId) or ADMINS[p.UserId] == true or game:GetService('RunService'):IsStudio()
end
local function run(p, line)
 if not allowed(p) then return 'Access denied' end
 if type(line) ~= 'string' or #line > 100 then return 'Invalid command' end
 if os.clock() - (last[p] or -10) < 0.25 then return 'Slow down' end
 last[p] = os.clock()
 local cmd,arg = line:lower():match('^%s*;?(%S+)%s*(.-)%s*$')
 local c = p.Character
 local h = c and c:FindFirstChildOfClass('Humanoid')
 local r = c and c:FindFirstChild('HumanoidRootPart')
 if not h or not r then return 'Character unavailable' end
 local function effect(class,name)
  local old = r:FindFirstChild(name)
  if old then old:Destroy() end
  local e = Instance.new(class); e.Name = name; e.Parent = r; return e
 end
 if cmd == 'speed' then h.WalkSpeed = math.clamp(tonumber(arg) or 16,0,100)
 elseif cmd == 'jump' then h.UseJumpPower = true; h.JumpPower = math.clamp(tonumber(arg) or 50,0,150)
 elseif cmd == 'sit' then h.Sit = true
 elseif cmd == 'stand' then h.Sit = false
 elseif cmd == 'freeze' then r.Anchored = true
 elseif cmd == 'unfreeze' then r.Anchored = false
 elseif cmd == 'fire' then effect('Fire','NexusFire')
 elseif cmd == 'sparkles' then effect('Sparkles','NexusSparkles')
 elseif cmd == 'glow' then local l=effect('PointLight','NexusGlow'); l.Color=Color3.fromRGB(170,100,255); l.Range=15; l.Brightness=3
 elseif cmd == 'cleareffects' then for _,v in r:GetChildren() do if v.Name:sub(1,5)=='Nexus' then v:Destroy() end end
 elseif cmd == 'heal' then h.Health=h.MaxHealth
 elseif cmd == 'respawn' then p:LoadCharacter()
 elseif cmd == 'resetstats' then h.WalkSpeed=16; h.UseJumpPower=true; h.JumpPower=50; r.Anchored=false
 else return 'Unknown command: '..tostring(cmd) end
 return 'OK: '..cmd
end
remote.OnServerInvoke = function(p,line)
 if line == '__access' then return allowed(p) end
 local ok,result=pcall(run,p,line)
 return ok and result or 'Command failed'
end
Players.PlayerRemoving:Connect(function(p) last[p]=nil end)
