local P=game:GetService("Players")
local RS=game:GetService("RunService")
local U=game:GetService("UserInputService")
local LP=P.LocalPlayer
local Cam=workspace.CurrentCamera
local pg=LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui",10)
if not pg then return end
for _,g in ipairs(pg:GetChildren())do if g.Name=="YeetAlfa"then g:Destroy()end end
local TC=U.TouchEnabled and not U.KeyboardEnabled

local C={
 A={On=false,Team=true,Wall=false,Sticky=true,Shoot=false,FOV=180,Sm=0.05,MaxD=1000,Pred=0},
 E={On=false,Name=true,HPBar=true,Dist=true,HL=true,TeamCol=true,MaxD=500,TS=14,OY=2},
 F={On=false,Th=2},
 I={On=false,Name=true,Dist=true,Prox=true,MaxD=400},
 T={On=false,AutoEq=true}
}
local A,BG,PA,BT,ON,TX,SB=Color3.fromRGB(120,90,255),Color3.fromRGB(16,16,22),Color3.fromRGB(24,24,32),Color3.fromRGB(34,34,44),Color3.fromRGB(60,45,120),Color3.fromRGB(230,230,240),Color3.fromRGB(140,140,160)

local function N(c,p,t)local i=Instance.new(c,p);if t then for k,v in pairs(t)do i[k]=v end end;return i end
local function CR(p,r)return N("UICorner",p,{CornerRadius=UDim.new(0,r or 6)})end

local G=N("ScreenGui",pg,{Name="YeetAlfa",ResetOnSpawn=false,IgnoreGuiInset=true})
local R=N("Frame",G,{Size=UDim2.new(0,300,0,470),Position=UDim2.new(0,12,0,40),BackgroundColor3=BG,BorderSizePixel=0,Active=true,ClipsDescendants=true});CR(R,12)
local H=N("Frame",R,{Size=UDim2.new(1,0,0,38),BackgroundColor3=PA,BorderSizePixel=0,Active=true});CR(H,12)
local tt=N("TextLabel",H,{Size=UDim2.new(1,-100,1,0),Position=UDim2.new(0,14,0,0),BackgroundTransparency=1,Text="YEET ALFA",TextColor3=TX,TextXAlignment=Enum.TextXAlignment.Left,Font=Enum.Font.GothamBlack,TextSize=15})
local function HB(t,x,c)local b=N("TextButton",H,{Size=UDim2.new(0,24,0,24),Position=UDim2.new(1,x,0,7),BackgroundColor3=c,BorderSizePixel=0,Text=t,TextColor3=TX,Font=Enum.Font.GothamBold,TextSize=14,AutoButtonColor=false,Active=true,Selectable=false});CR(b,5);return b end
local MB=HB("–",-56,BT);local CB=HB("×",-28,Color3.fromRGB(90,40,50))

local TB=N("Frame",R,{Size=UDim2.new(1,0,0,30),Position=UDim2.new(0,0,0,38),BackgroundColor3=BG,BorderSizePixel=0})
N("UIListLayout",TB,{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,3)})
local CT=N("Frame",R,{Size=UDim2.new(1,-14,1,-74),Position=UDim2.new(0,8,0,72),BackgroundTransparency=1})

local PS,TB2,UI={},{},{}
local function CK(b,f)local l=0;local function h()local n=os.clock();if n-l<0.4 then return end;l=n;f()end;if TC then b.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch then h()end end)else b.Activated:Connect(h);b.MouseButton1Click:Connect(h)end end
local function SH(n)for k,v in pairs(PS)do v.Visible=(k==n)end;for k,b in pairs(TB2)do if k==n then b.BackgroundColor3=A;b.TextColor3=Color3.new(1,1,1)else b.BackgroundColor3=BT;b.TextColor3=SB end end end
local function PG(n)local p=N("Frame",CT,{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Active=false,Visible=false});N("UIListLayout",p,{Padding=UDim.new(0,3)});PS[n]=p;local b=N("TextButton",TB,{Size=UDim2.new(0,86,1,-6),Position=UDim2.new(0,0,0,3),BackgroundColor3=BT,BorderSizePixel=0,Text=n,TextColor3=SB,Font=Enum.Font.GothamSemibold,TextSize=12,AutoButtonColor=false,Active=true,Selectable=false});CR(b,6);TB2[n]=b;CK(b,function()SH(n)end);return p end

local function TG(par,nm,g,s)
 local b=N("TextButton",par,{Size=UDim2.new(1,-4,0,26),BackgroundColor3=BT,BorderSizePixel=0,AutoButtonColor=false,Active=true,Selectable=false,Font=Enum.Font.Gotham,TextSize=12,TextColor3=TX,TextXAlignment=Enum.TextXAlignment.Left,Text="  "..nm});CR(b,6)
 local tr=N("Frame",b,{Size=UDim2.new(0,30,0,15),Position=UDim2.new(1,-38,0.5,-7.5),BackgroundColor3=Color3.fromRGB(50,50,64),BorderSizePixel=0});CR(tr,99)
 local kn=N("Frame",tr,{Size=UDim2.new(0,11,0,11),Position=UDim2.new(0,2,0.5,-5.5),BackgroundColor3=Color3.fromRGB(200,200,220),BorderSizePixel=0});CR(kn,99)
 local function pt()
  if g() then b.BackgroundColor3=ON;tr.BackgroundColor3=A;kn.Position=UDim2.new(1,-13,0.5,-5.5);kn.BackgroundColor3=Color3.new(1,1,1)
  else b.BackgroundColor3=BT;tr.BackgroundColor3=Color3.fromRGB(50,50,64);kn.Position=UDim2.new(0,2,0.5,-5.5);kn.BackgroundColor3=Color3.fromRGB(200,200,220)end
 end
 pt();UI[#UI+1]=pt;CK(b,function()s(not g());pt()end)
end

local function SL(par,nm,mn,mx,st,dc,g,s)
 local r=N("Frame",par,{Size=UDim2.new(1,-4,0,42),BackgroundColor3=BT,BorderSizePixel=0,Active=true});CR(r,6)
 N("TextLabel",r,{Size=UDim2.new(1,-120,0,16),Position=UDim2.new(0,8,0,2),BackgroundTransparency=1,Text=nm,TextColor3=TX,TextXAlignment=Enum.TextXAlignment.Left,Font=Enum.Font.Gotham,TextSize=12})
 local vv=N("TextLabel",r,{Size=UDim2.new(0,56,0,16),Position=UDim2.new(1,-64,0,2),BackgroundTransparency=1,TextColor3=Color3.fromRGB(180,140,255),TextXAlignment=Enum.TextXAlignment.Right,Font=Enum.Font.GothamSemibold,TextSize=12})
 local mi=N("TextButton",r,{Size=UDim2.new(0,22,0,16),Position=UDim2.new(1,-152,0,20),BackgroundColor3=Color3.fromRGB(52,52,68),BorderSizePixel=0,Text="−",TextColor3=TX,Font=Enum.Font.GothamBold,TextSize=14,AutoButtonColor=false,Active=true,Selectable=false});CR(mi,4)
 local pl=N("TextButton",r,{Size=UDim2.new(0,22,0,16),Position=UDim2.new(1,-26,0,20),BackgroundColor3=Color3.fromRGB(52,52,68),BorderSizePixel=0,Text="+",TextColor3=TX,Font=Enum.Font.GothamBold,TextSize=14,AutoButtonColor=false,Active=true,Selectable=false});CR(pl,4)
 local br=N("Frame",r,{Size=UDim2.new(1,-190,0,8),Position=UDim2.new(0,8,0,24),BackgroundColor3=Color3.fromRGB(14,14,20),BorderSizePixel=0,Active=true});CR(br,4)
 local fl=N("Frame",br,{Size=UDim2.new(0,0,1,0),BackgroundColor3=A,BorderSizePixel=0});CR(fl,4)
 local function rf()local v=g();local rl=math.clamp((v-mn)/(mx-mn),0,1);fl.Size=UDim2.new(rl,0,1,0);vv.Text=string.format("%."..tostring(dc or 0).."f",v)end
 local function sn(v)v=math.clamp(v,mn,mx);if st and st>0 then v=mn+math.floor((v-mn)/st+0.5)*st;v=math.clamp(v,mn,mx)end;s(v);rf()end
 CK(mi,function()sn(g()-(st or (mx-mn)/100))end);CK(pl,function()sn(g()+(st or (mx-mn)/100))end)
 local sl=false;local function fx(x)local ax=br.AbsolutePosition.X;local aw=br.AbsoluteSize.X;if not aw or aw<=0 then return end;sn(mn+(mx-mn)*math.clamp((x-ax)/aw,0,1))end
 br.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then sl=true;fx(i.Position.X)end end)
 br.InputChanged:Connect(function(i)if sl and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then fx(i.Position.X)end end)
 br.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then sl=false end end)
 rf();UI[#UI+1]=rf
end

local function bt(pg,tbl,defs)for _,d in ipairs(defs)do TG(pg,d[1],function()return tbl[d[2]]end,function(v)tbl[d[2]]=v end)end end
local function bs(pg,tbl,defs)for _,d in ipairs(defs)do SL(pg,d[1],d[3],d[4],d[5],d[6],function()return tbl[d[2]]end,function(v)tbl[d[2]]=v end)end end

local PAp=PG("Aim")
bt(PAp,C.A,{{"Aimbot","On"},{"Team Check","Team"},{"Wall Check","Wall"},{"Sticky","Sticky"},{"Auto Shoot","Shoot"}})
bs(PAp,C.A,{{"FOV","FOV",10,400,1,0},{"Smooth","Sm",0,0.95,0.01,2},{"Max Dist","MaxD",100,2000,50,0},{"Prediction","Pred",0,0.1,0.005,3}})

local PEp=PG("ESP")
bt(PEp,C.E,{{"ESP","On"},{"Name","Name"},{"HP Bar","HPBar"},{"Distance","Dist"},{"Highlight","HL"},{"Team Color","TeamCol"}})
bs(PEp,C.E,{{"Max Dist","MaxD",100,2000,50,0},{"Text Size","TS",10,24,1,0},{"Offset Y","OY",0,10,0.5,1}})

local PIp=PG("Items")
bt(PIp,C.I,{{"Items ESP","On"},{"Name","Name"},{"Distance","Dist"},{"ProximityPrompt","Prox"}})
bs(PIp,C.I,{{"Max Dist","MaxD",50,1000,10,0}})

local PWp=PG("Arms")
TG(PWp,"Auto Equipar",function()return C.T.AutoEq end,function(v)C.T.AutoEq=v end)
local armBtn=N("TextButton",PWp,{Size=UDim2.new(1,-4,0,28),BackgroundColor3=A,BorderSizePixel=0,Text="ESCANEAR ARMAS",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11,AutoButtonColor=false});CR(armBtn,6)
local armSt=N("TextLabel",PWp,{Size=UDim2.new(1,-4,0,16),BackgroundTransparency=1,Text="Clique em escanear",TextColor3=SB,Font=Enum.Font.Gotham,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
local armL=N("ScrollingFrame",PWp,{Size=UDim2.new(1,-4,0,150),BackgroundColor3=Color3.fromRGB(14,14,20),BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=A,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y});CR(armL,6)
N("UIListLayout",armL,{Padding=UDim.new(0,3)})

local PTp=PG("TP")
TG(PTp,"TP Handler",function()return C.T.On end,function(v)C.T.On=v end)
local tpR=N("TextButton",PTp,{Size=UDim2.new(1,-4,0,26),BackgroundColor3=A,BorderSizePixel=0,Text="ATUALIZAR JOGADORES",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11,AutoButtonColor=false});CR(tpR,6)
local tpL=N("ScrollingFrame",PTp,{Size=UDim2.new(1,-4,0,120),BackgroundColor3=Color3.fromRGB(14,14,20),BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=A,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y});CR(tpL,6)
N("UIListLayout",tpL,{Padding=UDim.new(0,2)})
local tpRow=N("Frame",PTp,{Size=UDim2.new(1,-4,0,30),BackgroundColor3=BT,BorderSizePixel=0});CR(tpRow,6)
local bxX=N("TextBox",tpRow,{Size=UDim2.new(0,68,0,20),Position=UDim2.new(0,4,0.5,-10),BackgroundColor3=Color3.fromRGB(14,14,20),BorderSizePixel=0,PlaceholderText="X",Text="",TextColor3=TX,PlaceholderColor3=SB,Font=Enum.Font.Gotham,TextSize=11});CR(bxX,4)
local bxY=bxX:Clone();bxY.Position=UDim2.new(0,76,0.5,-10);bxY.PlaceholderText="Y";bxY.Parent=tpRow
local bxZ=bxX:Clone();bxZ.Position=UDim2.new(0,148,0.5,-10);bxZ.PlaceholderText="Z";bxZ.Parent=tpRow
local tpGo=N("TextButton",tpRow,{Size=UDim2.new(0,54,0,20),Position=UDim2.new(1,-58,0.5,-10),BackgroundColor3=A,BorderSizePixel=0,Text="TP",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11,AutoButtonColor=false});CR(tpGo,4)

local PMp=PG("Misc")
bt(PMp,C.F,{{"FOV Circle","On"}})
bs(PMp,C.F,{{"Thickness","Th",1,6,1,0}})

SH("Aim")

local mn=false;local fs=R.Size
CK(MB,function()mn=not mn;if mn then R.Size=UDim2.new(0,300,0,38);TB.Visible=false;CT.Visible=false;MB.Text="+"else R.Size=fs;TB.Visible=true;CT.Visible=true;MB.Text="–"end end)
CK(CB,function()G:Destroy()end)
local dr=false;local dS,dO
H.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=true;dS=i.Position;dO=R.Position end end)
H.InputChanged:Connect(function(i)if dr and dS and dO and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local d=i.Position-dS;R.Position=UDim2.new(dO.X.Scale,dO.X.Offset+d.X,dO.Y.Scale,dO.Y.Offset+d.Y)end end)
H.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=false;dS=nil;dO=nil end end)

local FV=N("Frame",G,{Name="FOVCircle",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(360,360),BackgroundTransparency=1,Active=false,Visible=false});CR(FV,999)
local FVS=N("UIStroke",FV,{Thickness=2,Transparency=0.2,Color=A})

local EF=N("Folder",G,{Name="ESP"})
local EO={}
local IF=N("Folder",G,{Name="ItemESP"})
local IO={}
local IK={"item","pickup","weapon","gun","ammo","crate","box","coin","gem","key","chest","collect","loot","supply","drop","medkit","health","med","armor","shield","food","money","cash","bag"}
local lS=0
local IC=Color3.fromRGB(90,220,255)

local CA,CE=Color3.fromRGB(80,255,120),Color3.fromRGB(255,60,60)
local N1,N2=BrickColor.new("White").Number,BrickColor.new("Medium stone grey").Number
local function RT(m)return m:FindFirstChild("HumanoidRootPart")or m:FindFirstChild("UpperTorso")or m:FindFirstChild("Torso")or m:FindFirstChild("Head")end
local function AL(m)if not m or not m.Parent then return false end;local h=m:FindFirstChildOfClass("Humanoid");return h~=nil and h.Health>0 end
local function TM(p)if not p then return false end;if p==LP then return true end;local t1=LP.Team;local t2=p.Team;if t1~=nil and t2~=nil then return t1==t2 end;local c1=LP.TeamColor;local c2=p.TeamColor;if c1~=nil and c2~=nil then local n1=c1.Number;if n1==N1 or n1==N2 then return false end;return c1==c2 end;return false end
local function DS(m)local e=EO[m];if e then if e.b then e.b:Destroy()end;if e.h then e.h:Destroy()end;EO[m]=nil end end
local function UP(pl)
 local m=pl.Character;if not m then return end;local hd=m:FindFirstChild("Head");local rt=RT(m);if not hd or not rt then return end;local e=EO[m]
 if not e then e={};local bb=N("BillboardGui",EF,{Name="E_"..pl.Name,Size=UDim2.fromOffset(220,100),AlwaysOnTop=true,LightInfluence=0});e.b=bb;e.n=N("TextLabel",bb,{BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0.25,TextWrapped=true,AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,0),Size=UDim2.new(1,0,0,55),TextSize=C.E.TS});local hb=N("Frame",bb,{BackgroundColor3=Color3.fromRGB(15,15,20),BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,58),Size=UDim2.new(0,170,0,5)});CR(hb,2);e.hb=hb;e.hf=N("Frame",hb,{BackgroundColor3=Color3.fromRGB(0,255,100),BorderSizePixel=0,Size=UDim2.new(1,0,1,0)});CR(e.hf,2);EO[m]=e end
 e.b.Adornee=hd;e.b.StudsOffset=Vector3.new(0,C.E.OY,0);e.b.MaxDistance=C.E.MaxD;e.b.Enabled=C.E.On
 local col=CE;if C.E.TeamCol and TM(pl)then col=CA end
 local hm=m:FindFirstChildOfClass("Humanoid");local pct=0;if hm then local mx=hm.MaxHealth;if mx>0 then pct=math.clamp(hm.Health/mx,0,1)end end
 local ln={};if C.E.Name then ln[#ln+1]=pl.Name end;if C.E.Dist then ln[#ln+1]=string.format("%dm",math.floor((rt.Position-Cam.CFrame.Position).Magnitude))end
 e.n.Visible=#ln>0;e.n.Text=table.concat(ln,"\n");e.n.TextSize=C.E.TS;e.n.TextColor3=col;e.hb.Visible=C.E.HPBar
 if C.E.HPBar then e.hf.Size=UDim2.new(pct,0,1,0);e.hf.BackgroundColor3=Color3.fromRGB(255-255*pct,255*pct,0)end
 if C.E.HL then if not e.h then e.h=N("Highlight",EF,{Adornee=m})end;e.h.Enabled=true;e.h.Adornee=m;e.h.FillTransparency=0.8;e.h.OutlineTransparency=0;e.h.FillColor=col;e.h.OutlineColor=col elseif e.h then e.h.Enabled=false end
end

local curT,lastS,smPos,smVel,missF,lastCh=nil,0,nil,Vector3.zero,0,nil
local function LOS(part,ch)local o=Cam.CFrame.Position;local d=part.Position-o;if d.Magnitude<0.5 then return true end;local rp=RaycastParams.new();rp.FilterType=Enum.RaycastFilterType.Exclude;local f={};if LP.Character then f[#f+1]=LP.Character end;if ch then f[#f+1]=ch end;rp.FilterDescendantsInstances=f;return workspace:Raycast(o,d,rp)==nil end
local function PT(ch)if not ch then return nil end;return ch:FindFirstChild("Head")or ch:FindFirstChild("UpperTorso")or ch:FindFirstChild("Torso")or ch:FindFirstChild("HumanoidRootPart")end
local function SC(pl,part)if not pl or not part or not part.Parent then return nil end;local ch=pl.Character;if not ch then return nil end;local hm=ch:FindFirstChildOfClass("Humanoid");if not hm or hm.Health<=0 then return nil end;local wd=(part.Position-Cam.CFrame.Position).Magnitude;if wd>C.A.MaxD or wd<0.5 then return nil end;local sp,vis=Cam:WorldToViewportPoint(part.Position);if not vis or sp.Z<=0 then return nil end;local vp=Cam.ViewportSize;local ctr=Vector2.new(vp.X/2,vp.Y/2);local d=(Vector2.new(sp.X,sp.Y)-ctr).Magnitude;if d>C.A.FOV then return nil end;if C.A.Wall and not LOS(part,ch)then return nil end;return d end
local function FIND()if C.A.Sticky and curT then local bad=false;if not curT.Parent then bad=true end;if C.A.Team and TM(curT)then bad=true end;if not bad then local ch=curT.Character;if ch and AL(ch)then local pt=PT(ch);if pt and SC(curT,pt)then missF=0;return curT,pt end end end;if bad then curT=nil;smPos=nil;missF=0 else missF=missF+1;if missF<8 and curT and curT.Character and AL(curT.Character)and(not C.A.Team or not TM(curT))then local pt=PT(curT.Character);if pt then return curT,pt end end;curT=nil;missF=0;smPos=nil end end;local b,bp,bd=nil,nil,math.huge;for _,pl in ipairs(P:GetPlayers())do if pl~=LP and pl.Character and AL(pl.Character)and(not C.A.Team or not TM(pl))then local pt=PT(pl.Character);if pt then local sc=SC(pl,pt);if sc and sc<bd then bd=sc;b=pl;bp=pt end end end end;if b~=curT then smPos=nil end;curT=b;missF=0;return b,bp end
local function LOCK(part,ch,dt)if not part then return end;local pos=Cam.CFrame.Position;local rp=part.Position;if C.A.Pred>0 and ch then local rt=ch:FindFirstChild("HumanoidRootPart");local v=(rt and rt.AssemblyLinearVelocity)or Vector3.zero;local k=1-math.exp(-10*dt);if v.Magnitude>0.5 then smVel=smVel:Lerp(v,k)else smVel=smVel:Lerp(Vector3.zero,k)end;rp=rp+smVel*C.A.Pred end;if not smPos or lastCh~=ch then smPos=rp;lastCh=ch else smPos=smPos:Lerp(rp,1-math.exp(-40*dt))end;local dl=smPos-pos;if dl.Magnitude<0.05 then return end;local tcf=CFrame.lookAt(pos,smPos,Vector3.new(0,1,0));local spd=(1-math.clamp(C.A.Sm,0,0.95))*70+20;Cam.CFrame=Cam.CFrame:Lerp(tcf,1-math.exp(-spd*dt))end
local function SHOT()if not C.A.Shoot or not curT then return end;local n=os.clock();if n-lastS<0.09 then return end;lastS=n;local ch=LP.Character;if not ch then return end;local tl=ch:FindFirstChildOfClass("Tool");if tl then pcall(function()tl:Activate()end)end;pcall(function()local VIM=game:GetService("VirtualInputManager");local vp=Cam.ViewportSize;VIM:SendMouseButtonEvent(vp.X/2,vp.Y/2,0,true,game,0);task.delay(0.03,function()VIM:SendMouseButtonEvent(vp.X/2,vp.Y/2,0,false,game,0)end)end)end

local function itemPart(i)if i:IsA("BasePart")then return i end;return i:FindFirstChildWhichIsA("BasePart",true)end
local function isItem(i)if not i or not i.Parent then return false end;if i:IsA("Tool")then return true end;if C.I.Prox and i:FindFirstChildOfClass("ProximityPrompt")then return true end;local n=i.Name:lower();for _,k in ipairs(IK)do if n:find(k,1,true)then return true end end;return false end
local function rmI(i)local e=IO[i];if e then if e.b then e.b:Destroy()end;if e.h then e.h:Destroy()end;IO[i]=nil end end
local function addI(i)
 if IO[i]then return end;local p=itemPart(i);if not p then return end;local e={}
 local bb=N("BillboardGui",IF,{Size=UDim2.fromOffset(200,40),AlwaysOnTop=true,LightInfluence=0,Adornee=p});e.b=bb
 e.n=N("TextLabel",bb,{BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextColor3=IC,TextStrokeTransparency=0.25,AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,0),Size=UDim2.new(1,0,0,20),TextSize=12,Text=i.Name,Visible=C.I.Name})
 e.d=N("TextLabel",bb,{BackgroundTransparency=1,Font=Enum.Font.Gotham,TextColor3=Color3.fromRGB(200,200,220),TextStrokeTransparency=0.3,AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,18),Size=UDim2.new(1,0,0,16),TextSize=10,Visible=C.I.Dist})
 e.h=N("Highlight",IF,{Adornee=i,FillColor=IC,FillTransparency=0.75,OutlineColor=IC,OutlineTransparency=0.1,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop})
 IO[i]=e
end
local function ITEM_STEP()
 if not C.I.On then for i in pairs(IO)do rmI(i)end;return end
 if not Cam then return end
 local now=os.clock()
 if now-lS>=0.7 then lS=now;local seen={};local list=workspace:GetDescendants();local cap=math.min(#list,3000);for k=1,cap do local d=list[k];if d.Parent and(d:IsA("Tool")or d:IsA("Model")or d:IsA("BasePart"))and isItem(d)then local skip=false;local p=d.Parent;while p and p~=workspace do if seen[p]then skip=true;break end;p=p.Parent end;if not skip then seen[d]=true end end end;for i in pairs(IO)do if not seen[i]or not i.Parent then rmI(i)end end;for i in pairs(seen)do if not IO[i]then addI(i)end end end
 for i,e in pairs(IO)do if not i.Parent then rmI(i)else local p=itemPart(i);if p then local d=(p.Position-Cam.CFrame.Position).Magnitude;if d>C.I.MaxD then if e.b then e.b.Enabled=false end;if e.h then e.h.Enabled=false end else if e.b then e.b.Enabled=true end;if e.h then e.h.Enabled=true end;e.n.Visible=C.I.Name;e.d.Visible=C.I.Dist;e.d.Text=string.format("%dm",math.floor(d))end end end end
end

local AK={"gun","rifle","pistol","smg","shotgun","sniper","knife","sword","melee","bow","launcher","bazooka","grenade","bomb","molotov","flamethrower","minigun","revolver","carbine","lmg","dmr","uzi","mp5","glock","deagle","awp","m249","scar","famas","galil","ak47","m4a1"}
local AT={}
local function isArm(d)if not d or not d.Parent then return false end;if not(d:IsA("Tool")or d:IsA("Model"))then return false end;local n=d.Name:lower();for _,k in ipairs(AK)do if n:find(k,1,true)then return true end end;if d:IsA("Tool")and d:FindFirstChild("Handle")then return true end;return false end
local function scanArms()
 AT={};local seen={}
 local function add(d)if seen[d.Name]then return end;seen[d.Name]=true;AT[d.Name]=d end
 local function walk(r)if not r then return end;local l=r:GetDescendants();local cap=math.min(#l,5000);for k=1,cap do local d=l[k];if d.Parent and isArm(d)then add(d)end end end
 pcall(function()walk(game:GetService("ReplicatedStorage"))end);pcall(function()walk(workspace)end)
 for _,pl in ipairs(P:GetPlayers())do pcall(function()walk(pl:FindFirstChild("Backpack"))end);if pl.Character then pcall(function()walk(pl.Character)end)end end
 local names={};for nm in pairs(AT)do names[#names+1]=nm end;table.sort(names)
 for _,c in ipairs(armL:GetChildren())do if c:IsA("TextButton")then c:Destroy()end end
 if #names==0 then armSt.Text="Nenhuma arma encontrada";return end
 armSt.Text=#names.." arma(s)"
 for _,nm in ipairs(names)do local b=N("TextButton",armL,{Size=UDim2.new(1,-6,0,22),BackgroundColor3=BT,BorderSizePixel=0,Text="  "..nm,TextColor3=TX,TextXAlignment=Enum.TextXAlignment.Left,Font=Enum.Font.Gotham,TextSize=11,AutoButtonColor=false});CR(b,4);CK(b,function()local tpl=AT[nm];if not tpl then return end;local bp=LP:FindFirstChildOfClass("Backpack");if not bp then return end;local c;if tpl:IsA("Tool")then c=tpl:Clone()elseif tpl:IsA("Model")then local t=tpl:FindFirstChildOfClass("Tool",true);if not t then return end;c=t:Clone()end;if not c then return end;c.Name=nm;c.Parent=bp;armSt.Text="Spawnada: "..nm;if C.T.AutoEq then task.spawn(function()task.wait(0.15);local ch=LP.Character;local h=ch and ch:FindFirstChildOfClass("Humanoid");if h then pcall(function()h:EquipTool(c)end)end end)end end)end
end
CK(armBtn,scanArms)
task.delay(2,function()pcall(scanArms)end)

local function getR(pl)local ch=pl.Character;if not ch then return nil end;return ch:FindFirstChild("HumanoidRootPart")or ch:FindFirstChild("UpperTorso")or ch:FindFirstChild("Torso")end
local function tpRefresh()
 local names={};for _,pl in ipairs(P:GetPlayers())do if pl~=LP then names[#names+1]=pl.Name end end;table.sort(names)
 for _,c in ipairs(tpL:GetChildren())do if c:IsA("TextButton")then c:Destroy()end end
 for _,nm in ipairs(names)do local b=N("TextButton",tpL,{Size=UDim2.new(1,-6,0,22),BackgroundColor3=BT,BorderSizePixel=0,Text="  "..nm,TextColor3=TX,TextXAlignment=Enum.TextXAlignment.Left,Font=Enum.Font.Gotham,TextSize=11,AutoButtonColor=false});CR(b,4);CK(b,function()if not C.T.On then return end;local t;for _,pl in ipairs(P:GetPlayers())do if pl.Name==nm then t=pl;break end end;if not t then return end;local tr=getR(t);local mr=getR(LP);if not tr or not mr then return end;mr.CFrame=CFrame.new(tr.Position+Vector3.new(2,0,2))end)end
end
CK(tpR,tpRefresh)
CK(tpGo,function()if not C.T.On then return end;local x=tonumber(bxX.Text);local y=tonumber(bxY.Text);local z=tonumber(bxZ.Text);if not(x and y and z)then return end;local mr=getR(LP);if mr then mr.CFrame=CFrame.new(x,y,z)end end)
task.delay(2.5,function()pcall(tpRefresh)end)
task.spawn(function()while true do task.wait(5);if C.T.On then pcall(tpRefresh)end end end)

local function LOOP(dt)
 Cam=workspace.CurrentCamera;if not Cam then return end
 if C.F.On then FV.Visible=true;FV.Size=UDim2.fromOffset(C.A.FOV*2,C.A.FOV*2);FVS.Thickness=C.F.Th else FV.Visible=false end
 if C.A.On then local pl,pt=FIND();if pl and pt then LOCK(pt,pl.Character,dt);SHOT()end else curT=nil;smPos=nil;smVel=Vector3.zero;missF=0;lastCh=nil end
 if C.E.On then for _,pl in ipairs(P:GetPlayers())do if pl~=LP and pl.Character and AL(pl.Character)then pcall(UP,pl)end end;for m in pairs(EO)do if not m.Parent then DS(m)end end else for _,e in pairs(EO)do if e.b then e.b.Enabled=false end;if e.h then e.h.Enabled=false end end end
 pcall(ITEM_STEP)
end

local bound=false
pcall(function()RS:BindToRenderStep("YeetAim",Enum.RenderPriority.Camera.Value+1,LOOP);bound=true end)
if not bound then RS.RenderStepped:Connect(LOOP)end
P.PlayerRemoving:Connect(function(pl)if pl.Character then DS(pl.Character)end end)
print("[YEET] ok")
