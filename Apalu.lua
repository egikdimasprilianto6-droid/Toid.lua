-- ============================================
--   ModelToAsset v1.0 | Delta Executor
--   Model/Asset → Upload → Dapat Asset ID
--   Asset ID bisa dipakai di Studio Lite/PC
--
--   By  : gixss
--   Free: 100% - DILARANG DIPERJUALBELIKAN!
-- ============================================

-- Cleanup
pcall(function() game:GetService("CoreGui"):FindFirstChild("M2AGUI"):Destroy() end)
pcall(function()
    local pg = game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if pg and pg:FindFirstChild("M2AGUI") then pg:FindFirstChild("M2AGUI"):Destroy() end
end)

local gp
pcall(function() gp = game:GetService("CoreGui") end)
if not gp then gp = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") end

local Players   = game:GetService("Players")
local lp        = Players.LocalPlayer
local HttpService = game:GetService("HttpService")

-- ============================================================
-- WARNA TEMA
-- ============================================================
local C = {
    BG      = Color3.fromRGB(8,   8,  15),
    PANEL   = Color3.fromRGB(13,  13, 24),
    CARD    = Color3.fromRGB(19,  19, 34),
    CARD2   = Color3.fromRGB(25,  25, 44),
    ITEM    = Color3.fromRGB(22,  22, 38),
    ITEM_S  = Color3.fromRGB(30,  24, 58),
    GOLD    = Color3.fromRGB(212, 175, 55),
    GOLD_L  = Color3.fromRGB(255, 215,100),
    GOLD_D  = Color3.fromRGB(90,   68, 14),
    GREEN   = Color3.fromRGB(50,  215,110),
    GREEN_D = Color3.fromRGB(18,   85, 42),
    BLUE    = Color3.fromRGB(55,  125,248),
    BLUE_D  = Color3.fromRGB(18,   44,108),
    RED     = Color3.fromRGB(215,  55, 55),
    ORANGE  = Color3.fromRGB(228, 138, 30),
    PURPLE  = Color3.fromRGB(140,  65,240),
    CYAN    = Color3.fromRGB(40,  210,225),
    TXT_H   = Color3.fromRGB(242, 236,212),
    TXT_M   = Color3.fromRGB(200, 195,232),
    TXT_S   = Color3.fromRGB(115, 110,152),
    TXT_D   = Color3.fromRGB(55,   50, 80),
    STR_G   = Color3.fromRGB(88,   68, 13),
    STROKE  = Color3.fromRGB(40,   38, 65),
}

-- ============================================================
-- GUI ROOT
-- ============================================================
local SG = Instance.new("ScreenGui")
SG.Name = "M2AGUI"
SG.ResetOnSpawn = false
SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
SG.DisplayOrder = 9999
SG.Parent = gp

local W = 310
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0,W,0,10)
Main.Position = UDim2.new(0.5,-W/2,0.5,-260)
Main.BackgroundColor3 = C.PANEL
Main.BorderSizePixel = 0
Main.Active = true; Main.Draggable = true
Main.Parent = SG
Instance.new("UICorner",Main).CornerRadius = UDim.new(0,14)
local mainSK = Instance.new("UIStroke",Main)
mainSK.Color = C.STR_G; mainSK.Thickness = 1.5

local glow = Instance.new("Frame",Main)
glow.Size=UDim2.new(0.6,0,0,1); glow.Position=UDim2.new(0.2,0,0,1)
glow.BackgroundColor3=C.GOLD_D; glow.BorderSizePixel=0
Instance.new("UICorner",glow).CornerRadius=UDim.new(0,99)

-- ============================================================
-- TOPBAR
-- ============================================================
local Topbar = Instance.new("Frame",Main)
Topbar.Size=UDim2.new(1,0,0,46); Topbar.BackgroundColor3=Color3.fromRGB(5,5,10); Topbar.BorderSizePixel=0
Instance.new("UICorner",Topbar).CornerRadius=UDim.new(0,14)
local tbFix=Instance.new("Frame",Topbar)
tbFix.Size=UDim2.new(1,0,0.5,0); tbFix.Position=UDim2.new(0,0,0.5,0)
tbFix.BackgroundColor3=Color3.fromRGB(5,5,10); tbFix.BorderSizePixel=0

local icoBox=Instance.new("Frame",Topbar)
icoBox.Size=UDim2.new(0,30,0,30); icoBox.Position=UDim2.new(0,10,0.5,-15)
icoBox.BackgroundColor3=C.GOLD_D; icoBox.BorderSizePixel=0
Instance.new("UICorner",icoBox).CornerRadius=UDim.new(0,8)
local icoL=Instance.new("TextLabel",icoBox)
icoL.Size=UDim2.new(1,0,1,0); icoL.BackgroundTransparency=1
icoL.Text="🔗"; icoL.TextSize=15; icoL.Font=Enum.Font.Gotham

local tF=Instance.new("Frame",Topbar)
tF.Size=UDim2.new(1,-80,1,0); tF.Position=UDim2.new(0,46,0,0); tF.BackgroundTransparency=1
local t1=Instance.new("TextLabel",tF)
t1.Size=UDim2.new(1,0,0.55,0); t1.Position=UDim2.new(0,0,0.04,0)
t1.BackgroundTransparency=1; t1.Text="MODEL TO ASSET  |  by gixss"
t1.TextColor3=C.TXT_H; t1.TextSize=12; t1.Font=Enum.Font.GothamBold
t1.TextXAlignment=Enum.TextXAlignment.Left
local t2=Instance.new("TextLabel",tF)
t2.Size=UDim2.new(1,0,0.38,0); t2.Position=UDim2.new(0,0,0.62,0)
t2.BackgroundTransparency=1; t2.Text="Upload model → dapat Asset ID → Studio ✅"
t2.TextColor3=C.GOLD; t2.TextSize=9; t2.Font=Enum.Font.Gotham
t2.TextXAlignment=Enum.TextXAlignment.Left

local closeBox=Instance.new("Frame",Topbar)
closeBox.Size=UDim2.new(0,26,0,26); closeBox.Position=UDim2.new(1,-33,0.5,-13)
closeBox.BackgroundColor3=Color3.fromRGB(55,15,15); closeBox.BorderSizePixel=0
Instance.new("UICorner",closeBox).CornerRadius=UDim.new(0,7)
Instance.new("UIStroke",closeBox).Color=C.RED
local closeBtn=Instance.new("TextButton",closeBox)
closeBtn.Size=UDim2.new(1,0,1,0); closeBtn.BackgroundTransparency=1
closeBtn.Text="✕"; closeBtn.TextColor3=C.RED; closeBtn.TextSize=12; closeBtn.Font=Enum.Font.GothamBold
closeBtn.MouseButton1Click:Connect(function() SG:Destroy() end)

local div=Instance.new("Frame",Main)
div.Size=UDim2.new(1,-20,0,1); div.Position=UDim2.new(0,10,0,46)
div.BackgroundColor3=C.STR_G; div.BorderSizePixel=0

-- ============================================================
-- STATUS PILL
-- ============================================================
local sPill=Instance.new("Frame",Main)
sPill.Size=UDim2.new(1,-20,0,26); sPill.Position=UDim2.new(0,10,0,53)
sPill.BackgroundColor3=C.CARD; sPill.BorderSizePixel=0
Instance.new("UICorner",sPill).CornerRadius=UDim.new(0,8)
Instance.new("UIStroke",sPill).Color=C.STROKE
local sDot=Instance.new("Frame",sPill)
sDot.Size=UDim2.new(0,7,0,7); sDot.Position=UDim2.new(0,9,0.5,-3.5)
sDot.BackgroundColor3=C.GOLD; sDot.BorderSizePixel=0
Instance.new("UICorner",sDot).CornerRadius=UDim.new(0,99)
local sLbl=Instance.new("TextLabel",sPill)
sLbl.Size=UDim2.new(1,-26,1,0); sLbl.Position=UDim2.new(0,22,0,0)
sLbl.BackgroundTransparency=1; sLbl.Text="Pilih mode lalu masukkan nama model"
sLbl.TextColor3=C.TXT_M; sLbl.TextSize=10; sLbl.Font=Enum.Font.Gotham
sLbl.TextXAlignment=Enum.TextXAlignment.Left; sLbl.TextWrapped=true

local function setStatus(msg,col)
    sLbl.Text=msg; sDot.BackgroundColor3=col or C.GOLD
end

-- ============================================================
-- MODE SELECTOR
-- ============================================================
local modeLbl=Instance.new("TextLabel",Main)
modeLbl.Size=UDim2.new(1,-20,0,14); modeLbl.Position=UDim2.new(0,10,0,85)
modeLbl.BackgroundTransparency=1; modeLbl.Text="MODE UPLOAD:"
modeLbl.TextColor3=C.GOLD; modeLbl.TextSize=9; modeLbl.Font=Enum.Font.GothamBold
modeLbl.TextXAlignment=Enum.TextXAlignment.Left

local MODES = {
    {id="workspace",  label="Workspace",    sub="Semua isi Workspace",  ico="🌐", col=C.BLUE},
    {id="selection",  label="Selection",    sub="Objek dipilih",         ico="🎯", col=C.PURPLE},
    {id="file",       label="Dari File",    sub=".rbxm / .rbxl lokal",  ico="📂", col=C.ORANGE},
}

local selectedMode = "workspace"
local modeBtns = {}

for i,m in ipairs(MODES) do
    local xPos = 10 + (i-1) * 98
    local f=Instance.new("Frame",Main)
    f.Size=UDim2.new(0,90,0,48); f.Position=UDim2.new(0,xPos,0,101)
    f.BackgroundColor3=(i==1) and C.CARD2 or C.CARD
    f.BorderSizePixel=0
    Instance.new("UICorner",f).CornerRadius=UDim.new(0,8)
    local fsk=Instance.new("UIStroke",f); fsk.Color=(i==1) and C.GOLD or C.STROKE; fsk.Thickness=1

    local icoL=Instance.new("TextLabel",f)
    icoL.Size=UDim2.new(1,0,0,22); icoL.BackgroundTransparency=1
    icoL.Text=m.ico; icoL.TextSize=16; icoL.Font=Enum.Font.Gotham

    local mLbl=Instance.new("TextLabel",f)
    mLbl.Size=UDim2.new(1,-4,0,16); mLbl.Position=UDim2.new(0,2,0,22)
    mLbl.BackgroundTransparency=1; mLbl.Text=m.label
    mLbl.TextColor3=(i==1) and C.TXT_H or C.TXT_S
    mLbl.TextSize=10; mLbl.Font=Enum.Font.GothamBold

    local subL=Instance.new("TextLabel",f)
    subL.Size=UDim2.new(1,-4,0,12); subL.Position=UDim2.new(0,2,0,36)
    subL.BackgroundTransparency=1; subL.Text=m.sub
    subL.TextColor3=C.TXT_D; subL.TextSize=8; subL.Font=Enum.Font.Gotham
    subL.TextWrapped=true

    local hit=Instance.new("TextButton",f)
    hit.Size=UDim2.new(1,0,1,0); hit.BackgroundTransparency=1; hit.Text=""; hit.ZIndex=5

    table.insert(modeBtns,{f=f,sk=fsk,lbl=mLbl,id=m.id,col=m.col})

    hit.MouseButton1Click:Connect(function()
        selectedMode=m.id
        for _,mb in ipairs(modeBtns) do
            mb.f.BackgroundColor3=(mb.id==m.id) and C.CARD2 or C.CARD
            mb.sk.Color=(mb.id==m.id) and C.GOLD or C.STROKE
            mb.lbl.TextColor3=(mb.id==m.id) and C.TXT_H or C.TXT_S
        end
        setStatus("Mode: "..m.label.."  •  "..m.sub, m.col)
    end)
end

-- ============================================================
-- MODEL NAME INPUT
-- ============================================================
local nameLbl=Instance.new("TextLabel",Main)
nameLbl.Size=UDim2.new(1,-20,0,14); nameLbl.Position=UDim2.new(0,10,0,157)
nameLbl.BackgroundTransparency=1; nameLbl.Text="NAMA MODEL:"
nameLbl.TextColor3=C.GOLD; nameLbl.TextSize=9; nameLbl.Font=Enum.Font.GothamBold
nameLbl.TextXAlignment=Enum.TextXAlignment.Left

local nameBox=Instance.new("TextBox",Main)
nameBox.Size=UDim2.new(1,-20,0,30); nameBox.Position=UDim2.new(0,10,0,173)
nameBox.BackgroundColor3=C.CARD; nameBox.BorderSizePixel=0
nameBox.Text=""; nameBox.PlaceholderText="Nama model (contoh: MyMap)"
nameBox.TextColor3=C.TXT_M; nameBox.PlaceholderColor3=C.TXT_D
nameBox.TextSize=11; nameBox.Font=Enum.Font.Gotham
nameBox.TextXAlignment=Enum.TextXAlignment.Left
nameBox.ClearTextOnFocus=false
Instance.new("UICorner",nameBox).CornerRadius=UDim.new(0,7)
Instance.new("UIStroke",nameBox).Color=C.STROKE
local nbPad=Instance.new("UIPadding",nameBox)
nbPad.PaddingLeft=UDim.new(0,10); nbPad.PaddingRight=UDim.new(0,10)

-- ============================================================
-- FILE PATH INPUT (untuk mode "file")
-- ============================================================
local fileLbl=Instance.new("TextLabel",Main)
fileLbl.Size=UDim2.new(1,-20,0,14); fileLbl.Position=UDim2.new(0,10,0,211)
fileLbl.BackgroundTransparency=1; fileLbl.Text="PATH FILE (mode Dari File):"
fileLbl.TextColor3=C.GOLD; fileLbl.TextSize=9; fileLbl.Font=Enum.Font.GothamBold
fileLbl.TextXAlignment=Enum.TextXAlignment.Left

local fileBox=Instance.new("TextBox",Main)
fileBox.Size=UDim2.new(1,-20,0,30); fileBox.Position=UDim2.new(0,10,0,227)
fileBox.BackgroundColor3=C.CARD; fileBox.BorderSizePixel=0
fileBox.Text=""; fileBox.PlaceholderText="Workspace/CopyMap.rbxm  atau  .rbxl"
fileBox.TextColor3=C.TXT_M; fileBox.PlaceholderColor3=C.TXT_D
fileBox.TextSize=10; fileBox.Font=Enum.Font.RobotoMono
fileBox.TextXAlignment=Enum.TextXAlignment.Left
fileBox.ClearTextOnFocus=false
Instance.new("UICorner",fileBox).CornerRadius=UDim.new(0,7)
Instance.new("UIStroke",fileBox).Color=C.STROKE
local fbPad=Instance.new("UIPadding",fileBox)
fbPad.PaddingLeft=UDim.new(0,10); fbPad.PaddingRight=UDim.new(0,10)

-- ============================================================
-- RESULT BOX (Asset ID muncul di sini)
-- ============================================================
local resLbl=Instance.new("TextLabel",Main)
resLbl.Size=UDim2.new(1,-20,0,14); resLbl.Position=UDim2.new(0,10,0,265)
resLbl.BackgroundTransparency=1; resLbl.Text="RESULT — ASSET ID:"
resLbl.TextColor3=C.GOLD; resLbl.TextSize=9; resLbl.Font=Enum.Font.GothamBold
resLbl.TextXAlignment=Enum.TextXAlignment.Left

local resBox=Instance.new("Frame",Main)
resBox.Size=UDim2.new(1,-20,0,40); resBox.Position=UDim2.new(0,10,0,281)
resBox.BackgroundColor3=C.CARD; resBox.BorderSizePixel=0
Instance.new("UICorner",resBox).CornerRadius=UDim.new(0,8)
Instance.new("UIStroke",resBox).Color=C.STROKE

local resIdLbl=Instance.new("TextLabel",resBox)
resIdLbl.Size=UDim2.new(1,-80,1,0); resIdLbl.Position=UDim2.new(0,10,0,0)
resIdLbl.BackgroundTransparency=1; resIdLbl.Text="—"
resIdLbl.TextColor3=C.TXT_D; resIdLbl.TextSize=13; resIdLbl.Font=Enum.Font.GothamBold
resIdLbl.TextXAlignment=Enum.TextXAlignment.Left

local copyIdBox=Instance.new("Frame",resBox)
copyIdBox.Size=UDim2.new(0,70,0,28); copyIdBox.Position=UDim2.new(1,-76,0.5,-14)
copyIdBox.BackgroundColor3=C.BLUE_D; copyIdBox.BorderSizePixel=0
Instance.new("UICorner",copyIdBox).CornerRadius=UDim.new(0,7)
Instance.new("UIStroke",copyIdBox).Color=C.BLUE
local copyIdBtn=Instance.new("TextButton",copyIdBox)
copyIdBtn.Size=UDim2.new(1,0,1,0); copyIdBtn.BackgroundTransparency=1
copyIdBtn.Text="📋 Copy"; copyIdBtn.TextColor3=C.BLUE
copyIdBtn.TextSize=10; copyIdBtn.Font=Enum.Font.GothamBold

local currentAssetId = nil

copyIdBtn.MouseButton1Click:Connect(function()
    if currentAssetId then
        pcall(function() setclipboard(tostring(currentAssetId)) end)
        copyIdBtn.Text="✅ Copied!"
        copyIdBtn.TextColor3=C.GREEN
        task.delay(1.5,function()
            copyIdBtn.Text="📋 Copy"
            copyIdBtn.TextColor3=C.BLUE
        end)
    end
end)

-- ============================================================
-- HOW TO USE (cara pakai asset ID)
-- ============================================================
local howBox=Instance.new("Frame",Main)
howBox.Size=UDim2.new(1,-20,0,44); howBox.Position=UDim2.new(0,10,0,329)
howBox.BackgroundColor3=C.CARD; howBox.BorderSizePixel=0
Instance.new("UICorner",howBox).CornerRadius=UDim.new(0,8)
Instance.new("UIStroke",howBox).Color=C.STROKE

local howIco=Instance.new("TextLabel",howBox)
howIco.Size=UDim2.new(0,30,1,0); howIco.BackgroundTransparency=1
howIco.Text="💡"; howIco.TextSize=16; howIco.Font=Enum.Font.Gotham

local howLbl=Instance.new("TextLabel",howBox)
howLbl.Size=UDim2.new(1,-38,1,0); howLbl.Position=UDim2.new(0,34,0,0)
howLbl.BackgroundTransparency=1
howLbl.Text="Di Studio: InsertService:LoadAsset(ID)\natau Toolbox → search asset ID"
howLbl.TextColor3=C.TXT_S; howLbl.TextSize=9; howLbl.Font=Enum.Font.Gotham
howLbl.TextXAlignment=Enum.TextXAlignment.Left; howLbl.TextWrapped=true

-- ============================================================
-- UPLOAD BUTTON
-- ============================================================
local upGlow=Instance.new("Frame",Main)
upGlow.Size=UDim2.new(1,-16,0,40); upGlow.Position=UDim2.new(0,8,0,381)
upGlow.BackgroundColor3=C.GOLD_D; upGlow.BorderSizePixel=0
Instance.new("UICorner",upGlow).CornerRadius=UDim.new(0,11)
local upInner=Instance.new("Frame",upGlow)
upInner.Size=UDim2.new(1,-2,1,-2); upInner.Position=UDim2.new(0,1,0,1)
upInner.BackgroundColor3=Color3.fromRGB(26,20,5); upInner.BorderSizePixel=0
Instance.new("UICorner",upInner).CornerRadius=UDim.new(0,10)
local upShine=Instance.new("Frame",upInner)
upShine.Size=UDim2.new(0.5,0,0,1); upShine.Position=UDim2.new(0.25,0,0,2)
upShine.BackgroundColor3=C.GOLD_L; upShine.BackgroundTransparency=0.5; upShine.BorderSizePixel=0
Instance.new("UICorner",upShine).CornerRadius=UDim.new(0,99)
local upBtn=Instance.new("TextButton",upInner)
upBtn.Size=UDim2.new(1,0,1,0); upBtn.BackgroundTransparency=1
upBtn.Text="🔗  UPLOAD & DAPATKAN ASSET ID"; upBtn.TextColor3=C.GOLD_L
upBtn.TextSize=12; upBtn.Font=Enum.Font.GothamBold; upBtn.ZIndex=5

-- Watermark
local wm=Instance.new("TextLabel",Main)
wm.Text="© gixss — Free 100%, No Jual  |  Model → Asset ID → Studio"
wm.Size=UDim2.new(1,0,0,14); wm.Position=UDim2.new(0,0,0,427)
wm.BackgroundTransparency=1; wm.TextColor3=C.TXT_D
wm.TextSize=8.5; wm.Font=Enum.Font.Gotham; wm.TextXAlignment=Enum.TextXAlignment.Center

Main.Size=UDim2.new(0,W,0,447)

-- ============================================================
-- XML SERIALISER (untuk pack model ke rbxm)
-- ============================================================
local function xe(s)
    s=tostring(s or "")
    s=s:gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"):gsub('"',"&quot;"):gsub("'","&apos;")
    s=s:gsub("[\0-\8\11\12\14-\31\127]","")
    return s
end
local function flt(n)
    if type(n)~="number" then return "0" end
    if n~=n then return "0" end
    return string.format("%.9g",n)
end

local rN=0; local function nR() rN=rN+1; return "RBX"..rN end

local function SP(nm,v)
    local t=typeof(v)
    if t=="string" then return('<string name="%s">%s</string>'):format(nm,xe(v))
    elseif t=="bool" then return('<bool name="%s">%s</bool>'):format(nm,tostring(v))
    elseif t=="number" then
        if v==math.floor(v) and math.abs(v)<=2147483647 then return('<int name="%s">%d</int>'):format(nm,v) end
        return('<float name="%s">%s</float>'):format(nm,flt(v))
    elseif t=="Vector3" then return('<Vector3 name="%s"><X>%s</X><Y>%s</Y><Z>%s</Z></Vector3>'):format(nm,flt(v.X),flt(v.Y),flt(v.Z))
    elseif t=="CFrame" then
        local x,y,z,r00,r01,r02,r10,r11,r12,r20,r21,r22=v:GetComponents()
        return('<CoordinateFrame name="%s"><X>%s</X><Y>%s</Y><Z>%s</Z><R00>%s</R00><R01>%s</R01><R02>%s</R02><R10>%s</R10><R11>%s</R11><R12>%s</R12><R20>%s</R20><R21>%s</R21><R22>%s</R22></CoordinateFrame>'):format(nm,flt(x),flt(y),flt(z),flt(r00),flt(r01),flt(r02),flt(r10),flt(r11),flt(r12),flt(r20),flt(r21),flt(r22))
    elseif t=="Color3" then return('<Color3 name="%s"><R>%s</R><G>%s</G><B>%s</B></Color3>'):format(nm,flt(v.R),flt(v.G),flt(v.B))
    elseif t=="BrickColor" then return('<BrickColor name="%s">%d</BrickColor>'):format(nm,v.Number)
    elseif t=="EnumItem" then return('<token name="%s">%d</token>'):format(nm,v.Value)
    elseif t=="UDim2" then return('<UDim2 name="%s"><XS>%s</XS><XO>%d</XO><YS>%s</YS><YO>%d</YO></UDim2>'):format(nm,flt(v.X.Scale),v.X.Offset,flt(v.Y.Scale),v.Y.Offset)
    end
    return nil
end

local BP={"Name","Anchored","CanCollide","CastShadow","Locked","Transparency","Reflectance","Color","Material","BrickColor","TopSurface","BottomSurface","LeftSurface","RightSurface","FrontSurface","BackSurface","CFrame","Size"}
local IBP={Part=true,WedgePart=true,CornerWedgePart=true,TrussPart=true,MeshPart=true,UnionOperation=true,NegateOperation=true,SpawnLocation=true}
local CP={
    Part={"Shape"},MeshPart={"MeshId","TextureID","CollisionFidelity","RenderFidelity"},
    Model={"Name"},Folder={"Name"},
    Script={"Name","Source","Disabled"},LocalScript={"Name","Source","Disabled"},ModuleScript={"Name","Source"},
    SpecialMesh={"Name","MeshType","MeshId","TextureId","Scale","Offset"},
    Decal={"Name","Texture","Face","Color3","Transparency"},
    StringValue={"Name","Value"},IntValue={"Name","Value"},NumberValue={"Name","Value"},BoolValue={"Name","Value"},
    PointLight={"Name","Brightness","Color","Range","Shadows","Enabled"},
    ParticleEmitter={"Name","Enabled","Texture","Rate","Speed","Lifetime","Color","Size"},
    Sound={"Name","SoundId","Volume","Looped","PlaybackSpeed"},
    WeldConstraint={"Name","Enabled"},Motor6D={"Name","C0","C1"},
    Attachment={"Name","CFrame"},
}
local SKIP={PackageLink=true,PlayerGui=true,Backpack=true,CoreGui=true}

local function serInst(inst,d)
    d=d or 0
    local pad=string.rep("  ",d)
    local lines={}
    table.insert(lines,pad..'<Item class="'..xe(inst.ClassName)..'" referent="'..nR()..'">')
    table.insert(lines,pad.."  <Properties>")
    local props={"Name"}; local seen={Name=true}
    if IBP[inst.ClassName] then
        for _,p in ipairs(BP) do if not seen[p] then seen[p]=true;table.insert(props,p) end end
    end
    local sp=CP[inst.ClassName]
    if sp then for _,p in ipairs(sp) do if not seen[p] then seen[p]=true;table.insert(props,p) end end end
    for _,pn in ipairs(props) do
        local ok,val=pcall(function() return inst[pn] end)
        if ok and val~=nil then pcall(function() local s=SP(pn,val); if s then table.insert(lines,pad.."    "..s) end end) end
    end
    table.insert(lines,pad.."  </Properties>")
    local ok,ch=pcall(function() return inst:GetChildren() end)
    if ok then for _,c in ipairs(ch) do if not SKIP[c.ClassName] then table.insert(lines,serInst(c,d+1)) end end end
    table.insert(lines,pad.."</Item>")
    return table.concat(lines,"\n")
end

local XHEAD='<?xml version="1.0" encoding="utf-8"?>\n<roblox xmlns:xmime="http://www.w3.org/2005/05/xmlmime" xmlns:xsi="http://www.w3.org/1999/XMLSchema-instance" xsi:noNamespaceSchemaLocation="http://www.roblox.com/roblox.xsd" version="4">\n  <Meta name="ExplicitAutoJoints">true</Meta>\n  <External>null</External>\n  <External>nil</External>'
local XFOOT="\n</roblox>"

local function buildRbxm(objects)
    rN=0
    local parts={XHEAD}
    for _,obj in ipairs(objects) do
        table.insert(parts,"\n"..serInst(obj,1))
    end
    table.insert(parts,XFOOT)
    return table.concat(parts,"\n")
end

-- ============================================================
-- ROBLOX UPLOAD API
-- ============================================================
local function getCookie()
    -- Ambil .ROBLOSECURITY cookie dari game session
    local cookie = nil
    pcall(function()
        -- Metode 1: syn.get_cookie / getrbxcookie
        if syn and syn.get_cookie then
            cookie = syn.get_cookie(".ROBLOSECURITY")
        end
    end)
    pcall(function()
        if not cookie and getrbxcookie then
            cookie = getrbxcookie()
        end
    end)
    pcall(function()
        if not cookie and getcookies then
            local cookies = getcookies()
            if cookies then cookie = cookies[".ROBLOSECURITY"] end
        end
    end)
    return cookie
end

local function getXCSRFToken(cookie)
    -- Roblox API butuh XCSRF token
    local token = nil
    pcall(function()
        local resp = (syn and syn.request or request or http_request or HttpService.RequestAsync)({
            Url = "https://auth.roblox.com/v2/logout",
            Method = "POST",
            Headers = {
                Cookie = ".ROBLOSECURITY="..cookie,
                ["Content-Type"] = "application/json",
            },
            Body = "{}",
        })
        if resp and resp.Headers then
            token = resp.Headers["x-csrf-token"] or resp.Headers["X-CSRF-TOKEN"]
        end
    end)
    return token
end

local function uploadModel(rbxmContent, modelName, cookie, csrfToken)
    -- Upload ke Roblox API v1 (create new model)
    local assetId = nil
    local errMsg  = nil

    -- Coba API v1 upload
    local ok, resp = pcall(function()
        local reqFn = (syn and syn.request) or request or http_request
        if not reqFn then error("Tidak ada request function!") end

        return reqFn({
            Url = "https://data.roblox.com/Data/Upload.ashx?assetTypeName=Model&name="
                  ..HttpService:UrlEncode(modelName)
                  .."&description=Uploaded+via+MapLoader+by+gixss"
                  .."&AllID=1&ispublic=False&allowComments=True",
            Method = "POST",
            Headers = {
                ["Cookie"]       = ".ROBLOSECURITY="..cookie,
                ["X-CSRF-TOKEN"] = csrfToken or "",
                ["Content-Type"] = "application/xml",
                ["User-Agent"]   = "RobloxStudio/WinInet",
            },
            Body = rbxmContent,
        })
    end)

    if ok and resp then
        if resp.StatusCode == 200 then
            assetId = tonumber(resp.Body)
        elseif resp.StatusCode == 403 then
            -- Coba refresh CSRF token
            errMsg = "403 Forbidden — cookie mungkin expired"
        else
            errMsg = "HTTP "..tostring(resp.StatusCode or "?")..": "..(resp.Body or ""):sub(1,100)
        end
    else
        errMsg = tostring(resp):sub(1,100)
    end

    return assetId, errMsg
end

-- ============================================================
-- UPLOAD ACTION
-- ============================================================
local isUploading = false

upBtn.MouseButton1Click:Connect(function()
    if isUploading then return end

    local modelName = nameBox.Text:gsub("^%s+",""):gsub("%s+$","")
    if modelName == "" then
        setStatus("⚠️  Isi nama model dulu!", C.ORANGE); return
    end

    isUploading = true
    upBtn.Text = "⏳  Uploading..."
    upBtn.TextColor3 = C.TXT_S
    upGlow.BackgroundColor3 = C.TXT_D
    resIdLbl.Text = "—"; resIdLbl.TextColor3 = C.TXT_D
    currentAssetId = nil

    task.spawn(function()
        -- Step 1: Build rbxm content
        setStatus("🔧  Menyiapkan model...", C.CYAN)
        local rbxmContent = nil

        if selectedMode == "workspace" then
            setStatus("📦  Serializing Workspace...", C.CYAN)
            task.wait(0.05)
            local objects = workspace:GetChildren()
            local filtered = {}
            for _,o in ipairs(objects) do
                if o.ClassName ~= "Camera" and o.ClassName ~= "Terrain" then
                    table.insert(filtered, o)
                end
            end
            if #filtered == 0 then
                setStatus("⚠️  Workspace kosong!", C.ORANGE)
                goto finish
            end
            rbxmContent = buildRbxm(filtered)

        elseif selectedMode == "selection" then
            setStatus("🎯  Ambil Selection...", C.CYAN)
            task.wait(0.05)
            local sel = {}
            pcall(function()
                local ss = game:GetService("Selection")
                sel = ss:Get()
            end)
            if #sel == 0 then
                -- Fallback: ambil semua anak Workspace
                for _,o in ipairs(workspace:GetChildren()) do
                    if o.ClassName ~= "Camera" and o.ClassName ~= "Terrain" then
                        table.insert(sel, o)
                    end
                end
            end
            if #sel == 0 then
                setStatus("⚠️  Tidak ada objek yang dipilih!", C.ORANGE)
                goto finish
            end
            rbxmContent = buildRbxm(sel)

        elseif selectedMode == "file" then
            local fpath = fileBox.Text:gsub("^%s+",""):gsub("%s+$","")
            if fpath == "" then
                setStatus("⚠️  Isi path file dulu!", C.ORANGE)
                goto finish
            end
            setStatus("📂  Membaca file: "..fpath, C.CYAN)
            task.wait(0.05)
            local ok, content = pcall(readfile, fpath)
            if not ok or not content or #content < 10 then
                setStatus("❌  File tidak bisa dibaca: "..fpath, C.RED)
                goto finish
            end
            rbxmContent = content
        end

        if not rbxmContent or #rbxmContent < 10 then
            setStatus("❌  Gagal buat konten model!", C.RED)
            goto finish
        end

        -- Step 2: Get auth
        setStatus("🔑  Mengambil auth token...", C.CYAN)
        task.wait(0.05)
        local cookie = getCookie()
        if not cookie or cookie == "" then
            setStatus("❌  Tidak bisa ambil cookie!\nPastikan pakai Delta Executor", C.RED)
            goto finish
        end

        -- Step 3: Get CSRF token
        setStatus("🛡️  Mengambil CSRF token...", C.CYAN)
        task.wait(0.05)
        local csrfToken = getXCSRFToken(cookie)

        -- Step 4: Upload
        setStatus("🚀  Uploading ke Roblox...", C.BLUE)
        task.wait(0.05)

        -- Save rbxm dulu ke temp file
        local tmpPath = "___upload_tmp.rbxm"
        pcall(function() writefile(tmpPath, rbxmContent) end)

        local assetId, errMsg = uploadModel(rbxmContent, modelName, cookie, csrfToken)

        pcall(function() delfile(tmpPath) end)

        if assetId and assetId > 0 then
            currentAssetId = assetId
            resIdLbl.Text = tostring(assetId)
            resIdLbl.TextColor3 = C.GREEN
            setStatus("✅  Asset ID: "..assetId.."  •  Copy & pakai di Studio!", C.GREEN)
            upGlow.BackgroundColor3 = C.GREEN_D
            upBtn.Text = "✅  UPLOAD SUKSES!"
            upBtn.TextColor3 = C.GREEN
            mainSK.Color = C.GREEN
            print("[M2A] ✅ Asset ID: "..assetId.." — "..modelName)
            task.wait(4)
            mainSK.Color = C.STR_G
        else
            setStatus("❌  Upload gagal: "..(errMsg or "unknown"), C.RED)
            print("[M2A] ❌ "..tostring(errMsg))
            mainSK.Color = C.RED
            task.delay(2, function() mainSK.Color = C.STR_G end)
        end

        ::finish::
        isUploading = false
        upBtn.Text = "🔗  UPLOAD & DAPATKAN ASSET ID"
        upBtn.TextColor3 = C.GOLD_L
        upGlow.BackgroundColor3 = C.GOLD_D
    end)
end)

setStatus("Pilih mode, isi nama model, lalu Upload!", C.CYAN)
print("[ModelToAsset v1.0] By gixss | FREE 100%")
