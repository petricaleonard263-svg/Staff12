local Players=game:GetService('Players')
local UIS=game:GetService('UserInputService')
local p=Players.LocalPlayer
local remote=game:GetService('ReplicatedStorage'):WaitForChild('NexusAdminCommand')
if not remote:InvokeServer('__access') then return end
local gui=Instance.new('ScreenGui'); gui.Name='NexusAdmin'; gui.ResetOnSpawn=false; gui.Parent=p:WaitForChild('PlayerGui')
local frame=Instance.new('Frame'); frame.Size=UDim2.new(0.9,0,0,340); frame.Position=UDim2.new(.5,0,1,-25); frame.AnchorPoint=Vector2.new(.5,1); frame.BackgroundColor3=Color3.fromRGB(22,20,30); frame.Parent=gui
local limit=Instance.new('UISizeConstraint',frame); limit.MaxSize=Vector2.new(490,340)
Instance.new('UICorner',frame).CornerRadius=UDim.new(0,14)
local function text(class,y,height,value)
 local t=Instance.new(class); t.Position=UDim2.new(0,14,0,y); t.Size=UDim2.new(1,-28,0,height); t.BackgroundTransparency=1; t.TextColor3=Color3.fromRGB(235,230,250); t.Font=Enum.Font.Gotham; t.TextSize=15; t.Text=value; t.TextXAlignment=Enum.TextXAlignment.Left; t.Parent=frame; return t
end
local header=text('TextLabel',8,30,'NEXUS ADMIN  /  v0.0.1'); header.TextColor3=Color3.fromRGB(185,130,255)
local input=text('TextBox',45,38,''); input.PlaceholderText=';help — enter a command'; input.ClearTextOnFocus=false; input.BackgroundTransparency=0; input.BackgroundColor3=Color3.fromRGB(40,35,55); Instance.new('UICorner',input)
local output=text('TextLabel',92,48,'Press RightShift to toggle panel'); output.TextWrapped=true
local help=text('TextLabel',145,180,''); help.TextWrapped=true; help.TextYAlignment=Enum.TextYAlignment.Top
local descriptions={'speed 32 • jump 80 • sit • stand','freeze • unfreeze • heal • respawn','fire • sparkles • glow • cleareffects','resetstats • fov 90 • resetfov','dance • dance2 • dance3 • wave • cheer','laugh • point • stopanim • help'}
help.Text=table.concat(descriptions,'\n\n')
local emotes={dance=true,dance2=true,dance3=true,wave=true,cheer=true,laugh=true,point=true}
local function execute(line)
 local cmd,arg=line:lower():match('^%s*;?(%S+)%s*(.-)%s*$')
 if not cmd then return end
 local h=p.Character and p.Character:FindFirstChildOfClass('Humanoid')
 if cmd=='help' then output.Text='Commands listed below.'
 elseif cmd=='fov' or cmd=='resetfov' then workspace.CurrentCamera.FieldOfView=cmd=='resetfov' and 70 or math.clamp(tonumber(arg) or 70,40,100); output.Text='Camera updated'
 elseif emotes[cmd] then
  if not h then return end
  local ok,result=pcall(function() return h:PlayEmote(cmd) end)
  output.Text=ok and result and 'Playing '..cmd or 'Emote unavailable for this avatar'
 elseif cmd=='stopanim' then
  local animator=h and h:FindFirstChildOfClass('Animator'); if animator then for _,track in animator:GetPlayingAnimationTracks() do if track.Priority.Value>=Enum.AnimationPriority.Action.Value then track:Stop() end end end; output.Text='Action animations stopped'
 else local ok,result=pcall(function() return remote:InvokeServer(line) end); output.Text=ok and tostring(result) or 'Server unavailable' end
end
input.FocusLost:Connect(function(enter) if enter then local line=input.Text; input.Text=''; execute(line) end end)
UIS.InputBegan:Connect(function(key,processed) if not processed and key.KeyCode==Enum.KeyCode.RightShift then frame.Visible=not frame.Visible end end)
