-- CHAT LO - KUN SCRIP - GET KEY UI
-- Giao dien mo phong theo anh tham khao.
-- Luu y: day la UI client-side. Muon cap key that/whitelist that can backend Platoboost
-- hoac server cua ban; khong tu tao key gia va khong the tu xac minh offerwall.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local guiParent = player:WaitForChild("PlayerGui")

local old = guiParent:FindFirstChild("ChatLoGetKey")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(10, 15, 31),
    card = Color3.fromRGB(23, 39, 62),
    card2 = Color3.fromRGB(31, 43, 68),
    edge = Color3.fromRGB(67, 124, 139),
    aqua = Color3.fromRGB(91, 235, 215),
    blue = Color3.fromRGB(104, 224, 244),
    white = Color3.fromRGB(245, 248, 255),
    muted = Color3.fromRGB(174, 193, 215),
    dim = Color3.fromRGB(57, 66, 91),
    green = Color3.fromRGB(77, 230, 166),
}

local function new(class, props, parent)
    local o = Instance.new(class)
    for k,v in pairs(props or {}) do o[k] = v end
    o.Parent = parent
    return o
end
local function round(o, n)
    new("UICorner", {CornerRadius = UDim.new(0,n or 12)}, o)
end
local function outline(o, color, thick)
    new("UIStroke", {Color=color or C.edge, Thickness=thick or 1.5, Transparency=0.1}, o)
end
local function text(parent, value, size, color, font, xalign)
    return new("TextLabel", {
        BackgroundTransparency=1, Text=value, TextSize=size or 14,
        TextColor3=color or C.white, Font=font or Enum.Font.Gotham,
        TextWrapped=true, TextXAlignment=xalign or Enum.TextXAlignment.Left,
        TextYAlignment=Enum.TextYAlignment.Center,
    }, parent)
end

local gui = new("ScreenGui", {Name="ChatLoGetKey", ResetOnSpawn=false, IgnoreGuiInset=true}, guiParent)
local panel = new("Frame", {
    AnchorPoint=Vector2.new(.5,.5), Position=UDim2.fromScale(.5,.5),
    Size=UDim2.new(.94,0,.9,0), BackgroundColor3=C.bg, BorderSizePixel=0,
}, gui)
round(panel,20); outline(panel, Color3.fromRGB(91,105,140), 2)

local top = new("Frame", {Size=UDim2.new(1,0,0,48), BackgroundColor3=C.card2, BorderSizePixel=0}, panel)
round(top,18)
new("Frame",{Position=UDim2.new(0,0,1,-15),Size=UDim2.new(1,0,0,15),BackgroundColor3=C.card2,BorderSizePixel=0},top)
text(top,"CHAT LỎ  •  KÚN SCRIP  •  GET KEY",15,C.white,Enum.Font.GothamBold).Position=UDim2.new(0,15,0,0)
local close = new("TextButton",{Text="×",TextSize=25,Font=Enum.Font.GothamBold,TextColor3=C.white,BackgroundTransparency=1,Size=UDim2.fromOffset(42,42),Position=UDim2.new(1,-45,0,2)},top)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

-- Drag window
local drag, start, origin
top.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
        drag=true; start=i.Position; origin=panel.Position
        i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then drag=false end end)
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if drag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
        local d=i.Position-start
        panel.Position=UDim2.new(origin.X.Scale,origin.X.Offset+d.X,origin.Y.Scale,origin.Y.Offset+d.Y)
    end
end)

local body = new("ScrollingFrame",{
    Position=UDim2.new(0,10,0,56), Size=UDim2.new(1,-20,1,-66),
    BackgroundTransparency=1, BorderSizePixel=0, ScrollBarThickness=4,
    ScrollBarImageColor3=C.aqua, CanvasSize=UDim2.new(0,0,0,820),
},panel)
new("UIListLayout",{Padding=UDim.new(0,10),SortOrder=Enum.SortOrder.LayoutOrder},body)
new("UIPadding",{PaddingBottom=UDim.new(0,12),PaddingLeft=UDim.new(0,5),PaddingRight=UDim.new(0,5)},body)

local heading = new("Frame",{Size=UDim2.new(1,-10,0,82),BackgroundTransparency=1,LayoutOrder=1},body)
text(heading,"COMPLETE TASKS\nTO CONTINUE",22,C.blue,Enum.Font.GothamBlack).Size=UDim2.new(.62,0,1,0)
local stars = text(heading,"★ ★ ★ ★ ☆  4 / 5",19,Color3.fromRGB(255,199,91),Enum.Font.GothamBold,Enum.TextXAlignment.Right)
stars.Position=UDim2.new(.61,0,0,0); stars.Size=UDim2.new(.39,0,1,0)

local tasks = {
    {"Hoàn thành Khảo sát","Điền thông tin của bạn để nhận phần thưởng"},
    {"Bắt đầu chơi ngay hôm nay và mở khóa phần thưởng độc quyền","Đăng ký và khám phá trò chơi"},
    {"Khám phá ưu đãi","Xem chi tiết nhiệm vụ và điều kiện tham gia"},
    {"Khám phá ứng dụng tốt nhất","Mở trang nhiệm vụ và chờ bộ đếm hoàn tất"},
    {"Confirm you are human","Hoàn thành bước xác minh trên trang của nhà cung cấp"},
}
local done = {true,true,true,false,true}
local cards = {}
local timerText

local function updateProgress()
    local count=0
    for _,v in ipairs(done) do if v then count=count+1 end end
    stars.Text=string.format("★ ★ ★ ★ ☆  %d / 5",count)
    if count==5 then
        claim.BackgroundColor3=C.aqua
        claim.TextColor3=C.bg
        claim.Text="TIẾP TỤC / NHẬP KEY"
    else
        claim.BackgroundColor3=C.card2
        claim.TextColor3=C.muted
        claim.Text="🔒  Claim Reward"
    end
end

for index, info in ipairs(tasks) do
    local h = index==2 and 126 or (index==4 and 112 or 100)
    local card = new("Frame",{
        Size=UDim2.new(1,-10,0,h),BackgroundColor3=C.card,
        BorderSizePixel=0,LayoutOrder=index+1,
    },body)
    round(card,15); outline(card,index==4 and C.blue or C.edge, index==4 and 2 or 1.3)
    local num = new("Frame",{Position=UDim2.new(0,17,0,math.floor(h/2)-18),Size=UDim2.fromOffset(38,38),BackgroundColor3=C.aqua},card)
    round(num,30)
    text(num,tostring(index),21,C.bg,Enum.Font.GothamBlack).Size=UDim2.fromScale(1,1)
    local title = text(card,info[1],15,C.white,Enum.Font.GothamBold)
    title.Position=UDim2.new(0,75,0,10); title.Size=UDim2.new(1,-145,0,index==2 and 48 or 38)
    local desc = text(card,info[2],13,C.muted,Enum.Font.Gotham)
    desc.Position=UDim2.new(0,75,0,index==2 and 56 or 48)
    desc.Size=UDim2.new(1,-145,0,index==2 and 43 or 34)
    local status = text(card,done[index] and "Done" or (index==4 and "~60 sec" or "Chưa hoàn thành"),13,C.aqua,Enum.Font.Gotham)
    status.Position=UDim2.new(0,75,1,-28); status.Size=UDim2.new(1,-145,0,22)
    local action = new("TextButton",{
        AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,-18,.5,0),
        Size=UDim2.fromOffset(48,48),BackgroundColor3=done[index] and C.aqua or C.dim,
        Text=done[index] and "✓" or (index==4 and "60" or "›"),
        TextColor3=C.bg,TextSize=22,Font=Enum.Font.GothamBold,
    },card)
    round(action,30)
    cards[index]={status=status,action=action}
    if index==4 then timerText=action end
    action.MouseButton1Click:Connect(function()
        if done[index] then return end
        if index==4 then
            status.Text="Đang đếm thời gian..."
        else
            status.Text="Hãy hoàn thành bước này ở trang nhà cung cấp."
        end
    end)
end

claim = new("TextButton",{
    Size=UDim2.new(1,-10,0,66),BackgroundColor3=C.card2,Text="🔒  Claim Reward",
    TextColor3=C.muted,TextSize=19,Font=Enum.Font.GothamBold,LayoutOrder=7,
},body)
round(claim,15); outline(claim,C.dim,1.5)

local keyPanel = new("Frame",{
    Size=UDim2.new(1,-10,0,160),BackgroundColor3=C.card2,
    Visible=false,LayoutOrder=8,
},body)
round(keyPanel,14); outline(keyPanel,C.aqua,1.4)
text(keyPanel,"NHẬP KEY ĐƯỢC CẤP TỪ NHÀ CUNG CẤP",13,C.aqua,Enum.Font.GothamBold).Position=UDim2.new(0,12,0,8)
local keyInput = new("TextBox",{
    Position=UDim2.new(0,12,0,42),Size=UDim2.new(1,-24,0,42),
    BackgroundColor3=C.bg,Text="",PlaceholderText="Dán key Platoboost tại đây",
    PlaceholderColor3=C.muted,TextColor3=C.white,TextSize=13,
    Font=Enum.Font.Gotham,ClearTextOnFocus=false,
},keyPanel)
round(keyInput,9); outline(keyInput,C.edge,1)
local verify = new("TextButton",{
    Position=UDim2.new(0,12,0,96),Size=UDim2.new(1,-24,0,42),
    BackgroundColor3=C.aqua,Text="XÁC NHẬN KEY",
    TextColor3=C.bg,TextSize=14,Font=Enum.Font.GothamBold,
},keyPanel)
round(verify,9)
local note = text(keyPanel,"Key phải được kiểm tra bởi backend; giao diện này không tự xác thực key.",10,C.muted)
note.Position=UDim2.new(0,10,1,-20); note.Size=UDim2.new(1,-20,0,18)

local seconds=60
local timerRunning=true
task.spawn(function()
    while gui.Parent and timerRunning and seconds>0 do
        task.wait(1)
        seconds-=1
        if timerText and timerText.Parent then timerText.Text=tostring(seconds) end
        if seconds==0 then
            cards[4].status.Text="Hết thời gian chờ — quay lại trang nhà cung cấp để tiếp tục"
            cards[4].action.Text="↗"
            cards[4].action.BackgroundColor3=C.dim
        end
    end
end)

claim.MouseButton1Click:Connect(function()
    local count=0
    for _,v in ipairs(done) do if v then count+=1 end end
    if count==5 then
        keyPanel.Visible=true
        body.CanvasSize=UDim2.new(0,0,0,1000)
    end
end)

verify.MouseButton1Click:Connect(function()
    if keyInput.Text=="" then
        note.Text="Hãy dán key được cấp vào ô phía trên."
        note.TextColor3=Color3.fromRGB(255,130,145)
    else
        note.Text="Đã nhận key nhập vào. Cần backend xác thực để mở menu."
        note.TextColor3=C.aqua
    end
end)

updateProgress()
