(function()
local P=game:GetService("Players")
local RS=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local TWS=game:GetService("TweenService")
local lp=P.LocalPlayer
local FS={}
local A,ON={},{}
local CFG={walk=32,aimd=200,aims=50,efrd=200,espd=1000,npcd=500,pks=10,itmd=300,runs=50,flng=100,lmp=100}
local function hum() local c=lp.Character return c and c:FindFirstChildOfClass("Humanoid") end
local function root() local c=lp.Character return c and c:FindFirstChild("HumanoidRootPart") end
local gui=Instance.new("ScreenGui")
gui.Name="NovaGen" gui.ResetOnSpawn=false
pcall(function() gui.Parent=(gethui and gethui()) or game:GetService("CoreGui") end)
if not gui.Parent then gui.Parent=lp:WaitForChild("PlayerGui") end
local FT=Enum.Font.FredokaOne
local WH,BK=Color3.new(1,1,1),Color3.new(0,0,0)
local GRN=Color3.fromRGB(60,200,90)
local GRY=Color3.fromRGB(60,60,66)
local function round(o,r) local c=Instance.new("UICorner") c.CornerRadius=UDim.new(0,r) c.Parent=o end
local function stroke(o,t,c)
local s=Instance.new("UIStroke") s.Color=c or WH s.Thickness=t s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border s.Parent=o
return s
end
local function lab(p,t,sz,cls)
local l=Instance.new(cls or "TextLabel")
l.BackgroundTransparency=1 l.Text=t l.Font=FT l.TextSize=sz
l.TextColor3=WH l.TextStrokeColor3=BK l.TextStrokeTransparency=0 l.Parent=p
return l
end
local function blk(par,pos,size,tr,rad,th)
local f=Instance.new("Frame")
f.Position=pos f.Size=size f.BackgroundColor3=BK f.BackgroundTransparency=tr or 0.2 f.BorderSizePixel=0 f.Parent=par
round(f,rad or 8) stroke(f,th or 1.5)
return f
end
local function soft(o)
for _,d in ipairs(o:GetDescendants()) do
if d:IsA("UIStroke") then d.Transparency=0.25
elseif d:IsA("TextLabel") then d.TextTransparency=0.15 d.TextStrokeTransparency=0.4
elseif d:IsA("ImageLabel") then
d.ImageTransparency=0.2
if d.BackgroundTransparency<1 then d.BackgroundTransparency=0.4 end
elseif d:IsA("Frame") and d.BackgroundTransparency<1 then d.BackgroundTransparency=math.max(d.BackgroundTransparency,0.4) end
end
end
local function jn(a,b,col)
pcall(function()
local f=Instance.new("Frame") f.Size=UDim2.fromOffset(240,40) f.AnchorPoint=Vector2.new(0.5,1) f.Position=UDim2.new(0.5,0,1,-20)
f.BackgroundColor3=BK f.BackgroundTransparency=0.2 f.BorderSizePixel=0 f.Parent=gui
round(f,10) stroke(f,1.5,col or WH)
local l=lab(f,a..": "..b,13) l.Size=UDim2.new(1,-12,1,0) l.Position=UDim2.fromOffset(6,0) l.TextWrapped=true
game:GetService("Debris"):AddItem(f,2.5)
end)
end
local NH,NC
NC=0
local function nt(txt,big)
pcall(function()
if not NH or not NH.Parent then
NH=Instance.new("Frame")
NH.AnchorPoint=Vector2.new(0.5,1) NH.Position=UDim2.new(0.5,0,1,-10) NH.Size=UDim2.fromOffset(280,160)
NH.BackgroundTransparency=1 NH.BorderSizePixel=0 NH.Parent=gui
local ly=Instance.new("UIListLayout") ly.Padding=UDim.new(0,3) ly.SortOrder=Enum.SortOrder.LayoutOrder
ly.VerticalAlignment=Enum.VerticalAlignment.Bottom ly.HorizontalAlignment=Enum.HorizontalAlignment.Center ly.Parent=NH
end
NC=NC+1
local f=blk(NH,UDim2.new(),UDim2.fromOffset(big and 270 or 150,big and 38 or 16),0.15,big and 10 or 5,1)
f.LayoutOrder=NC
local l=lab(f,txt,big and 18 or 9) l.Size=UDim2.new(1,-6,1,0) l.Position=UDim2.fromOffset(3,0) l.TextTruncate=Enum.TextTruncate.AtEnd
game:GetService("Debris"):AddItem(f,2)
end)
end
local FC={}
local function isF(pl)
local v=FC[pl.UserId]
if v==nil then
FC[pl.UserId]=false
task.spawn(function()
local ok,r=pcall(function() return lp:IsFriendsWith(pl.UserId) end)
FC[pl.UserId]=(ok and r) and true or false
end)
return false
end
return v
end
local function numBox(par,x,key,lo,hi)
local bx=Instance.new("TextBox")
bx.Size=UDim2.fromOffset(60,24) bx.AnchorPoint=Vector2.new(1,0.5) bx.Position=UDim2.new(1,x,0.5,0)
bx.BackgroundColor3=BK bx.TextColor3=WH bx.Font=FT bx.TextSize=14 bx.ClearTextOnFocus=false bx.Text=tostring(CFG[key]) bx.Parent=par
round(bx,6) stroke(bx,1.5)
bx.FocusLost:Connect(function()
local n=tonumber(bx.Text)
if n then CFG[key]=math.clamp(math.floor(n),lo,hi) end
bx.Text=tostring(CFG[key])
end)
return bx
end
local function numRow(par,pos,text,key,lo,hi)
local r=blk(par,pos,UDim2.new(1,0,0,30),0.3,8,1.5)
local l=lab(r,text,13) l.Position=UDim2.fromOffset(8,0) l.Size=UDim2.new(1,-78,1,0) l.TextXAlignment=Enum.TextXAlignment.Left
return numBox(r,-6,key,lo,hi),r
end
local function mkTog(par,pos,size,txt,init,cb)
local b=lab(par,txt,12,"TextButton")
b.Position=pos b.Size=size b.BackgroundTransparency=0 b.AutoButtonColor=false b.BorderSizePixel=0
round(b,8) stroke(b,1.5)
local v=init
local function paint() b.BackgroundColor3=v and GRN or GRY end
paint()
b.MouseButton1Click:Connect(function() v=not v paint() cb(v) pcall(nt,txt..": "..(v and "Hidup" or "Mati")) end)
return b
end
local function mkFrame(title,w,h,pos,mini)
local f=Instance.new("Frame")
f.Size=UDim2.fromOffset(w,h) f.Position=pos f.BackgroundColor3=BK f.BackgroundTransparency=0.2 f.BorderSizePixel=0 f.Active=true f.Parent=gui
round(f,12) stroke(f,2)
local HH=mini and 16 or 24
local hd=blk(f,UDim2.fromOffset(mini and 3 or 5,mini and 3 or 5),UDim2.new(1,mini and -6 or -10,0,HH),0.2,mini and 5 or 8,mini and 1 or 1.5)
hd.Active=true
local tl=lab(hd,title,mini and 8 or 13) tl.Position=UDim2.fromOffset(mini and 4 or 8,0) tl.Size=UDim2.new(1,mini and -38 or -68,1,0) tl.TextXAlignment=Enum.TextXAlignment.Left tl.TextTruncate=Enum.TextTruncate.AtEnd
local locked=false
local lk=lab(hd,"🔓",mini and 8 or 13,"TextButton") lk.Size=UDim2.fromOffset(mini and 16 or 28,HH) lk.Position=UDim2.new(1,mini and -16 or -28,0,0)
lk.MouseButton1Click:Connect(function() locked=not locked lk.Text=locked and "🔒" or "🔓" end)
local body=Instance.new("Frame")
body.Position=UDim2.fromOffset(mini and 4 or 6,mini and 24 or 36) body.Size=UDim2.new(1,mini and -8 or -12,1,mini and -28 or -42) body.BackgroundTransparency=1 body.BorderSizePixel=0 body.Parent=f
local open=true
local cb=lab(hd,">",mini and 9 or 14,"TextButton") cb.Size=UDim2.fromOffset(mini and 16 or 24,HH) cb.Position=UDim2.new(1,mini and -32 or -54,0,0) cb.Rotation=90
cb.MouseButton1Click:Connect(function()
open=not open
cb.Rotation=open and 90 or -90
body.Visible=open
f.Size=open and UDim2.fromOffset(w,h) or UDim2.fromOffset(w,mini and 22 or 34)
end)
local drag,ds,sp=false,nil,nil
hd.InputBegan:Connect(function(i)
if locked then return end
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=true ds=i.Position sp=f.Position end
end)
local c1=UIS.InputChanged:Connect(function(i)
if drag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
local d=i.Position-ds
f.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y)
end
end)
local c2=UIS.InputEnded:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=false end
end)
f.Destroying:Connect(function() c1:Disconnect() c2:Disconnect() end)
return f,body
end
local function miniTog(par,cb)
local b=lab(par,"Mati",9,"TextButton")
b.Size=UDim2.new(1,0,0,18) b.Position=UDim2.fromOffset(0,0) b.BackgroundTransparency=0 b.BackgroundColor3=GRY b.AutoButtonColor=false
round(b,5) stroke(b,1)
local v=false
b.MouseButton1Click:Connect(function()
v=not v
b.Text=v and "Hidup" or "Mati"
b.BackgroundColor3=v and GRN or GRY
pcall(cb,v)
end)
return b
end
local function miniNum(par,y,key,lo,hi)
local bx=Instance.new("TextBox")
bx.Size=UDim2.new(1,0,0,18) bx.Position=UDim2.fromOffset(0,y)
bx.BackgroundColor3=BK bx.TextColor3=WH bx.Font=FT bx.TextSize=10 bx.ClearTextOnFocus=false bx.Text=tostring(CFG[key]) bx.Parent=par
round(bx,5) stroke(bx,1)
bx.FocusLost:Connect(function()
local n=tonumber(bx.Text)
if n then CFG[key]=math.clamp(math.floor(n),lo,hi) end
bx.Text=tostring(CFG[key])
end)
return bx
end
local function set(id,on,nm)
A[id]=on
pcall(nt,(nm or id)..": "..(on and "Hidup" or "Mati"))
local f=ON[id]
if f then
local ok,e=pcall(f,on)
if not ok then pcall(jn,"Error "..id,tostring(e):sub(1,70),Color3.fromRGB(255,90,110)) end
end
end
local ACC=Color3.fromRGB(255,70,70)
local SUP=game.PlaceId==6961824067
do
local wf,cn
ON.walk=function(on)
if cn then cn:Disconnect() cn=nil end
if wf then wf:Destroy() wf=nil end
if not on then
local h=hum()
if h then h.WalkSpeed=16 end
return
end
local body
wf,body=mkFrame("Walk Speed",190,86,UDim2.new(0,12,0.5,-130))
numRow(body,UDim2.new(0,0,0,0),"Speed (1-1000)","walk",1,1000)
cn=RS.Heartbeat:Connect(function()
local h=hum()
if h and h.WalkSpeed~=CFG.walk then h.WalkSpeed=CFG.walk end
end)
end
end
do
local AIM={player=true,npc=false,friend=false,wall=false,esp=true}
local af,cn,xg,gen=nil,nil,nil,0
local npcs={}
local TGT,hooked=nil,false
local function isPC(m)
for _,pl in ipairs(P:GetPlayers()) do
if pl.Character==m then return true end
end
return false
end
local function scan()
local n={}
local c=0
for _,d in ipairs(workspace:GetDescendants()) do
if d:IsA("Humanoid") then
local m=d.Parent
if m and m:IsA("Model") and m:FindFirstChild("Head") and not isPC(m) then n[m]=true end
end
c=c+1
if c%1500==0 then task.wait() end
end
npcs=n
end
local function best(cam)
local me=lp.Character
local mr=me and me:FindFirstChild("HumanoidRootPart")
if not mr or not cam then return nil end
local vp=cam.ViewportSize
local ctr=Vector2.new(vp.X/2,vp.Y/2)
local bd,bp=math.huge,nil
local rp=RaycastParams.new()
rp.FilterType=Enum.RaycastFilterType.Exclude
rp.FilterDescendantsInstances={me}
local function consider(ch)
local hd=ch:FindFirstChild("Head")
local h=ch:FindFirstChildOfClass("Humanoid")
if not hd or not h or h.Health<=0 then return end
if (hd.Position-mr.Position).Magnitude>CFG.aimd then return end
local sp,vis=cam:WorldToViewportPoint(hd.Position)
if not vis then return end
local d=(Vector2.new(sp.X,sp.Y)-ctr).Magnitude
if d>=bd then return end
if not AIM.wall then
local r=workspace:Raycast(cam.CFrame.Position,hd.Position-cam.CFrame.Position,rp)
if r and not r.Instance:IsDescendantOf(ch) then return end
end
bd=d bp=hd
end
for _,pl in ipairs(P:GetPlayers()) do
if pl~=lp and pl.Character then
if isF(pl) then
if AIM.friend then consider(pl.Character) end
elseif AIM.player then
if not (lp.Team and pl.Team==lp.Team) then consider(pl.Character) end
end
end
end
if AIM.npc then
for m in pairs(npcs) do
if m.Parent then consider(m) else npcs[m]=nil end
end
end
return bp
end
local function setupHook()
if hooked then return end
if not (hookmetamethod and getnamecallmethod and checkcaller) then
pcall(jn,"Aimbot","Executor tidak mendukung tembus tembok",Color3.fromRGB(255,90,110))
return
end
hooked=true
local old
old=hookmetamethod(game,"__namecall",function(self,...)
if AIM.wall and TGT and TGT.Parent and self==workspace and getnamecallmethod()=="Raycast" and not checkcaller() then
local a={...}
if typeof(a[1])=="Vector3" and typeof(a[2])=="Vector3" then
local rp=RaycastParams.new()
rp.FilterType=Enum.RaycastFilterType.Include
rp.FilterDescendantsInstances={TGT.Parent}
local len=math.max(a[2].Magnitude,(TGT.Position-a[1]).Magnitude+5)
return old(self,a[1],(TGT.Position-a[1]).Unit*len,rp)
end
end
return old(self,...)
end)
end
ON.aim=function(on)
gen=gen+1
local mine=gen
TGT=nil
if cn then cn:Disconnect() cn=nil end
if xg then xg:Destroy() xg=nil end
if af then af:Destroy() af=nil end
if not on then return end
local body
af,body=mkFrame("Aimbot",216,212,UDim2.new(1,-228,0.5,-90))
numRow(body,UDim2.new(0,0,0,0),"Jarak (1-5000)","aimd",1,5000)
numRow(body,UDim2.new(0,0,0,34),"Lengket (1-100)","aims",1,100)
local w3=UDim2.new(1/3,-3,0,26)
mkTog(body,UDim2.new(0,0,0,70),w3,"Player",AIM.player,function(v) AIM.player=v end)
mkTog(body,UDim2.new(1/3,1,0,70),w3,"Npc",AIM.npc,function(v) AIM.npc=v end)
mkTog(body,UDim2.new(2/3,2,0,70),w3,"Teman",AIM.friend,function(v) AIM.friend=v end)
mkTog(body,UDim2.new(0,0,0,102),UDim2.new(1,0,0,26),"Tembus Tembok",AIM.wall,function(v)
AIM.wall=v
if v then setupHook() end
end)
mkTog(body,UDim2.new(0,0,0,134),UDim2.new(1,0,0,26),"ESP +",AIM.esp,function(v) AIM.esp=v end)
if AIM.wall then setupHook() end
xg=Instance.new("ScreenGui")
xg.Name="NovaCross" xg.ResetOnSpawn=false xg.IgnoreGuiInset=true xg.DisplayOrder=10 xg.Parent=gui.Parent
local dot=Instance.new("Frame")
dot.AnchorPoint=Vector2.new(0.5,0.5) dot.Position=UDim2.fromScale(0.5,0.5) dot.Size=UDim2.fromOffset(6,6)
dot.BackgroundColor3=Color3.fromRGB(255,40,40) dot.BorderSizePixel=0 dot.Parent=xg
round(dot,3) stroke(dot,1,BK)
local mk=Instance.new("Frame")
mk.AnchorPoint=Vector2.new(0.5,0.5) mk.Size=UDim2.fromOffset(16,16) mk.BackgroundTransparency=1 mk.Visible=false mk.Parent=xg
local h1=Instance.new("Frame") h1.AnchorPoint=Vector2.new(0.5,0.5) h1.Position=UDim2.fromScale(0.5,0.5) h1.Size=UDim2.new(1,0,0,2) h1.BackgroundColor3=WH h1.BorderSizePixel=0 h1.Parent=mk
local v1=Instance.new("Frame") v1.AnchorPoint=Vector2.new(0.5,0.5) v1.Position=UDim2.fromScale(0.5,0.5) v1.Size=UDim2.new(0,2,1,0) v1.BackgroundColor3=WH v1.BorderSizePixel=0 v1.Parent=mk
stroke(h1,1,BK) stroke(v1,1,BK)
h1.BackgroundTransparency=0.25 v1.BackgroundTransparency=0.25
local RD=Color3.fromRGB(255,40,40)
local r1=Instance.new("Frame") r1.AnchorPoint=Vector2.new(0.5,0.5) r1.Position=UDim2.fromScale(0.5,0.5) r1.Size=UDim2.fromOffset(20,2) r1.BackgroundColor3=RD r1.BorderSizePixel=0 r1.Parent=xg
local r2=Instance.new("Frame") r2.AnchorPoint=Vector2.new(0.5,0.5) r2.Position=UDim2.fromScale(0.5,0.5) r2.Size=UDim2.fromOffset(2,20) r2.BackgroundColor3=RD r2.BorderSizePixel=0 r2.Parent=xg
stroke(r1,1,BK) stroke(r2,1,BK)
task.spawn(function()
while gen==mine do
if AIM.npc then pcall(scan) end
task.wait(3)
end
end)
cn=RS.RenderStepped:Connect(function()
local cam=workspace.CurrentCamera
local t=best(cam)
TGT=t
if AIM.esp and t and cam then
local p,vis=cam:WorldToViewportPoint(t.Position)
mk.Position=UDim2.fromOffset(p.X,p.Y) mk.Visible=vis
else
mk.Visible=false
end
if t and cam then
local a=math.clamp(CFG.aims/100,0.01,1)
cam.CFrame=cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position,t.Position),a)
end
end)
end
end
do
local cn
ON.ijump=function(on)
if cn then cn:Disconnect() cn=nil end
if not on then return end
cn=UIS.JumpRequest:Connect(function()
local h=hum()
if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
end)
end
end
do
local cn,sc,cc
local jumps,tk=0,tick()
local function bind()
if sc then sc:Disconnect() sc=nil end
local h=hum()
if h then
sc=h.StateChanged:Connect(function(_,new)
if new==Enum.HumanoidStateType.Landed then jumps=0 end
end)
end
end
ON.djump=function(on)
if cn then cn:Disconnect() cn=nil end
if sc then sc:Disconnect() sc=nil end
if cc then cc:Disconnect() cc=nil end
jumps=0
if not on then return end
bind()
cc=lp.CharacterAdded:Connect(function(c)
jumps=0
c:WaitForChild("Humanoid")
bind()
end)
cn=UIS.JumpRequest:Connect(function()
local h=hum()
if h and jumps<2 and tick()-tk>0.2 then
tk=tick()
jumps=jumps+1
h:ChangeState(Enum.HumanoidStateType.Jumping)
end
end)
end
end
do
local gen,pg=0,nil
local function act(hit)
local x=hit
for i=0,3 do
if not x or x==workspace then return end
local pp=x:FindFirstChildWhichIsA("ProximityPrompt",i==0)
if pp and pp.Enabled and fireproximityprompt then fireproximityprompt(pp) return end
local cd=x:FindFirstChildWhichIsA("ClickDetector")
if cd and fireclickdetector then fireclickdetector(cd) return end
if x:IsA("Tool") and firetouchinterest then
local r=root()
local hd=x:FindFirstChild("Handle")
if r and hd then firetouchinterest(r,hd,0) firetouchinterest(r,hd,1) return end
end
x=x.Parent
end
end
ON.pick=function(on)
gen=gen+1
local mine=gen
if pg then pg:Destroy() pg=nil end
if not on then return end
if not (fireproximityprompt or fireclickdetector or firetouchinterest) then
pcall(jn,"Auto Pickup","Executor tidak mendukung",Color3.fromRGB(255,90,110))
end
pg=Instance.new("ScreenGui")
pg.Name="NovaPick" pg.ResetOnSpawn=false pg.IgnoreGuiInset=true pg.DisplayOrder=9 pg.Parent=gui.Parent
local dt=Instance.new("Frame")
dt.AnchorPoint=Vector2.new(0.5,0.5) dt.Position=UDim2.fromScale(0.5,0.5) dt.Size=UDim2.fromOffset(5,5)
dt.BackgroundColor3=WH dt.BorderSizePixel=0 dt.Parent=pg
round(dt,3) stroke(dt,1,BK)
task.spawn(function()
while mine==gen do
local cam=workspace.CurrentCamera
local c=lp.Character
if cam and c then
local vp=cam.ViewportSize
local ray=cam:ViewportPointToRay(vp.X/2,vp.Y/2)
local rp=RaycastParams.new()
rp.FilterType=Enum.RaycastFilterType.Exclude
rp.FilterDescendantsInstances={c}
local r=workspace:Raycast(ray.Origin,ray.Direction*100,rp)
if r and r.Instance then pcall(act,r.Instance) end
end
task.wait(1/math.max(CFG.pks,1))
end
end)
end
end
do
local ifr,ghost,state,setUI,dc,cc
local orig,gen={},0
local TR=0.7
local function fade(o)
if o:IsA("BasePart") then
if o.Name~="HumanoidRootPart" then
if orig[o]==nil then orig[o]=o.Transparency end
o.Transparency=TR
end
elseif o:IsA("Decal") or o:IsA("Texture") then
if orig[o]==nil then orig[o]=o.Transparency end
o.Transparency=TR
end
end
local function apply(c)
if dc then dc:Disconnect() dc=nil end
if ghost then ghost:Destroy() ghost=nil end
for _,d in ipairs(c:GetDescendants()) do pcall(fade,d) end
dc=c.DescendantAdded:Connect(function(d)
task.defer(function() if state then pcall(fade,d) end end)
end)
local hd=c:FindFirstChild("Head") or c:FindFirstChild("HumanoidRootPart")
if hd then
ghost=Instance.new("BillboardGui")
ghost.Name="InvGhost" ghost.Size=UDim2.fromOffset(84,14) ghost.StudsOffset=Vector3.new(0,2.4,0)
ghost.AlwaysOnTop=true ghost.Adornee=hd ghost.Parent=gui
local b=blk(ghost,UDim2.new(),UDim2.new(1,0,1,0),0.1,4,1)
local t=lab(b,"invisible ghost",8) t.Size=UDim2.new(1,0,1,0)
end
end
local function stop()
if not state then return end
state=false
gen=gen+1
if dc then dc:Disconnect() dc=nil end
if cc then cc:Disconnect() cc=nil end
if ghost then ghost:Destroy() ghost=nil end
for o,v in pairs(orig) do
if o.Parent then pcall(function() o.Transparency=v end) end
end
orig={}
if setUI then pcall(setUI) end
end
local function start()
if state then return end
local c=lp.Character
if not c then return end
state=true
gen=gen+1
local mine=gen
apply(c)
cc=lp.CharacterAdded:Connect(function(n)
task.wait(0.6)
if state then apply(n) end
end)
task.spawn(function()
while state and mine==gen do
local cur=lp.Character
if cur then
for _,d in ipairs(cur:GetDescendants()) do pcall(fade,d) end
end
task.wait(0.5)
end
end)
end
ON.inv=function(on)
stop()
setUI=nil
if ifr then ifr:Destroy() ifr=nil end
if not on then return end
local body
ifr,body=mkFrame("Invisible",190,104,UDim2.new(0,12,0.5,-40))
local st=lab(body,"Invisible: Mati",13) st.Size=UDim2.new(1,0,0,22)
local bt=lab(body,"Mati",14,"TextButton")
bt.Position=UDim2.new(0,0,0,28) bt.Size=UDim2.new(1,0,0,28) bt.BackgroundTransparency=0 bt.AutoButtonColor=false
round(bt,8) stroke(bt,1.5)
local function paint()
bt.Text=state and "Hidup" or "Mati"
bt.BackgroundColor3=state and GRN or GRY
st.Text=state and "Invisible: Hidup" or "Invisible: Mati"
end
paint()
setUI=paint
bt.MouseButton1Click:Connect(function()
if state then stop() else start() end
paint()
pcall(nt,"Invisible: "..(state and "Hidup" or "Mati"))
end)
end
end
do
local cn,hold
local function card(pl,rel)
if not hold then return end
local f=blk(hold,UDim2.new(),UDim2.fromOffset(176,36),0.15,7,1)
local av=Instance.new("ImageLabel")
av.Size=UDim2.fromOffset(22,22) av.Position=UDim2.fromOffset(6,7) av.BackgroundColor3=BK av.BorderSizePixel=0
av.Image="rbxthumb://type=AvatarHeadShot&id="..pl.UserId.."&w=48&h=48" av.Parent=f
round(av,11) stroke(av,1)
local tl=lab(f,"Player Joined",8) tl.Position=UDim2.fromOffset(34,3) tl.Size=UDim2.fromOffset(80,10) tl.TextXAlignment=Enum.TextXAlignment.Left
local nm=lab(f,pl.Name,9) nm.Position=UDim2.fromOffset(34,16) nm.Size=UDim2.fromOffset(80,14) nm.TextXAlignment=Enum.TextXAlignment.Left nm.TextTruncate=Enum.TextTruncate.AtEnd
local rb=blk(f,UDim2.new(1,-58,0,4),UDim2.fromOffset(52,12),0.1,4,1)
local rl=lab(rb,rel,7) rl.Size=UDim2.new(1,0,1,0)
local sb=blk(f,UDim2.new(1,-58,0,20),UDim2.fromOffset(52,12),0.1,4,1)
sb.ClipsDescendants=true
local fl=Instance.new("Frame") fl.Size=UDim2.new(1,0,1,0) fl.BackgroundColor3=WH fl.BackgroundTransparency=0.7 fl.BorderSizePixel=0 fl.Parent=sb
local sl=lab(sb,"3 detik",7) sl.Size=UDim2.new(1,0,1,0) sl.ZIndex=2
task.spawn(function()
local t0=os.clock()
while f.Parent do
local rem=3-(os.clock()-t0)
if rem<=0 then break end
sl.Text=math.ceil(rem).." detik"
fl.Size=UDim2.new(rem/3,0,1,0)
task.wait(0.1)
end
f:Destroy()
end)
end
ON.notif=function(on)
if cn then cn:Disconnect() cn=nil end
if hold then hold:Destroy() hold=nil end
if not on then return end
hold=Instance.new("Frame")
hold.AnchorPoint=Vector2.new(0.5,0) hold.Position=UDim2.new(0.5,0,0,6) hold.Size=UDim2.fromOffset(176,160)
hold.BackgroundTransparency=1 hold.BorderSizePixel=0 hold.Parent=gui
local ly=Instance.new("UIListLayout") ly.Padding=UDim.new(0,3) ly.HorizontalAlignment=Enum.HorizontalAlignment.Center ly.Parent=hold
cn=P.PlayerAdded:Connect(function(pl)
task.spawn(function()
local rel="Pemain"
local ok,fr=pcall(function() return lp:IsFriendsWith(pl.UserId) end)
if ok and fr then
rel="Teman"
else
local ok2,fu=pcall(function() return pl.FollowUserId end)
if ok2 and fu==lp.UserId then rel="Mengikuti" end
end
pcall(card,pl,rel)
end)
end)
end
end
do
local objs,gen={},0
local function isChar(m)
return m~=nil and m:FindFirstChildOfClass("Humanoid")~=nil
end
local function drop(k)
local g=objs[k]
if g then
pcall(function() g.bb:Destroy() end)
objs[k]=nil
end
end
local function add(k,part,name)
if objs[k] or not part then return end
local bb=Instance.new("BillboardGui")
bb.Name="ItemTag" bb.Size=UDim2.fromOffset(72,16) bb.StudsOffset=Vector3.new(0,2,0)
bb.AlwaysOnTop=true bb.Adornee=part bb.Enabled=false bb.Parent=gui
local tb=blk(bb,UDim2.new(0,0,0,0),UDim2.new(1,0,1,0),0.1,4,1)
local tl=lab(tb,name,9) tl.Size=UDim2.new(1,-4,1,0) tl.Position=UDim2.fromOffset(2,0) tl.TextTruncate=Enum.TextTruncate.AtEnd
soft(bb)
objs[k]={bb=bb,part=part}
end
local function scan(mine)
local n=0
for _,d in ipairs(workspace:GetDescendants()) do
if mine~=gen then return end
if not objs[d] then
if d:IsA("Tool") then
local hd=d:FindFirstChild("Handle")
if hd and hd:IsA("BasePart") and not isChar(d.Parent) then pcall(add,d,hd,d.Name) end
elseif d:IsA("ProximityPrompt") then
local p=d.Parent
local part=nil
if p then
if p:IsA("BasePart") then part=p
elseif p:IsA("Attachment") then part=p.Parent
elseif p:IsA("Model") then part=p.PrimaryPart or p:FindFirstChildWhichIsA("BasePart") end
end
local m=d:FindFirstAncestorOfClass("Model")
if part and part:IsA("BasePart") and not isChar(m) and not d:FindFirstAncestorOfClass("Tool") then
local nm=(d.ObjectText~="" and d.ObjectText) or (m and m.Name) or part.Name
pcall(add,d,part,nm,nil)
end
end
end
n=n+1
if n%1500==0 then task.wait() end
end
end
ON.espitem=function(on)
gen=gen+1
local mine=gen
for k in pairs(objs) do drop(k) end
if not on then return end
task.spawn(function()
local nextScan=0
while mine==gen do
if os.clock()>=nextScan then
nextScan=os.clock()+4
scan(mine)
end
local mr=root()
local arr={}
for k,g in pairs(objs) do
if not k.Parent or not g.part.Parent then
drop(k)
else
table.insert(arr,{g=g,d=mr and (g.part.Position-mr.Position).Magnitude or math.huge})
end
end
table.sort(arr,function(a,b) return a.d<b.d end)
for i,x in ipairs(arr) do
x.g.bb.Enabled=(i<=15 and x.d<=CFG.itmd)
end
task.wait(0.3)
end
end)
end
end
do
local gen=0
ON.stam=function(on)
gen=gen+1
local mine=gen
if not on then return end
if not firesignal then
pcall(jn,"Stamina","Executor tidak mendukung",Color3.fromRGB(255,90,110))
return
end
task.spawn(function()
while mine==gen do
pcall(function()
firesignal(game:GetService("ReplicatedStorage").Events.AddStamina.OnClientEvent,40)
end)
task.wait(0.1)
end
end)
end
end
do
local cn,base,nat
ON.run=function(on)
if cn then cn:Disconnect() cn=nil end
local h0=hum()
if not on then
if h0 and base and h0.WalkSpeed==CFG.runs then h0.WalkSpeed=base end
return
end
base=h0 and h0.WalkSpeed or 16
nat=base
cn=RS.Heartbeat:Connect(function()
local h=hum()
if not h then return end
local ws=h.WalkSpeed
if ws~=CFG.runs then nat=ws end
local sprint=UIS:IsKeyDown(Enum.KeyCode.LeftShift) or nat>base+0.5
if sprint then
if ws~=CFG.runs and h.MoveDirection.Magnitude>0 then h.WalkSpeed=CFG.runs end
elseif ws==CFG.runs then
h.WalkSpeed=base
end
end)
end
end
do
local tf,gen,rows=nil,0,{}
local flinging=false
local function flingTo(pl)
if flinging then return end
local r,h=root(),hum()
local tc=pl.Character
local tr=tc and tc:FindFirstChild("HumanoidRootPart")
if not(r and h and tr) then pcall(nt,"Player tidak ditemukan") return end
flinging=true
FS.fling=true
local home=r.CFrame
local pw=CFG.flng
pcall(nt,"Fling "..pl.Name.." ("..pw..")")
task.spawn(function()
local t0=os.clock()
local cn
cn=RS.Heartbeat:Connect(function()
local r2,h2=root(),hum()
local t2=pl.Character and pl.Character:FindFirstChild("HumanoidRootPart")
if (not r2) or (not h2) or h2.Health<=0 or (not t2) or os.clock()-t0>1.6 then
cn:Disconnect()
return
end
r2.CFrame=t2.CFrame
r2.AssemblyAngularVelocity=Vector3.new(pw*100,pw*100,pw*100)
r2.AssemblyLinearVelocity=Vector3.new(pw*30,pw*30,pw*30)
end)
while cn.Connected do task.wait() end
local r3=root()
if r3 then
r3.AssemblyAngularVelocity=Vector3.zero
r3.AssemblyLinearVelocity=Vector3.zero
r3.CFrame=home
end
flinging=false
FS.fling=false
end)
end
ON.tp=function(on)
gen=gen+1
local mine=gen
for k,r in pairs(rows) do pcall(function() r.f:Destroy() end) rows[k]=nil end
if tf then tf:Destroy() tf=nil end
if not on then return end
local body
tf,body=mkFrame("Teleport Player",232,280,UDim2.new(0.5,-116,0.5,-140))
numRow(body,UDim2.new(0,0,0,0),"Fling Power (1-200)","flng",1,200)
local sc=Instance.new("ScrollingFrame")
sc.Position=UDim2.fromOffset(0,36) sc.Size=UDim2.new(1,0,1,-36) sc.BackgroundTransparency=1 sc.BorderSizePixel=0 sc.ScrollBarThickness=4 sc.ScrollBarImageColor3=WH
sc.AutomaticCanvasSize=Enum.AutomaticSize.Y sc.CanvasSize=UDim2.new(0,0,0,0) sc.Parent=body
local ly=Instance.new("UIListLayout") ly.Padding=UDim.new(0,4) ly.SortOrder=Enum.SortOrder.LayoutOrder ly.Parent=sc
local function mk(pl)
local f=blk(sc,UDim2.new(),UDim2.new(1,-6,0,58),0.3,8,1.5)
local av=Instance.new("ImageLabel")
av.Size=UDim2.fromOffset(30,30) av.Position=UDim2.fromOffset(5,14) av.BackgroundColor3=BK av.BorderSizePixel=0
av.Image="rbxthumb://type=AvatarHeadShot&id="..pl.UserId.."&w=60&h=60" av.Parent=f
round(av,15) stroke(av,1)
local nb=blk(f,UDim2.fromOffset(40,4),UDim2.fromOffset(96,14),0.2,4,1)
local nl=lab(nb,pl.Name,9) nl.Size=UDim2.new(1,-4,1,0) nl.Position=UDim2.fromOffset(2,0) nl.TextTruncate=Enum.TextTruncate.AtEnd
local sb=blk(f,UDim2.fromOffset(40,22),UDim2.fromOffset(62,14),0.2,4,1)
local sl=lab(sb,"Hidup",9) sl.Size=UDim2.new(1,0,1,0)
local db=blk(f,UDim2.fromOffset(106,22),UDim2.fromOffset(30,14),0.2,4,1)
local dl=lab(db,"",9) dl.Size=UDim2.new(1,0,1,0)
db.Visible=false
local bt=lab(f,"Kirim ke sana",8,"TextButton")
bt.Size=UDim2.fromOffset(54,24) bt.Position=UDim2.new(1,-58,0,5) bt.BackgroundTransparency=0 bt.BackgroundColor3=GRY bt.AutoButtonColor=false bt.TextWrapped=true
round(bt,6) stroke(bt,1.5)
bt.MouseButton1Click:Connect(function()
local r=root()
local c=pl.Character
local tr=c and c:FindFirstChild("HumanoidRootPart")
if r and tr then
r.CFrame=tr.CFrame*CFrame.new(0,0,3)
pcall(nt,"Teleport ke "..pl.Name)
else
pcall(nt,"Player tidak ditemukan")
end
end)
local fb=lab(f,"Fling",9,"TextButton")
fb.Size=UDim2.fromOffset(54,24) fb.Position=UDim2.new(1,-58,0,31) fb.BackgroundTransparency=0 fb.BackgroundColor3=Color3.fromRGB(200,50,60) fb.AutoButtonColor=false
round(fb,6) stroke(fb,1.5)
fb.MouseButton1Click:Connect(function() flingTo(pl) end)
rows[pl]={f=f,sl=sl,db=db,dl=dl}
end
task.spawn(function()
while mine==gen do
for _,pl in ipairs(P:GetPlayers()) do
if pl~=lp and not rows[pl] then pcall(mk,pl) end
end
for pl,r in pairs(rows) do
if not pl.Parent then
pcall(function() r.f:Destroy() end)
rows[pl]=nil
else
local c=pl.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
if (not h) or h.Health<=0 then
if not r.dead then r.dead=os.clock() end
r.sl.Text="Player mati"
r.db.Visible=true
r.dl.Text=math.floor(os.clock()-r.dead).." dtk"
else
r.dead=nil
r.sl.Text="Hidup"
r.db.Visible=false
end
end
end
task.wait(0.3)
end
end)
end
end
local function SRVUI(pg)
local TPS=game:GetService("TeleportService")
local HS=game:GetService("HttpService")
local mode,cty=3,1
local MD={"Rame","Sepi","Acak"}
local CT={{"Semua Negara",0,99999},{"Indonesia",0,55},{"Singapura",15,70},{"Jepang",60,130},{"Australia",80,160},{"India",70,140},{"Inggris",150,260},{"Jerman",150,260},{"Amerika",170,350}}
local function sec(txt,o,sz)
local l=lab(pg,txt,sz or 12) l.Size=UDim2.new(1,0,0,sz and 24 or 16) l.TextXAlignment=Enum.TextXAlignment.Left l.TextWrapped=true l.LayoutOrder=o
end
local function grid(o,n,rows)
local g=Instance.new("Frame") g.BackgroundTransparency=1 g.BorderSizePixel=0 g.Size=UDim2.new(1,0,0,rows*30) g.LayoutOrder=o g.Parent=pg
local gl=Instance.new("UIGridLayout") gl.CellSize=UDim2.new(1/n,-4,0,26) gl.CellPadding=UDim2.fromOffset(4,4) gl.SortOrder=Enum.SortOrder.LayoutOrder gl.Parent=g
return g
end
local function chips(g,names,get,setf)
local bs={}
local function paint()
for i,b in ipairs(bs) do b.BackgroundColor3=(get()==i) and GRN or GRY end
end
for i,n in ipairs(names) do
local b=lab(g,n,10,"TextButton")
b.BackgroundTransparency=0 b.AutoButtonColor=false b.LayoutOrder=i
round(b,6) stroke(b,1.5)
b.MouseButton1Click:Connect(function() setf(i) paint() end)
bs[i]=b
end
paint()
end
sec("1. Pilih jenis server",1)
chips(grid(2,3,1),MD,function() return mode end,function(i) mode=i end)
sec("2. Pilih negara",3)
local names={}
for i,c in ipairs(CT) do names[i]=c[1] end
chips(grid(4,3,3),names,function() return cty end,function(i) cty=i end)
sec("Negara = perkiraan dari ping server.",5,8)
local jb=lab(pg,"Joined Server",14,"TextButton")
jb.Size=UDim2.new(1,0,0,32) jb.BackgroundTransparency=0 jb.BackgroundColor3=ACC jb.AutoButtonColor=false jb.LayoutOrder=6
round(jb,8) stroke(jb,1.5)
local rj=lab(pg,"Rejoin",14,"TextButton")
rj.Size=UDim2.new(1,0,0,32) rj.BackgroundTransparency=0 rj.BackgroundColor3=GRY rj.AutoButtonColor=false rj.LayoutOrder=7
round(rj,8) stroke(rj,1.5)
local mc=lab(pg,"Mic: mengecek...",11) mc.Size=UDim2.new(1,0,0,18) mc.LayoutOrder=8 mc.TextXAlignment=Enum.TextXAlignment.Left
task.spawn(function()
local ok,r=pcall(function() return game:GetService("VoiceChatService"):IsVoiceEnabledForUserIdAsync(lp.UserId) end)
mc.Text="Mic (voice chat) akunmu: "..((ok and r) and "Aktif" or "Tidak aktif")
end)
local busy=false
jb.MouseButton1Click:Connect(function()
if busy then return end
busy=true
task.spawn(function()
local ok,res=pcall(function()
local order=(mode==2) and "Asc" or "Desc"
local u="https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder="..order.."&limit=100"
return HS:JSONDecode(game:HttpGet(u))
end)
if not ok or type(res)~="table" or not res.data then
pcall(nt,"Gagal mengambil daftar server")
busy=false
return
end
local lo,hi=CT[cty][2],CT[cty][3]
local c={}
for _,sv in ipairs(res.data) do
if sv.id~=game.JobId and sv.playing and sv.maxPlayers and sv.playing<sv.maxPlayers then
local png=sv.ping
if cty==1 or (png and png>=lo and png<=hi) then table.insert(c,sv) end
end
end
if #c==0 then
pcall(nt,"Server tidak ditemukan")
busy=false
return
end
local pick=(mode==3) and c[math.random(#c)] or c[1]
pcall(nt,"Joined Server...")
pcall(function() TPS:TeleportToPlaceInstance(game.PlaceId,pick.id,lp) end)
task.wait(6)
busy=false
end)
end)
rj.MouseButton1Click:Connect(function()
pcall(nt,"Rejoin...")
if #P:GetPlayers()<=1 then
pcall(function() TPS:Teleport(game.PlaceId,lp) end)
else
pcall(function() TPS:TeleportToPlaceInstance(game.PlaceId,game.JobId,lp) end)
end
end)
end
do
local objs,gen={},0
local function drop(pl)
local o=objs[pl]
if o then
pcall(function() o.bb:Destroy() end)
objs[pl]=nil
end
end
local function add(pl)
local hd=pl.Character and pl.Character:FindFirstChild("Head")
if not hd then return end
local o=objs[pl]
if o and o.hd==hd and o.bb.Parent then return end
drop(pl)
local bb=Instance.new("BillboardGui")
bb.Name="FriendTag" bb.Size=UDim2.fromOffset(60,70) bb.StudsOffset=Vector3.new(0,3,0)
bb.AlwaysOnTop=true bb.Adornee=hd bb.Enabled=false bb.Parent=gui
local c=Instance.new("Frame")
c.Size=UDim2.fromOffset(46,46) c.Position=UDim2.new(0.5,-23,0,0) c.BackgroundColor3=WH c.BorderSizePixel=0 c.Parent=bb
round(c,23)
local im=Instance.new("ImageLabel")
im.Size=UDim2.fromOffset(40,40) im.Position=UDim2.fromOffset(3,3) im.BackgroundColor3=WH im.BorderSizePixel=0
im.Image="rbxthumb://type=AvatarHeadShot&id="..pl.UserId.."&w=100&h=100" im.Parent=c
round(im,20)
local tb=blk(bb,UDim2.new(0,0,0,52),UDim2.new(1,0,0,16),0.1,5,1.5)
local tl=lab(tb,"Friends",10) tl.Size=UDim2.new(1,0,1,0)
soft(bb)
objs[pl]={bb=bb,hd=hd}
end
ON.efr=function(on)
gen=gen+1
local mine=gen
for pl in pairs(objs) do drop(pl) end
if not on then return end
task.spawn(function()
while mine==gen do
local mr=root()
for _,pl in ipairs(P:GetPlayers()) do
if pl~=lp then
if isF(pl) then pcall(add,pl) else drop(pl) end
end
end
for pl,o in pairs(objs) do
if not pl.Parent then
drop(pl)
else
local hr=pl.Character and pl.Character:FindFirstChild("HumanoidRootPart")
if o.bb.Parent and hr and mr then
o.bb.Enabled=(hr.Position-mr.Position).Magnitude<=CFG.efrd
else
o.bb.Enabled=false
end
end
end
task.wait(0.2)
end
end)
end
end
do
local objs,gen={},0
local function drop(pl)
local o=objs[pl]
if o then
pcall(function() o.bb:Destroy() o.hl:Destroy() end)
objs[pl]=nil
end
end
local function add(pl)
local ch=pl.Character
local hd=ch and ch:FindFirstChild("Head")
if not hd then return end
local o=objs[pl]
if o and o.hd==hd and o.bb.Parent then return end
drop(pl)
local hl=Instance.new("Highlight")
hl.Name="EspHL" hl.FillTransparency=1 hl.OutlineColor=WH hl.OutlineTransparency=0.25
hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop hl.Adornee=ch hl.Enabled=false hl.Parent=gui
local bb=Instance.new("BillboardGui")
bb.Name="EspTag" bb.Size=UDim2.fromOffset(66,24) bb.StudsOffset=Vector3.new(0,2.6,0)
bb.AlwaysOnTop=true bb.Adornee=hd bb.Enabled=false bb.Parent=gui
local tb=blk(bb,UDim2.new(0,0,0,0),UDim2.new(1,0,0,10),0.1,4,1)
local tl=lab(tb,pl.Name,7) tl.Size=UDim2.new(1,-4,1,0) tl.Position=UDim2.fromOffset(2,0) tl.TextTruncate=Enum.TextTruncate.AtEnd
local bar=blk(bb,UDim2.new(0,0,0,12),UDim2.new(1,0,0,12),0.1,4,1)
bar.ClipsDescendants=true
local fl=Instance.new("Frame")
fl.Size=UDim2.new(1,0,1,0) fl.BorderSizePixel=0 fl.BackgroundColor3=GRN fl.BackgroundTransparency=0.35 fl.Parent=bar
local pt=lab(bar,"100%",8) pt.Size=UDim2.new(1,0,1,0) pt.ZIndex=2
soft(bb)
objs[pl]={bb=bb,hl=hl,hd=hd,fl=fl,pt=pt}
end
ON.esp=function(on)
gen=gen+1
local mine=gen
for pl in pairs(objs) do drop(pl) end
if not on then return end
task.spawn(function()
while mine==gen do
local mr=root()
for _,pl in ipairs(P:GetPlayers()) do
if pl~=lp then
if A.efr and isF(pl) then drop(pl) else pcall(add,pl) end
end
end
for pl,o in pairs(objs) do
if not pl.Parent then
drop(pl)
else
local ch=pl.Character
local hr=ch and ch:FindFirstChild("HumanoidRootPart")
local h=ch and ch:FindFirstChildOfClass("Humanoid")
if o.bb.Parent and hr and h and mr then
local near=(hr.Position-mr.Position).Magnitude<=CFG.espd
o.bb.Enabled=near o.hl.Enabled=near
if near then
local r=math.clamp(h.Health/math.max(h.MaxHealth,1),0,1)
o.pt.Text=math.floor(r*100+0.5).."%"
o.fl.Size=UDim2.new(r,0,1,0)
o.fl.BackgroundColor3=Color3.fromRGB(math.floor(255*(1-r)),math.floor(255*r),60)
end
else
o.bb.Enabled=false o.hl.Enabled=false
end
end
end
task.wait(0.15)
end
end)
end
end
do
local objs,gen={},0
local atk,last={},nil
local function isPC(m)
for _,pl in ipairs(P:GetPlayers()) do
if pl.Character==m then return true end
end
return false
end
local function drop(m)
local g=objs[m]
if g then
pcall(function() g.hl:Destroy() g.bb:Destroy() end)
objs[m]=nil
end
end
local function add(m)
if objs[m] or not m.Parent then return end
local h=m:FindFirstChildOfClass("Humanoid")
if not h or h.Health<=0 then return end
local part=m:FindFirstChild("Head") or m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
if not part then return end
local hl=Instance.new("Highlight")
hl.Name="NpcHL" hl.FillTransparency=1 hl.OutlineColor=WH hl.OutlineTransparency=0.25
hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop hl.Adornee=m hl.Enabled=false hl.Parent=gui
local bb=Instance.new("BillboardGui")
bb.Name="NpcTag" bb.Size=UDim2.fromOffset(72,12) bb.StudsOffset=Vector3.new(0,2.3,0)
bb.AlwaysOnTop=true bb.Adornee=part bb.Enabled=false bb.Parent=gui
local bar=blk(bb,UDim2.new(0,0,0,0),UDim2.new(1,0,1,0),0.1,4,1)
local tl=lab(bar,m.Name,8) tl.Size=UDim2.new(1,-4,1,0) tl.Position=UDim2.fromOffset(2,0) tl.TextTruncate=Enum.TextTruncate.AtEnd
soft(bb)
objs[m]={hl=hl,bb=bb,part=part,h=h,sk=bar:FindFirstChildOfClass("UIStroke")}
end
ON.espnp=function(on)
gen=gen+1
local mine=gen
for m in pairs(objs) do drop(m) end
if not on then return end
task.spawn(function()
local nextScan=0
while mine==gen do
local now=os.clock()
if now>=nextScan then
nextScan=now+4
local n=0
for _,d in ipairs(workspace:GetDescendants()) do
if mine~=gen then return end
if d:IsA("Humanoid") then
local m=d.Parent
if m and m:IsA("Model") and not objs[m] and not isPC(m) then pcall(add,m) end
end
n=n+1
if n%1500==0 then task.wait() end
end
end
local mr=root()
local arr={}
for m,g in pairs(objs) do
if not m.Parent or not g.part.Parent or g.h.Health<=0 or isPC(m) then
drop(m)
atk[m]=nil
else
table.insert(arr,{m=m,g=g,d=mr and (g.part.Position-mr.Position).Magnitude or math.huge})
end
end
table.sort(arr,function(a,b) return a.d<b.d end)
local mh=hum()
if mh then
if last and mh.Health<last then
for _,x in ipairs(arr) do
if x.d<=15 then
if not atk[x.m] or atk[x.m]<os.clock() then pcall(nt,"Npc menyerang: "..x.m.Name,true) end
atk[x.m]=os.clock()+3
break
end
end
end
last=mh.Health
end
for i,x in ipairs(arr) do
local hot=atk[x.m]~=nil and atk[x.m]>os.clock()
local v=(i<=12 and x.d<=CFG.npcd) or hot
x.g.hl.Enabled=v x.g.bb.Enabled=v
local col=hot and Color3.fromRGB(255,40,40) or WH
x.g.hl.OutlineColor=col
if x.g.sk then x.g.sk.Color=col end
end
task.wait(0.3)
end
end)
end
end
do
local fr,gen,act=nil,0,false
local REP=game:GetService("ReplicatedStorage")
ON.ftag=function(on)
gen=gen+1
local mine=gen
act=false
if fr then fr:Destroy() fr=nil end
if not on then return end
local body
fr,body=mkFrame("Anti Grab",128,52,UDim2.new(1,-142,0.5,-170),true)
miniTog(body,function(v) act=v end)
task.spawn(function()
while mine==gen do
if act then
local held=false
local iv=lp:FindFirstChild("IsHeld")
if iv and iv.Value==true then held=true end
local c=lp.Character
local hd=c and c:FindFirstChild("Head")
if hd and hd:FindFirstChild("PartOwner") then held=true end
if held then
pcall(function() REP.CharacterEvents.Struggle:FireServer(lp) end)
end
end
task.wait(0.05)
end
end)
end
end
do
local fr,gen,act=nil,0,false
local last=nil
local function heldPart()
local gp=workspace:FindFirstChild("GrabParts")
if not gp then return nil end
for _,d in ipairs(gp:GetDescendants()) do
if d:IsA("WeldConstraint") and d.Part1 and not d.Part1:IsDescendantOf(gp) then return d.Part1 end
end
return nil
end
FS.throw=function(p)
local cam=workspace.CurrentCamera
if not (p and p.Parent and cam) then return end
local dir=cam.CFrame.LookVector
local sp=CFG.lmp
local bv=Instance.new("BodyVelocity")
bv.MaxForce=Vector3.new(math.huge,math.huge,math.huge)
bv.Velocity=dir*sp
bv.Parent=p
game:GetService("Debris"):AddItem(bv,0.2)
for _=1,10 do
if not p.Parent then break end
p.AssemblyLinearVelocity=dir*sp
RS.Heartbeat:Wait()
end
end
ON.ftpw=function(on)
gen=gen+1
local mine=gen
act=false
FS.lmp=false
last=nil
if fr then fr:Destroy() fr=nil end
if not on then return end
local body
fr,body=mkFrame("Kekuatan Lempar",128,74,UDim2.new(1,-142,0.5,-112),true)
miniTog(body,function(v) act=v FS.lmp=v end)
miniNum(body,22,"lmp",1,1000)
task.spawn(function()
while mine==gen do
if act then
local hp=heldPart()
if hp then
last=hp
elseif last then
local p=last
last=nil
task.spawn(function() pcall(FS.throw,p) end)
end
else
last=nil
end
RS.Heartbeat:Wait()
end
end)
end
end
do
local fr,gen,act=nil,0,false
local REP=game:GetService("ReplicatedStorage")
local held,cn=nil,nil
local function release()
if cn then cn:Disconnect() cn=nil end
local p=held
held=nil
if p and p.Parent and FS.lmp and FS.throw then task.spawn(function() pcall(FS.throw,p) end) end
end
local function pick()
local r=root()
if not r then return nil end
local gp=workspace:FindFirstChild("GrabParts")
local best,bd=nil,25
local n=0
for _,d in ipairs(workspace:GetDescendants()) do
if d:IsA("BasePart") and not d.Anchored and d.Size.Magnitude<30 then
local par=d.Parent
local bad=(lp.Character and d:IsDescendantOf(lp.Character)) or (gp and d:IsDescendantOf(gp)) or (par and par:FindFirstChildOfClass("Humanoid"))
if not bad then
local dist=(d.Position-r.Position).Magnitude
if dist<bd then best=d bd=dist end
end
end
n=n+1
if n%1500==0 then task.wait() end
end
return best
end
ON.ftat=function(on)
gen=gen+1
local mine=gen
act=false
release()
if fr then fr:Destroy() fr=nil end
if not on then return end
local body
fr,body=mkFrame("Ambil Otomatis",128,52,UDim2.new(1,-142,0.5,-32),true)
miniTog(body,function(v)
act=v
if not v then release() end
end)
task.spawn(function()
while mine==gen do
if act and not held then
local p=pick()
if p and act and mine==gen then
pcall(function() REP.GrabEvents.SetNetworkOwner:FireServer(p,p.CFrame) end)
held=p
cn=RS.Heartbeat:Connect(function()
local r=root()
if held and held.Parent and r and act then
held.CFrame=r.CFrame*CFrame.new(0,1.5,-6)
held.AssemblyLinearVelocity=Vector3.zero
end
end)
end
elseif act and held and (not held.Parent) then
release()
end
task.wait(0.4)
end
end)
end
end
do
local fr,gen,act=nil,0,false
local safe=nil
ON.ftaf=function(on)
gen=gen+1
local mine=gen
act=false
safe=nil
if fr then fr:Destroy() fr=nil end
if not on then return end
local body
fr,body=mkFrame("Anti Lempar Jauh",128,52,UDim2.new(1,-142,0.5,26),true)
miniTog(body,function(v) act=v safe=nil end)
task.spawn(function()
local lastSafe=0
while mine==gen do
if act and not FS.fling then
local r,h=root(),hum()
if r and h then
local v=r.AssemblyLinearVelocity
local lim=math.max(h.WalkSpeed,16)*1.6+60
if v.Magnitude>lim then
r.AssemblyLinearVelocity=Vector3.zero
r.AssemblyAngularVelocity=Vector3.zero
end
local now=os.clock()
if v.Magnitude<lim*0.5 and h.FloorMaterial~=Enum.Material.Air and now-lastSafe>0.5 then
safe=r.CFrame
lastSafe=now
end
if safe and r.Position.Y<workspace.FallenPartsDestroyHeight+60 then
r.AssemblyLinearVelocity=Vector3.zero
r.AssemblyAngularVelocity=Vector3.zero
r.CFrame=safe*CFrame.new(0,3,0)
end
end
end
RS.Heartbeat:Wait()
end
end)
end
end
local TN={"Gerakan","Aimbot","ESP","CX","Mengapungkan Benda"}
local L={
{"walk","Walk Speed",1,nil,nil,nil,nil},
{"aim","Aimbot",2,nil,nil,nil,nil},
{"ijump","Infinite Jump",1,nil,nil,nil,nil},
{"djump","Double Jump",1,nil,nil,nil,nil},
{"pick","Auto Pickup",1,"pks",1,100,nil},
{"inv","Invisible",1,nil,nil,nil,nil},
{"notif","Notif Join",3,nil,nil,nil,nil},
{"espitem","ESP Item",3,"itmd",1,5000,nil},
{"stam","Infinite Stamina",1,nil,nil,nil,nil},
{"run","Kecepatan Lari",1,"runs",1,1000,nil},
{"tp","Teleport Player",1,nil,nil,nil,nil},
{"efr","ESP Frends",3,"efrd",1,5000,nil},
{"esp","ESP Player",3,"espd",1,5000,nil},
{"espnp","ESP Npc",3,"npcd",1,5000,nil},
{"ftag","Anti Grab",5,nil,nil,nil,1},
{"ftpw","Kekuatan Lempar",5,nil,nil,nil,1},
{"ftat","Ambil Otomatis",5,nil,nil,nil,1},
{"ftaf","Anti Lempar Jauh",5,nil,nil,nil,1},
}
local fr=Instance.new("Frame")
fr.Size=UDim2.fromOffset(240,300) fr.Position=UDim2.new(0.5,-120,0.5,-180)
fr.BackgroundColor3=BK fr.BackgroundTransparency=0.25 fr.BorderSizePixel=0 fr.Active=true fr.Parent=gui
round(fr,16) stroke(fr,3)
local hd=blk(fr,UDim2.fromOffset(6,6),UDim2.new(1,-12,0,36),0.2,12,2)
hd.Active=true
local tt=lab(hd,"CXRIPTIX",20) tt.Position=UDim2.fromOffset(10,0) tt.Size=UDim2.new(1,-90,1,0) tt.TextXAlignment=Enum.TextXAlignment.Left
local cx=lab(hd,"X",26,"TextButton") cx.Position=UDim2.new(1,-34,0,0) cx.Size=UDim2.fromOffset(32,36) cx.TextColor3=Color3.fromRGB(235,30,30)
local LOCK=false
local lk=lab(hd,"🔓",16,"TextButton") lk.Position=UDim2.new(1,-68,0,0) lk.Size=UDim2.fromOffset(32,36)
lk.MouseButton1Click:Connect(function() LOCK=not LOCK lk.Text=LOCK and "🔒" or "🔓" end)
local IMGB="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"
local IMGP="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"
local B64="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local T64={}
for i=1,64 do T64[B64:byte(i)]=i-1 end
local function b64dec(s)
local out={}
s=s:gsub("%s","")
for i=1,#s,4 do
local a,b,c,d=s:byte(i,i+3)
local n=T64[a]*262144+T64[b]*4096+(T64[c] or 0)*64+(T64[d] or 0)
local x,y,z=math.floor(n/65536)%256,math.floor(n/256)%256,n%256
if c==61 then out[#out+1]=string.char(x)
elseif d==61 then out[#out+1]=string.char(x,y)
else out[#out+1]=string.char(x,y,z) end
end
return table.concat(out)
end
local function mkImg(fname,data)
local ok,r=pcall(function()
local gca=getcustomasset or getsynasset
if not (writefile and gca) then return nil end
writefile(fname,b64dec(data))
return gca(fname)
end)
if ok then return r end
return nil
end
local ob=lab(gui,"+",30,"TextButton")
ob.Size=UDim2.fromOffset(36,36) ob.Position=UDim2.new(0,12,0.5,-18) ob.BackgroundColor3=BK ob.BackgroundTransparency=0.15 ob.AutoButtonColor=false ob.Visible=false
round(ob,5) stroke(ob,2)
local bi=mkImg("CXRIPTIX_btn.png",IMGB)
if bi then
ob.Text=""
local oi=Instance.new("ImageLabel")
oi.Size=UDim2.new(1,0,1,0) oi.BackgroundTransparency=1 oi.Image=bi oi.ScaleType=Enum.ScaleType.Crop oi.ZIndex=ob.ZIndex+1 oi.Parent=ob
round(oi,5)
end
cx.MouseButton1Click:Connect(function() fr.Visible=false ob.Visible=true end)
local obmv=false
do
local dg,ds2,sp2=false,nil,nil
ob.InputBegan:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
dg=true obmv=false ds2=i.Position sp2=ob.Position
i.Changed:Connect(function()
if i.UserInputState==Enum.UserInputState.End then dg=false end
end)
end
end)
UIS.InputChanged:Connect(function(i)
if dg and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
local d=i.Position-ds2
if d.Magnitude>6 then obmv=true end
if obmv then ob.Position=UDim2.new(sp2.X.Scale,sp2.X.Offset+d.X,sp2.Y.Scale,sp2.Y.Offset+d.Y) end
end
end)
end
ob.MouseButton1Click:Connect(function()
if obmv then obmv=false return end
ob.Visible=false fr.Visible=true
end)
local pages,tbs={},{}
local function show(t)
for i=1,#TN do
pages[i].Visible=(i==t)
tbs[i].BackgroundColor3=(i==t) and ACC or GRY
end
end
local nav=Instance.new("ScrollingFrame")
nav.Position=UDim2.fromOffset(8,50) nav.Size=UDim2.new(1,-16,0,32)
nav.BackgroundTransparency=1 nav.BorderSizePixel=0 nav.ScrollBarThickness=0
nav.ScrollingDirection=Enum.ScrollingDirection.X nav.AutomaticCanvasSize=Enum.AutomaticSize.X nav.CanvasSize=UDim2.new(0,0,0,0) nav.Parent=fr
local nl=Instance.new("UIListLayout") nl.FillDirection=Enum.FillDirection.Horizontal nl.Padding=UDim.new(0,6) nl.SortOrder=Enum.SortOrder.LayoutOrder nl.VerticalAlignment=Enum.VerticalAlignment.Center nl.Parent=nav
for i=1,#TN do
local tb=lab(nav,TN[i],13,"TextButton")
tb.BackgroundTransparency=0 tb.BackgroundColor3=GRY tb.LayoutOrder=i tb.AutoButtonColor=false
tb.Size=UDim2.new(0,0,0,28) tb.AutomaticSize=Enum.AutomaticSize.X
local tp=Instance.new("UIPadding") tp.PaddingLeft=UDim.new(0,12) tp.PaddingRight=UDim.new(0,12) tp.Parent=tb
round(tb,10) stroke(tb,1.5)
if i==5 and not SUP then
tb.Text="🔒 "..TN[i].." - Not Support"
tb.TextColor3=Color3.fromRGB(150,150,150)
tb.Active=false
tb.AutoButtonColor=false
else
tb.MouseButton1Click:Connect(function() show(i) end)
end
tbs[i]=tb
local s=Instance.new("ScrollingFrame")
s.Position=UDim2.fromOffset(8,88) s.Size=UDim2.new(1,-16,1,-96)
s.BackgroundTransparency=1 s.BorderSizePixel=0 s.ScrollBarThickness=5 s.ScrollBarImageColor3=WH
s.AutomaticCanvasSize=Enum.AutomaticSize.Y s.CanvasSize=UDim2.new(0,0,0,0) s.Parent=fr
local pd=Instance.new("UIPadding") pd.PaddingLeft=UDim.new(0,3) pd.PaddingRight=UDim.new(0,8) pd.PaddingTop=UDim.new(0,3) pd.Parent=s
local ly=Instance.new("UIListLayout") ly.Padding=UDim.new(0,8) ly.SortOrder=Enum.SortOrder.LayoutOrder ly.Parent=s
pages[i]=s
end
for i,it in ipairs(L) do
if not (it[7] and not SUP) then
local row=blk(pages[it[3]],UDim2.new(),UDim2.new(1,0,0,46),0.3,10,1.5)
row.LayoutOrder=i
local nm=lab(row,it[2],15)
nm.Position=UDim2.fromOffset(10,0) nm.Size=UDim2.new(1,it[4] and -166 or -100,1,0) nm.TextXAlignment=Enum.TextXAlignment.Left
nm.TextScaled=true nm.TextWrapped=true
local nc=Instance.new("UITextSizeConstraint") nc.MaxTextSize=15 nc.MinTextSize=8 nc.Parent=nm
local b=lab(row,"Mati",14,"TextButton")
b.BackgroundTransparency=0 b.BackgroundColor3=ACC b.AutoButtonColor=false
b.Position=UDim2.new(1,-82,0.5,-16) b.Size=UDim2.fromOffset(74,32)
round(b,8) stroke(b,1.5)
if it[4] then numBox(row,-90,it[4],it[5],it[6]) end
local on=false
b.MouseButton1Click:Connect(function()
on=not on
b.Text=on and "Hidup" or "Mati"
b.BackgroundColor3=on and GRN or ACC
set(it[1],on,it[2])
end)
end
end
SRVUI(pages[4])
do
local pg=pages[4]
local card=Instance.new("Frame")
card.Size=UDim2.new(1,0,0,92) card.BackgroundColor3=BK card.BackgroundTransparency=0.2 card.BorderSizePixel=0 card.LayoutOrder=0 card.Parent=pg
round(card,10) stroke(card,1.5)
local pw=Instance.new("Frame")
pw.Size=UDim2.fromOffset(64,64) pw.Position=UDim2.fromOffset(8,14) pw.BackgroundTransparency=1 pw.Parent=card
local pi=Instance.new("ImageLabel")
pi.Size=UDim2.fromScale(1,1) pi.BackgroundColor3=Color3.fromRGB(20,20,24) pi.BackgroundTransparency=0 pi.BorderSizePixel=0 pi.Image="" pi.ScaleType=Enum.ScaleType.Crop pi.Parent=pw
round(pi,10) stroke(pi,3)
local img=mkImg("CXRIPTIX_btn.png",IMGB)
if img then pi.Image=img end
local st=pi:FindFirstChildOfClass("UIStroke")
if st then
local gr=Instance.new("UIGradient")
gr.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(70,255,20)),ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),ColorSequenceKeypoint.new(1,Color3.fromRGB(70,255,20))})
gr.Parent=st
TWS:Create(gr,TweenInfo.new(2.5,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360}):Play()
end
local tt=lab(card,"ranzx",20)
tt.Position=UDim2.fromOffset(80,6) tt.Size=UDim2.new(1,-88,0,26) tt.TextXAlignment=Enum.TextXAlignment.Left
local wl=lab(card,"WhatsApp",11)
wl.Position=UDim2.fromOffset(80,32) wl.Size=UDim2.new(1,-88,0,14) wl.TextXAlignment=Enum.TextXAlignment.Left wl.TextColor3=Color3.fromRGB(70,255,20)
local nl=lab(card,"0856-5147-1143",14)
nl.Position=UDim2.fromOffset(80,46) nl.Size=UDim2.new(1,-88,0,18) nl.TextXAlignment=Enum.TextXAlignment.Left
local cb=lab(card,"Copy",11,"TextButton")
cb.Position=UDim2.fromOffset(80,67) cb.Size=UDim2.fromOffset(72,20)
cb.BackgroundTransparency=0 cb.BackgroundColor3=GRN cb.AutoButtonColor=false
round(cb,6) stroke(cb,1.5)
local busy=false
cb.MouseButton1Click:Connect(function()
local f=setclipboard or toclipboard
local ok=false
if f then ok=pcall(f,"085651471143") end
cb.Text=ok and "Tersalin!" or "Tidak didukung"
if busy then return end
busy=true
task.delay(1.5,function() cb.Text="Copy" busy=false end)
end)
end
show(1)
do
local TUT={}
TUT[#TUT+1]="Halo! Selamat datang di CXRIPTIX. Ini tutorial singkat, tekan di sini untuk lanjut."
TUT[#TUT+1]="Tekan tombol Mati di tiap fitur untuk menyalakannya, tulisannya jadi Hidup."
TUT[#TUT+1]="Geser judul menu untuk memindahkannya, tekan kunci untuk mengunci posisinya."
TUT[#TUT+1]="Tekan X untuk menutup menu, lalu tekan tanda + untuk membukanya lagi."
TUT[#TUT+1]="Walk Speed: nyalakan, lalu isi kolom kecepatan jalan (1-1000) di frame kecilnya."
TUT[#TUT+1]="Aimbot: atur Jarak dan Lengket, pilih target Player, Npc, atau Teman, lalu nyalakan."
TUT[#TUT+1]="Infinite Jump: nyalakan, lalu tekan lompat terus di udara untuk lompat tanpa henti."
TUT[#TUT+1]="Double Jump: nyalakan, lalu lompat lagi sekali saat kamu masih di udara."
TUT[#TUT+1]="Auto Pickup: arahkan titik tengah layar ke item, nanti otomatis diambil."
TUT[#TUT+1]="Invisible: tekan Hidup di frame kecilnya, karaktermu jadi transparan tapi tetap bisa jalan."
TUT[#TUT+1]="Notif Join: nyalakan, nanti muncul pemberitahuan di atas layar saat ada pemain masuk."
TUT[#TUT+1]="ESP Item: nyalakan, nama item di map akan muncul. Atur jaraknya di kolom angka."
TUT[#TUT+1]="Infinite Stamina: nyalakan, stamina kamu terus terisi sendiri."
TUT[#TUT+1]="Kecepatan Lari: nyalakan lalu atur angkanya 1-1000, berlaku saat kamu lari."
TUT[#TUT+1]="Teleport Player: pilih pemain di daftar, tekan Kirim ke sana, atau Fling untuk melempar dia."
TUT[#TUT+1]="Tab CX: pilih jenis server dan negara, lalu tekan Joined Server atau Rejoin."
TUT[#TUT+1]="ESP Frends: nyalakan, teman terlihat dengan foto profil bulat dan tulisan Friends."
TUT[#TUT+1]="ESP Player: nyalakan, pemain lain diberi outline, nama, dan bar darah."
TUT[#TUT+1]="ESP Npc: nyalakan, NPC terlihat. Kalau dia menyerangmu, warnanya jadi merah."
if SUP then TUT[#TUT+1]="Anti Grab: nyalakan, kalau ada yang memegangmu, kamu otomatis berontak sampai lepas." end
if SUP then TUT[#TUT+1]="Kekuatan Lempar: nyalakan, isi angka 1-1000 untuk atur seberapa kencang lemparanmu." end
if SUP then TUT[#TUT+1]="Ambil Otomatis: nyalakan, benda terdekat otomatis diambil dan ditahan di depanmu." end
if SUP then TUT[#TUT+1]="Anti Lempar Jauh: nyalakan, supaya kamu tidak terlempar terlalu jauh atau jatuh keluar map." end
TUT[#TUT+1]="Sudah selesai! Selamat bermain dan semoga menyenangkan."
local tf=blk(fr,UDim2.new(0,-10,1,3),UDim2.fromOffset(260,30),0.2,8,1.5)
tf.Active=true
local st=tf:FindFirstChildOfClass("UIStroke")
if st then
st.Thickness=1.5
local gr=Instance.new("UIGradient")
gr.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(70,255,20)),ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),ColorSequenceKeypoint.new(1,Color3.fromRGB(70,255,20))})
gr.Parent=st
TWS:Create(gr,TweenInfo.new(2.5,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360}):Play()
end
local pw=Instance.new("Frame")
pw.Size=UDim2.fromOffset(18,18) pw.Position=UDim2.new(0,5,0.5,-9) pw.BackgroundTransparency=1 pw.Parent=tf
local pf=Instance.new("ImageLabel")
pf.Size=UDim2.fromScale(1,1)
pf.BackgroundColor3=Color3.fromRGB(60,60,66) pf.BackgroundTransparency=0 pf.BorderSizePixel=0 pf.Image="" pf.Parent=pw
round(pf,9) stroke(pf,1)
local ps=pf:FindFirstChildOfClass("UIStroke")
if ps then ps.Color=Color3.fromRGB(70,255,20) end
local pi=mkImg("CXRIPTIX_pf.png",IMGP)
if pi then pf.Image=pi pf.ScaleType=Enum.ScaleType.Crop end
local rk=Instance.new("TextLabel")
rk.Text="🚀" rk.TextSize=9 rk.BackgroundTransparency=1
rk.Size=UDim2.fromOffset(12,12) rk.Position=UDim2.new(1,-6,1,-7) rk.ZIndex=pf.ZIndex+2 rk.Parent=pw
TWS:Create(pw,TweenInfo.new(0.7,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=UDim2.new(0,5,0.5,-12)}):Play()
local rk2=Instance.new("TextLabel")
rk2.Text="🚀" rk2.TextSize=11 rk2.BackgroundTransparency=1
rk2.Size=UDim2.fromOffset(14,14) rk2.Position=UDim2.new(1,-18,0.5,-5) rk2.Parent=tf
TWS:Create(rk2,TweenInfo.new(0.7,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=UDim2.new(1,-18,0.5,-10)}):Play()
local tl=lab(tf,"",9)
tl.Position=UDim2.fromOffset(28,2) tl.Size=UDim2.new(1,-50,1,-4)
tl.TextXAlignment=Enum.TextXAlignment.Left tl.TextYAlignment=Enum.TextYAlignment.Center
tl.TextWrapped=true tl.TextScaled=true
local tc=Instance.new("UITextSizeConstraint") tc.MaxTextSize=9 tc.MinTextSize=6 tc.Parent=tl
local skip=false
tf.InputBegan:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then skip=true end
end)
task.spawn(function()
task.wait(0.6)
for _,t in ipairs(TUT) do
if not tf.Parent then return end
tl.Text=t
tl.MaxVisibleGraphemes=0
skip=false
local n=utf8.len(t) or #t
for k=1,n do
if skip then break end
tl.MaxVisibleGraphemes=k
task.wait(0.035)
end
tl.MaxVisibleGraphemes=-1
local w=0
skip=false
while w<2.2 and not skip do
task.wait(0.1)
w=w+0.1
end
end
tf:Destroy()
end)
end
local drag,ds,sp
hd.InputBegan:Connect(function(i)
if LOCK then return end
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=true ds=i.Position sp=fr.Position end
end)
UIS.InputChanged:Connect(function(i)
if drag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
local d=i.Position-ds
fr.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y)
end
end)
UIS.InputEnded:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=false end
end)
end)()
