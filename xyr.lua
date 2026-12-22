local Players=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local TweenService=game:GetService("TweenService")
local RunService=game:GetService("RunService")
local HttpService=game:GetService("HttpService")
local LocalPlayer=Players.LocalPlayer
local ICON_URL="https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/%s/dist/Icons.lua"
local rgb=Color3.fromRGB
local function gray(v)return rgb(v,v,v)end
local white=rgb(255,255,255)
local GLASS=0.12
local function theme(top,mid,bottom,field)
return{top=top,mid=mid,bottom=bottom,window=bottom:Lerp(mid,0.45),panel=mid,field=field,fieldStroke=field,border=field,stroke=field,strip=rgb(52,63,90),line=rgb(52,63,90),active=white,track=rgb(58,70,100),text=rgb(240,243,250),dim=rgb(160,170,192),value=rgb(196,205,224),faint=rgb(108,119,146),holder=rgb(120,131,158),winbtn=rgb(170,180,204)}
end
local function shift(color,hue,sat,val)
local _,s,v=color:ToHSV()
return Color3.fromHSV(hue,math.clamp(s*sat,0,1),math.clamp(v*val,0,1))
end
local Base=theme(rgb(36,42,62),rgb(30,40,62),rgb(10,15,30),rgb(36,46,70))
local Themes={}
local ThemeOrder={}
local function addTheme(name,hue,sat,val,accent,glow)
local data={}
for key,color in pairs(Base)do
data[key]=name=="Navy" and color or shift(color,hue,sat,val)
end
data.accent,data.glow=accent,glow
data.hue,data.sat,data.val=hue,sat,val
Themes[name]=data
table.insert(ThemeOrder,name)
end
addTheme("Navy",0.62,1,1,rgb(214,224,248),rgb(92,170,255))
addTheme("Azul",0.6,1.3,1.05,rgb(96,165,250),rgb(59,130,246))
addTheme("Cian",0.52,1.2,0.95,rgb(103,232,249),rgb(34,211,238))
addTheme("Turquesa",0.47,1.1,0.9,rgb(94,234,212),rgb(45,212,191))
addTheme("Esmeralda",0.4,1.1,0.9,rgb(110,231,160),rgb(52,211,120))
addTheme("Lima",0.24,1,0.85,rgb(190,242,100),rgb(163,230,53))
addTheme("Dorado",0.11,1.05,0.9,rgb(250,204,92),rgb(234,179,8))
addTheme("Naranja",0.065,1.15,0.95,rgb(253,160,80),rgb(249,115,22))
addTheme("Rojo",0,1.15,0.95,rgb(248,113,113),rgb(239,68,68))
do
local red=Themes.Rojo
local colors={
top=rgb(20,13,17),mid=rgb(16,12,16),bottom=rgb(9,9,12),window=rgb(14,11,14),panel=rgb(19,13,17),
field=rgb(40,21,27),fieldStroke=rgb(40,21,27),border=rgb(40,21,27),stroke=rgb(40,21,27),
strip=rgb(74,30,38),line=rgb(74,30,38),track=rgb(70,34,41),text=rgb(245,240,241),
dim=rgb(182,164,168),value=rgb(216,200,203),faint=rgb(132,108,113),holder=rgb(145,121,126),winbtn=rgb(192,172,176),
}
for key,color in pairs(colors)do
red[key]=color
end
red.accent,red.glow,red.onAccent=rgb(204,32,48),rgb(222,40,55),white
red.angle=-35
red.gradient=ColorSequence.new({
ColorSequenceKeypoint.new(0,rgb(140,16,24)),
ColorSequenceKeypoint.new(0.16,rgb(72,13,19)),
ColorSequenceKeypoint.new(0.34,rgb(22,11,15)),
ColorSequenceKeypoint.new(0.5,rgb(12,12,16)),
ColorSequenceKeypoint.new(0.66,rgb(14,11,15)),
ColorSequenceKeypoint.new(0.84,rgb(42,12,17)),
ColorSequenceKeypoint.new(1,rgb(90,14,20)),
})
red.public={Text=colors.text,Sub=colors.dim,Bg=colors.bottom,Panel=colors.panel,Element=rgb(30,17,22),ElementHover=colors.field,Off=colors.track,Border=colors.dim}
end
addTheme("Carmesí",0.96,1.25,0.9,rgb(244,80,110),rgb(220,20,60))
addTheme("Rosa",0.91,0.95,1,rgb(249,168,212),rgb(236,72,153))
addTheme("Morado",0.8,1.1,1,rgb(216,150,254),rgb(192,80,246))
addTheme("Violeta",0.72,1.05,1.05,rgb(167,150,250),rgb(139,92,246))
addTheme("Café",0.07,0.75,0.85,rgb(214,170,130),rgb(180,130,90))
addTheme("Gris",0.62,0.12,0.95,rgb(209,213,219),rgb(156,163,175))
addTheme("Negro",0,0,0.55,rgb(245,245,245),rgb(200,200,200))
local packs={}
for _,name in ipairs({"lucide","solar"})do
local ok,result=pcall(function()
return loadstring(game:HttpGet(ICON_URL:format(name)))()
end)
packs[name]=ok and result or{}
end
local function iconId(name)
if not name then return "" end
name=tostring(name)
if name:find("^rbx")then return name end
local pack,key=name:match("^(%w+):(.+)$")
return(packs[pack or "lucide"] or{})[key or name] or ""
end
local function fileAsset(file,url)
local ok,result=pcall(function()
if not isfile(file)then
writefile(file,game:HttpGet(url))
end
return getcustomasset(file)
end)
return ok and result or ""
end
local function resolveImage(src)
if not src then return "" end
local value=tostring(src)
if value:match("^%d+$")then
return "rbxthumb://type=Asset&id=" .. value .. "&w=420&h=420"
end
if value:find("^http")then
return fileAsset("DanHub_img_" .. value:gsub("%W",""):sub(-60).. ".png",value)
end
return iconId(value)
end
local function make(class,props,parent)
local object=Instance.new(class)
if object:IsA("GuiObject")then
object.BorderSizePixel=0
end
if object:IsA("GuiButton")then
object.AutoButtonColor=false
end
for key,value in pairs(props)do
object[key]=value
end
object.Parent=parent
return object
end
local function corner(parent,radius)
return make("UICorner",{CornerRadius=UDim.new(0,radius)},parent)
end
local function list(parent,padding)
return make("UIListLayout",{Padding=UDim.new(0,padding),SortOrder=Enum.SortOrder.LayoutOrder},parent)
end
local function pad(parent,left,right,top,bottom)
make("UIPadding",{PaddingLeft=UDim.new(0,left),PaddingRight=UDim.new(0,right),PaddingTop=UDim.new(0,top),PaddingBottom=UDim.new(0,bottom)},parent)
end
local function autoFrame(parent,props)
local object=make("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1},parent)
for key,value in pairs(props or{})do
object[key]=value
end
return object
end
local function isPress(input)
return input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch
end
local function fire(callback,...)
if callback then task.spawn(callback,...)end
end
local function toKey(value)
if typeof(value)=="EnumItem" then return value end
local ok,key=pcall(function()return Enum.KeyCode[value] end)
return ok and key or Enum.KeyCode.Unknown
end
local Library={Themes=Themes,ThemeOrder=ThemeOrder}
Library.Theme={Accent=rgb(214,224,248),Text=rgb(240,243,250),Sub=rgb(160,170,192),Bg=rgb(8,12,22),Panel=rgb(21,27,43),Element=rgb(28,36,56),ElementHover=rgb(36,46,70),Off=rgb(58,70,100),Border=rgb(160,170,192),Danger=rgb(214,112,104)}
Library.Fonts={Bold=Enum.Font.GothamBold,Body=Enum.Font.Gotham,Medium=Enum.Font.GothamMedium}
local publicBase=table.clone(Library.Theme)
local listeners={}
local function publish(name,accent)
local data=Themes[name]
for key,color in pairs(publicBase)do
if key~="Danger" then
Library.Theme[key]=data.public and data.public[key] or name=="Navy" and color or shift(color,data.hue,data.sat,data.val)
end
end
Library.Theme.Accent=accent
for _,callback in ipairs(listeners)do
task.spawn(callback,Library.Theme,name)
end
end
function Library:OnThemeChanged(callback)
table.insert(listeners,callback)
end
local function tween(object,time,props,style)
local t=TweenService:Create(object,TweenInfo.new(time,style or Enum.EasingStyle.Quint,Enum.EasingDirection.Out),props)
t:Play()
return t
end
local function feel(object,hover)
local scale=make("UIScale",{},object)
local rest
object.MouseEnter:Connect(function()
if hover then
rest=object.BackgroundTransparency
tween(object,0.18,{BackgroundTransparency=hover})
end
end)
object.MouseLeave:Connect(function()
if rest then
tween(object,0.25,{BackgroundTransparency=rest})
rest=nil
end
tween(scale,0.2,{Scale=1})
end)
object.InputBegan:Connect(function(input)
if isPress(input)then tween(scale,0.1,{Scale=0.94})end
end)
object.InputEnded:Connect(function(input)
if isPress(input)then tween(scale,0.3,{Scale=1},Enum.EasingStyle.Back)end
end)
end
local function fade(object)
make("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.45,0.25),NumberSequenceKeypoint.new(1,1)})},object)
end
local function robloxData(service,path)
for _,domain in ipairs({".roblox.com",".roproxy.com"})do
local ok,data=pcall(function()
return HttpService:JSONDecode(game:HttpGet("https://" .. service .. domain .. path))
end)
if ok and type(data)=="table" and not data.errors then return data end
end
end
local function short(n)
if n>=1e6 then return string.format("%.1fM",n/1e6)end
if n>=1e4 then return string.format("%.1fK",n/1e3)end
return tostring(n)
end
local invites={}
local function inviteCode(link)
local value=tostring(link or ""):gsub("%s","")
return value:match("discord%.gg/([%w%-]+)")or value:match("discord%a*%.com/invite/([%w%-]+)")or value:match("^([%w%-]+)$")
end
local function inviteData(code)
if invites[code] then return invites[code] end
local ok,data=pcall(function()
return HttpService:JSONDecode(game:HttpGet("https://discord.com/api/v9/invites/" .. code .. "?with_counts=true&with_expiration=true"))
end)
if ok and type(data)=="table" and type(data.guild)=="table" then
invites[code]=data
return data
end
end
function Library.LoadImageId(src,onReady)
task.spawn(function()
local image=resolveImage(src)
if onReady and image~="" then onReady(image)end
end)
end
function Library:Notify(options)
if self.LastWindow then self.LastWindow:Notify(options)end
end
function Library:CreateWindow(config)
config=config or{}
local Window={Flags={},Tabs={},Destroyed=false,Maximized=false,_booting=config.DeferOpen==true}
local painters,connections,rows,objects={},{},{},{}
local onOpen,onClose,onDestroy={},{},{}
local tabs=Window.Tabs
local C={}
local themeName=Themes[config.Theme] and config.Theme or "Navy"
local function themeAccent(name)
if name=="Navy" and typeof(config.Accent)=="Color3" then return config.Accent end
return Themes[name].accent
end
local accent=themeAccent(themeName)
local rainbowSwitch,accentPicker
local booting=config.DeferOpen==true
local userScale,opened,rainbow,dragging,notifications=1,true,false,false,true
local toggleKey=config.ToggleKey or Enum.KeyCode.Insert
local logo=iconId(config.Icon or "lucide:infinity")
local baseSize=config.Size and Vector2.new(config.Size.X.Offset,config.Size.Y.Offset)or Vector2.new(720,470)
local minSize=config.MinSize or Vector2.new(560,350)
local maxSize=config.MaxSize or Vector2.new(850,560)
local function applyPalette()
for key,value in pairs(Themes[themeName])do
C[key]=value
end
C.accent=accent
end
applyPalette()
publish(themeName,accent)
local function repaint()
applyPalette()
publish(themeName,accent)
for _,painter in ipairs(painters)do
painter()
end
end
local function paint(painter)
table.insert(painters,painter)
painter()
end
local function skin(gradient,rotation,fallback)
local data=Themes[themeName]
gradient.Rotation=data.angle or rotation
gradient.Color=data.gradient or fallback
end
local function bind(object,property,key)
paint(function()object[property]=C[key] end)
return object
end
local function connect(signal,callback)
local connection=signal:Connect(callback)
table.insert(connections,connection)
return connection
end
local function frame(parent,x,y,w,h,key,radius)
local object=make("Frame",{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundTransparency=key and 0 or 1},parent)
if key then bind(object,"BackgroundColor3",key)end
if radius then corner(object,radius)end
return object
end
local function stroke(parent,key)
return make("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Enabled=false},parent)
end
local function text(parent,value,x,y,w,h,key,size,align)
local object=make("TextLabel",{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundTransparency=1,Font=Enum.Font.Gotham,Text=tostring(value or ""),TextSize=size or 14,TextXAlignment=align or Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},parent)
if key then bind(object,"TextColor3",key)end
return object
end
local function wrapped(parent,value,key,size,order)
local object=text(parent,value,0,0,0,0,key,size)
object.Size=UDim2.new(1,0,0,0)
object.AutomaticSize=Enum.AutomaticSize.Y
object.TextTruncate=Enum.TextTruncate.None
object.TextWrapped=true
object.LayoutOrder=order or 0
return object
end
local function button(parent,x,y,w,h)
return make("TextButton",{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundTransparency=1,Text=""},parent)
end
local function image(parent,id,x,y,size,key)
local object=make("ImageLabel",{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(size,size),BackgroundTransparency=1,Image=id},parent)
if key then bind(object,"ImageColor3",key)end
return object
end
local function field(parent,value,position,size)
local object=make("TextButton",{Position=position,Size=size,Font=Enum.Font.Gotham,TextSize=13,Text=tostring(value),TextTruncate=Enum.TextTruncate.AtEnd},parent)
corner(object,6)
bind(object,"BackgroundColor3","field")
bind(object,"TextColor3","value")
stroke(object,"fieldStroke")
feel(object,0.25)
return object
end
local function textBox(parent,value,placeholder)
local box=make("TextBox",{Font=Enum.Font.Gotham,TextSize=13,Text=value,PlaceholderText=placeholder,ClearTextOnFocus=false,ClipsDescendants=true},parent)
bind(box,"BackgroundColor3","field")
bind(box,"TextColor3","text")
bind(box,"PlaceholderColor3","holder")
corner(box,6)
stroke(box,"fieldStroke")
return box
end
local activeInput,activeRelease
local function ended_(input)
return input.UserInputState==Enum.UserInputState.End or input.UserInputState==Enum.UserInputState.Cancel
end
local function drag(target,began,moved,ended)
connect(target.InputBegan,function(input)
if not isPress(input)then return end
if dragging then
if activeInput==input and not ended_(input)then return end
activeRelease(input.Position)
end
dragging=true
local start=input.Position
local last=start
local links={}
local done=false
local function release(position)
if done then return end
done=true
for _,link in ipairs(links)do
link:Disconnect()
end
dragging=false
if ended then ended(position - start,position)end
end
activeInput,activeRelease=input,release
table.insert(links,connect(UIS.InputChanged,function(move)
if move==input or(input.UserInputType==Enum.UserInputType.MouseButton1 and move.UserInputType==Enum.UserInputType.MouseMovement)then
last=move.Position
moved(move.Position,move.Position - start)
end
end))
table.insert(links,connect(UIS.InputEnded,function(finish)
if finish==input or(input.UserInputType==Enum.UserInputType.MouseButton1 and finish.UserInputType==Enum.UserInputType.MouseButton1)then
release(finish.Position)
end
end))
table.insert(links,connect(RunService.RenderStepped,function()
if ended_(input)then release(last)end
end))
table.insert(links,connect(UIS.WindowFocusReleased,function()
release(last)
end))
began(input.Position)
end)
end
local function movable(handle,target,onClick)
local origin
drag(handle,function()
origin=target.Position
end,function(_,delta)
target.Position=UDim2.new(origin.X.Scale,origin.X.Offset+delta.X,origin.Y.Scale,origin.Y.Offset+delta.Y)
end,function(delta)
if onClick and delta.Magnitude<8 then onClick()end
end)
end
local function shadow(target,radius)
for i=1,3 do
local layer=make("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1},target)
corner(layer,radius)
make("UIStroke",{Color=gray(0),Thickness=i*1.2,Transparency=0.92},layer)
end
end
local function closeButton(target,callback)
local object=make("TextButton",{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-8,0,8),Size=UDim2.fromOffset(26,26),BackgroundColor3=rgb(196,43,28),BackgroundTransparency=1,Text=""},target)
corner(object,6)
local picture=image(object,iconId("lucide:x"),7,7,12)
bind(picture,"ImageColor3","winbtn")
object.MouseEnter:Connect(function()
tween(object,0.15,{BackgroundTransparency=0})
tween(picture,0.15,{ImageColor3=white})
end)
object.MouseLeave:Connect(function()
tween(object,0.2,{BackgroundTransparency=1})
tween(picture,0.2,{ImageColor3=C.winbtn})
end)
feel(object)
object.Activated:Connect(callback)
end
local function dragBar(target,width)
local hit=make("TextButton",{AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,1,2),Size=UDim2.fromOffset(width+50,20),BackgroundTransparency=1,Text=""},target)
local line=make("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(width,5),BackgroundColor3=white,BackgroundTransparency=0.35},hit)
corner(line,3)
make("UIStroke",{Color=gray(0),Transparency=0.8},line)
local origin
drag(hit,function()
origin=target.Position
tween(line,0.2,{Size=UDim2.fromOffset(width+26,5),BackgroundTransparency=0})
end,function(_,delta)
target.Position=UDim2.new(origin.X.Scale,origin.X.Offset+delta.X,origin.Y.Scale,origin.Y.Offset+delta.Y)
end,function()
tween(line,0.25,{Size=UDim2.fromOffset(width,5),BackgroundTransparency=0.35})
end)
return hit
end
local parent=gethui and gethui()or game:GetService("CoreGui")
local previous=parent:FindFirstChild("NexvyrDanHubUI")
if previous then previous:Destroy()end
local gui=make("ScreenGui",{Name="NexvyrDanHubUI",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},parent)
local stage=make("CanvasGroup",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false},gui)
local main=make("TextButton",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(baseSize.X,baseSize.Y),BackgroundTransparency=GLASS,Text="",Visible=not booting},gui)
main.BackgroundColor3=white
corner(main,10)
local shading=make("UIGradient",{Rotation=70},main)
paint(function()
skin(shading,70,ColorSequence.new({ColorSequenceKeypoint.new(0,C.top),ColorSequenceKeypoint.new(0.45,C.mid),ColorSequenceKeypoint.new(1,C.bottom)}))
end)
make("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=white,Transparency=0.9},main)
local scale=make("UIScale",{},main)
shadow(main,10)
local mainBar=dragBar(main,110)
local background=make("ImageLabel",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Crop,ImageTransparency=0.8,Visible=false},main)
corner(background,10)
local function fitScale()
local view=workspace.CurrentCamera.ViewportSize
return math.min(userScale,(view.X - 20)/baseSize.X,(view.Y - 44)/baseSize.Y)
end
local function limit(w,h)
local view,sc=workspace.CurrentCamera.ViewportSize,scale.Scale
return math.clamp(w,minSize.X,math.max(minSize.X,math.min(maxSize.X,(view.X - 20)/sc))),
math.clamp(h,minSize.Y,math.max(minSize.Y,math.min(maxSize.Y,(view.Y - 44)/sc)))
end
local function fullSize()
local view=workspace.CurrentCamera.ViewportSize
return UDim2.fromOffset((view.X - 20)/scale.Scale,(view.Y - 20)/scale.Scale)
end
scale.Scale=fitScale()
connect(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"),function()
scale.Scale=fitScale()
if Window.Maximized then
main.Size=fullSize()
else
main.Size=UDim2.fromOffset(limit(main.Size.X.Offset,main.Size.Y.Offset))
end
end)
local topbar=button(main,0,0,0,56)
topbar.Size=UDim2.new(1,0,0,56)
local dragOrigin,lastTap=nil,0
drag(topbar,function()
dragOrigin=main.Position
end,function(_,delta)
main.Position=UDim2.new(dragOrigin.X.Scale,dragOrigin.X.Offset+delta.X,dragOrigin.Y.Scale,dragOrigin.Y.Offset+delta.Y)
end,function(delta,position)
if delta.Magnitude<8 then
if os.clock()- lastTap<0.35 then
lastTap=0
Window:ToggleMaximize()
else
lastTap=os.clock()
end
elseif position.Y<8 and delta.Y<-20 and not Window.Maximized then
main.Position=dragOrigin
Window:ToggleMaximize()
end
end)
image(main,logo,17,16,28)
local title=text(main,config.Title or "DanHub",51,13,148,20,"text",15)
title.Font=Enum.Font.GothamMedium
title.TextScaled=true
make("UITextSizeConstraint",{MaxTextSize=15,MinTextSize=9},title)
local author=text(main,config.Author or config.Version or "v1.0",51,33,148,14,"faint",11)
image(main,iconId("lucide:search"),21,74,14,"holder")
local search=make("TextBox",{Position=UDim2.fromOffset(46,70),Size=UDim2.fromOffset(150,22),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=14,PlaceholderText="Search...",Text="",ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Left},main)
bind(search,"TextColor3","text")
bind(search,"PlaceholderColor3","holder")
frame(main,11,94,186,1,"line")
local searchLine=bind(make("Frame",{AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromOffset(104,94),Size=UDim2.fromOffset(0,2)},main),"BackgroundColor3","accent")
connect(search.Focused,function()tween(searchLine,0.3,{Size=UDim2.fromOffset(186,2)})end)
connect(search.FocusLost,function()tween(searchLine,0.3,{Size=UDim2.fromOffset(0,2)})end)
connect(search:GetPropertyChangedSignal("Text"),function()
local query=search.Text:lower()
for _,label in ipairs(rows)do
tween(label,0.2,{TextTransparency=label.Text:lower():find(query,1,true)and 0 or 0.7})
end
end)
local nav=make("ScrollingFrame",{Position=UDim2.fromOffset(11,108),Size=UDim2.new(0,186,1,-172),BackgroundTransparency=1,ScrollBarThickness=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y},main)
list(nav,2)
local function bottom(object,offset)
object.Position=UDim2.new(0,object.Position.X.Offset,1,offset)
return object
end
local avatar=bottom(image(main,"",16,0,36),-52)
avatar.BackgroundTransparency=0.9
avatar.BackgroundColor3=white
corner(avatar,18)
local halo=make("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,34,1,-34),Size=UDim2.fromOffset(40,40),BackgroundTransparency=1},main)
corner(halo,20)
local haloStroke=make("UIStroke",{Color=rgb(92,170,255),Thickness=2.5},halo)
bind(haloStroke,"Color","glow")
local haloSpin=make("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.55,0.15),NumberSequenceKeypoint.new(1,0.95)})},haloStroke)
task.spawn(function()
local ok,result=pcall(Players.GetUserThumbnailAsync,Players,LocalPlayer.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)
if ok then avatar.Image=result end
end)
bottom(text(main,LocalPlayer.DisplayName,62,0,138,18,"text",13),-52)
bottom(text(main,"ID: " .. LocalPlayer.UserId,62,0,138,16,"faint",12),-33)
frame(main,208,18,1,0,"line").Size=UDim2.new(0,1,1,-36)
local header=make("ScrollingFrame",{Position=UDim2.fromOffset(222,14),Size=UDim2.new(1,-370,0,34),BackgroundTransparency=1,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.X},main)
make("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,4),VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder},header)
pad(header,10,4,0,0)
local heading=text(header,"",0,0,0,20,"text")
heading.AutomaticSize=Enum.AutomaticSize.X
local divider=bind(make("Frame",{Size=UDim2.fromOffset(1,13),LayoutOrder=1},header),"BackgroundColor3","line")
local scrolls,footer,tagCount={},0,0
local headerRight=109
local tags=make("Frame",{AnchorPoint=Vector2.new(1,0),Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1},main)
local tagLayout=make("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder},tags)
local function fitHeader()
local width=tagLayout.AbsoluteContentSize.X/scale.Scale
tags.Position=UDim2.new(1,-(headerRight+4),0,18)
header.Size=UDim2.new(1,-(222+headerRight+(width>0 and width+10 or 0)),0,34)
end
connect(tagLayout:GetPropertyChangedSignal("AbsoluteContentSize"),fitHeader)
fitHeader()
local floating=make("ImageButton",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,46,0.35,26),Size=UDim2.fromOffset(50,50),BackgroundTransparency=GLASS,Visible=false},gui)
bind(floating,"BackgroundColor3","window")
corner(floating,12)
shadow(floating,12)
make("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=white,Transparency=0.82},floating)
local floatIcon=make("ImageLabel",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(28,28),BackgroundTransparency=1,Image=logo},floating)
local floatScale=make("UIScale",{},floating)
connect(floating.MouseEnter,function()tween(floatScale,0.2,{Scale=1.08})end)
connect(floating.MouseLeave,function()tween(floatScale,0.2,{Scale=1})end)
local function run(callbacks)
for _,callback in ipairs(callbacks)do
fire(callback)
end
end
local closeSide,closeProfile,openProfile,closeDiscord,openDiscord
local motion=0
local function animate(show,finished)
motion=motion+1
local id=motion
if not stage.Visible then
stage.GroupTransparency=show and 1 or 0
end
stage.Visible=true
main.Parent=stage
main.Visible=true
scale.Scale=fitScale()
tween(stage,0.4,{GroupTransparency=show and 0 or 1},Enum.EasingStyle.Sine).Completed:Once(function()
if id~=motion or Window.Destroyed then return end
main.Parent=gui
stage.Visible=false
if not show then
main.Visible=false
if finished then
finished()
else
floating.Visible=true
floatScale.Scale=0.85
tween(floatScale,0.35,{Scale=1})
end
end
end)
end
function Window:Open()
if opened or self.Destroyed or self.Closing then return end
opened=true
if not booting then animate(true)end
floating.Visible=false
run(onOpen)
end
function Window:Close()
if not opened or self.Destroyed then return end
opened=false
closeSide()
closeProfile()
closeDiscord()
if booting then
floating.Visible=true
else
animate(false)
end
run(onClose)
end
function Window:Toggle()
if opened then self:Close()else self:Open()end
end
Window.Minimize,Window.Restore=Window.Close,Window.Open
local restoreSize,restorePosition,maxIcon
local sizing=false
function Window:ToggleMaximize()
if sizing or stage.Visible then return end
local size,position
if self.Maximized then
size,position=restoreSize,restorePosition
else
restoreSize,restorePosition=main.Size,main.Position
size,position=fullSize(),UDim2.fromScale(0.5,0.5)
end
self.Maximized=not self.Maximized
mainBar.Visible=not self.Maximized
maxIcon.Image=iconId(self.Maximized and "lucide:copy" or "lucide:maximize-2")
sizing=true
tween(main,0.4,{Size=size,Position=position}).Completed:Once(function()
sizing=false
end)
end
Window.ToggleFullscreen=Window.ToggleMaximize
function Window:SetSize(size)
local w,h=limit(size.X.Offset,size.Y.Offset)
tween(main,0.35,{Size=UDim2.fromOffset(w,h)})
end
function Window:Destroy()
if self.Destroyed then return end
self.Destroyed=true
for _,connection in ipairs(connections)do
connection:Disconnect()
end
gui:Destroy()
run(onDestroy)
end
function Window:OnOpen(callback)table.insert(onOpen,callback)end
function Window:OnClose(callback)table.insert(onClose,callback)end
function Window:OnDestroy(callback)table.insert(onDestroy,callback)end
movable(floating,floating,function()Window:Open()end)
function Window:Dialog(options)
local shade=make("TextButton",{Size=UDim2.fromScale(1,1),BackgroundColor3=gray(0),BackgroundTransparency=1,Text="",ZIndex=33},main)
corner(shade,10)
local box=frame(shade,0,0,340,140,"panel",8)
box.AnchorPoint=Vector2.new(0.5,0.5)
box.Position=UDim2.fromScale(0.5,0.5)
tween(shade,0.25,{BackgroundTransparency=0.4})
local pop=make("UIScale",{Scale=0.8},box)
tween(pop,0.35,{Scale=1},Enum.EasingStyle.Back)
text(box,options.Title,18,16,304,20,"text",15)
text(box,options.Content,18,46,304,34,"dim",13).TextWrapped=true
local buttons=options.Buttons or{{Title="OK"}}
local width=(304 -(#buttons - 1)*10)/#buttons
local closing=false
for index,data in ipairs(buttons)do
field(box,data.Title or "OK",UDim2.fromOffset(18+(index - 1)*(width+10),94),UDim2.fromOffset(width,30)).Activated:Connect(function()
if closing then return end
closing=true
tween(pop,0.18,{Scale=0.85})
tween(shade,0.18,{BackgroundTransparency=1}).Completed:Once(function()shade:Destroy()end)
fire(data.Callback)
end)
end
end
local toasts=make("Frame",{AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-10,1,-96),Size=UDim2.fromOffset(206,300),BackgroundTransparency=1,ZIndex=50},gui)
make("UIListLayout",{Padding=UDim.new(0,6),VerticalAlignment=Enum.VerticalAlignment.Bottom,SortOrder=Enum.SortOrder.LayoutOrder},toasts)
function Window:Notify(options)
if not notifications or self.Destroyed then return end
options=options or{}
local colors={success=rgb(94,216,73),warning=rgb(255,196,64),error=rgb(214,112,104)}
local tint=options.Color or colors[options.Type] or C.glow
local content=tostring(options.Content or "")
local height=#content>28 and 58 or 46
local glass=options.Transparency or 0.16
local duration=options.Duration or 4
local slot=make("Frame",{Size=UDim2.fromOffset(206,0),BackgroundTransparency=1},toasts)
local box=make("TextButton",{Position=UDim2.fromOffset(230,0),Size=UDim2.fromOffset(206,height),BackgroundColor3=white,BackgroundTransparency=1,Text=""},slot)
corner(box,10)
skin(make("UIGradient",{},box),60,ColorSequence.new(C.top,C.bottom))
local edge=make("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=white,Transparency=1},box)
local shine=make("Frame",{Position=UDim2.fromOffset(10,1),Size=UDim2.new(1,-20,0,1),BackgroundColor3=white,BackgroundTransparency=1},box)
local badge=make("Frame",{Position=UDim2.new(0,8,0.5,-13),Size=UDim2.fromOffset(26,26),BackgroundColor3=tint,BackgroundTransparency=1},box)
corner(badge,8)
local icon=image(badge,options.Icon and iconId(options.Icon)or logo,5,5,16)
icon.ImageColor3=tint
icon.ImageTransparency=1
if options.Image then
Library.LoadImageId(options.Image,function(id)
icon.Position=UDim2.fromOffset(0,0)
icon.Size=UDim2.fromScale(1,1)
icon.ImageColor3=white
icon.Image=id
corner(icon,8)
end)
end
local head=text(box,options.Title,42,7,140,15,nil,13)
head.Font=Enum.Font.GothamMedium
head.TextColor3=C.text
head.TextTransparency=1
local body=text(box,content,42,23,154,height - 28,nil,11)
body.TextColor3=C.dim
body.TextWrapped=true
body.TextYAlignment=Enum.TextYAlignment.Top
body.TextTransparency=1
local close=make("TextButton",{Position=UDim2.new(1,-24,0,4),Size=UDim2.fromOffset(20,20),BackgroundTransparency=1,Font=Enum.Font.Gotham,Text="×",TextSize=18,TextColor3=C.dim,TextTransparency=1},box)
local function show(on)
local time=on and 0.45 or 0.3
tween(box,time,{BackgroundTransparency=on and glass or 1})
tween(edge,time,{Transparency=on and 0.84 or 1})
tween(shine,time,{BackgroundTransparency=on and 0.86 or 1})
tween(badge,time,{BackgroundTransparency=on and 0.85 or 1})
tween(icon,time,{ImageTransparency=on and 0 or 1})
tween(head,time,{TextTransparency=on and 0 or 1})
tween(body,time,{TextTransparency=on and 0 or 1})
tween(close,time,{TextTransparency=on and 0 or 1})
end
local gone=false
local function dismiss()
if gone or self.Destroyed then return end
gone=true
show(false)
tween(box,0.35,{Position=UDim2.fromOffset(60,0)}).Completed:Once(function()
tween(slot,0.3,{Size=UDim2.fromOffset(206,0)}).Completed:Once(function()slot:Destroy()end)
end)
end
close.MouseEnter:Connect(function()tween(close,0.15,{TextColor3=rgb(255,110,100)})end)
close.MouseLeave:Connect(function()tween(close,0.15,{TextColor3=C.dim})end)
close.Activated:Connect(dismiss)
box.Activated:Connect(function()
fire(options.Callback)
dismiss()
end)
tween(slot,0.35,{Size=UDim2.fromOffset(206,height)})
tween(box,0.6,{Position=UDim2.fromOffset(0,0)})
show(true)
if duration>0 then task.delay(duration,dismiss)end
return{Close=dismiss}
end
function Window:SetNotifications(enabled)notifications=enabled end
function Window:Tag(options)
local tag=make("TextLabel",{Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.AutomaticSize.X,Font=Enum.Font.GothamMedium,TextSize=11,Text=options.Title or ""},tags)
corner(tag,6)
pad(tag,8,8,0,0)
bind(tag,"BackgroundColor3","field")
tagCount=tagCount+1
local custom=options.Color
local function color(value)
custom=value
tag.TextColor3=value or C.value
end
paint(function()color(custom)end)
local object={}
function object:SetTitle(value)tag.Text=value end
function object:SetColor(value)color(value)end
function object:Set(new)
if type(new)=="string" then return self:SetTitle(new)end
if new.Title then self:SetTitle(new.Title)end
if new.Color then self:SetColor(new.Color)end
end
function object:Destroy()
if not tag.Parent then return end
tag:Destroy()
tagCount=tagCount - 1
end
return object
end
local tip=make("TextLabel",{AnchorPoint=Vector2.new(0.5,0),Size=UDim2.fromOffset(0,22),AutomaticSize=Enum.AutomaticSize.X,Font=Enum.Font.Gotham,TextSize=12,Visible=false,ZIndex=40},main)
corner(tip,5)
pad(tip,8,8,0,0)
bind(tip,"BackgroundColor3","field")
bind(tip,"TextColor3","text")
local function windowButton(offset,icon,callback,hint,danger)
local object=button(main,0,14,28,28)
object.Position=UDim2.new(1,offset - 2,0,14)
corner(object,6)
object.BackgroundColor3=danger and rgb(196,43,28)or white
local picture=image(object,iconId(icon),8,8,12,"winbtn")
object.MouseEnter:Connect(function()
tween(object,0.15,{BackgroundTransparency=danger and 0 or 0.9})
if danger then tween(picture,0.15,{ImageColor3=white})end
if hint then
tip.Text=hint
tip.Position=UDim2.new(1,math.min(offset+12,-40),0,46)
tip.Visible=true
end
end)
object.MouseLeave:Connect(function()
tween(object,0.2,{BackgroundTransparency=1})
if danger then tween(picture,0.2,{ImageColor3=C.winbtn})end
tip.Visible=false
end)
feel(object)
object.Activated:Connect(function()
tip.Visible=false
callback()
end)
return picture
end
windowButton(-101,"lucide:minus",function()Window:Close()end,"Minimizar")
maxIcon=windowButton(-72,"lucide:maximize-2",function()Window:ToggleMaximize()end,"Maximizar")
windowButton(-43,"lucide:x",function()
Window:Dialog({Title="Cerrar",Content="¿Deseas cerrar la interfaz?",Buttons={{Title="Cancelar"},{Title="Cerrar",Callback=function()
Window.Closing=true
opened=false
closeSide()
closeProfile()
closeDiscord()
animate(false,function()Window:Destroy()end)
end}}})
end,"Cerrar",true)
connect(UIS.InputBegan,function(input,processed)
if not processed and input.KeyCode==toggleKey then Window:Toggle()end
end)
local SIDE=220
local side=make("TextButton",{Size=UDim2.fromOffset(SIDE,SIDE),BackgroundColor3=white,BackgroundTransparency=GLASS,Text="",Visible=false,ZIndex=34},main)
corner(side,10)
local sideShade=make("UIGradient",{Rotation=70},side)
paint(function()
skin(sideShade,70,ColorSequence.new({ColorSequenceKeypoint.new(0,C.top),ColorSequenceKeypoint.new(0.45,C.mid),ColorSequenceKeypoint.new(1,C.bottom)}))
end)
make("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=white,Transparency=0.9},side)
shadow(side,10)
local sideZoom=make("UIScale",{},side)
local sideTitle=text(side,"",14,11,SIDE - 54,20,"text",14)
sideTitle.Font=Enum.Font.GothamMedium
closeButton(side,function()closeSide()end)
frame(side,11,40,SIDE - 22,1,"line")
local sideBody=make("Frame",{Position=UDim2.fromOffset(0,48),Size=UDim2.new(1,0,1,-48),BackgroundTransparency=1},side)
local sideOwner
function closeSide(owner)
if not sideOwner or(owner and owner~=sideOwner)then return end
local dismiss=sideOwner
sideOwner=nil
dismiss()
tween(sideZoom,0.15,{Scale=0.9},Enum.EasingStyle.Quad).Completed:Once(function()
if not sideOwner then side.Visible=false end
end)
end
local function openSide(owner,title,content,height)
local previous=sideOwner
sideOwner=owner
if previous and previous~=owner then previous()end
for _,child in ipairs(sideBody:GetChildren())do
child.Visible=child==content
end
sideTitle.Text=tostring(title or "")
local gap=SIDE+12
local need=gap*scale.Scale
local right=workspace.CurrentCamera.ViewportSize.X - main.AbsolutePosition.X - main.AbsoluteSize.X
local x,y,from=UDim.new(1,12),0,-16
if right<need then
if main.AbsolutePosition.X>=need then
x,from=UDim.new(0,-gap),16
else
x,y=UDim.new(1,-(SIDE+8)),58
end
end
local tall=math.min(math.max(height+48,SIDE),main.Size.Y.Offset - y -(y>0 and 8 or 0))
if previous~=owner or not side.Visible then
side.Position=UDim2.new(x.Scale,x.Offset+from,0,y)
side.Size=UDim2.fromOffset(SIDE,tall)
sideZoom.Scale=0.9
end
side.Visible=true
tween(sideZoom,0.3,{Scale=1},Enum.EasingStyle.Back)
tween(side,0.3,{Position=UDim2.new(x,UDim.new(0,y)),Size=UDim2.fromOffset(SIDE,tall)})
end
local profile
function closeProfile()
if not profile then return end
local old=profile
profile=nil
tween(old.zoom,0.16,{Scale=old.size*0.85}).Completed:Once(function()
old.window:Destroy()
end)
end
function openProfile()
if profile then return closeProfile()end
closeDiscord()
closeSide()
local view=workspace.CurrentCamera.ViewportSize
local size=math.min(fitScale(),(view.X - 20)/400,(view.Y - 44)/230)
local window=make("TextButton",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(400,230),BackgroundColor3=white,BackgroundTransparency=0.06,Text="",ZIndex=10},gui)
corner(window,10)
skin(make("UIGradient",{},window),70,ColorSequence.new({ColorSequenceKeypoint.new(0,C.top),ColorSequenceKeypoint.new(0.45,C.mid),ColorSequenceKeypoint.new(1,C.bottom)}))
make("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=white,Transparency=0.9},window)
shadow(window,10)
local zoom=make("UIScale",{Scale=size*0.85},window)
profile={window=window,zoom=zoom,size=size}
tween(zoom,0.3,{Scale=size},Enum.EasingStyle.Back)
movable(button(window,0,0,350,56),window)
dragBar(window,80)
closeButton(window,closeProfile)
local function label(value,x,y,w,h,textSize,color,font,align)
local object=text(window,value,x,y,w,h,nil,textSize,align)
object.TextColor3=color
if font then object.Font=font end
return object
end
local function card(x,y,w,h,class)
local object=make(class or "Frame",{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=white,BackgroundTransparency=0.955},window)
corner(object,8)
return object
end
make("ImageLabel",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Crop,Image="rbxthumb://type=Avatar&id=" .. LocalPlayer.UserId .. "&w=420&h=420"},card(10,10,160,210))
local head=card(182,14,40,40,"ImageLabel")
head.Image="rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=150&h=150"
head:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)
label(LocalPlayer.DisplayName,230,15,128,20,16,C.text,Enum.Font.GothamBold)
label("@" .. LocalPlayer.Name,230,35,128,16,12,C.dim)
for index,data in ipairs({{"Amigos","friends"},{"Seguidores","followers"},{"Siguiendo","followings"}})do
local x=182+(index - 1)*69
local number=label("...",x,66,68,20,16,C.text,Enum.Font.GothamBold,Enum.TextXAlignment.Center)
label(data[1],x,86,68,14,11,C.dim,nil,Enum.TextXAlignment.Center)
task.spawn(function()
local info=robloxData("friends","/v1/users/" .. LocalPlayer.UserId .. "/" .. data[2] .. "/count")
number.Text=info and info.count and short(info.count)or "-"
end)
end
make("Frame",{Position=UDim2.fromOffset(182,108),Size=UDim2.fromOffset(206,1),BackgroundColor3=C.line},window)
local box=card(182,118,206,102,"ScrollingFrame")
box.ScrollBarThickness=2
box.CanvasSize=UDim2.new()
box.AutomaticCanvasSize=Enum.AutomaticSize.Y
pad(box,10,10,8,8)
local about=make("TextLabel",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Font=Enum.Font.Gotham,Text="...",TextSize=12,TextColor3=C.value,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top},box)
task.spawn(function()
local info=robloxData("users","/v1/users/" .. LocalPlayer.UserId)
if not info then
about.Text="No se pudo cargar"
return
end
about.Text=info.description or ""
box.Visible=about.Text~=""
end)
end
local profileHit=make("TextButton",{Position=UDim2.new(0,10,1,-58),Size=UDim2.fromOffset(192,48),BackgroundColor3=white,BackgroundTransparency=1,Text=""},main)
corner(profileHit,8)
feel(profileHit,0.93)
profileHit.Activated:Connect(function()openProfile()end)
local function fadeStrip()
end
connect(header:GetPropertyChangedSignal("AbsoluteSize"),function()task.defer(fadeStrip)end)
connect(header:GetPropertyChangedSignal("CanvasPosition"),function()task.defer(fadeStrip)end)
local shownPage
local pageStage=make("CanvasGroup",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false},main)
local revealed
local revealId=0
local function showPage(page)
if revealed and revealed.scroll.Parent==pageStage then revealed.scroll.Parent=main end
revealId=revealId+1
local id=revealId
revealed=page
pageStage.GroupTransparency=1
pageStage.Visible=true
page.scroll.Parent=pageStage
for index,card in ipairs(page.cards)do
card.Position=UDim2.fromOffset(0,22)
task.delay((index - 1)*0.08,function()
tween(card,0.5,{Position=UDim2.fromOffset(0,0)})
end)
end
tween(pageStage,0.4,{GroupTransparency=0},Enum.EasingStyle.Sine).Completed:Once(function()
if id~=revealId then return end
page.scroll.Parent=main
pageStage.Visible=false
revealed=nil
end)
end
local function refreshNav()
local hasSubs=false
if Window.Current then
for _,sub in ipairs(Window.Current.subs)do
if sub.button then hasSubs=true end
end
end
heading.Visible=not hasSubs
divider.Visible=not hasSubs
for _,tab in ipairs(tabs)do
local selected=tab==Window.Current
tab.button.Visible=not tab.hidden
tab.button.BackgroundColor3=C.active
tab.button.BackgroundTransparency=selected and 0.9 or 1
tab.label.TextColor3=selected and C.text or C.dim
tab.icon.ImageColor3=selected and C.text or C.faint
for _,sub in ipairs(tab.subs)do
local active=selected and sub==tab.current
if sub.button then
sub.button.Visible=selected
tween(sub.title,0.25,{TextColor3=active and C.text or C.dim})
tween(sub.button,0.25,{BackgroundTransparency=active and 0.8 or 1})
end
if active and not sub.scroll.Visible then
showPage(sub)
end
sub.scroll.Visible=active
end
if selected then heading.Text=tab.name end
end
task.defer(fadeStrip)
task.delay(0.2,fadeStrip)
local current=Window.Current and Window.Current.current
if current~=shownPage then
shownPage=current
closeSide()
end
end
paint(refreshNav)
function Window:SelectTab(tab)
if type(tab)=="number" then tab=tabs[tab] end
if not tab or tab.locked then return end
self.Current=tab
header.CanvasPosition=Vector2.new(0,0)
refreshNav()
end
function Window:Select(index,subIndex)
local tab=tabs[index]
if subIndex then tab.current=tab.subs[subIndex] end
self:SelectTab(tab)
end
function Window:FinishInitialization(tab)
if self.Destroyed then return end
if tab then self:SelectTab(tab)end
local first=booting
booting=false
self._booting=false
if first and opened then animate(true)end
end
local function register(flag,get,set)
Window.Flags[flag]={get=get,set=set}
end
local Elements={}
Elements.__index=Elements
local function element(self,o,reserve,titleScale)
local body,scroll=self:_body()
self.count=(self.count or 0)+1
local holder=autoFrame(body,{LayoutOrder=self.count})
local content=autoFrame(holder)
list(content,2)
local top=make("Frame",{Size=UDim2.new(1,0,0,29),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=1},content)
local x=14
if o.Icon then
image(top,iconId(o.Icon),14,7,14,"dim")
x=34
end
local label=text(top,o.Title,x,4,0,20,"dim")
label.Size=UDim2.new(titleScale or 1,-(x+(reserve or 0)+(titleScale and 0 or 14)),0,20)
label.AutomaticSize=Enum.AutomaticSize.Y
label.TextWrapped=true
label.TextTruncate=Enum.TextTruncate.None
table.insert(rows,label)
local e={holder=holder,content=content,top=top,label=label,scroll=scroll,flag=o.Flag or((self.name or "UI").. "/" .. tostring(o.Title))}
local desc,shade
function e.setDesc(value)
if not desc then
desc=wrapped(content,"","faint",12,2)
pad(desc,14,14,0,4)
end
desc.Text=value or ""
desc.Visible=desc.Text~=""
end
if o.Desc and o.Desc~="" then e.setDesc(o.Desc)end
function e.finish(object)
function object:SetTitle(value)label.Text=value end
function object:SetDesc(value)e.setDesc(value)end
function object:SetVisible(value)holder.Visible=value end
function object:Lock(value)
if value==false then return self:Unlock()end
if shade then return end
shade=make("TextButton",{Size=UDim2.fromScale(1,1),BackgroundTransparency=0.35,Text="",ZIndex=8},holder)
bind(shade,"BackgroundColor3","panel")
local lock=image(shade,iconId("lucide:lock"),0,0,14,"dim")
lock.AnchorPoint=Vector2.new(0.5,0.5)
lock.Position=UDim2.fromScale(0.5,0.5)
end
function object:Unlock()
if shade then
shade:Destroy()
shade=nil
end
end
function object:Highlight()
holder.BackgroundColor3=C.accent
holder.BackgroundTransparency=0.6
TweenService:Create(holder,TweenInfo.new(1),{BackgroundTransparency=1}):Play()
end
function object:Destroy()holder:Destroy()end
table.insert(objects,object)
if o.Locked then object:Lock()end
return object
end
return e
end
local function rightBox(e,value,width,offset)
return field(e.top,value,UDim2.new(1,-(width+14+(offset or 0)),0,3),UDim2.fromOffset(width,22))
end
local function hitArea(e,rightGap)
local hit=make("TextButton",{Size=UDim2.new(1,-(rightGap or 0),1,0),BackgroundTransparency=1,Text=""},e.top)
return hit
end
local function keyBox(box,initial,changed,pressed,canChange)
local key,listening=toKey(initial),false
local function render()
box.Text=listening and "..." or(key==Enum.KeyCode.Unknown and "Ninguna" or key.Name)
end
local function set(new)
key=toKey(new)
render()
end
render()
box.Activated:Connect(function()
if canChange==false then return end
listening=true
render()
end)
connect(UIS.InputBegan,function(input,processed)
if input.UserInputType~=Enum.UserInputType.Keyboard then return end
if listening then
listening=false
set(input.KeyCode==Enum.KeyCode.Escape and Enum.KeyCode.Unknown or input.KeyCode)
changed(key)
elseif not processed and key~=Enum.KeyCode.Unknown and input.KeyCode==key then
pressed(key)
end
end)
return function()return key end,set
end
local function copy(value)
return setclipboard~=nil and pcall(setclipboard,value)
end
local function picker(e,value,changed)
local h,s,v=value:ToHSV()
local wrap=make("Frame",{Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,Visible=false,ClipsDescendants=true,LayoutOrder=3},e.content)
local panel=frame(wrap,0,0,200,156)
panel.Position=UDim2.new(1,-214,0,4)
local square=make("TextButton",{Size=UDim2.fromOffset(200,100),Text=""},panel)
for index,shade in ipairs({gray(255),gray(0)})do
local layer=make("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=shade},square)
corner(layer,6)
make("UIGradient",{Rotation=index==1 and 0 or 90,Transparency=index==1 and NumberSequence.new(0,1)or NumberSequence.new(1,0)},layer)
end
corner(square,6)
local cursor=make("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(10,10),BackgroundTransparency=1,ZIndex=3},square)
corner(cursor,5)
make("UIStroke",{Color=white,Thickness=2},cursor)
local hue=make("TextButton",{Position=UDim2.fromOffset(0,108),Size=UDim2.fromOffset(200,16),BackgroundColor3=gray(255),Text=""},panel)
corner(hue,8)
local keys={}
for i=0,6 do
table.insert(keys,ColorSequenceKeypoint.new(i/6,Color3.fromHSV(i/6,1,1)))
end
make("UIGradient",{Color=ColorSequence.new(keys)},hue)
local knob=make("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(6,20),BackgroundColor3=white,ZIndex=3},panel)
corner(knob,3)
local hex=textBox(panel,"","#FFFFFF")
hex.Position=UDim2.fromOffset(0,132)
hex.Size=UDim2.fromOffset(200,22)
local function render()
local color=Color3.fromHSV(h,s,v)
square.BackgroundColor3=Color3.fromHSV(h,1,1)
cursor.Position=UDim2.fromScale(s,1 - v)
knob.Position=UDim2.fromOffset(h*200,116)
hex.Text="#" .. color:ToHex():upper()
end
local function area(target,apply)
local function move(position)
if target.AbsoluteSize.X<=0 or target.AbsoluteSize.Y<=0 then return end
local rel=Vector2.new(position.X,position.Y)- target.AbsolutePosition
apply(math.clamp(rel.X/target.AbsoluteSize.X,0,1),math.clamp(rel.Y/target.AbsoluteSize.Y,0,1))
render()
changed(Color3.fromHSV(h,s,v),false)
end
drag(target,function(position)
e.scroll.ScrollingEnabled=false
move(position)
end,move,function()e.scroll.ScrollingEnabled=true end)
end
area(square,function(px,py)s,v=px,1 - py end)
area(hue,function(px)h=px end)
hex.FocusLost:Connect(function()
local ok,color=pcall(Color3.fromHex,hex.Text)
if ok then
h,s,v=color:ToHSV()
changed(color,false)
end
render()
end)
render()
local open=false
local function toggle()
open=not open
if open then wrap.Visible=true end
tween(wrap,0.3,{Size=UDim2.new(1,0,0,open and 164 or 0)}).Completed:Once(function()
if not open then wrap.Visible=false end
end)
end
return toggle,function(color,silent)
h,s,v=color:ToHSV()
render()
changed(color,silent)
end
end
function Elements:Toggle(o)
local reserve=36+(o.Color and 26 or 0)+(o.Key and 74 or 0)
local e=element(self,o,reserve)
local value=(o.Value or o.Default)and true or false
local box=make("Frame",{Position=UDim2.new(1,-46,0,6),Size=UDim2.fromOffset(32,17)},e.top)
corner(box,9)
local knob=make("Frame",{Position=UDim2.fromOffset(2,2),Size=UDim2.fromOffset(13,13)},box)
corner(knob,7)
local function render()
local at=value and 1 or 0
tween(box,0.25,{BackgroundColor3=value and C.accent or C.track},Enum.EasingStyle.Sine)
tween(knob,0.25,{BackgroundColor3=value and C.bottom or C.text},Enum.EasingStyle.Sine)
tween(knob,0.35,{AnchorPoint=Vector2.new(at,0),Position=UDim2.new(at,value and -2 or 2,0,2)},Enum.EasingStyle.Back)
tween(e.label,0.25,{TextColor3=value and C.text or C.dim})
end
paint(render)
local object={}
function object:Set(new,silent)
new=new and true or false
if new~=value then
tween(knob,0.12,{Size=UDim2.fromOffset(18,13)},Enum.EasingStyle.Quad).Completed:Once(function()
tween(knob,0.22,{Size=UDim2.fromOffset(13,13)},Enum.EasingStyle.Quad)
end)
end
value=new
render()
if not silent then fire(o.Callback,value)end
end
function object:Get()return value end
hitArea(e,reserve+14).Activated:Connect(function()object:Set(not value)end)
local boxHit=button(e.top,0,2,40,24)
boxHit.Position=UDim2.new(1,-50,0,2)
boxHit.Activated:Connect(function()object:Set(not value)end)
if o.Color then
local color=o.Color
local swatch=make("TextButton",{Position=UDim2.new(1,-71,0,6),Size=UDim2.fromOffset(15,15),BackgroundColor3=color,Text=""},e.top)
corner(swatch,4)
feel(swatch)
local open,setColor=picker(e,color,function(new,silent)
color=new
swatch.BackgroundColor3=new
if not silent then fire(o.ColorCallback,new)end
end)
swatch.Activated:Connect(open)
register(e.flag .. "/Color",function()return color end,setColor)
end
if o.Key then
local keyButton=rightBox(e,"",68,38+(o.Color and 26 or 0))
keyBox(keyButton,o.Key,function()end,function()object:Set(not value)end)
end
register(e.flag,function()return value end,function(new)object:Set(new)end)
if value then fire(o.Callback,value)end
return e.finish(object)
end
function Elements:ToggleKeybind(o)
o.Key=o.Key or "G"
return self:Toggle(o)
end
function Elements:Button(o)
local e=element(self,o,o.Key and 174 or 100)
local pill=rightBox(e,o.Text or "Run",92)
if o.Variant=="Primary" or o.Color then
paint(function()
pill.BackgroundColor3=o.Color or C.accent
pill.TextColor3=Themes[themeName].onAccent or C.bottom
end)
end
local function press()fire(o.Callback)end
hitArea(e,o.Key and 184 or 110).Activated:Connect(press)
pill.Activated:Connect(press)
if o.Key then
keyBox(rightBox(e,"",68,98),o.Key,function()end,press)
end
return e.finish({})
end
function Elements:ButtonKeybind(o)
o.Key=o.Key or "H"
return self:Button(o)
end
function Elements:Copy(o)
return self:Button({Title=o.Title or "Copiar",Desc=o.Desc,Icon=o.Icon,Text="Copiar",Callback=function()
local ok=copy(type(o.Text)=="function" and o.Text()or o.Text or "")
if o.Notify~=false then
Window:Notify({Title=ok and "Copiado" or "No se pudo copiar",Content=o.Title,Type=ok and "success" or "warning",Duration=2.5})
end
fire(o.Callback,ok)
end})
end
function Elements:Code(o)
local e=element(self,{Title=o.Title or "Código",Desc=o.Desc,Locked=o.Locked},100)
local code=o.Code or o.Text or ""
local label=wrapped(e.content,code,"value",12,3)
label.Font=Enum.Font.Code
pad(label,14,14,4,6)
rightBox(e,"Copiar",92).Activated:Connect(function()
copy(code)
fire(o.OnCopy)
end)
local object={}
function object:SetCode(new)
code=new
label.Text=new
end
return e.finish(object)
end
function Elements:Slider(o)
local values=type(o.Value)=="table" and o.Value or{}
local min,max,step=values.Min or o.Min or 0,values.Max or o.Max or 100,o.Step or 1
local value=math.clamp(values.Default or(type(o.Value)=="number" and o.Value)or o.Default or min,min,max)
local decimals=#(tostring(step):match("%.(%d+)")or "")
local e=element(self,o,0,0.45)
local output=text(e.top,"",0,4,56,20,"value",13,Enum.TextXAlignment.Right)
output.Position=UDim2.new(0.45,0,0,4)
local track=frame(e.top,0,13,0,3,"track",2)
track.Position=UDim2.new(0.45,66,0,13)
track.Size=UDim2.new(0.55,-80,0,3)
local fill=bind(make("Frame",{},track),"BackgroundColor3","accent")
corner(fill,2)
local thumb=bind(make("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(1,0.5),Size=UDim2.fromOffset(11,11)},fill),"BackgroundColor3","accent")
corner(thumb,6)
local function render()
tween(fill,0.12,{Size=UDim2.fromScale(max>min and(value - min)/(max - min)or 0,1)})
output.Text=string.format("%." .. decimals .. "f",value)..(o.Suffix or "")
end
local object={}
function object:Set(new,silent)
new=math.clamp(min+math.floor((new - min)/step+0.5)*step,min,max)
local changed=new~=value
value=new
render()
if changed and not silent then fire(o.Callback,value)end
end
function object:Get()return value end
function object:SetMin(new)
min=new
self:Set(math.max(value,min))
render()
end
function object:SetMax(new)
max=new
self:Set(math.min(value,max))
render()
end
local hit=button(e.top,0,2,0,24)
hit.Position=UDim2.new(0.45,60,0,2)
hit.Size=UDim2.new(0.55,-68,0,24)
local function move(position)
object:Set(min+(max - min)*math.clamp((position.X - track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1))
end
drag(hit,function(position)
e.scroll.ScrollingEnabled=false
tween(thumb,0.15,{Size=UDim2.fromOffset(15,15)})
move(position)
end,move,function()
e.scroll.ScrollingEnabled=true
tween(thumb,0.2,{Size=UDim2.fromOffset(11,11)})
fire(o.Released,value)
end)
render()
register(e.flag,function()return value end,function(new)
object:Set(new)
fire(o.Released,value)
end)
return e.finish(object)
end
function Elements:Input(o)
local multi=o.Multiline==true or o.Type=="Textarea"
local e=element(self,o,0,not multi and 0.5 or nil)
local box=textBox(multi and e.content or e.top,tostring(o.Value or o.Default or ""),o.Placeholder or "...")
if multi then
local height=o.Height or 80
box.Size=UDim2.new(1,0,0,height)
box.LayoutOrder=3
box.MultiLine=true
box.TextWrapped=true
box.TextXAlignment=Enum.TextXAlignment.Left
box.TextYAlignment=Enum.TextYAlignment.Top
pad(box,14,14,6,6)
else
box.Position=UDim2.new(0.5,0,0,3)
box.Size=UDim2.new(0.5,-14,0,22)
end
local object={}
function object:Set(new,silent)
box.Text=tostring(new)
if not silent then fire(o.Callback,box.Text)end
end
function object:Get()return box.Text end
box.FocusLost:Connect(function()
if o.Numeric then box.Text=tostring(tonumber(box.Text)or "")end
fire(o.Callback,box.Text)
end)
register(e.flag,function()return box.Text end,function(new)object:Set(new)end)
return e.finish(object)
end
function Elements:Keybind(o)
local e=element(self,o,100)
local get,set=keyBox(rightBox(e,"",92),o.Value or o.Default,function(key)
fire(o.OnChange or o.Changed,key)
end,function(key)
fire(o.Callback,key)
end,o.CanChange)
local object={}
function object:Set(new)set(new)end
function object:Get()return get()end
register(e.flag,function()return get().Name end,set)
return e.finish(object)
end
function Elements:Dropdown(o)
local e=element(self,o,0,0.5)
local values,multi=o.Values or{},o.Multi==true
local chosen,open={},false
local styles={}
local searchable=o.SearchBarEnabled
if searchable==nil then searchable=o.Searchable end
local box=field(e.top,"",UDim2.new(0.5,0,0,3),UDim2.new(0.5,-14,0,22))
pad(box,8,24,0,0)
local arrow=image(box,iconId("lucide:chevron-down"),0,0,12,"winbtn")
arrow.AnchorPoint=Vector2.new(0.5,0.5)
arrow.Position=UDim2.new(1,12,0.5,0)
local menu=make("Frame",{Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,Visible=false},sideBody)
local search=textBox(menu,"","Buscar...")
search.Position=UDim2.fromOffset(8,0)
search.Size=UDim2.new(1,-16,0,22)
local items=make("ScrollingFrame",{Position=UDim2.fromOffset(8,0),ScrollBarThickness=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y},menu)
bind(items,"BackgroundColor3","field")
corner(items,6)
list(items,0)
local function name(item)
return tostring(type(item)=="table" and item.Title or item)
end
local function choose(new)
chosen={}
if type(new)=="table" and not new.Title then
for _,item in ipairs(new)do chosen[item]=true end
elseif new~=nil then
chosen[new]=true
end
end
local function selection()
local out={}
for _,item in ipairs(values)do
if chosen[item] then table.insert(out,item)end
end
return out
end
local function result()
if multi then return selection()end
return selection()[1]
end
local render
local function dismiss()
open=false
tween(arrow,0.3,{Rotation=0})
end
e.holder.Destroying:Connect(function()
closeSide(dismiss)
menu:Destroy()
end)
local function fill()
for _,child in ipairs(items:GetChildren())do
if child:IsA("TextButton")then child:Destroy()end
end
styles={}
local query,count=search.Text:lower(),0
for index,item in ipairs(values)do
if name(item):lower():find(query,1,true)then
count=count+1
local entry=make("TextButton",{Size=UDim2.new(1,0,0,32),BackgroundColor3=white,BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=13,Text=name(item),TextXAlignment=Enum.TextXAlignment.Left,TextTransparency=1,TextColor3=C.value,TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=index},items)
pad(entry,12,34,0,0)
local check=make("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(1,17,0.5,0),Size=UDim2.fromOffset(14,14),BackgroundColor3=C.accent,BackgroundTransparency=1},entry)
corner(check,multi and 4 or 7)
local edge=make("UIStroke",{Color=C.faint,Thickness=1.5},check)
local function style()
local on=chosen[item]
tween(entry,0.25,{TextColor3=on and C.text or C.dim,TextTransparency=0,BackgroundTransparency=on and 0.92 or 1})
tween(check,0.25,{BackgroundTransparency=on and 0 or 1})
tween(edge,0.25,{Color=on and C.accent or C.faint})
end
table.insert(styles,style)
style()
entry.MouseEnter:Connect(function()tween(entry,0.15,{BackgroundTransparency=0.88})end)
entry.MouseLeave:Connect(style)
entry.Activated:Connect(function()
if multi then
if chosen[item] then
if o.AllowNone or #selection()>1 then chosen[item]=nil end
else
chosen[item]=true
end
else
if chosen[item] and o.AllowNone then chosen={}else chosen={[item]=true}end
open=false
end
render(true)
fire(o.Callback,result())
end)
end
end
local show=searchable or(searchable==nil and #values>8)
local top=show and 28 or 0
search.Visible=show
menu.Size=UDim2.fromScale(1,1)
items.Position=UDim2.fromOffset(8,top)
items.Size=UDim2.new(1,-16,1,-(top+8))
openSide(dismiss,o.Title,menu,top+math.max(count,1)*32+8)
end
render=function(soft)
local names={}
for _,item in ipairs(selection())do table.insert(names,name(item))end
box.Text=#names>0 and table.concat(names,", ")or o.Placeholder or "Ninguno"
tween(arrow,0.3,{Rotation=open and -90 or 0})
if soft or not open then
for _,style in ipairs(styles)do style()end
end
if not open then
closeSide(dismiss)
elseif not soft then
fill()
end
end
local object={}
function object:Set(new,silent)
choose(new)
render()
if not silent then fire(o.Callback,result())end
end
object.Select=object.Set
function object:Get()return result()end
function object:Refresh(new,keep)
values=new or{}
if not keep then chosen={}end
render()
end
function object:Open()open=true render()end
function object:Close()open=false render()end
function object:Toggle()open=not open render()end
function object:IsOpen()return open end
box.Activated:Connect(function()object:Toggle()end)
search:GetPropertyChangedSignal("Text"):Connect(function()
if open then fill()end
end)
local initial=o.Value
if initial==nil then initial=o.Default end
choose(initial)
paint(render)
register(e.flag,result,function(new)object:Set(new)end)
return e.finish(object)
end
function Elements:Colorpicker(o)
local e=element(self,o,24)
local value=o.Default or o.Value or o.Color or gray(255)
local swatch=make("TextButton",{Position=UDim2.new(1,-31,0,5),Size=UDim2.fromOffset(18,18),BackgroundColor3=value,Text=""},e.top)
corner(swatch,4)
feel(swatch)
local open,set=picker(e,value,function(new,silent)
value=new
swatch.BackgroundColor3=new
if not silent then fire(o.Callback,new)end
end)
swatch.Activated:Connect(open)
local object={}
function object:Set(new,silent)set(new,silent)end
object.Update=object.Set
function object:Get()return value end
register(e.flag,function()return value end,set)
return e.finish(object)
end
Elements.ColorPicker=Elements.Colorpicker
function Elements:Paragraph(o)
local e=element(self,o,0)
paint(function()e.label.TextColor3=o.Color or C.text end)
e.label.TextXAlignment=Enum.TextXAlignment[o.Align or "Left"]
if o.Buttons then
local row=make("Frame",{Size=UDim2.new(1,0,0,30),BackgroundTransparency=1,LayoutOrder=3},e.content)
local count=#o.Buttons
for index,data in ipairs(o.Buttons)do
field(row,data.Title or "Botón",UDim2.new((index - 1)/count,14,0,2),UDim2.new(1/count,-20,0,24)).Activated:Connect(function()
fire(data.Callback)
end)
end
end
return e.finish({})
end
function Elements:Label(o)
local e=element(self,o,0,0.55)
local value=text(e.top,o.Value,0,4,0,20,"value",13,Enum.TextXAlignment.Right)
value.Position=UDim2.new(0.55,0,0,4)
value.Size=UDim2.new(0.45,-14,0,20)
if o.Color then paint(function()value.TextColor3=o.Color end)end
local object={}
function object:Set(new)value.Text=tostring(new)end
function object:Get()return value.Text end
function object:SetColor(color)value.TextColor3=color end
return e.finish(object)
end
function Elements:Note(o)
if type(o)=="string" then o={Text=o}end
local e=element(self,{Title=o.Title or "",Locked=o.Locked},0)
e.top.Visible=o.Title~=nil
local label=wrapped(e.content,o.Text or o.Content or o.Desc,"dim",12,3)
pad(label,14,14,2,6)
if o.Color then paint(function()label.TextColor3=o.Color end)end
local object={}
function object:SetText(new)label.Text=new end
return e.finish(object)
end
function Elements:Hero(o)
local e=element(self,o,0)
e.label.TextSize=20
e.label.Font=Enum.Font.GothamMedium
bind(e.label,"TextColor3","text")
return e.finish({})
end
function Elements:Divider()
local body=self:_body()
self.count=(self.count or 0)+1
local holder=make("Frame",{Size=UDim2.new(1,0,0,11),BackgroundTransparency=1,LayoutOrder=self.count},body)
frame(holder,14,5,0,1,"line").Size=UDim2.new(1,-28,0,1)
end
function Elements:Space(height)
local body=self:_body()
self.count=(self.count or 0)+1
make("Frame",{Size=UDim2.new(1,0,0,tonumber(height)or 8),BackgroundTransparency=1,LayoutOrder=self.count},body)
end
function Elements:Section(o)
if type(o)=="string" then o={Title=o}end
local e=element(self,o,0)
bind(e.label,"TextColor3","text")
e.label.Font=Enum.Font.GothamMedium
return e.finish({})
end
function Elements:Image(o)
local e=element(self,{Title=o.Title or "",Locked=o.Locked},0)
e.top.Visible=o.Title~=nil
local wrap=autoFrame(e.content,{LayoutOrder=3})
pad(wrap,14,14,4,4)
local picture=make("ImageLabel",{Size=UDim2.new(1,0,0,1000),BackgroundTransparency=1},wrap)
make("UIAspectRatioConstraint",{AspectRatio=tonumber(o.AspectRatio)or 16/9,AspectType=Enum.AspectType.FitWithinMaxSize},picture)
corner(picture,o.Radius or 8)
Library.LoadImageId(o.Image,function(id)picture.Image=id end)
return e.finish({})
end
function Elements:Gallery(o)
local e=element(self,{Title=o.Title or "",Locked=o.Locked},0)
e.top.Visible=o.Title~=nil
local grid=autoFrame(e.content,{LayoutOrder=3})
local tile=o.TileSize or 80
make("UIGridLayout",{CellSize=UDim2.fromOffset(tile,tile+20),CellPadding=UDim2.fromOffset(8,8),HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder},grid)
local items,selected,edges=o.Items or{},tonumber(o.Selected)or 1,{}
local function render()
for index,edge in ipairs(edges)do
edge.Color=index==selected and(o.SelectedColor or C.accent)or C.fieldStroke
tween(edge,0.2,{Thickness=index==selected and 2 or 1})
end
end
local object={}
function object:Select(index,silent)
if not items[index] then return end
selected=index
render()
if not silent then fire(o.Callback,index,items[index])end
end
function object:Get()return selected end
for index,item in ipairs(items)do
local data=type(item)=="table" and item or{Image=item}
local cell=make("TextButton",{BackgroundTransparency=1,Text="",LayoutOrder=index},grid)
local picture=make("ImageLabel",{Size=UDim2.fromOffset(tile,tile)},cell)
bind(picture,"BackgroundColor3","field")
corner(picture,o.Radius or 8)
edges[index]=make("UIStroke",{},picture)
text(cell,data.Title or data.Name,0,tile+2,tile,16,"dim",11,Enum.TextXAlignment.Center)
Library.LoadImageId(data.Image,function(id)picture.Image=id end)
feel(cell)
cell.Activated:Connect(function()object:Select(index)end)
end
paint(render)
return e.finish(object)
end
local invite
function closeDiscord()
if not invite then return end
local old=invite
invite=nil
tween(old.zoom,0.16,{Scale=old.size*0.85}).Completed:Once(function()
old.window:Destroy()
end)
end
local function joinDiscord(code)
local url="https://discord.gg/" .. code
local copied=copy(url)
task.spawn(function()
local send=request or http_request or(syn and syn.request)
local opened_=false
if send and not UIS.TouchEnabled then
local ok,response=pcall(send,{
Url="http://127.0.0.1:6463/rpc?v=1",
Method="POST",
Headers={["Content-Type"]="application/json",Origin="https://discord.com"},
Body=HttpService:JSONEncode({cmd="INVITE_BROWSER",nonce=HttpService:GenerateGUID(false),args={code=code}}),
})
opened_=ok and type(response)=="table" and response.StatusCode==200
end
if opened_ then
Window:Notify({Title="Discord",Content="Invitación abierta en tu Discord",Type="success"})
else
Window:Notify({Title=copied and "Enlace copiado" or "No se pudo copiar",Content=copied and "Pégalo en Discord o en tu navegador" or url,Type=copied and "success" or "warning"})
end
end)
end
function openDiscord(link)
local code=inviteCode(link)
if not code then
Window:Notify({Title="Discord",Content="El enlace no es válido",Type="error"})
return
end
closeSide()
closeProfile()
closeDiscord()
local view=workspace.CurrentCamera.ViewportSize
local size=math.min(fitScale(),(view.X - 20)/300,(view.Y - 40)/344)
local window=make("TextButton",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(300,344),BackgroundColor3=white,BackgroundTransparency=0.04,Text="",ZIndex=12},gui)
corner(window,12)
skin(make("UIGradient",{},window),70,ColorSequence.new({ColorSequenceKeypoint.new(0,C.top),ColorSequenceKeypoint.new(0.45,C.mid),ColorSequenceKeypoint.new(1,C.bottom)}))
make("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=white,Transparency=0.9},window)
shadow(window,12)
local zoom=make("UIScale",{Scale=size*0.85},window)
invite={window=window,zoom=zoom,size=size}
tween(zoom,0.3,{Scale=size},Enum.EasingStyle.Back)
local banner=make("ImageLabel",{Size=UDim2.fromOffset(300,92),BackgroundColor3=C.glow,BackgroundTransparency=0.45,ScaleType=Enum.ScaleType.Crop},window)
corner(banner,12)
movable(button(window,0,0,260,92),window)
closeButton(window,closeDiscord)
local holder=make("Frame",{Position=UDim2.fromOffset(16,58),Size=UDim2.fromOffset(68,68),BackgroundColor3=C.mid},window)
corner(holder,18)
local initials=make("TextLabel",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=22,TextColor3=C.text,Text="..."},holder)
local icon=make("ImageLabel",{Position=UDim2.fromOffset(4,4),Size=UDim2.fromOffset(60,60),BackgroundTransparency=1},holder)
corner(icon,15)
local function label(value,y,h,textSize,color,font)
local object=text(window,value,16,y,268,h,nil,textSize)
object.TextColor3=color
if font then object.Font=font end
return object
end
local function dot(x,color)
local object=make("Frame",{Position=UDim2.fromOffset(x,180),Size=UDim2.fromOffset(8,8),BackgroundColor3=color},window)
corner(object,4)
end
label("Te han invitado a unirte a",132,14,11,C.dim)
local name=label("Cargando...",148,22,17,C.text,Enum.Font.GothamBold)
dot(16,rgb(35,165,90))
dot(136,rgb(128,132,142))
local online=label("... en línea",176,16,12,C.value)
online.Position=UDim2.fromOffset(30,176)
online.Size=UDim2.fromOffset(102,16)
local members=label("... miembros",176,16,12,C.value)
members.Position=UDim2.fromOffset(150,176)
members.Size=UDim2.fromOffset(134,16)
local about=label("",198,42,12,C.dim)
about.TextWrapped=true
about.TextYAlignment=Enum.TextYAlignment.Top
local detail=label("",244,16,11,C.faint)
local address=field(window,"discord.gg/" .. code,UDim2.fromOffset(16,266),UDim2.fromOffset(268,24))
address.Activated:Connect(function()
local ok=copy("https://discord.gg/" .. code)
Window:Notify({Title=ok and "Enlace copiado" or "No se pudo copiar",Content="discord.gg/" .. code,Type=ok and "success" or "warning",Duration=2.5})
end)
local join=make("TextButton",{Position=UDim2.fromOffset(16,298),Size=UDim2.fromOffset(268,32),BackgroundColor3=rgb(35,165,90),Font=Enum.Font.GothamBold,TextSize=14,TextColor3=white,Text="Unirse al servidor"},window)
corner(join,8)
feel(join,0.15)
join.Activated:Connect(function()joinDiscord(code)end)
task.spawn(function()
local data=inviteData(code)
if not window.Parent then return end
if not data then
name.Text="Invitación no disponible"
initials.Text="?"
online.Text="- en línea"
members.Text="- miembros"
about.Text="El enlace expiró, no existe o no se pudo consultar."
return
end
local guild=data.guild
name.Text=tostring(guild.name)
local first=tostring(guild.name):match("[%z\1-\127\194-\244][\128-\191]*")
initials.Text=first or "?"
online.Text=short(tonumber(data.approximate_presence_count)or 0).. " en línea"
members.Text=short(tonumber(data.approximate_member_count)or 0).. " miembros"
about.Text=type(guild.description)=="string" and guild.description or "Servidor de Discord"
local parts={}
if type(data.channel)=="table" and type(data.channel.name)=="string" then
table.insert(parts,"#" .. data.channel.name)
end
if type(data.inviter)=="table" then
local who=type(data.inviter.global_name)=="string" and data.inviter.global_name or data.inviter.username
if who then table.insert(parts,"Invita: " .. tostring(who))end
end
detail.Text=table.concat(parts,"  ·  ")
local cdn="https://cdn.discordapp.com/"
if type(guild.icon)=="string" then
Library.LoadImageId(cdn .. "icons/" .. guild.id .. "/" .. guild.icon .. ".png?size=128",function(id)
icon.Image=id
initials.Visible=false
end)
end
local art=type(guild.banner)=="string" and("banners/" .. guild.id .. "/" .. guild.banner)or type(guild.splash)=="string" and("splashes/" .. guild.id .. "/" .. guild.splash)
if art then
Library.LoadImageId(cdn .. art .. ".png?size=512",function(id)
banner.Image=id
banner.BackgroundTransparency=1
end)
end
end)
end
function Window:OpenInvite(link)openDiscord(link)end
function Elements:Discord(o)
if type(o)=="string" then o={Link=o}end
local e=element(self,{Title=o.Title or "Discord",Locked=o.Locked},30)
bind(e.label,"TextColor3","text")
local link=o.Link or o.Url or ""
local mark=image(e.top,iconId("lucide:external-link"),0,8,13,"dim")
mark.Position=UDim2.new(1,-28,0,8)
local line=make("TextButton",{Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=3},e.content)
pad(line,14,14,0,0)
bind(line,"TextColor3","faint")
local function render()
local code=inviteCode(link)
line.Text=code and("discord.gg/" .. code)or "Sin enlace"
end
render()
local function press()openDiscord(link)end
hitArea(e).Activated:Connect(press)
line.Activated:Connect(press)
local object={}
function object:SetLink(new)
link=new
render()
end
function object:GetLink()return link end
return e.finish(object)
end
function Elements:Palette(o)
local e=element(self,{Title=o.Title or "Paleta",Locked=o.Locked},0)
bind(e.label,"TextColor3","text")
local grid=autoFrame(e.content,{LayoutOrder=3})
pad(grid,8,8,6,6)
make("UIGridLayout",{CellSize=UDim2.fromOffset(70,64),CellPadding=UDim2.fromOffset(8,8),HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder},grid)
local edges={}
for index,name in ipairs(ThemeOrder)do
local data=Themes[name]
local cell=make("TextButton",{BackgroundTransparency=1,Text="",LayoutOrder=index},grid)
local swatch=make("Frame",{Size=UDim2.fromOffset(70,44),BackgroundColor3=white},cell)
corner(swatch,8)
make("UIGradient",{Rotation=data.angle or 70,Color=data.gradient or ColorSequence.new(data.top,data.bottom)},swatch)
edges[name]=make("UIStroke",{},swatch)
local dot=make("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(20,20),BackgroundColor3=data.accent},swatch)
corner(dot,10)
make("UIStroke",{Color=data.glow,Thickness=2},dot)
text(cell,name,0,47,70,16,"dim",11,Enum.TextXAlignment.Center)
feel(cell)
cell.Activated:Connect(function()fire(o.Callback,name)end)
end
paint(function()
for name,edge in pairs(edges)do
edge.Color=name==themeName and C.accent or C.line
edge.Thickness=name==themeName and 2 or 1
end
end)
return e.finish({})
end
function Elements:Group(o)
if type(o)=="string" then o={Title=o}end
local e=element(self,o,24)
bind(e.label,"TextColor3","text")
local arrow=text(e.top,"",0,4,14,20,"dim",13)
arrow.Position=UDim2.new(1,-26,0,4)
local inner=autoFrame(e.content,{LayoutOrder=3})
list(inner,0)
pad(inner,8,0,0,0)
local group=setmetatable({name=o.Title},Elements)
local scroll=e.scroll
function group:_body()return inner,scroll end
local function setOpen(value)
inner.Visible=value
arrow.Text=value and "−" or "+"
end
hitArea(e).Activated:Connect(function()setOpen(not inner.Visible)end)
setOpen(o.Opened~=false)
e.finish(group)
return group
end
function Elements:MusicPlayer(o)
local e=element(self,{Title=o.Title or "Sin canción seleccionada",Locked=o.Locked},0)
bind(e.label,"TextColor3","text")
local artist=wrapped(e.content,o.Artist,"faint",12,2)
pad(artist,14,14,0,0)
local state={playing=o.Playing==true,pos=0,dur=tonumber(o.Duration)or 0,vol=o.Volume or 0.5,shuffle=o.Shuffle==true,rep=o.Repeat or nil}
local cover=make("ImageLabel",{Size=UDim2.fromOffset(72,72),BackgroundTransparency=1,Visible=false},make("Frame",{Size=UDim2.new(1,0,0,72),BackgroundTransparency=1,LayoutOrder=3},e.content))
cover.Position=UDim2.new(0.5,-36,0,0)
corner(cover,8)
local function setCover(src)
cover.Parent.Visible=src~=nil
cover.Visible=src~=nil
if src then Library.LoadImageId(src,function(id)cover.Image=id end)end
end
setCover(o.Cover)
local function bar(order,changed)
local row=make("Frame",{Size=UDim2.new(1,0,0,20),BackgroundTransparency=1,LayoutOrder=order},e.content)
local info=text(row,"",14,0,76,20,"value",12)
local hit=make("TextButton",{Position=UDim2.fromOffset(94,0),Size=UDim2.new(1,-108,1,0),BackgroundTransparency=1,Text=""},row)
local track=frame(hit,0,9,0,2,"track")
track.Size=UDim2.new(1,0,0,2)
local fill=bind(make("Frame",{Size=UDim2.fromScale(0,1)},track),"BackgroundColor3","accent")
local held=false
local function move(position)
local rel=math.clamp((position.X - track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)
fill.Size=UDim2.fromScale(rel,1)
changed(rel)
end
drag(hit,function(position)
held=true
e.scroll.ScrollingEnabled=false
move(position)
end,move,function()
held=false
e.scroll.ScrollingEnabled=true
end)
return info,function(rel)
if not held then fill.Size=UDim2.fromScale(math.clamp(rel,0,1),1)end
end
end
local function clock(seconds)
return string.format("%d:%02d",math.floor(seconds/60),math.floor(seconds % 60))
end
local timeText,setTime,renderProgress
timeText,setTime=bar(4,function(rel)
state.pos=rel*state.dur
timeText.Text=clock(state.pos).. " / " .. clock(state.dur)
fire(o.OnSeek,state.pos)
end)
renderProgress=function()
timeText.Text=clock(state.pos).. " / " .. clock(state.dur)
setTime(state.dur>0 and state.pos/state.dur or 0)
end
local controls=make("Frame",{Size=UDim2.new(1,0,0,28),BackgroundTransparency=1,LayoutOrder=5},e.content)
local function control(index,icon,callback)
local object=field(controls,"",UDim2.new((index - 1)/5,8,0,2),UDim2.new(0.2,-12,0,24))
local picture=image(object,iconId(icon),0,0,14,"value")
picture.AnchorPoint=Vector2.new(0.5,0.5)
picture.Position=UDim2.fromScale(0.5,0.5)
object.Activated:Connect(callback)
return picture
end
local shuffleIcon,playIcon,repeatIcon
local function renderButtons()
playIcon.Image=iconId(state.playing and "lucide:pause" or "lucide:play")
shuffleIcon.ImageColor3=state.shuffle and C.accent or C.value
repeatIcon.Image=iconId(state.rep=="one" and "lucide:repeat-1" or "lucide:repeat")
repeatIcon.ImageColor3=state.rep and C.accent or C.value
end
shuffleIcon=control(1,"lucide:shuffle",function()
state.shuffle=not state.shuffle
renderButtons()
fire(o.OnShuffle,state.shuffle)
end)
control(2,"lucide:skip-back",function()fire(o.OnPrev)end)
playIcon=control(3,"lucide:play",function()
state.playing=not state.playing
renderButtons()
fire(state.playing and o.OnPlay or o.OnPause)
end)
control(4,"lucide:skip-forward",function()fire(o.OnNext)end)
repeatIcon=control(5,"lucide:repeat",function()
if not state.rep then
state.rep="all"
elseif state.rep=="all" then
state.rep="one"
else
state.rep=nil
end
renderButtons()
fire(o.OnRepeat,state.rep)
end)
local volumeText,setVolume
if o.ShowVolume~=false then
volumeText,setVolume=bar(6,function(rel)
state.vol=rel
volumeText.Text="Vol " .. math.floor(rel*100+0.5).. "%"
fire(o.OnVolume,rel)
end)
end
local object={}
function object:SetPlaying(value)
state.playing=value and true or false
renderButtons()
end
function object:SetTrack(track)
track=track or{}
e.label.Text=track.Title or "Sin canción seleccionada"
artist.Text=track.Artist or ""
state.dur,state.pos=tonumber(track.Duration)or 0,0
setCover(track.Cover)
renderProgress()
end
function object:SetProgress(position,duration)
if duration and duration>0 then state.dur=duration end
state.pos=position or 0
renderProgress()
end
function object:SetVolume(value)
state.vol=math.clamp(value or 0,0,1)
if volumeText then
volumeText.Text="Vol " .. math.floor(state.vol*100+0.5).. "%"
setVolume(state.vol)
end
end
function object:GetVolume()return state.vol end
function object:SetShuffle(value)state.shuffle=value and true or false renderButtons()end
function object:SetRepeat(value)state.rep=value or nil renderButtons()end
function object:IsPlaying()return state.playing end
paint(renderButtons)
object:SetVolume(state.vol)
renderProgress()
return e.finish(object)
end
function Elements:TrackList(o)
local e=element(self,{Title=o.Title or "Lista",Desc=o.Desc,Icon=o.Icon,Locked=o.Locked},0)
local view=make("ScrollingFrame",{Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,ScrollBarThickness=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,LayoutOrder=3},e.content)
list(view,0)
local tracks,current,playing=o.Tracks or{},o.Current,false
local function build()
for _,child in ipairs(view:GetChildren())do
if child:IsA("TextButton")then child:Destroy()end
end
for index,track in ipairs(tracks)do
local artist=track.Artist and track.Artist~="" and(" — " .. track.Artist)or ""
local row=make("TextButton",{Size=UDim2.new(1,0,0,26),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=index,TextColor3=index==current and C.accent or C.dim,Text=(index==current and playing and "▶ " or "").. tostring(track.Title or "").. artist},view)
pad(row,14,14,0,0)
row.Activated:Connect(function()fire(o.Callback,index,tracks[index])end)
end
view.Size=UDim2.new(1,0,0,math.min(#tracks*26,o.MaxHeight or 232))
end
local object={}
function object:SetCurrent(index,isPlaying)
isPlaying=isPlaying==true
if current==index and playing==isPlaying then return end
current,playing=index,isPlaying
build()
end
function object:SetPlaying(value)
playing=value and true or false
build()
end
function object:GetCurrent()return current end
function object:Refresh(new)
tracks=new or{}
build()
end
paint(build)
return e.finish(object)
end
function Elements:Table(o)
local body=self:_body()
self.count=(self.count or 0)+1
local holder=autoFrame(body,{LayoutOrder=self.count})
list(holder,7)
local data,current=table.clone(o.Rows or{}),1
local actions=o.Actions or{}
local Table={}
local function render()
for _,child in ipairs(holder:GetChildren())do
if child:IsA("Frame")then child:Destroy()end
end
for index,name in ipairs(data)do
local line=make("Frame",{Size=UDim2.new(1,0,0,22),BackgroundTransparency=1,LayoutOrder=index},holder)
local pick=make("TextButton",{Position=UDim2.fromOffset(14,0),Size=UDim2.new(1,-28 - #actions*63,0,22),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=14,Text=name,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,TextColor3=index==current and C.accent or C.dim},line)
pick.Activated:Connect(function()Table:Select(index)end)
for i,action in ipairs(actions)do
local label=type(action.Text)=="function" and action.Text(index==current)or action.Text
field(line,label,UDim2.new(1,-14 -(#actions - i+1)*63+6,0,0),UDim2.fromOffset(57,22)).Activated:Connect(function()
action.Callback(index,data[index],Table)
end)
end
end
end
function Table:Select(index)
current=index
render()
fire(o.Callback,index,data[index])
end
function Table:Selected()return current,data[current] end
function Table:Add(name,index)
table.insert(data,index or #data+1,name)
render()
end
function Table:Set(index,name)
data[index]=name
render()
end
function Table:Remove(index)
table.remove(data,index)
current=math.clamp(current,1,math.max(#data,1))
render()
end
paint(render)
return Table
end
local pageOrder=0
local function newPage(tab,buttonName)
local page=setmetatable({name=tab.name},Elements)
pageOrder=pageOrder+1
local order=10+pageOrder
page.scroll=make("ScrollingFrame",{Position=UDim2.fromOffset(225,58),Size=UDim2.new(1,-235,1,-(82+footer)),BackgroundTransparency=1,ScrollBarThickness=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,Visible=false},main)
table.insert(scrolls,page.scroll)
local column=autoFrame(page.scroll,{Position=UDim2.fromOffset(1,1),Size=UDim2.new(1,-4,0,0)})
list(column,12)
local panels=0
page.cards={}
function page:_button(label)
if self.button then return end
self.button=make("TextButton",{Size=UDim2.fromOffset(60,30),BackgroundColor3=white,BackgroundTransparency=1,Text="",LayoutOrder=order},header)
corner(self.button,6)
make("UIGradient",{Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.3,0.3),
NumberSequenceKeypoint.new(0.5,0),
NumberSequenceKeypoint.new(0.7,0.3),
NumberSequenceKeypoint.new(1,1),
})},self.button)
self.title=make("TextLabel",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=14,TextColor3=C.dim,Text=label},self.button)
self.edge=make("UIGradient",{},self.title)
self.title:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()task.defer(fadeStrip)end)
local function fit()
self.button.Size=UDim2.fromOffset(self.title.TextBounds.X+36,30)
end
self.title:GetPropertyChangedSignal("TextBounds"):Connect(fit)
fit()
self.button.Activated:Connect(function()
tab.current=self
refreshNav()
end)
end
if buttonName then page:_button(buttonName)end
local active
function page:Section(o)
if type(o)=="string" then o={Title=o}end
o=o or{}
panels=panels+1
local slot=autoFrame(column,{LayoutOrder=panels})
local panel=autoFrame(slot,{BackgroundTransparency=0.955,BackgroundColor3=white})
table.insert(page.cards,panel)
corner(panel,8)
list(panel,0)
if o.Title then
local top=frame(panel,0,0,0,43)
top.Size=UDim2.new(1,0,0,43)
local x=14
if o.Icon then
image(top,iconId(o.Icon),14,15,14,"value")
x=36
end
text(top,o.Title,x,12,0,20,"text").Size=UDim2.new(1,-x - 14,0,20)
end
local body=autoFrame(panel,{LayoutOrder=1})
list(body,0)
pad(body,0,0,8,10)
local section=setmetatable({name=o.Title or tab.name},Elements)
local scroll=page.scroll
function section:_body()
return body,scroll
end
active=section
return section
end
function page:_body()
if not active then self:Section({})end
return active:_body()
end
function page:_count()
return active and active.count or 0
end
function page:_reserve(value)
if not active then self:Section({})end
active.count=value
end
for _,method in ipairs({"Toggle","Button","Copy","Code","Slider","Input","Keybind","Dropdown","Colorpicker","ColorPicker","Paragraph","Label","Note","Hero","Divider","Space","Image","Gallery","Palette","Discord","Group","MusicPlayer","TrackList","Table","ToggleKeybind","ButtonKeybind"})do
page[method]=function(_,o)
if not active then page:Section({})end
return active[method](active,o)
end
end
table.insert(tab.subs,page)
tab.current=tab.current or page
return page
end
local navOrder=0
local function newTab(o,container)
navOrder=navOrder+1
local tab={name=o.Title,subs={},locked=o.Locked}
tab.button=make("TextButton",{Size=UDim2.fromOffset(186,33),Text="",LayoutOrder=navOrder},container)
corner(tab.button,6)
tab.icon=image(tab.button,iconId(o.Icon),9,8,17)
tab.label=text(tab.button,o.Title,35,7,145,20)
fade(tab.button)
table.insert(tabs,tab)
if o.Hidden then
tab.hidden=true
tab.button.Visible=false
else
Window.Current=Window.Current or tab
end
tab.button.Activated:Connect(function()Window:SelectTab(tab)end)
local default
local function main_page()
if not default then
default=newPage(tab,#tab.subs>0 and "Inicio" or nil)
end
return default
end
local function panel()
local page=main_page()
local body=page:_body()
return body,page
end
for method in pairs(Elements)do
if method~="__index" then
tab[method]=function(_,options)
local page=main_page()
local result=page[method](page,options)
refreshNav()
return result
end
end
end
setmetatable(tab,{
__index=function(_,key)
if key=="Page" then return(panel())end
if key=="_order" then
panel()
return main_page():_count()
end
return Elements[key]
end,
__newindex=function(self,key,value)
if key~="_order" then
rawset(self,key,value)
return
end
local page=main_page()
page:_reserve(value)
end,
})
function tab:SubTab(name)
if default then default:_button("Inicio")end
local page=newPage(self,name)
refreshNav()
return page
end
function tab:IsVisible()return Window.Current==self and opened and not booting end
function tab:Select()Window:SelectTab(self)end
function tab:SetTitle(value)
self.name=value
self.label.Text=value
refreshNav()
end
function tab:Lock()self.locked=true self.label.TextTransparency=0.6 end
function tab:Unlock()self.locked=false self.label.TextTransparency=0 end
function tab:Destroy()
for _,sub in ipairs(self.subs)do
sub.scroll:Destroy()
if sub.button then sub.button:Destroy()end
end
self.button:Destroy()
table.remove(tabs,table.find(tabs,self))
if Window.Current==self then Window.Current=tabs[1] end
refreshNav()
end
refreshNav()
return tab
end
function Window:Tab(o)
return newTab(o,nav)
end
function Window:Section(o)
if type(o)=="string" then o={Title=o}end
navOrder=navOrder+1
local group=autoFrame(nav,{LayoutOrder=navOrder})
list(group,2)
local head=make("TextButton",{Size=UDim2.fromOffset(186,24),BackgroundTransparency=1,Text=""},group)
local label=text(head,o.Title,9,2,150,20,"faint",12)
local arrow=text(head,"",168,2,14,20,"faint",13)
local holder=autoFrame(group,{LayoutOrder=1})
list(holder,2)
local Section={}
local function setOpen(value)
holder.Visible=value
arrow.Text=value and "−" or "+"
end
function Section:Tab(options)return newTab(options,holder)end
function Section:Open()setOpen(true)end
function Section:Close()setOpen(false)end
function Section:Toggle()setOpen(not holder.Visible)end
function Section:IsOpen()return holder.Visible end
function Section:SetTitle(value)label.Text=value end
function Section:Destroy()group:Destroy()end
head.Activated:Connect(function()Section:Toggle()end)
setOpen(o.Opened~=false)
return Section
end
function Window:Divider()
navOrder=navOrder+1
local holder=make("Frame",{Size=UDim2.fromOffset(186,9),BackgroundTransparency=1,LayoutOrder=navOrder},nav)
frame(holder,0,4,186,1,"line")
end
local resizable=config.Resizable~=false
local grip=make("TextButton",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(1,1),Size=UDim2.fromOffset(36,36),BackgroundTransparency=1,Text="",ZIndex=32,Visible=resizable},main)
local arc=make("Frame",{Position=UDim2.fromOffset(8,8),Size=UDim2.fromOffset(18,18),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=32},grip)
local ring=make("Frame",{Position=UDim2.fromOffset(-12,-12),Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,ZIndex=32},arc)
corner(ring,12)
local ringStroke=make("UIStroke",{Thickness=2.5,Color=white,Transparency=0.6},ring)
local cover=make("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=gray(0),BackgroundTransparency=1,Visible=false,ZIndex=31},main)
corner(cover,10)
local coverIcon=make("ImageLabel",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(42,42),BackgroundTransparency=1,Image=iconId("lucide:expand"),ImageTransparency=1,ZIndex=31},cover)
local startSize
drag(grip,function()
startSize=not Window.Maximized and Vector2.new(main.Size.X.Offset,main.Size.Y.Offset)or nil
if not startSize then return end
cover.Visible=true
tween(cover,0.2,{BackgroundTransparency=0.45})
tween(coverIcon,0.2,{ImageTransparency=0.2})
tween(ringStroke,0.15,{Transparency=0.1})
end,function(_,delta)
if not startSize then return end
main.Size=UDim2.fromOffset(limit(startSize.X+delta.X*2/scale.Scale,startSize.Y+delta.Y*2/scale.Scale))
end,function()
tween(ringStroke,0.2,{Transparency=0.6})
tween(coverIcon,0.2,{ImageTransparency=1})
tween(cover,0.2,{BackgroundTransparency=1}).Completed:Once(function()
if not dragging then cover.Visible=false end
end)
end)
function Window:IsResizable(value)
resizable=value and true or false
grip.Visible=resizable
end
function Window:Center()tween(main,0.35,{Position=UDim2.fromScale(0.5,0.5)})end
function Window:SetUIScale(value)self:SetScale(value*100)end
function Window:ToggleTransparency()end
function Window:CreateTopbarButton(_,icon,callback)
local offset=-130 -(self._extra or 0)*29
self._extra=(self._extra or 0)+1
headerRight=8 - offset
fitHeader()
windowButton(offset,"lucide:" .. icon:gsub("^lucide:",""),callback)
end
local settingsTab
function Window:SettingsTab()
if settingsTab then return settingsTab end
settingsTab=self:Tab({Title="Ventana",Icon="app-window",Hidden=true})
settingsTab:Section({Title="Tamaño y posición",Icon="move"})
settingsTab:Slider({Title="Escala",Min=60,Max=150,Value=100,Suffix="%",Released=function(v)self:SetScale(v)end})
settingsTab:Dropdown({Title="Tamaño",Values={"Pequeña","Normal","Grande"},Value="Normal",Callback=function(v)
local size=({["Pequeña"]=minSize,Normal=baseSize,Grande=maxSize})[v]
self:SetSize(UDim2.fromOffset(size.X,size.Y))
end})
settingsTab:Toggle({Title="Redimensionable",Value=resizable,Callback=function(v)self:IsResizable(v)end})
settingsTab:Button({Title="Centrar ventana",Text="Centrar",Callback=function()self:Center()end})
settingsTab:Section({Title="Opciones",Icon="sliders-horizontal"})
settingsTab:Toggle({Title="Notificaciones",Value=true,Callback=function(v)self:SetNotifications(v)end})
settingsTab:Keybind({Title="Tecla del menú",Value=toggleKey,OnChange=function(key)self:SetKey(key)end})
return settingsTab
end
local themesTab
function Window:ThemesTab()
if themesTab then return themesTab end
themesTab=self:Tab({Title="Temas",Icon="palette",Hidden=true})
themesTab:Section({Title="Temas de colores",Icon="palette"})
themesTab:Palette({Title="Elige un tema",Callback=function(name)self:SetTheme(name)end})
accentPicker=themesTab:Colorpicker({Title="Color de acento",Flag="Temas/Acento",Default=accent,Callback=function(color)
rainbow=false
if rainbowSwitch then rainbowSwitch:Set(false,true)end
self:SetAccent(color)
end})
rainbowSwitch=themesTab:Toggle({Title="Arcoíris",Flag="Temas/Arcoiris",Callback=function(on)self:SetRainbow(on)end})
themesTab:Button({Title="Volver al predeterminado",Text="Restaurar",Callback=function()self:SetTheme("Navy")end})
return themesTab
end
local lastTab
local function openHidden(tab)
if Window.Current==tab then
Window:SelectTab(lastTab or 1)
return
end
if Window.Current and not Window.Current.hidden then lastTab=Window.Current end
Window:SelectTab(tab)
end
Window._extra=0
local frames,elapsed=0,0
connect(RunService.RenderStepped,function(delta)
frames,elapsed=frames+1,elapsed+delta
haloSpin.Rotation=os.clock()*160 % 360
if rainbow then
accent=Color3.fromHSV(os.clock()*0.08 % 1,0.82,1)
end
if elapsed>=0.1 then
frames,elapsed=0,0
if rainbow then repaint()end
end
end)
function Window:SetWatermark()end
function Window:SetFPS()end
function Window:SetClock()end
function Window:SetKey(key)toggleKey=key end
Window.SetToggleKey=Window.SetKey
function Window:SetTitle(value)title.Text=value end
function Window:SetAuthor(value)author.Text=value end
function Window:SetTheme(name)
if not Themes[name] then name="Navy" end
themeName=name
rainbow=false
accent=themeAccent(name)
closeProfile()
closeDiscord()
repaint()
if rainbowSwitch then rainbowSwitch:Set(false,true)end
if accentPicker then accentPicker:Set(accent,true)end
end
function Window:SetAccent(color)
if typeof(color)~="Color3" then return self:SetTheme("Navy")end
accent=color
repaint()
end
function Window:SetRainbow(on)
rainbow=on
if not on then
self:SetAccent(themeAccent(themeName))
if accentPicker then accentPicker:Set(accent,true)end
end
end
function Window:SetScale(percent)
userScale=percent/100
scale.Scale=fitScale()
main.Size=UDim2.fromOffset(limit(main.Size.X.Offset,main.Size.Y.Offset))
end
function Window:SetBackground(src,transparency)
background.Visible=src~=nil
if transparency then background.ImageTransparency=transparency end
if src then Library.LoadImageId(src,function(id)background.Image=id end)end
end
function Window:SetBackgroundTransparency(value)main.BackgroundTransparency=value end
function Window:SetFloatImage(src)
Library.LoadImageId(src,function(id)floatIcon.Image=id end)
end
function Window:LockAll()
for _,object in ipairs(objects)do object:Lock()end
end
function Window:UnlockAll()
for _,object in ipairs(objects)do object:Unlock()end
end
local function path(name)
return "DanHub_" .. name:gsub("[^%w_%- ]","").. ".json"
end
function Window:SaveConfig(name)
local data={}
for flag,item in pairs(self.Flags)do
local value=item.get()
if typeof(value)=="Color3" then value={hex=value:ToHex()}end
data[flag]=value
end
return pcall(writefile,path(name),HttpService:JSONEncode(data))
end
function Window:LoadConfig(name)
local ok,data=pcall(function()
return HttpService:JSONDecode(readfile(path(name)))
end)
if not ok then return false end
for flag,value in pairs(data)do
local item=self.Flags[flag]
if item then
if type(value)=="table" and value.hex then value=Color3.fromHex(value.hex)end
item.set(value)
end
end
return true
end
if not booting then animate(true)end
Library.LastWindow=Window
return Window
end
return Library
