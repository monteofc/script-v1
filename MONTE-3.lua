--[[
    MONTE - GUI base (Luau / mobile friendly)
    · Ícone flutuante arrastável (gruda na borda ao soltar)
    · Painel com borda animada, abas, toggles, slider, botões e temas
    · Minimizar esconde o painel | Fechar pede confirmacao e destroi tudo
    · Tudo nasce DESLIGADO. Coloque suas funções nos pontos marcados com  >>>
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local lp = Players.LocalPlayer

--// limpa instância antiga ---------------------------------------------------
pcall(function()
    for _, root in ipairs({ gethui and gethui() or nil, game:GetService("CoreGui"), lp:FindFirstChild("PlayerGui") }) do
        local old = root and root:FindFirstChild("MonteHub")
        if old then old:Destroy() end
    end
end)

--// tema ---------------------------------------------------------------------
local THEME = { white = Color3.new(1, 1, 1) }

-- cada tema = UMA cor de destaque sólida (sem degradê) + cores-base da interface.
-- on = cor do texto/ícone que fica sobre a cor de destaque
local themes = {
    Celeste = {
        acc = { Color3.fromRGB(125, 200, 255), Color3.fromRGB(125, 200, 255) },
        p1 = Color3.fromRGB(18, 38, 60), p2 = Color3.fromRGB(8, 14, 22),
        bg = Color3.fromRGB(10, 17, 26), card = Color3.fromRGB(21, 35, 50), track = Color3.fromRGB(36, 56, 78), stroke = Color3.fromRGB(56, 84, 112),
        text = Color3.fromRGB(234, 245, 255), sub = Color3.fromRGB(134, 162, 190), on = Color3.fromRGB(8, 22, 38),
    },
    Marinho = {
        acc = { Color3.fromRGB(24, 48, 110), Color3.fromRGB(24, 48, 110) },
        p1 = Color3.fromRGB(255, 255, 255), p2 = Color3.fromRGB(229, 235, 248),
        bg = Color3.fromRGB(244, 246, 251), card = Color3.fromRGB(231, 235, 246), track = Color3.fromRGB(206, 213, 232), stroke = Color3.fromRGB(178, 188, 214),
        text = Color3.fromRGB(14, 24, 56), sub = Color3.fromRGB(84, 98, 136), on = Color3.fromRGB(255, 255, 255),
    },
    Neon = {
        acc = { Color3.fromRGB(57, 255, 20), Color3.fromRGB(57, 255, 20) },
        p1 = Color3.fromRGB(14, 38, 22), p2 = Color3.fromRGB(6, 12, 8),
        bg = Color3.fromRGB(8, 14, 10), card = Color3.fromRGB(18, 30, 22), track = Color3.fromRGB(30, 52, 38), stroke = Color3.fromRGB(48, 86, 60),
        text = Color3.fromRGB(232, 255, 238), sub = Color3.fromRGB(132, 178, 144), on = Color3.fromRGB(4, 22, 6),
    },
    Choque = {
        acc = { Color3.fromRGB(255, 20, 147), Color3.fromRGB(255, 20, 147) },
        p1 = Color3.fromRGB(46, 16, 34), p2 = Color3.fromRGB(16, 7, 12),
        bg = Color3.fromRGB(16, 8, 13), card = Color3.fromRGB(34, 18, 28), track = Color3.fromRGB(58, 32, 48), stroke = Color3.fromRGB(92, 52, 76),
        text = Color3.fromRGB(255, 238, 247), sub = Color3.fromRGB(188, 142, 168), on = Color3.fromRGB(255, 255, 255),
    },
    Ouro = {
        acc = { Color3.fromRGB(212, 175, 55), Color3.fromRGB(212, 175, 55) },
        p1 = Color3.fromRGB(38, 31, 16), p2 = Color3.fromRGB(14, 12, 8),
        bg = Color3.fromRGB(14, 12, 8), card = Color3.fromRGB(30, 26, 18), track = Color3.fromRGB(52, 45, 30), stroke = Color3.fromRGB(84, 72, 46),
        text = Color3.fromRGB(252, 244, 222), sub = Color3.fromRGB(180, 166, 130), on = Color3.fromRGB(32, 24, 6),
    },
    Vinho = {
        acc = { Color3.fromRGB(168, 38, 78), Color3.fromRGB(168, 38, 78) },
        p1 = Color3.fromRGB(50, 18, 30), p2 = Color3.fromRGB(17, 9, 12),
        bg = Color3.fromRGB(18, 10, 13), card = Color3.fromRGB(38, 22, 28), track = Color3.fromRGB(64, 38, 48), stroke = Color3.fromRGB(98, 60, 74),
        text = Color3.fromRGB(250, 238, 242), sub = Color3.fromRGB(180, 148, 160), on = Color3.fromRGB(255, 255, 255),
    },
    Bege = {
        acc = { Color3.fromRGB(178, 142, 94), Color3.fromRGB(178, 142, 94) },
        swatch = Color3.fromRGB(210, 184, 144),
        p1 = Color3.fromRGB(255, 253, 249), p2 = Color3.fromRGB(242, 234, 220),
        bg = Color3.fromRGB(250, 246, 238), card = Color3.fromRGB(240, 232, 218), track = Color3.fromRGB(221, 210, 191), stroke = Color3.fromRGB(198, 184, 160),
        text = Color3.fromRGB(58, 44, 32), sub = Color3.fromRGB(124, 106, 86), on = Color3.fromRGB(46, 32, 16),
    },
    Militar = {
        acc = { Color3.fromRGB(118, 138, 68), Color3.fromRGB(118, 138, 68) },
        p1 = Color3.fromRGB(32, 38, 20), p2 = Color3.fromRGB(13, 15, 9),
        bg = Color3.fromRGB(14, 16, 10), card = Color3.fromRGB(30, 34, 22), track = Color3.fromRGB(50, 56, 38), stroke = Color3.fromRGB(78, 88, 58),
        text = Color3.fromRGB(236, 240, 224), sub = Color3.fromRGB(160, 170, 136), on = Color3.fromRGB(255, 255, 255),
    },
    ["All Black"] = {
        acc = { Color3.fromRGB(236, 236, 236), Color3.fromRGB(236, 236, 236) },
        swatch = Color3.fromRGB(8, 8, 8),
        p1 = Color3.fromRGB(14, 14, 14), p2 = Color3.fromRGB(0, 0, 0),
        bg = Color3.fromRGB(0, 0, 0), card = Color3.fromRGB(14, 14, 14), track = Color3.fromRGB(30, 30, 30), stroke = Color3.fromRGB(54, 54, 54),
        text = Color3.fromRGB(242, 242, 242), sub = Color3.fromRGB(142, 142, 142), on = Color3.fromRGB(8, 8, 8),
    },
}
local currentThemeName = "All Black" -- tema padrão ao abrir
local currentPalette = themes["All Black"].acc
for _, k in ipairs({ "bg", "card", "track", "stroke", "text", "sub", "on" }) do THEME[k] = themes["All Black"][k] end

--// helpers ------------------------------------------------------------------
local conns, registry, spinners, bgGrads = {}, {}, {}, {}
local onTexts, onIcons, onRefreshers = {}, {}, {} -- itens que ficam sobre a cor de destaque

local function bind(signal, fn)
    local c = signal:Connect(fn)
    table.insert(conns, c)
    return c
end

local function create(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do o[k] = v end
    if parent then o.Parent = parent end
    return o
end

local function round(o, r) return create("UICorner", { CornerRadius = UDim.new(0, r) }, o) end

local function stroke(o, color, thickness, transparency)
    return create("UIStroke", {
        Color = color, Thickness = thickness or 1, Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, o)
end

local function tween(o, t, props, style, dir)
    local tw = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function text(parent, props)
    local d = {
        BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = THEME.text,
        TextXAlignment = Enum.TextXAlignment.Left, Text = "", BorderSizePixel = 0,
    }
    for k, v in pairs(props) do d[k] = v end
    return create("TextLabel", d, parent)
end

-- cores sólidas (sem degradê suave): "solid" = só a cor principal; "split" = duas cores complementares em blocos
local gradMode = {}
local function solidSeq(p)
    return ColorSequence.new(p[1])
end
local function splitSeq(p)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, p[1]), ColorSequenceKeypoint.new(0.499, p[1]),
        ColorSequenceKeypoint.new(0.501, p[2]), ColorSequenceKeypoint.new(1, p[2]),
    })
end
local function accent(parent, rotation, spin, mode)
    mode = mode or (spin and "split" or "solid")
    local g = create("UIGradient", {
        Color = (mode == "split") and splitSeq(currentPalette) or solidSeq(currentPalette), Rotation = rotation or 0,
    }, parent)
    gradMode[g] = mode
    table.insert(registry, g)
    if spin then table.insert(spinners, g) end
    return g
end


--// ícones desenhados (funcionam em qualquer aparelho, sem depender de fonte) --
local function makeIcon(parent, kind, size, color, opts)
    opts = opts or {}
    local S = size
    local t = math.max(2, S * 0.14)
    local ic = { fills = {}, strokes = {}, texts = {} }
    local root = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = opts.pos or UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(S, S), BackgroundTransparency = 1, BorderSizePixel = 0,
    }, parent)
    ic.root = root
    local P = root
    local PW, PH = S, S -- tamanho (em px) do pai atual, para converter tudo em escala

    local function fill(props, corner)
        props.BackgroundColor3 = color
        props.BorderSizePixel = 0
        local f = create("Frame", props, P)
        if corner == true then
            create("UICorner", { CornerRadius = UDim.new(1, 0) }, f)
        elseif corner then
            create("UICorner", { CornerRadius = UDim.new(0, corner) }, f)
        end
        if opts.tint then accent(f, 45, false) end
        table.insert(ic.fills, f)
        return f
    end
    local function ring(props)
        props.BackgroundTransparency = 1
        props.BorderSizePixel = 0
        local f = create("Frame", props, P)
        create("UICorner", { CornerRadius = UDim.new(1, 0) }, f)
        local st = create("UIStroke", { Color = color, Thickness = t, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, f)
        if opts.tint then accent(st, 45, false) end
        table.insert(ic.strokes, st)
        return f
    end
    local function ctr(x, y, w, h, extra)
        local props = {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(x / PW, y / PH),
            Size = UDim2.fromScale(w / PW, h / PH),
        }
        for k, v in pairs(extra or {}) do props[k] = v end
        return props
    end
    local function bar(x, y, len, rot, th)
        return fill(ctr(x, y, len, th or t, { Rotation = rot or 0 }), true)
    end
    local function chev(cx, cy, cs, rot)
        local box = create("Frame", ctr(cx, cy, cs, cs, { BackgroundTransparency = 1, Rotation = rot }), root)
        local prevP, prevW, prevH = P, PW, PH
        P, PW, PH = box, cs, cs
        bar(cs * 0.29, cs * 0.5, cs * 0.62, 45)
        bar(cs * 0.71, cs * 0.5, cs * 0.62, -45)
        P, PW, PH = prevP, prevW, prevH
    end

    local dirRot = { down = 0, up = 180, right = -90, left = 90 }
    if kind == "x" then
        bar(S / 2, S / 2, S * 1.1, 45)
        bar(S / 2, S / 2, S * 1.1, -45)
    elseif kind == "gamepad" then
        ring(ctr(S / 2, S / 2, S * 0.7, S * 0.42))
        bar(S * 0.33, S * 0.5, S * 0.22, 0, t * 0.7)
        bar(S * 0.33, S * 0.5, S * 0.22, 90, t * 0.7)
        fill(ctr(S * 0.62, S * 0.44, S * 0.11, S * 0.11), true)
        fill(ctr(S * 0.72, S * 0.56, S * 0.11, S * 0.11), true)
    elseif kind == "swords" then
        bar(S / 2, S / 2, S * 0.98, 45)
        bar(S / 2, S / 2, S * 0.98, -45)
        bar(S * 0.7, S * 0.7, S * 0.3, -45)
        bar(S * 0.3, S * 0.7, S * 0.3, 45)
    elseif kind == "search" then
        ring(ctr(S * 0.43, S * 0.43, S * 0.5, S * 0.5))
        bar(S * 0.8, S * 0.8, S * 0.28, 45, t * 1.25)
    elseif kind == "shield" then
        fill(ctr(S / 2, S * 0.36, S * 0.66, S * 0.5), math.max(2, S * 0.12))
        fill(ctr(S / 2, S * 0.58, S * 0.46, S * 0.46, { Rotation = 45 }), math.max(1, S * 0.06))
    elseif kind == "guard" then
        -- Escudo de segurança de elite com estrela central.
        ring(ctr(S / 2, S * 0.47, S * 0.72, S * 0.72))
        fill(ctr(S / 2, S * 0.48, S * 0.16, S * 0.16), true)
        bar(S / 2, S * 0.29, S * 0.48, 0, t * 0.85)
        bar(S / 2, S * 0.29, S * 0.48, 90, t * 0.85)
        bar(S / 2, S * 0.69, S * 0.34, 0, t * 0.75)
    elseif kind == "mask" then
        -- Máscara estilizada: contorno, olhos e linhas laterais.
        ring(ctr(S / 2, S * 0.5, S * 0.82, S * 0.56))
        bar(S * 0.31, S * 0.45, S * 0.22, 0, t * 0.8)
        bar(S * 0.69, S * 0.45, S * 0.22, 0, t * 0.8)
        bar(S / 2, S * 0.64, S * 0.34, 0, t * 0.7)
        bar(S * 0.08, S * 0.5, S * 0.2, -18, t * 0.65)
        bar(S * 0.92, S * 0.5, S * 0.2, 18, t * 0.65)
    elseif kind == "mummy" then
        -- Cabeça envolta em faixas, com olhos sugeridos no centro.
        ring(ctr(S / 2, S / 2, S * 0.7, S * 0.82))
        bar(S / 2, S * 0.25, S * 0.58, -12, t * 0.72)
        bar(S / 2, S * 0.39, S * 0.66, 10, t * 0.72)
        bar(S / 2, S * 0.57, S * 0.64, -9, t * 0.72)
        bar(S / 2, S * 0.75, S * 0.52, 12, t * 0.72)
        bar(S * 0.38, S * 0.49, S * 0.12, 0, t * 0.95)
        bar(S * 0.62, S * 0.49, S * 0.12, 0, t * 0.95)
    elseif kind == "ai" then
        -- Monograma IA: tipografia premium, clara mesmo em tamanho reduzido.
        local label = create("TextLabel", {
            BackgroundTransparency = 1, BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1), Position = UDim2.fromScale(0, 0),
            Text = "IA", Font = Enum.Font.GothamBlack,
            TextSize = math.max(10, S * 0.76), TextColor3 = color,
            TextStrokeColor3 = Color3.fromRGB(75, 54, 20), TextStrokeTransparency = 0.72,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
        }, root)
        table.insert(ic.texts, label)
    elseif kind == "crown" then
        -- Coroa compacta para a marca no topo do hub.
        bar(S / 2, S * 0.78, S * 0.72, 0, t * 1.1)
        bar(S / 2, S * 0.57, S * 0.58, 0, t * 0.9)
        bar(S * 0.25, S * 0.48, S * 0.48, -35, t * 1.05)
        bar(S * 0.75, S * 0.48, S * 0.48, 35, t * 1.05)
        bar(S / 2, S * 0.34, S * 0.58, 0, t * 0.9)
        fill(ctr(S * 0.25, S * 0.25, t * 1.5, t * 1.5), true)
        fill(ctr(S * 0.5, S * 0.16, t * 1.5, t * 1.5), true)
        fill(ctr(S * 0.75, S * 0.25, t * 1.5, t * 1.5), true)
    elseif kind == "eye" then
        ring(ctr(S / 2, S / 2, S * 0.7, S * 0.38))
        fill(ctr(S / 2, S / 2, S * 0.22, S * 0.22), true)
    elseif kind == "check" then
        bar(S * 0.29, S * 0.63, S * 0.34, 45)
        bar(S * 0.61, S * 0.52, S * 0.64, -46)
    elseif kind == "minus" then
        bar(S / 2, S / 2, S * 0.85, 0)
    elseif kind == "plus" then
        bar(S / 2, S / 2, S * 0.85, 0)
        bar(S / 2, S / 2, S * 0.85, 90)
    elseif kind == "chevron" then
        chev(S / 2, S / 2, S, dirRot[opts.dir or "down"])
    elseif kind == "chevrons" then
        chev(S * 0.34, S / 2, S * 0.62, -90)
        chev(S * 0.68, S / 2, S * 0.62, -90)
    elseif kind == "diamond" then
        fill(ctr(S / 2, S / 2, S * 0.6, S * 0.6, { Rotation = 45 }), math.max(1, S * 0.08))
    elseif kind == "ring" then
        ring(ctr(S / 2, S / 2, S * 0.7, S * 0.7))
    elseif kind == "target" then
        ring(ctr(S / 2, S / 2, S * 0.5, S * 0.5))
        fill(ctr(S / 2, S / 2, S * 0.2, S * 0.2), true)
        fill(ctr(S / 2, S * 0.09, t, S * 0.18), true)
        fill(ctr(S / 2, S * 0.91, t, S * 0.18), true)
        fill(ctr(S * 0.09, S / 2, S * 0.18, t), true)
        fill(ctr(S * 0.91, S / 2, S * 0.18, t), true)
    elseif kind == "user" then
        fill(ctr(S / 2, S * 0.3, S * 0.36, S * 0.36), true)
        local clip = create("Frame", {
            Position = UDim2.fromScale(0, 0.58), Size = UDim2.fromScale(1, 0.4), BackgroundTransparency = 1,
            ClipsDescendants = true, BorderSizePixel = 0,
        }, root)
        P, PW, PH = clip, S, S * 0.4
        fill(ctr(S / 2, S * 0.4, S * 0.8, S * 0.8), true)
        P, PW, PH = root, S, S
    elseif kind == "grid" then
        for _, pos in ipairs({ { 0.06, 0.06 }, { 0.56, 0.06 }, { 0.06, 0.56 }, { 0.56, 0.56 } }) do
            fill({ Position = UDim2.fromScale(pos[1], pos[2]), Size = UDim2.fromScale(0.38, 0.38) }, 2)
        end
    elseif kind == "home" then
        fill(ctr(S / 2, S * 0.36, S * 0.5, S * 0.5, { Rotation = 45 }), 2)
        fill({
            AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 0.94), Size = UDim2.fromScale(0.58, 0.4),
        }, 2)
    elseif kind == "palette" then
        ring(ctr(S / 2, S / 2, S * 0.74, S * 0.74))
        fill(ctr(S * 0.36, S * 0.4, S * 0.14, S * 0.14), true)
        fill(ctr(S * 0.62, S * 0.4, S * 0.14, S * 0.14), true)
        fill(ctr(S * 0.5, S * 0.63, S * 0.14, S * 0.14), true)
    end

    function ic.setColor(c)
        for _, f in ipairs(ic.fills) do f.BackgroundColor3 = c end
        for _, st in ipairs(ic.strokes) do st.Color = c end
        for _, label in ipairs(ic.texts) do label.TextColor3 = c end
    end
    function ic.tween(c, dur)
        for _, f in ipairs(ic.fills) do tween(f, dur or 0.25, { BackgroundColor3 = c }) end
        for _, st in ipairs(ic.strokes) do tween(st, dur or 0.25, { Color = c }) end
        for _, label in ipairs(ic.texts) do tween(label, dur or 0.25, { TextColor3 = c }) end
    end
    return ic
end

--// ScreenGui ----------------------------------------------------------------
local gui = create("ScreenGui", {
    Name = "MonteHub", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 999,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
do
    local ok = pcall(function()
        if not gethui then error("no gethui") end
        gui.Parent = gethui()
    end)
    if not ok or not gui.Parent then
        ok = pcall(function() gui.Parent = game:GetService("CoreGui") end)
    end
    if not ok or not gui.Parent then gui.Parent = lp:WaitForChild("PlayerGui") end
end

local function screen()
    local s = gui.AbsoluteSize
    if s.X < 10 then s = workspace.CurrentCamera.ViewportSize end
    return s
end

--// troca de tema (recolore a interface inteira) ------------------------------
local TOKENS = { "bg", "card", "track", "stroke", "text", "sub" }
local function near(a, b)
    return math.abs(a.R - b.R) < 0.006 and math.abs(a.G - b.G) < 0.006 and math.abs(a.B - b.B) < 0.006
end
local themeBusy = false
local function applyTheme(name)
    local pal = themes[name]
    if not pal or themeBusy then return end
    themeBusy = true

    local old = {}
    for _, k in ipairs(TOKENS) do old[k] = THEME[k] end
    currentThemeName = name
    currentPalette = pal.acc
    for _, k in ipairs(TOKENS) do THEME[k] = pal[k] end
    THEME.on = pal.on

    for i = #registry, 1, -1 do
        local g = registry[i]
        if g.Parent then
            g.Color = (gradMode[g] == "split") and splitSeq(currentPalette) or solidSeq(currentPalette)
        else
            table.remove(registry, i)
        end
    end
    for i = #bgGrads, 1, -1 do
        local g = bgGrads[i]
        if g.Parent then g.Color = ColorSequence.new(pal.p1, pal.p2) else table.remove(bgGrads, i) end
    end

    local info = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    for _, inst in ipairs(gui:GetDescendants()) do
        local props
        if inst:IsA("UIStroke") then
            props = { "Color" }
        elseif inst:IsA("GuiObject") then
            props = { "BackgroundColor3" }
            if inst:IsA("TextLabel") or inst:IsA("TextButton") then table.insert(props, "TextColor3") end
            if inst:IsA("ScrollingFrame") then table.insert(props, "ScrollBarImageColor3") end
        end
        if props then
            for _, prop in ipairs(props) do
                local v = inst[prop]
                for _, k in ipairs(TOKENS) do
                    if near(old[k], v) then
                        TweenService:Create(inst, info, { [prop] = THEME[k] }):Play()
                        break
                    end
                end
            end
        end
    end
    for _, lbl in ipairs(onTexts) do
        if lbl.Parent then tween(lbl, 0.35, { TextColor3 = THEME.on }) end
    end
    for _, ic in ipairs(onIcons) do
        if ic.root.Parent then ic.tween(THEME.on, 0.35) end
    end
    for _, fn in ipairs(onRefreshers) do fn() end
    task.delay(0.45, function() themeBusy = false end)
end

--// arrastar -----------------------------------------------------------------
local function makeDraggable(handle, target, opts)
    opts = opts or {}
    local dragging, moved, dragInput, startMouse, startPos = false, false, nil, nil, nil

    bind(handle.InputBegan, function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
        dragging, moved, dragInput = true, false, input
        startMouse = input.Position
        startPos = Vector2.new(target.Position.X.Offset, target.Position.Y.Offset)
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                if moved then
                    if opts.onDrop then opts.onDrop() end
                elseif opts.onTap then
                    opts.onTap()
                end
            end
        end)
    end)

    bind(UserInputService.InputChanged, function(input)
        if not dragging then return end
        local t = input.UserInputType
        if t ~= Enum.UserInputType.MouseMovement and t ~= Enum.UserInputType.Touch then return end
        if t == Enum.UserInputType.Touch and input ~= dragInput then return end
        local d = input.Position - startMouse
        if not moved and d.Magnitude < 8 then return end
        moved = true
        local s = screen()
        local sx, sy = target.Size.X.Offset, target.Size.Y.Offset
        local ax, ay = target.AnchorPoint.X, target.AnchorPoint.Y
        local x = math.clamp(startPos.X + d.X, sx * ax, s.X - sx * (1 - ax))
        local y = math.clamp(startPos.Y + d.Y, sy * ay, s.Y - sy * (1 - ay))
        target.Position = UDim2.fromOffset(x, y)
    end)
end

--// notificação (toast) ------------------------------------------------------
local TextService = game:GetService("TextService")
local toast = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 70), Size = UDim2.fromOffset(160, 38),
    BackgroundColor3 = THEME.bg, ZIndex = 50,
}, gui)
round(toast, 12)
accent(stroke(toast, THEME.white, 1.5), 0, true)

local toastBadge = create("Frame", {
    Position = UDim2.fromOffset(9, 8), Size = UDim2.fromOffset(22, 22), BackgroundColor3 = THEME.white,
    BorderSizePixel = 0, ZIndex = 51,
}, toast)
round(toastBadge, 11)
accent(toastBadge, 45, true)
local toastCheck = makeIcon(toastBadge, "check", 12, THEME.on)
local toastMinus = makeIcon(toastBadge, "minus", 11, THEME.on)
table.insert(onIcons, toastCheck)
table.insert(onIcons, toastMinus)
local toastIcons = { check = toastCheck.root, minus = toastMinus.root }

local toastText = text(toast, {
    Size = UDim2.new(1, -20, 1, 0), Position = UDim2.fromOffset(10, 0), Font = Enum.Font.GothamMedium,
    TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 51,
})
local toastToken = 0
-- notify("texto")  |  notify("texto", "check")  |  notify("texto", "minus")
local function notify(msg, kind)
    toastToken += 1
    local my = toastToken
    toastText.Text = msg
    local tw = TextService:GetTextSize(msg, 12, Enum.Font.GothamMedium, Vector2.new(400, 20)).X
    local hasIcon = kind ~= nil and toastIcons[kind] ~= nil
    toastBadge.Visible = hasIcon
    for k, icRoot in pairs(toastIcons) do icRoot.Visible = (k == kind) end
    if hasIcon then
        toast.Size = UDim2.fromOffset(math.max(120, tw + 58), 38)
        toastText.Position = UDim2.fromOffset(40, 0)
        toastText.Size = UDim2.new(1, -50, 1, 0)
        toastText.TextXAlignment = Enum.TextXAlignment.Left
    else
        toast.Size = UDim2.fromOffset(math.max(120, tw + 36), 38)
        toastText.Position = UDim2.fromOffset(10, 0)
        toastText.Size = UDim2.new(1, -20, 1, 0)
        toastText.TextXAlignment = Enum.TextXAlignment.Center
    end
    tween(toast, 0.45, { Position = UDim2.new(0.5, 0, 1, -22) }, Enum.EasingStyle.Back)
    task.delay(2.4, function()
        if my == toastToken then tween(toast, 0.3, { Position = UDim2.new(0.5, 0, 1, 70) }) end
    end)
end

--// painel (shell) -----------------------------------------------------------
local sw, sh = screen().X, screen().Y
local W, H = math.clamp(sw - 30, 320, 430), math.clamp(sh - 30, 230, 285)

local shell = create("CanvasGroup", {
    Name = "Shell", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(W, H),
    Position = UDim2.fromOffset(sw / 2, sh / 2), BackgroundTransparency = 1, GroupTransparency = 1, Visible = false,
}, gui)
local shellScale = create("UIScale", { Scale = 0.85 }, shell)

local panel = create("Frame", {
    Size = UDim2.new(1, -8, 1, -8), Position = UDim2.fromOffset(4, 4), BackgroundColor3 = THEME.white,
}, shell)
round(panel, 16)
table.insert(bgGrads, create("UIGradient", {
    Color = ColorSequence.new(themes[currentThemeName].p1, themes[currentThemeName].p2), Rotation = 60,
}, panel))
local panelStroke = stroke(panel, THEME.white, 2)
accent(panelStroke, 0, true)
TweenService:Create(
    panelStroke, TweenInfo.new(2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Transparency = 0.5 }
):Play()

--// barra superior -----------------------------------------------------------
local top = create("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1 }, panel)

local logo = create("Frame", {
    Size = UDim2.fromOffset(26, 26), Position = UDim2.fromOffset(12, 9), BackgroundColor3 = THEME.white,
}, top)
round(logo, 8)
accent(logo, 45, true)
table.insert(onIcons, makeIcon(logo, "ai", 20, THEME.on))

local title = text(top, {
    Text = "MONTE", Font = Enum.Font.GothamBlack, TextSize = 15, TextColor3 = THEME.white,
    Position = UDim2.fromOffset(46, 6),
    Size = UDim2.fromOffset(game:GetService("TextService"):GetTextSize("MONTE", 15, Enum.Font.GothamBlack, Vector2.new(400, 18)).X + 2, 18),
})
accent(title, 0, false, "split")
text(top, {
    Text = "premium  ·  v1.0", TextSize = 10, TextColor3 = THEME.sub,
    Position = UDim2.fromOffset(46, 24), Size = UDim2.fromOffset(150, 12),
})

local function topButton(kind, xOffset)
    local b = create("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, xOffset, 0.5, 0), Size = UDim2.fromOffset(28, 28),
        BackgroundColor3 = THEME.card, AutoButtonColor = false, Text = "", BorderSizePixel = 0,
    }, top)
    round(b, 9)
    stroke(b, THEME.stroke, 1, 0.35)
    makeIcon(b, kind, kind == "minus" and 14 or 12, THEME.text)
    return b
end
local btnMin = topButton("minus", -46)
local btnClose = topButton("x", -12)

local dragZone = create("Frame", {
    Size = UDim2.new(1, -92, 1, 0), BackgroundTransparency = 1, Active = true,
}, top)

create("Frame", {
    Size = UDim2.new(1, -24, 0, 1), Position = UDim2.fromOffset(12, 44), BackgroundColor3 = THEME.stroke,
    BackgroundTransparency = 0.5, BorderSizePixel = 0,
}, panel)

--// corpo: sidebar + páginas -------------------------------------------------
local sidebar = create("ScrollingFrame", {
    Size = UDim2.new(0, 92, 1, -64), Position = UDim2.fromOffset(10, 54), BackgroundTransparency = 1,
    BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, panel)
create("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, sidebar)

local body = create("Frame", {
    Size = UDim2.new(1, -122, 1, -64), Position = UDim2.fromOffset(112, 54), BackgroundTransparency = 1,
}, panel)

local tabs, pages = {}, {}

local function newPage(parent)
    local p = create("ScrollingFrame", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
        ScrollBarImageColor3 = THEME.stroke, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
    }, parent or body)
    create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, p)
    create("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 8) }, p)
    return p
end

local currentTab = 1
local function selectTab(i)
    currentTab = i
    for idx, t in ipairs(tabs) do
        local on = idx == i
        tween(t.pill, 0.25, { BackgroundTransparency = on and 0 or 1 })
        tween(t.label, 0.25, { TextColor3 = on and THEME.on or THEME.sub })
        t.ic.tween(on and THEME.on or THEME.sub, 0.25)
        pages[idx].Visible = on
    end
end
table.insert(onRefreshers, function() selectTab(currentTab) end)

local function addTab(name, iconKind)
    local i = #tabs + 1
    local btn = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = THEME.card, AutoButtonColor = false, Text = "",
        BorderSizePixel = 0, LayoutOrder = i,
    }, sidebar)
    round(btn, 10)
    local pill = create("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = THEME.white, BackgroundTransparency = 1, BorderSizePixel = 0,
    }, btn)
    round(pill, 10)
    accent(pill, 20, false)
    local ic = makeIcon(btn, iconKind, 16, THEME.sub, { pos = UDim2.new(0, 19, 0.5, 0) })
    local label = text(btn, {
        Size = UDim2.new(1, -38, 1, 0), Position = UDim2.fromOffset(35, 0), Text = name,
        Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = THEME.sub,
    })
    tabs[i] = { pill = pill, label = label, ic = ic }
    pages[i] = newPage()
    bind(btn.Activated, function() selectTab(i) end)
    return pages[i]
end

--// componentes --------------------------------------------------------------
local function card(page, height)
    local c = create("Frame", {
        Size = UDim2.new(1, -4, 0, height or 50), BackgroundColor3 = THEME.card, BorderSizePixel = 0,
    }, page)
    round(c, 12)
    stroke(c, THEME.stroke, 1, 0.55)
    return c
end

local function header(c, name, desc, rightPad)
    text(c, {
        Text = name, Font = Enum.Font.GothamBold, TextSize = 13, Position = UDim2.fromOffset(12, 8),
        Size = UDim2.new(1, -(rightPad or 24), 0, 16),
    })
    if desc then
        text(c, {
            Text = desc, TextSize = 10, TextColor3 = THEME.sub, Position = UDim2.fromOffset(12, 26),
            Size = UDim2.new(1, -(rightPad or 24), 0, 14),
        })
    end
end

local function toggle(page, name, desc, default, callback)
    local c = card(page, 50)
    header(c, name, desc, 70)
    local track = create("Frame", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(40, 22),
        BackgroundColor3 = THEME.track,
    }, c)
    round(track, 11)
    local fill = create("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = THEME.white, BackgroundTransparency = 1,
    }, track)
    round(fill, 11)
    accent(fill, 0, false)
    local knob = create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(16, 16),
        BackgroundColor3 = THEME.white, ZIndex = 2,
    }, track)
    round(knob, 8)

    local state = default and true or false
    local function render()
        tween(knob, 0.25, { Position = UDim2.new(0, state and 21 or 3, 0.5, 0) }, Enum.EasingStyle.Back)
        tween(fill, 0.25, { BackgroundTransparency = state and 0 or 1 })
    end
    render()

    local hit = create("TextButton", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 5,
    }, c)
    bind(hit.Activated, function()
        state = not state
        render()
        if callback then task.spawn(callback, state) end
    end)
end

local function button(page, name, desc, label, callback)
    local c = card(page, 50)
    header(c, name, desc, 96)
    local b = create("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(70, 28),
        BackgroundTransparency = 1, AutoButtonColor = false, Text = "", BorderSizePixel = 0,
    }, c)
    local bg = create("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = THEME.white, BorderSizePixel = 0,
    }, b)
    round(bg, 9)
    accent(bg, 30, false)
    table.insert(onTexts, text(b, {
        Size = UDim2.fromScale(1, 1), Text = label, Font = Enum.Font.GothamBold, TextSize = 11,
        TextColor3 = THEME.on, TextXAlignment = Enum.TextXAlignment.Center,
    }))
    bind(b.Activated, function()
        tween(b, 0.08, { Size = UDim2.fromOffset(64, 25) }).Completed:Connect(function()
            tween(b, 0.25, { Size = UDim2.fromOffset(70, 28) }, Enum.EasingStyle.Back)
        end)
        if callback then task.spawn(callback) end
    end)
end

local function slider(page, name, min, max, default, callback, step)
    step = step or 1
    local dec = step >= 1 and 0 or (step >= 0.1 and 1 or 2)
    local function fmt(v) return string.format("%." .. dec .. "f", v) end
    local c = card(page, 58)
    header(c, name, nil, 70)
    local valueLabel = text(c, {
        Text = fmt(default), Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right,
        Position = UDim2.new(1, -62, 0, 8), Size = UDim2.fromOffset(50, 16),
    })
    local bar = create("Frame", {
        Position = UDim2.fromOffset(12, 40), Size = UDim2.new(1, -24, 0, 6), BackgroundColor3 = THEME.track,
        BorderSizePixel = 0,
    }, c)
    round(bar, 3)
    local fill = create("Frame", {
        Size = UDim2.fromScale((default - min) / (max - min), 1), BackgroundColor3 = THEME.white, BorderSizePixel = 0,
    }, bar)
    round(fill, 3)
    accent(fill, 0, false)
    local knob = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new((default - min) / (max - min), 0, 0.5, 0),
        Size = UDim2.fromOffset(14, 14), BackgroundColor3 = THEME.white, ZIndex = 2,
    }, bar)
    round(knob, 7)

    local hit = create("TextButton", {
        Position = UDim2.fromOffset(6, 28), Size = UDim2.new(1, -12, 0, 26), BackgroundTransparency = 1, Text = "",
        ZIndex = 5,
    }, c)

    local dragging, last = false, default
    local function setFromX(x)
        local a = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        local v = min + (max - min) * a
        v = math.clamp(math.floor(v / step + 0.5) * step, min, max)
        v = tonumber(fmt(v))
        a = (v - min) / (max - min)
        fill.Size = UDim2.fromScale(a, 1)
        knob.Position = UDim2.new(a, 0, 0.5, 0)
        valueLabel.Text = fmt(v)
        if v ~= last then
            last = v
            if callback then task.spawn(callback, v) end
        end
    end
    bind(hit.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            page.ScrollingEnabled = false
            tween(knob, 0.15, { Size = UDim2.fromOffset(18, 18) })
            setFromX(input.Position.X)
        end
    end)
    bind(UserInputService.InputChanged, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setFromX(input.Position.X)
        end
    end)
    bind(UserInputService.InputEnded, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            page.ScrollingEnabled = true
            tween(knob, 0.2, { Size = UDim2.fromOffset(14, 14) })
        end
    end)
end

--// card de ação premium (clique, sem liga/desliga) ---------------------------
-- glyph = nome do ícone (usado só no Início). Nas outras áreas passe nil: o card fica sem ícone.
local function actionCard(page, glyph, name, desc, callback, danger)
    local c = card(page, 54)
    local cardStroke = c:FindFirstChildOfClass("UIStroke")
    local press = create("UIScale", { Scale = 1 }, c)
    local clip = create("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, c)
    round(clip, 12)

    local glyphIcon
    local textX = 14
    if glyph then
        textX = 54
        -- selo com anel girando e ícone desenhado
        local badge = create("Frame", {
            Position = UDim2.fromOffset(12, 11), Size = UDim2.fromOffset(32, 32), BackgroundColor3 = THEME.white,
        }, clip)
        round(badge, 16)
        accent(badge, 45, true)
        local core = create("Frame", {
            Position = UDim2.fromOffset(2, 2), Size = UDim2.new(1, -4, 1, -4), BackgroundColor3 = THEME.bg,
        }, badge)
        round(core, 14)
        glyphIcon = makeIcon(core, glyph, 14, THEME.white, { tint = true })
    end

    text(clip, {
        Text = name, Font = Enum.Font.GothamBold, TextSize = 13, Position = UDim2.fromOffset(textX, 10),
        Size = UDim2.new(1, -(textX + 42), 0, 16),
    })
    text(clip, {
        Text = desc, TextSize = 10, TextColor3 = THEME.sub, Position = UDim2.fromOffset(textX, 28),
        Size = UDim2.new(1, -(textX + 42), 0, 14),
    })
    local chevron = makeIcon(clip, "chevron", 12, THEME.sub, { dir = "right", pos = UDim2.new(1, -24, 0.5, 0) }).root

    local hit = create("TextButton", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 5,
    }, clip)

    bind(hit.InputBegan, function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
        tween(press, 0.1, { Scale = 0.97 })
        -- ondulação (ripple) a partir do ponto do toque
        local r = create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(input.Position.X - clip.AbsolutePosition.X, input.Position.Y - clip.AbsolutePosition.Y),
            Size = UDim2.fromOffset(0, 0), BackgroundColor3 = THEME.text,
            BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 0,
        }, clip)
        create("UICorner", { CornerRadius = UDim.new(1, 0) }, r)
        local d = math.max(clip.AbsoluteSize.X, 60) * 2.4
        tween(r, 0.6, { Size = UDim2.fromOffset(d, d), BackgroundTransparency = 1 }).Completed:Connect(function()
            r:Destroy()
        end)
    end)
    bind(hit.InputEnded, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            tween(press, 0.25, { Scale = 1 }, Enum.EasingStyle.Back)
        end
    end)

    bind(hit.Activated, function()
        if glyphIcon then
            glyphIcon.root.Rotation = 0
            tween(glyphIcon.root, 0.55, { Rotation = 360 })
        end
        tween(cardStroke, 0.1, { Transparency = 0, Color = THEME.text }).Completed:Connect(function()
            tween(cardStroke, 0.5, { Transparency = 0.55, Color = THEME.stroke })
        end)
        tween(chevron, 0.12, { Position = UDim2.new(1, -18, 0.5, 0) }).Completed:Connect(function()
            tween(chevron, 0.3, { Position = UDim2.new(1, -24, 0.5, 0) }, Enum.EasingStyle.Back)
        end)
        task.delay(0.3, function()
            if callback then callback() end
        end)
    end)
end

local function destroyAll()
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    gui:Destroy()
end

--// confirmação premium para encerrar a interface ----------------------------
local confirming = false
local function askClose()
    if confirming then return end
    confirming = true
    local closing = false

    local dim = create("TextButton", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1,
        Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 100,
    }, gui)
    tween(dim, 0.25, { BackgroundTransparency = 0.45 })

    local dlg = create("CanvasGroup", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(290, 164),
        BackgroundTransparency = 1, GroupTransparency = 1, Active = true,
    }, dim)
    local dlgScale = create("UIScale", { Scale = 0.85 }, dlg)

    local box = create("Frame", {
        Size = UDim2.new(1, -8, 1, -8), Position = UDim2.fromOffset(4, 4), BackgroundColor3 = THEME.white,
    }, dlg)
    round(box, 16)
    table.insert(bgGrads, create("UIGradient", {
        Color = ColorSequence.new(themes[currentThemeName].p1, themes[currentThemeName].p2), Rotation = 60,
    }, box))
    accent(stroke(box, THEME.white, 2), 0, true)

    local badge = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 14), Size = UDim2.fromOffset(38, 38),
        BackgroundColor3 = THEME.white,
    }, box)
    round(badge, 19)
    accent(badge, 45, true)
    local core = create("Frame", {
        Position = UDim2.fromOffset(2, 2), Size = UDim2.new(1, -4, 1, -4), BackgroundColor3 = THEME.bg,
    }, badge)
    round(core, 17)
    local mark = text(core, {
        Size = UDim2.fromScale(1, 1), Text = "!", Font = Enum.Font.GothamBlack, TextSize = 20,
        TextColor3 = THEME.white, TextXAlignment = Enum.TextXAlignment.Center,
    })
    accent(mark, 45, false)

    local title = text(box, {
        Position = UDim2.fromOffset(0, 58), Size = UDim2.new(1, 0, 0, 20), Text = "Encerrar interface?", TextColor3 = THEME.white,
        Font = Enum.Font.GothamBlack, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Center,
    })
    accent(title, 0, false, "split")
    text(box, {
        Position = UDim2.fromOffset(12, 80), Size = UDim2.new(1, -24, 0, 28),
        Text = "O hub será fechado por completo.\nVocê poderá abrir de novo quando quiser.",
        TextSize = 10, TextColor3 = THEME.sub, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top,
        TextXAlignment = Enum.TextXAlignment.Center,
    })

    local function dlgButton(label, anchorX, primary)
        local b = create("TextButton", {
            AnchorPoint = Vector2.new(anchorX, 0), Position = UDim2.new(anchorX, anchorX == 0 and 16 or -16, 0, 114),
            Size = UDim2.new(0.5, -21, 0, 32), BackgroundColor3 = primary and THEME.white or THEME.card,
            AutoButtonColor = false, Text = "", BorderSizePixel = 0,
        }, box)
        round(b, 10)
        if primary then
            accent(b, 20, false)
        else
            stroke(b, THEME.stroke, 1, 0.3)
        end
        text(b, {
            Size = UDim2.fromScale(1, 1), Text = label, Font = Enum.Font.GothamBold, TextSize = 12,
            TextColor3 = primary and THEME.on or THEME.text, TextXAlignment = Enum.TextXAlignment.Center,
        })
        local sc = create("UIScale", { Scale = 1 }, b)
        bind(b.InputBegan, function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                tween(sc, 0.08, { Scale = 0.94 })
            end
        end)
        bind(b.InputEnded, function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                tween(sc, 0.2, { Scale = 1 }, Enum.EasingStyle.Back)
            end
        end)
        return b
    end
    local cancelBtn = dlgButton("Cancelar", 0, false)
    local okBtn = dlgButton("Encerrar", 1, true)

    local function closeDlg(after)
        if closing then return end
        closing = true
        tween(dlgScale, 0.2, { Scale = 0.85 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        tween(dlg, 0.2, { GroupTransparency = 1 })
        tween(dim, 0.2, { BackgroundTransparency = 1 }).Completed:Connect(function()
            dim:Destroy()
            confirming = false
            if after then after() end
        end)
    end
    bind(cancelBtn.Activated, function() closeDlg() end)
    bind(dim.Activated, function() closeDlg() end)
    bind(okBtn.Activated, function() closeDlg(destroyAll) end)

    tween(dlgScale, 0.4, { Scale = 1 }, Enum.EasingStyle.Back)
    tween(dlg, 0.25, { GroupTransparency = 0 })
end


--// aba: INÍCIO (perfil + tema + posição + encerrar) --------------------------
local icon -- ícone flutuante (criado mais abaixo)

local home = addTab("Início", "home")

local function sectionHeader(page, title)
    local w = game:GetService("TextService"):GetTextSize(title, 10, Enum.Font.GothamBold, Vector2.new(400, 18)).X
    local h = create("Frame", { Size = UDim2.new(1, -4, 0, 18), BackgroundTransparency = 1 }, page)
    local bar = create("Frame", {
        Position = UDim2.fromOffset(0, 3), Size = UDim2.fromOffset(3, 12), BackgroundColor3 = THEME.white,
        BorderSizePixel = 0,
    }, h)
    round(bar, 2)
    accent(bar, 90, false)
    text(h, {
        Text = title, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = THEME.sub,
        Position = UDim2.fromOffset(10, 0), Size = UDim2.fromOffset(w + 4, 18),
    })
    create("Frame", {
        Position = UDim2.fromOffset(10 + w + 12, 9), Size = UDim2.new(1, -(10 + w + 12), 0, 1),
        BackgroundColor3 = THEME.stroke, BackgroundTransparency = 0.5, BorderSizePixel = 0,
    }, h)
end

local function themeCard(page)
    local names = { "Celeste", "Marinho", "Neon", "Choque", "Ouro", "Vinho", "Bege", "Militar", "All Black" }
    local c = card(page, 204)
    header(c, "Cores", "Escolha a cor da interface", 24)
    local holder = create("Frame", {
        Position = UDim2.fromOffset(10, 46), Size = UDim2.new(1, -20, 0, 148), BackgroundTransparency = 1,
    }, c)
    create("UIGridLayout", {
        CellSize = UDim2.new(1 / 3, -6, 0, 44), CellPadding = UDim2.fromOffset(8, 8),
        SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center,
    }, holder)
    local rings, swScales = {}, {}
    local function paintRing(r, on)
        tween(r, 0.25, {
            Color = on and THEME.text or THEME.stroke, Transparency = on and 0 or 0.45, Thickness = on and 2.5 or 1,
        })
    end
    for i, name in ipairs(names) do
        local pal = themes[name]
        local cell = create("TextButton", {
            BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = i,
        }, holder)
        local sample = create("Frame", {
            Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = pal.swatch or pal.acc[1], BorderSizePixel = 0,
        }, cell)
        round(sample, 8)
        swScales[name] = create("UIScale", { Scale = 1 }, sample)
        local on = name == currentThemeName
        rings[name] = stroke(sample, on and THEME.text or THEME.stroke, on and 2.5 or 1, on and 0 or 0.45)
        text(cell, {
            Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 0, 12), Text = name, TextSize = 9,
            Font = Enum.Font.GothamMedium, TextColor3 = THEME.sub, TextXAlignment = Enum.TextXAlignment.Center,
        })
        bind(cell.Activated, function()
            if name == currentThemeName or themeBusy then return end
            applyTheme(name)
            swScales[name].Scale = 0.86
            tween(swScales[name], 0.4, { Scale = 1 }, Enum.EasingStyle.Back)
            for n, r in pairs(rings) do paintRing(r, n == name) end
            notify("Tema " .. name .. " aplicado", "check")
        end)
    end
end

do
    local c = card(home, 76)
    local avatar = create("ImageLabel", {
        Position = UDim2.fromOffset(12, 15), Size = UDim2.fromOffset(46, 46), BackgroundColor3 = THEME.track,
        BorderSizePixel = 0, Image = "",
    }, c)
    round(avatar, 23)
    accent(stroke(avatar, THEME.white, 2), 0, true)
    task.spawn(function()
        local ok, img = pcall(function()
            return Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
        end)
        if ok and avatar.Parent then avatar.Image = img end
    end)
    text(c, {
        Text = "Olá, " .. lp.DisplayName, Font = Enum.Font.GothamBold, TextSize = 14,
        Position = UDim2.fromOffset(68, 16), Size = UDim2.new(1, -78, 0, 18),
    })
    text(c, {
        Text = "Bem-vindo de volta", TextSize = 11, TextColor3 = THEME.sub,
        Position = UDim2.fromOffset(68, 35), Size = UDim2.new(1, -78, 0, 14),
    })
    local dot = create("Frame", {
        Position = UDim2.fromOffset(69, 55), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = THEME.white,
    }, c)
    round(dot, 4)
    accent(dot, 0, false)
    tween(dot, 1.1, { BackgroundTransparency = 0.7 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
    local pulse = TweenService:Create(dot, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { BackgroundTransparency = 0.7 })
    pulse:Play()
    accent(text(c, {
        Text = "Online", TextSize = 10, Font = Enum.Font.GothamMedium, TextColor3 = THEME.white,
        Position = UDim2.fromOffset(83, 53), Size = UDim2.fromOffset(60, 12),
    }), 0, false)
end


sectionHeader(home, "TEMA")
themeCard(home)

sectionHeader(home, "POSIÇÃO")
actionCard(home, "target", "Reorganizar", "Volta o painel para o centro", function()
    local s = screen()
    tween(shell, 0.45, { Position = UDim2.fromOffset(s.X / 2, s.Y / 2) }, Enum.EasingStyle.Back)
    notify("Painel centralizado", "check")
end)

sectionHeader(home, "ENCERRAR")
actionCard(home, "x", "Fechar interface", "Remove o hub por completo", askClose, true)

--// aba: GAMEPLAY -------------------------------------------------------------
local function createSubTabs(tabName, iconKind)
    local tabPage = addTab(tabName, iconKind)
    tabPage:Destroy()
    local root = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false }, body)
    pages[#pages] = root

    -- barra horizontal de áreas (arraste para o lado)
    local subBar = create("ScrollingFrame", {
        Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0,
        ScrollingDirection = Enum.ScrollingDirection.X, CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.X,
    }, root)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }, subBar)
    local subArea = create("Frame", {
        Size = UDim2.new(1, 0, 1, -34), Position = UDim2.fromOffset(0, 34), BackgroundTransparency = 1,
    }, root)

    local subs = {}
    local currentSub = 1
    local function selectSub(i)
        currentSub = i
        for idx, sdata in ipairs(subs) do
            local on = idx == i
            tween(sdata.pill, 0.25, { BackgroundTransparency = on and 0 or 1 })
            tween(sdata.label, 0.25, { TextColor3 = on and THEME.on or THEME.sub })
            sdata.page.Visible = on
        end
    end
    table.insert(onRefreshers, function() selectSub(currentSub) end)

    local function makeSub(name)
        local i = #subs + 1
        local w = game:GetService("TextService"):GetTextSize(name, 11, Enum.Font.GothamBold, Vector2.new(1000, 26)).X + 26
        local chip = create("TextButton", {
            Size = UDim2.fromOffset(w, 26), BackgroundColor3 = THEME.card, AutoButtonColor = false, Text = "",
            BorderSizePixel = 0, LayoutOrder = i,
        }, subBar)
        round(chip, 13)
        local pill = create("Frame", {
            Size = UDim2.fromScale(1, 1), BackgroundColor3 = THEME.white, BackgroundTransparency = 1, BorderSizePixel = 0,
        }, chip)
        round(pill, 13)
        accent(pill, 20, false)
        local label = text(chip, {
            Size = UDim2.fromScale(1, 1), Text = name, Font = Enum.Font.GothamBold, TextSize = 11,
            TextColor3 = THEME.sub, TextXAlignment = Enum.TextXAlignment.Center,
        })
        local page = newPage(subArea)
        subs[i] = { pill = pill, label = label, page = page }
        bind(chip.Activated, function() selectSub(i) end)
        return page
    end

    return makeSub, function() selectSub(1) end
end

local makeSub, finishGameplay = createSubTabs("GamePlay", "gamepad")

-- MAPA DE NAVEGAÇÃO DO HUB
-- GamePlay: RL & GL, Honeycomb, Night Brawl, Pentathlon, Musical Chaira,
--           Hide & Seek, Jump Rope, Tug Of War, Glass, Escape.
-- Combat: Battle, Gun, Hitbox | Detective: Main, ESP
-- Guard: Main, Kitchen | ESP: Main

--// menu de jogadores (dropdown com avatares lado a lado) --------------------
local thumbCache = {}
local function getThumb(userId, cb)
    if thumbCache[userId] then cb(thumbCache[userId]) return end
    task.spawn(function()
        local ok, img = pcall(function()
            return Players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
        end)
        if ok and img then
            thumbCache[userId] = img
            cb(img)
        end
    end)
end

local function playerPicker(page, onSelect, playerFilter, pickerTitle)
    local box = card(page, 50)
    box.ClipsDescendants = true

    local mini = create("ImageLabel", {
        Position = UDim2.fromOffset(12, 9), Size = UDim2.fromOffset(32, 32), BackgroundColor3 = THEME.track,
        BorderSizePixel = 0, Image = "",
    }, box)
    round(mini, 16)
    local miniIcon = makeIcon(mini, "user", 16, THEME.sub).root
    local nameLabel = text(box, {
        Text = pickerTitle or "Jogador", Font = Enum.Font.GothamBold, TextSize = 13, Position = UDim2.fromOffset(54, 8),
        Size = UDim2.new(1, -96, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd,
    })
    local descLabel = text(box, {
        Text = "Toque para escolher", TextSize = 10, TextColor3 = THEME.sub, Position = UDim2.fromOffset(54, 26),
        Size = UDim2.new(1, -96, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd,
    })
    local chevron = makeIcon(box, "chevron", 12, THEME.sub, { pos = UDim2.new(1, -22, 0, 25) }).root

    local listHolder = create("Frame", {
        Position = UDim2.fromOffset(6, 58), Size = UDim2.new(1, -12, 0, 0), BackgroundTransparency = 1,
    }, box)
    local grid = create("UIGridLayout", {
        CellSize = UDim2.fromOffset(36, 50), CellPadding = UDim2.fromOffset(4, 4),
        HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder,
    }, listHolder)
    local emptyLabel = text(box, {
        Position = UDim2.fromOffset(0, 60), Size = UDim2.new(1, 0, 0, 24), Text = playerFilter and "Nenhum jogador ferido no servidor" or "Nenhum outro jogador no servidor",
        TextSize = 10, TextColor3 = THEME.sub, TextXAlignment = Enum.TextXAlignment.Center, Visible = false,
    })

    local open, selected, cells = false, nil, {}

    local function targetHeight()
        if not open then return 50 end
        local h = (#listHolder:GetChildren() > 1) and grid.AbsoluteContentSize.Y or 26
        if next(cells) == nil then h = 26 end
        return 50 + 10 + h + 8
    end
    local function applySize()
        listHolder.Size = UDim2.new(1, -12, 0, grid.AbsoluteContentSize.Y)
        tween(box, 0.3, { Size = UDim2.new(1, -4, 0, targetHeight()) })
    end
    bind(grid:GetPropertyChangedSignal("AbsoluteContentSize"), applySize)

    local function setOpen(v)
        open = v
        tween(chevron, 0.25, { Rotation = v and 180 or 0 })
        applySize()
    end

    local function setSelected(plr)
        selected = plr
        for p, cdata in pairs(cells) do
            tween(cdata.ring, 0.2, { Transparency = (p == plr) and 0 or 1 })
        end
        if plr then
            nameLabel.Text = plr.DisplayName
            descLabel.Text = "@" .. plr.Name
            miniIcon.Visible = false
            getThumb(plr.UserId, function(img)
                if selected == plr and mini.Parent then mini.Image = img end
            end)
        else
            nameLabel.Text = pickerTitle or "Jogador"
            descLabel.Text = "Toque para escolher"
            mini.Image = ""
            miniIcon.Visible = true
        end
        if onSelect then task.spawn(onSelect, plr) end
    end

    local function makeCell(plr, order)
        local cell = create("TextButton", {
            BackgroundTransparency = 1, Text = "", LayoutOrder = order, AutoButtonColor = false,
        }, listHolder)
        local av = create("ImageLabel", {
            Position = UDim2.new(0.5, -17, 0, 3), Size = UDim2.fromOffset(34, 34), BackgroundColor3 = THEME.track,
            BorderSizePixel = 0, Image = "",
        }, cell)
        round(av, 17)
        local ring = stroke(av, THEME.white, 2, plr == selected and 0 or 1)
        accent(ring, 0, false)
        text(cell, {
            Position = UDim2.fromOffset(0, 39), Size = UDim2.new(1, 0, 0, 11), Text = plr.DisplayName, TextSize = 8,
            Font = Enum.Font.GothamMedium, TextColor3 = THEME.sub, TextXAlignment = Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd,
        })
        getThumb(plr.UserId, function(img)
            if av.Parent then av.Image = img end
        end)
        cells[plr] = { ring = ring }
        bind(cell.Activated, function()
            if selected == plr then setSelected(nil) else setSelected(plr) end
            setOpen(false)
        end)
    end

    local function rebuild()
        for _, ch in ipairs(listHolder:GetChildren()) do
            if ch:IsA("TextButton") then ch:Destroy() end
        end
        cells = {}
        local list = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= lp and plr.Parent == Players and (not playerFilter or playerFilter(plr)) then table.insert(list, plr) end
        end
        table.sort(list, function(x, y) return x.DisplayName:lower() < y.DisplayName:lower() end)
        for i, plr in ipairs(list) do makeCell(plr, i) end
        emptyLabel.Visible = (#list == 0) and open
        if selected and (selected.Parent ~= Players or (playerFilter and not playerFilter(selected))) then setSelected(nil) end
        applySize()
    end

    local header = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 50), BackgroundTransparency = 1, Text = "", ZIndex = 5,
    }, box)
    bind(header.Activated, function()
        setOpen(not open)
        emptyLabel.Visible = open and next(cells) == nil
    end)

    local function watchPlayerFilter(plr)
        if playerFilter then
            bind(plr:GetAttributeChangedSignal("RLGL_HitTracker"), function()
                task.delay(0.1, rebuild)
            end)
        end
    end
    for _, plr in ipairs(Players:GetPlayers()) do watchPlayerFilter(plr) end
    bind(Players.PlayerAdded, function(plr)
        watchPlayerFilter(plr)
        task.delay(0.3, rebuild)
    end)
    bind(Players.PlayerRemoving, function(plr)
        if plr == selected then setSelected(nil) end
        task.delay(0.3, rebuild)
    end)
    rebuild()
end

--// menu de cores (dropdown de cores fortes e quentes) ----------------------
-- Paleta ampliada: cores bem separadas entre si para evitar categorias visualmente iguais.
local WARM_COLORS = {
    { "Vermelho",       Color3.fromRGB(255, 35, 55) },
    { "Escarlate",      Color3.fromRGB(190, 20, 45) },
    { "Laranja",        Color3.fromRGB(255, 120, 20) },
    { "Dourado",        Color3.fromRGB(230, 180, 35) },
    { "Amarelo",        Color3.fromRGB(255, 235, 45) },
    { "Lima",           Color3.fromRGB(170, 230, 35) },
    { "Verde",          Color3.fromRGB(35, 200, 85) },
    { "Esmeralda",      Color3.fromRGB(0, 145, 105) },
    { "Turquesa",       Color3.fromRGB(20, 205, 185) },
    { "Ciano",          Color3.fromRGB(20, 210, 245) },
    { "Azul céu",       Color3.fromRGB(55, 160, 255) },
    { "Azul",           Color3.fromRGB(35, 95, 230) },
    { "Azul royal",     Color3.fromRGB(65, 55, 190) },
    { "Índigo",         Color3.fromRGB(85, 45, 155) },
    { "Violeta",        Color3.fromRGB(145, 65, 220) },
    { "Roxo",           Color3.fromRGB(105, 35, 155) },
    { "Lavanda",        Color3.fromRGB(185, 145, 245) },
    { "Magenta",        Color3.fromRGB(220, 35, 190) },
    { "Pink",           Color3.fromRGB(255, 65, 155) },
    { "Rosa",           Color3.fromRGB(255, 145, 190) },
    { "Coral",          Color3.fromRGB(255, 105, 95) },
    { "Vinho",          Color3.fromRGB(125, 25, 65) },
    { "Marrom",         Color3.fromRGB(135, 80, 45) },
    { "Bronze",         Color3.fromRGB(175, 115, 55) },
    { "Areia",          Color3.fromRGB(215, 185, 135) },
    { "Cinza",          Color3.fromRGB(135, 145, 155) },
    { "Prata",          Color3.fromRGB(195, 205, 215) },
    { "Branco",         Color3.fromRGB(245, 245, 245) },
    { "Preto",          Color3.fromRGB(28, 30, 35) },
    { "Verde neon",     Color3.fromRGB(80, 255, 65) },
}

local function colorHex(c)
    return string.format("#%02X%02X%02X", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
end

local function colorPicker(page, title, onSelect, defaultColor)
    local box = card(page, 50)
    box.ClipsDescendants = true

    local mini = create("Frame", {
        Position = UDim2.fromOffset(12, 9), Size = UDim2.fromOffset(32, 32), BackgroundColor3 = THEME.track,
        BorderSizePixel = 0,
    }, box)
    round(mini, 16)
    local miniIcon = makeIcon(mini, "palette", 18, THEME.sub).root
    local nameLabel = text(box, {
        Text = title, Font = Enum.Font.GothamBold, TextSize = 13, Position = UDim2.fromOffset(54, 8),
        Size = UDim2.new(1, -96, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd,
    })
    local descLabel = text(box, {
        Text = "Toque para escolher", TextSize = 10, TextColor3 = THEME.sub, Position = UDim2.fromOffset(54, 26),
        Size = UDim2.new(1, -96, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd,
    })
    local chevron = makeIcon(box, "chevron", 12, THEME.sub, { pos = UDim2.new(1, -22, 0, 25) }).root

    local listHolder = create("Frame", {
        Position = UDim2.fromOffset(6, 58), Size = UDim2.new(1, -12, 0, 0), BackgroundTransparency = 1,
    }, box)
    local grid = create("UIGridLayout", {
        CellSize = UDim2.fromOffset(36, 50), CellPadding = UDim2.fromOffset(4, 4),
        HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder,
    }, listHolder)

    local open, selected, rings = false, nil, {}
    if defaultColor then
        mini.BackgroundColor3 = defaultColor
        miniIcon.Visible = false
        descLabel.Text = colorHex(defaultColor)
    end

    local function applySize()
        listHolder.Size = UDim2.new(1, -12, 0, grid.AbsoluteContentSize.Y)
        local h = open and (50 + 10 + grid.AbsoluteContentSize.Y + 8) or 50
        tween(box, 0.3, { Size = UDim2.new(1, -4, 0, h) })
    end
    bind(grid:GetPropertyChangedSignal("AbsoluteContentSize"), applySize)

    local function setOpen(v)
        open = v
        tween(chevron, 0.25, { Rotation = v and 180 or 0 })
        applySize()
    end

    local function setSelected(i)
        selected = i
        for k, ring in pairs(rings) do tween(ring, 0.2, { Transparency = (k == i) and 0 or 1 }) end
        if i then
            local entry = WARM_COLORS[i]
            tween(mini, 0.25, { BackgroundColor3 = entry[2] })
            miniIcon.Visible = false
            nameLabel.Text = title
            descLabel.Text = colorHex(entry[2])
        else
            tween(mini, 0.25, { BackgroundColor3 = THEME.track })
            miniIcon.Visible = true
            nameLabel.Text = title
            descLabel.Text = "Toque para escolher"
        end
        if onSelect then
            task.spawn(onSelect, i and WARM_COLORS[i][2] or nil, i and WARM_COLORS[i][1] or nil)
        end
    end

    for i, entry in ipairs(WARM_COLORS) do
        local cell = create("TextButton", {
            BackgroundTransparency = 1, Text = "", LayoutOrder = i, AutoButtonColor = false,
        }, listHolder)
        local sw = create("Frame", {
            Position = UDim2.new(0.5, -17, 0, 3), Size = UDim2.fromOffset(34, 34), BackgroundColor3 = entry[2],
            BorderSizePixel = 0,
        }, cell)
        round(sw, 17)
        rings[i] = stroke(sw, THEME.text, 2, 1)
        text(cell, {
            Position = UDim2.fromOffset(0, 39), Size = UDim2.new(1, 0, 0, 11), Text = entry[1], TextSize = 8,
            Font = Enum.Font.GothamMedium, TextColor3 = THEME.sub, TextXAlignment = Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd,
        })
        bind(cell.Activated, function()
            if selected == i then setSelected(nil) else setSelected(i) end
            setOpen(false)
        end)
    end

    local header = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 50), BackgroundTransparency = 1, Text = "", ZIndex = 5,
    }, box)
    bind(header.Activated, function() setOpen(not open) end)
end


--// Gameplay: dependências compartilhadas extraídas de Squade_mobile
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = lp

local function getMyParts()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    return hum, root
end

local SafeTP = nil
local function getSafeTP()
    if SafeTP and SafeTP.Parent then return SafeTP end
    local r = ReplicatedStorage:FindFirstChild("Remotes")
    SafeTP = r and r:FindFirstChild("SafeTP")
    return SafeTP
end

local function safeTeleport(cf)
    local _, root = getMyParts()
    if not root then return end
    task.spawn(function()
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        local remote = getSafeTP()
        if remote and firesignal then
            pcall(firesignal, remote.OnClientEvent, cf)
            task.wait(0.2)
            if root.Parent and (root.Position - cf.Position).Magnitude > 10 then
                root.AssemblyLinearVelocity = Vector3.zero
                root.CFrame = cf
            end
        else
            root.CFrame = cf
        end
    end)
end

local function getIsland()
    local data = Workspace:FindFirstChild("Data")
    local ff = data and data:FindFirstChild("FinalFightTP")
    return ff and ff:FindFirstChild("DetectiveTp")
end

-- Adapta os controles de Squade_mobile aos componentes nativos do Monte Hub.
local gameplayPages = {}
local gameplayPageIndex = 0
local GameplayAdapter = {}
function GameplayAdapter:CreateSubTab(config)
    gameplayPageIndex += 1
    local page = gameplayPages[gameplayPageIndex]
    local adapter = { _page = page, _title = config.Title }
    function adapter:Toggle(cfg)
        toggle(self._page, cfg.Title, nil, cfg.Default, cfg.Callback)
    end
    function adapter:Button(cfg)
        actionCard(self._page, nil, cfg.Title, cfg.Description or "Toque para executar", cfg.Callback)
    end
    function adapter:Slider(cfg)
        slider(self._page, cfg.Title, cfg.Min, cfg.Max, cfg.Default, cfg.Callback, cfg.Float or 0.1)
    end
    function adapter:Section(title)
        -- Os separadores do hub original não alteram a ordem dos controles.
    end
    return adapter
end

-- GAMEPLAY / RL & GL: Auto Play + seleção dinâmica somente de jogadores feridos.
local area1 = makeSub("RL & GL")
gameplayPages[1] = makeSub("Honeycomb")
gameplayPages[2] = makeSub("Night Brawl")
gameplayPages[3] = makeSub("Pentathlon")
gameplayPages[4] = makeSub("Musical Chaira")
gameplayPages[5] = makeSub("Hide & Seek")
gameplayPages[6] = makeSub("Jump Rope")
gameplayPages[7] = makeSub("Tug Of War")
gameplayPages[8] = makeSub("Glass")
gameplayPages[9] = makeSub("Escape")

local NORMAL_SPEED = 16
local function getFinishLine()
    local map = Workspace:FindFirstChild("Map")
    local rlgl = map and map:FindFirstChild("RedLightGreenLight")
    local innerMap = rlgl and rlgl:FindFirstChild("Map")
    return innerMap and innerMap:FindFirstChild("FinishLine")
end

local autoPlayEnabled = false
local autoPlayConnection = nil
toggle(area1, "Auto Play", "Automatiza o avanço no Red Light / Green Light", false, function(state)
    autoPlayEnabled = state
    if autoPlayConnection then autoPlayConnection:Disconnect() autoPlayConnection = nil end
    if not state then
        local hum, root = getMyParts()
        if hum and root then
            hum.WalkSpeed = NORMAL_SPEED
            hum:MoveTo(root.Position)
        end
        return
    end
    local finishLine = getFinishLine()
    if not finishLine then
        notify("Linha de chegada não encontrada")
        return
    end
    local finishPos = finishLine:GetPivot().Position
    autoPlayConnection = RunService.Heartbeat:Connect(function()
        if not autoPlayEnabled then return end
        local hum, root = getMyParts()
        if not (hum and root) then return end
        if Workspace:GetAttribute("RLGL_RedLight") then
            if hum.WalkSpeed ~= 0 then
                hum.WalkSpeed = 0
                hum:MoveTo(root.Position)
            end
        else
            if hum.WalkSpeed ~= NORMAL_SPEED then hum.WalkSpeed = NORMAL_SPEED end
            hum:MoveTo(finishPos)
        end
    end)
end)

local selectedInjured = nil
playerPicker(area1, function(plr)
    selectedInjured = plr
    notify(plr and ("Ferido selecionado: " .. plr.DisplayName) or "Seleção limpa")
end, function(plr)
    local hit = plr:GetAttribute("RLGL_HitTracker")
    return hit ~= nil and hit >= 1 and hit <= 2
end, "Injured Players")
actionCard(area1, nil, "Teleport To Player", "Selecione um jogador ferido acima", function()
    local targetRoot = selectedInjured and selectedInjured.Character and selectedInjured.Character:FindFirstChild("HumanoidRootPart")
    if not targetRoot then
        notify("Selecione um jogador ferido válido")
        return
    end
    safeTeleport(targetRoot.CFrame * CFrame.new(0, 0, 3))
end)

-- Adaptador sequencial: Honeycomb até Escape recebem os blocos originais abaixo.

do
    local GameplayHoneycomb = GameplayAdapter:CreateSubTab({ Title = "Honeycomb", Icon = "hexagon", Default = false })

    GameplayHoneycomb:Button({
        Title = "Auto Win Honeycomb",
        Callback = function()
            task.spawn(function()
                if not LocalPlayer:GetAttribute("HONEYCOMB_START_CUTTING") then
                    LocalPlayer:GetAttributeChangedSignal("HONEYCOMB_START_CUTTING"):Wait()
                end
                local honeycombGui = LocalPlayer.PlayerGui:FindFirstChild("Honeycomb")
                if not honeycombGui then return end
                local shapeValue = honeycombGui:FindFirstChild("Shape")
                local connection = honeycombGui:FindFirstChild("Connection")
                if shapeValue and connection then
                    local shapeModel = shapeValue.Value
                    local path = shapeModel and shapeModel:FindFirstChild("Path")
                    if path then
                        local allParts = {}
                        for _, part in ipairs(path:GetChildren()) do
                            if not part:GetAttribute("Completed") then
                                part.Transparency = 0
                                table.insert(allParts, part)
                            end
                        end
                        for i = 1, #allParts, 10 do
                            pcall(function()
                                connection:FireServer({ table.unpack(allParts, i, math.min(i + 9, #allParts)) })
                            end)
                            task.wait(0.05)
                        end
                    end
                end
            end)
        end
    })
end

do
    local GameplayNightBrawl = GameplayAdapter:CreateSubTab({ Title = "Night Brawl", Icon = "swords", Default = false })

    local safeZoneEnabled = false
    local safeZoneOrigin = nil

    GameplayNightBrawl:Toggle({
        Title = "Safe Zone", Default = false,
        Callback = function(state)
            safeZoneEnabled = state
            local _, root = getMyParts()
            if state then
                local island = getIsland()
                if not (root and island) then return end
                safeZoneOrigin = root.CFrame
                safeTeleport(island.CFrame * CFrame.new(0, 3, 0))
                task.spawn(function()
                    task.wait(0.3)
                    if safeZoneEnabled and root.Parent then
                        root.AssemblyLinearVelocity = Vector3.zero
                        root.Anchored = true
                    end
                end)
            else
                if root then root.Anchored = false end
                if safeZoneOrigin then
                    safeTeleport(safeZoneOrigin)
                    safeZoneOrigin = nil
                end
            end
        end
    })

    local function aliveRoot(plr)
        if not plr.Team or plr.Team.Name ~= "Player" then return end
        local char = plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if hum and root and hum.Health > 0 then return root, hum.Health end
    end

    local function pickTarget()
        local best, bestHp = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                local root, hp = aliveRoot(plr)
                if root and hp < bestHp then
                    best, bestHp = plr, hp
                end
            end
        end
        return best
    end

    local function getSlap(hum)
        local char = hum.Parent
        local tool = char:FindFirstChild("Slap")
        if tool and tool:IsA("Tool") then return tool end
        local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
        tool = bp and bp:FindFirstChild("Slap")
        if tool and tool:IsA("Tool") then
            pcall(function() hum:EquipTool(tool) end)
            return tool
        end
    end

    local autoPunchEnabled = false
    local punchConn = nil
    local punchOrigin = nil
    local punchTarget = nil
    local lastTargetScan = 0
    local lastSlash = 0
    local lastJump = 0

    GameplayNightBrawl:Toggle({
        Title = "Auto Punch", Default = false,
        Callback = function(state)
            autoPunchEnabled = state
            if punchConn then punchConn:Disconnect() punchConn = nil end
            if not state then
                punchTarget = nil
                if punchOrigin then
                    safeTeleport(punchOrigin)
                    punchOrigin = nil
                end
                return
            end
            local hum, root = getMyParts()
            if not (hum and root) then return end
            punchOrigin = root.CFrame
            punchTarget = pickTarget()
            local targetRoot = punchTarget and aliveRoot(punchTarget)
            if targetRoot then
                safeTeleport(CFrame.lookAt((targetRoot.CFrame * CFrame.new(0, 0, 3)).Position, targetRoot.Position))
            end
            punchConn = RunService.Heartbeat:Connect(function(dt)
                if not autoPunchEnabled then return end
                local hum, root = getMyParts()
                if not (hum and root) then return end
                if root.Anchored then root.Anchored = false end
                local now = tick()
                local targetRoot = punchTarget and aliveRoot(punchTarget)
                if not targetRoot then
                    punchTarget = nil
                    if now - lastTargetScan >= 0.2 then
                        lastTargetScan = now
                        punchTarget = pickTarget()
                        if punchTarget then
                            targetRoot = aliveRoot(punchTarget)
                            lastJump = 0
                        end
                    end
                end
                if not targetRoot then return end
                local behind = (targetRoot.CFrame * CFrame.new(0, 0, 3)).Position
                local goal = CFrame.lookAt(behind, targetRoot.Position)
                local dist = (root.Position - behind).Magnitude
                if dist > 60 then
                    if now - lastJump >= 0.5 then
                        lastJump = now
                        safeTeleport(goal)
                    end
                else
                    root.AssemblyLinearVelocity = Vector3.zero
                    root.AssemblyAngularVelocity = Vector3.zero
                    root.CFrame = root.CFrame:Lerp(goal, math.min(dt * 12, 1))
                end
                if dist < 12 and now - lastSlash >= 0.15 then
                    lastSlash = now
                    local tool = getSlap(hum)
                    if tool then pcall(function() tool:Activate() end) end
                end
            end)
        end
    })

    GameplayNightBrawl:Section("Rebellion")

    GameplayNightBrawl:Button({
        Title = "Enter Frontman Room",
        Callback = function()
            task.spawn(function()
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local cf = CFrame.new(7946, 120, 3620)
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.AssemblyAngularVelocity = Vector3.zero
                local remote = getSafeTP()
                if remote and firesignal then
                    pcall(firesignal, remote.OnClientEvent, cf)
                    task.wait(0.3)
                    if hrp.Parent and (hrp.Position - cf.Position).Magnitude > 10 then
                        hrp.AssemblyLinearVelocity = Vector3.zero
                        hrp.AssemblyAngularVelocity = Vector3.zero
                        hrp.CFrame = cf
                    end
                else
                    hrp.CFrame = cf
                end
                task.wait(0.2)
                local nearestPrompt = nil
                local shortestDist = 10
                for _, obj in ipairs(Workspace:GetDescendants()) do
                    if obj:IsA("ProximityPrompt") then
                        local part = obj.Parent
                        if part and part:IsA("BasePart") then
                            local dist = (part.Position - hrp.Position).Magnitude
                            if dist < shortestDist then
                                shortestDist = dist
                                nearestPrompt = obj
                            end
                        end
                    end
                end
                if nearestPrompt then pcall(fireproximityprompt, nearestPrompt) end
            end)
        end
    })
end

do
    local GameplayPentathlon = GameplayAdapter:CreateSubTab({ Title = "Pentathlon", Icon = "target", Default = false })

    local sStr = 0.5
    local pentaAuto = false
    local pentaConns = {}
    local pentaHb = nil
    local lastPentaScan = 0
    local ddakjiFired = false
    local stoneFired = false
    local topWrapped = false
    local topThrown = false
    local jegiStarted = false
    local jegiHooked = false
    local gonggiHooked = false
    local pairsClicked = {}
    local ballCd = {}
    local gonggiCd = {}
    local memSeq = {}
    local memSeen = {}
    local memReplayed = false
    local memLastLit = 0

    local function pentaRemote(name)
        if typeof(name) ~= "string" then return nil end
        return ReplicatedStorage:FindFirstChild(name)
    end

    local function getTriggerFolder()
        local tf = LocalPlayer:FindFirstChild("TriggerFolder")
        return tf and tf.Value
    end

    local function isLit(o)
        local hl = o:FindFirstChildOfClass("Highlight")
        if hl and hl.Enabled then return true end
        local sb = o:FindFirstChildOfClass("SelectionBox")
        if sb and sb.Visible then return true end
        if o:GetAttribute("Active") then return true end
        return false
    end

    local function isYellow(o)
        local c = o.Color
        return c.R > 0.9 and c.G > 0.8 and c.B < 0.35
    end

    local function resetPenta()
        ddakjiFired = false
        stoneFired = false
        topWrapped = false
        topThrown = false
        jegiStarted = false
        jegiHooked = false
        gonggiHooked = false
        pairsClicked = {}
        ballCd = {}
        gonggiCd = {}
        memSeq = {}
        memSeen = {}
        memReplayed = false
        memLastLit = 0
    end

    local function waitForAttr(attr, timeout)
        if LocalPlayer:GetAttribute(attr) then return true end
        local done = false
        local conn = LocalPlayer:GetAttributeChangedSignal(attr):Connect(function()
            if LocalPlayer:GetAttribute(attr) then done = true end
        end)
        local t0 = tick()
        while not done and tick() - t0 < timeout do task.wait(0.1) end
        conn:Disconnect()
        return done
    end

    local function doDdakji()
        if not LocalPlayer:GetAttribute("PENTA_DDAKJI_THROW") then ddakjiFired = false return end
        if ddakjiFired then return end
        local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_DDAKJI_START"))
        local target = LocalPlayer:GetAttribute("PENTA_DDAKJI_TARGET")
        if r and target then
            ddakjiFired = true
            task.spawn(function()
                task.wait(0.25)
                pcall(r.FireServer, r, math.clamp(target, 0, 1))
            end)
        end
    end

    local function doStone()
        if not LocalPlayer:GetAttribute("PENTA_STONE_START") then stoneFired = false return end
        if stoneFired then return end
        local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_STONE_START"))
        if not r then return end
        stoneFired = true
        task.spawn(function()
            task.wait(1)
            local char = LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local ts = Workspace:FindFirstChild("TargetStone", true) or Workspace:FindFirstChild("Target", true)
            if root and ts and ts:IsA("BasePart") then
                root.AssemblyLinearVelocity = Vector3.zero
                root.CFrame = CFrame.lookAt(root.Position, ts.Position)
            end
            task.wait(0.2)
            pcall(r.FireServer, r, sStr)
        end)
    end

    local function doWrap()
        if not LocalPlayer:GetAttribute("PENTA_SPINNING_START") then topWrapped = false return end
        if topWrapped then return end
        local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_SPINNING_START"))
        if not r then return end
        topWrapped = true
        task.spawn(function()
            for i = 1, 12 do
                pcall(r.FireServer, r, "onCheckpointReached", i)
                task.wait(0.05)
            end
        end)
    end

    local function doTopThrow()
        local uuid = LocalPlayer:GetAttribute("PENTA_SPINNING_UUID")
        local target = LocalPlayer:GetAttribute("PENTA_SPINNING_TARGET")
        if not (uuid and target) then topThrown = false return end
        if topThrown then return end
        local r = pentaRemote(uuid)
        if not r then return end
        topThrown = true
        task.spawn(function()
            task.wait(0.25)
            pcall(r.FireServer, r, "throwSpinningTop", math.clamp(target, 0, 1))
        end)
    end

    local function hookJegi()
        local name = LocalPlayer:GetAttribute("PENTA_JEBI_START")
        if not name then jegiStarted = false jegiHooked = false return end
        if jegiHooked then return end
        local r = pentaRemote(name)
        if not r then return end
        jegiHooked = true
        pentaConns[#pentaConns + 1] = r.OnClientEvent:Connect(function(cmd)
            if cmd == "activateJebiStart" and not jegiStarted then
                jegiStarted = true
                pcall(r.FireServer, r, "StartJebi")
            end
        end)
    end

    local function hookGonggi()
        local name = LocalPlayer:GetAttribute("PENTA_GONGGI_START")
        if not name then gonggiHooked = false gonggiCd = {} return end
        if gonggiHooked then return end
        local r = pentaRemote(name)
        if not r then return end
        gonggiHooked = true
        pentaConns[#pentaConns + 1] = r.OnClientEvent:Connect(function(cmd)
            if cmd == "activateThrow" then pcall(r.FireServer, r, "ThrowPebbles") end
        end)
    end

    local function pentaScan(now)
        doDdakji()
        doStone()
        doWrap()
        doTopThrow()
        hookJegi()
        hookGonggi()
        local folder = getTriggerFolder()
        if folder then
            if LocalPlayer:GetAttribute("PENTA_PAIRS_START") and LocalPlayer:GetAttribute("PENTA_PAIRS_CONNECTED") then
                local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_PAIRS_START"))
                if r then
                    for _, o in ipairs(folder:GetDescendants()) do
                        if o:IsA("BasePart") and not pairsClicked[o] and isLit(o) then
                            pairsClicked[o] = true
                            pcall(r.FireServer, r, o.Name)
                            break
                        end
                    end
                end
            end
            if LocalPlayer:GetAttribute("PENTA_BALLS_START") then
                local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_BALLS_START"))
                if r then
                    for _, o in ipairs(folder:GetDescendants()) do
                        if o:IsA("BasePart") and (isLit(o) or isYellow(o)) and now - (ballCd[o] or 0) > 0.4 then
                            ballCd[o] = now
                            pcall(r.FireServer, r, o.Name)
                            break
                        end
                    end
                end
            end
            if LocalPlayer:GetAttribute("PENTA_MEMORY_START") then
                local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_MEMORY_START"))
                if r then
                    local lit = 0
                    for _, o in ipairs(folder:GetDescendants()) do
                        if o:IsA("BasePart") and isLit(o) then
                            lit += 1
                            if not memSeen[o] then
                                memSeen[o] = true
                                memSeq[#memSeq + 1] = o.Name
                            end
                        end
                    end
                    if lit > 0 then
                        memLastLit = now
                    elseif #memSeq > 0 and not memReplayed and now - memLastLit > 1 then
                        memReplayed = true
                        local seq = memSeq
                        task.spawn(function()
                            for i = 1, #seq do
                                pcall(r.FireServer, r, seq[i])
                                task.wait(0.25)
                            end
                        end)
                    end
                end
            end
            if LocalPlayer:GetAttribute("PENTA_GONGGI_START") then
                local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_GONGGI_START"))
                if r then
                    for _, o in ipairs(folder:GetDescendants()) do
                        if o:IsA("BasePart") and isLit(o) and now - (gonggiCd[o] or 0) > 0.15 then
                            gonggiCd[o] = now
                            pcall(r.FireServer, r, "PebbleClick", o.Name)
                            break
                        end
                    end
                end
            end
        end
        if LocalPlayer:GetAttribute("PENTA_JEBI_KICKS_START") then
            local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_JEBI_START"))
            if r then
                if not jegiStarted then
                    jegiStarted = true
                    pcall(r.FireServer, r, "StartJebi")
                end
                pcall(r.FireServer, r, "ChangeState", true)
            end
        end
    end

    GameplayPentathlon:Toggle({
        Title = "Auto Play",
        Default = false,
        Callback = function(state)
            pentaAuto = state
            for _, c in ipairs(pentaConns) do c:Disconnect() end
            table.clear(pentaConns)
            if pentaHb then pentaHb:Disconnect() pentaHb = nil end
            resetPenta()
            if not state then return end
            local function watch(attr, fn)
                pentaConns[#pentaConns + 1] = LocalPlayer:GetAttributeChangedSignal(attr):Connect(fn)
            end
            watch("PENTA_DDAKJI_THROW", doDdakji)
            watch("PENTA_DDAKJI_TARGET", doDdakji)
            watch("PENTA_DDAKJI_START", function()
                if not LocalPlayer:GetAttribute("PENTA_DDAKJI_START") then ddakjiFired = false end
            end)
            watch("PENTA_STONE_START", doStone)
            watch("PENTA_SPINNING_START", doWrap)
            watch("PENTA_SPINNING_UUID", doTopThrow)
            watch("PENTA_SPINNING_TARGET", doTopThrow)
            watch("PENTA_JEBI_START", hookJegi)
            watch("PENTA_JEBI_KICKS_START", function()
                if not LocalPlayer:GetAttribute("PENTA_JEBI_KICKS_START") then jegiStarted = false end
            end)
            watch("PENTA_GONGGI_START", hookGonggi)
            watch("PENTA_PAIRS_START", function()
                if not LocalPlayer:GetAttribute("PENTA_PAIRS_START") then pairsClicked = {} end
            end)
            watch("PENTA_BALLS_START", function()
                if not LocalPlayer:GetAttribute("PENTA_BALLS_START") then ballCd = {} end
            end)
            watch("PENTA_MEMORY_START", function()
                if not LocalPlayer:GetAttribute("PENTA_MEMORY_START") then
                    memSeq = {}
                    memSeen = {}
                    memReplayed = false
                    memLastLit = 0
                end
            end)
            pentaHb = RunService.Heartbeat:Connect(function()
                if not pentaAuto then return end
                local now = tick()
                if now - lastPentaScan < 0.1 then return end
                lastPentaScan = now
                pentaScan(now)
            end)
        end
    })

    GameplayPentathlon:Section("Mini Games")

    GameplayPentathlon:Button({
        Title = "Auto Ddakji",
        Callback = function()
            task.spawn(function()
                if not waitForAttr("PENTA_DDAKJI_THROW", 120) then return end
                local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_DDAKJI_START"))
                local target = LocalPlayer:GetAttribute("PENTA_DDAKJI_TARGET")
                if r and target then
                    task.wait(0.25)
                    pcall(r.FireServer, r, math.clamp(target, 0, 1))
                end
            end)
        end
    })

    GameplayPentathlon:Slider({
        Title = "Strength Throw",
        Default = 0.5,
        Min = 0,
        Max = 1,
        Float = 0.1,
        Callback = function(v) sStr = v end
    })

    GameplayPentathlon:Button({
        Title = "Throw",
        Callback = function()
            task.spawn(function()
                local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_STONE_START"))
                if not r then return end
                local char = LocalPlayer.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local ts = Workspace:FindFirstChild("TargetStone", true) or Workspace:FindFirstChild("Target", true)
                if root and ts and ts:IsA("BasePart") then
                    root.AssemblyLinearVelocity = Vector3.zero
                    root.CFrame = CFrame.lookAt(root.Position, ts.Position)
                end
                task.wait(0.2)
                pcall(r.FireServer, r, sStr)
            end)
        end
    })

    local gonggiBtnRunning = false

    GameplayPentathlon:Button({
        Title = "Auto Gonggi",
        Callback = function()
            if gonggiBtnRunning then return end
            gonggiBtnRunning = true
            task.spawn(function()
                if not waitForAttr("PENTA_GONGGI_START", 120) then gonggiBtnRunning = false return end
                local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_GONGGI_START"))
                if not r then gonggiBtnRunning = false return end
                local cd = {}
                local last = 0
                local ev = r.OnClientEvent:Connect(function(cmd)
                    if cmd == "activateThrow" then pcall(r.FireServer, r, "ThrowPebbles") end
                end)
                local hb
                hb = RunService.Heartbeat:Connect(function()
                    local now = tick()
                    if now - last < 0.15 then return end
                    last = now
                    if not LocalPlayer:GetAttribute("PENTA_GONGGI_START") then
                        hb:Disconnect()
                        ev:Disconnect()
                        gonggiBtnRunning = false
                        return
                    end
                    local folder = getTriggerFolder()
                    if not folder then return end
                    for _, o in ipairs(folder:GetDescendants()) do
                        if o:IsA("BasePart") and isLit(o) and now - (cd[o] or 0) > 0.3 then
                            cd[o] = now
                            pcall(r.FireServer, r, "PebbleClick", o.Name)
                            break
                        end
                    end
                end)
            end)
        end
    })

    GameplayPentathlon:Button({
        Title = "Spinning Top",
        Callback = function()
            task.spawn(function()
                if not waitForAttr("PENTA_SPINNING_START", 120) then return end
                local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_SPINNING_START"))
                if r then
                    for i = 1, 12 do
                        pcall(r.FireServer, r, "onCheckpointReached", i)
                        task.wait(0.05)
                    end
                end
                if not waitForAttr("PENTA_SPINNING_UUID", 60) then return end
                if not waitForAttr("PENTA_SPINNING_TARGET", 60) then return end
                local tr = pentaRemote(LocalPlayer:GetAttribute("PENTA_SPINNING_UUID"))
                local target = LocalPlayer:GetAttribute("PENTA_SPINNING_TARGET")
                if tr and target then
                    task.wait(0.25)
                    pcall(tr.FireServer, tr, "throwSpinningTop", math.clamp(target, 0, 1))
                end
            end)
        end
    })

    local jegiBtnRunning = false

    GameplayPentathlon:Button({
        Title = "Auto Jegi Kicks",
        Callback = function()
            if jegiBtnRunning then return end
            jegiBtnRunning = true
            task.spawn(function()
                if not waitForAttr("PENTA_JEBI_START", 120) then jegiBtnRunning = false return end
                local r = pentaRemote(LocalPlayer:GetAttribute("PENTA_JEBI_START"))
                if not r then jegiBtnRunning = false return end
                local started = false
                local last = 0
                local ev = r.OnClientEvent:Connect(function(cmd)
                    if cmd == "activateJebiStart" and not started then
                        started = true
                        pcall(r.FireServer, r, "StartJebi")
                    end
                end)
                local hb
                hb = RunService.Heartbeat:Connect(function()
                    local now = tick()
                    if now - last < 0.1 then return end
                    last = now
                    if not LocalPlayer:GetAttribute("PENTA_JEBI_START") then
                        hb:Disconnect()
                        ev:Disconnect()
                        jegiBtnRunning = false
                        return
                    end
                    if LocalPlayer:GetAttribute("PENTA_JEBI_KICKS_START") then
                        if not started then
                            started = true
                            pcall(r.FireServer, r, "StartJebi")
                        end
                        pcall(r.FireServer, r, "ChangeState", true)
                    end
                end)
            end)
        end
    })
end

do
    local GameplayMusicalChair = GameplayAdapter:CreateSubTab({ Title = "Musical Chaira", Icon = "armchair", Default = false })
    local autoChairEnabled = false
    local chairConnection = nil
    local chairDebounce = false

    GameplayMusicalChair:Toggle({
        Title = "Auto Sit",
        Default = false,
        Callback = function(state)
            autoChairEnabled = state
            if chairConnection then chairConnection:Disconnect() chairConnection = nil end
            if not autoChairEnabled then return end
            chairConnection = Workspace:GetAttributeChangedSignal("MusicalChairsTimer"):Connect(function()
                if not autoChairEnabled or chairDebounce then return end
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if hrp and hum and not hum.SeatPart then
                    local map = Workspace:FindFirstChild("Map")
                    local musicalChairs = map and (map:FindFirstChild("MusicalChairs") or map:FindFirstChild("MusicalChairsMap"))
                    if musicalChairs then
                        for _, obj in ipairs(musicalChairs:GetDescendants()) do
                            if obj:IsA("BasePart") and (obj.Name == "Chair" or obj.Name == "Seat" or obj:IsA("Seat")) and not obj.Occupant then
                                chairDebounce = true
                                safeTeleport(obj.CFrame + Vector3.new(0, 3, 0))
                                task.wait(0.3)
                                if not autoChairEnabled then chairDebounce = false return end
                                char = LocalPlayer.Character
                                hrp = char and char:FindFirstChild("HumanoidRootPart")
                                hum = char and char:FindFirstChildOfClass("Humanoid")
                                if hrp and hum and not hum.SeatPart then
                                    pcall(function()
                                        firetouchinterest(hrp, obj, 0)
                                        task.wait()
                                        firetouchinterest(hrp, obj, 1)
                                    end)
                                    if obj:IsA("Seat") then
                                        pcall(function() obj:Sit(hum) end)
                                    end
                                end
                                task.wait(1)
                                chairDebounce = false
                                break
                            end
                        end
                    end
                end
            end)
        end
    })
end

do
    local GameplayHideSeek = GameplayAdapter:CreateSubTab({ Title = "Hide & Seek", Icon = "search", Default = false })

    local function getPickupsFolder()
        local map = Workspace:FindFirstChild("Map")
        local hs = map and map:FindFirstChild("HideNSeek")
        return hs and hs:FindFirstChild("Pickups")
    end

    local function blueRoot(plr)
        local char = plr.Character
        if not char or not char:FindFirstChild("Vest_blue", true) then return end
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if hum and root and hum.Health > 0 then return root end
    end

    local function pickBlueTarget()
        local _, myRoot = getMyParts()
        if not myRoot then return nil end
        local best, bestDist = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                local root = blueRoot(plr)
                if root then
                    local d = (myRoot.Position - root.Position).Magnitude
                    if d < bestDist then
                        best, bestDist = plr, d
                    end
                end
            end
        end
        return best
    end

    local function getKnife(hum)
        local char = hum.Parent
        local tool = char:FindFirstChild("Knife")
        if tool and tool:IsA("Tool") then return tool end
        local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
        tool = bp and bp:FindFirstChild("Knife")
        if tool and tool:IsA("Tool") then
            pcall(function() hum:EquipTool(tool) end)
            return tool
        end
    end

    local autoKillBlueEnabled = false
    local killBlueConn = nil
    local killBlueOrigin = nil
    local killBlueTarget = nil
    local lastBlueScan = 0
    local lastBlueSlash = 0
    local lastBlueJump = 0

    GameplayHideSeek:Toggle({
        Title = "Auto Kill Blue Team", Default = false,
        Callback = function(state)
            autoKillBlueEnabled = state
            if killBlueConn then killBlueConn:Disconnect() killBlueConn = nil end
            if not state then
                killBlueTarget = nil
                if killBlueOrigin then
                    safeTeleport(killBlueOrigin)
                    killBlueOrigin = nil
                end
                return
            end
            local hum, root = getMyParts()
            if not (hum and root) then return end
            killBlueOrigin = root.CFrame
            killBlueTarget = pickBlueTarget()
            killBlueConn = RunService.Heartbeat:Connect(function(dt)
                if not autoKillBlueEnabled then return end
                local hum, root = getMyParts()
                if not (hum and root) then return end
                if root.Anchored then root.Anchored = false end
                local now = tick()
                local targetRoot = killBlueTarget and blueRoot(killBlueTarget)
                if not targetRoot then
                    killBlueTarget = nil
                    if now - lastBlueScan >= 0.2 then
                        lastBlueScan = now
                        killBlueTarget = pickBlueTarget()
                        if killBlueTarget then
                            targetRoot = blueRoot(killBlueTarget)
                            lastBlueJump = 0
                        end
                    end
                end
                if not targetRoot then return end
                local behind = (targetRoot.CFrame * CFrame.new(0, 0, 4)).Position
                local goal = CFrame.lookAt(behind, targetRoot.Position)
                local dist = (root.Position - behind).Magnitude
                if dist > 60 then
                    if now - lastBlueJump >= 0.5 then
                        lastBlueJump = now
                        safeTeleport(goal)
                    end
                else
                    root.AssemblyLinearVelocity = Vector3.zero
                    root.AssemblyAngularVelocity = Vector3.zero
                    root.CFrame = root.CFrame:Lerp(goal, math.min(dt * 12, 1))
                end
                if dist < 12 and now - lastBlueSlash >= 0.15 then
                    lastBlueSlash = now
                    local tool = getKnife(hum)
                    if tool then pcall(function() tool:Activate() end) end
                end
            end)
        end
    })

    local collectDropsEnabled = false
    local dropParts = {}
    local dropConn = nil
    local dropHb = nil
    local lastDropFire = 0

    local function addDropPart(obj)
        if obj:IsA("BasePart") and obj:FindFirstChildWhichIsA("TouchTransmitter") then
            dropParts[obj] = true
        end
    end

    GameplayHideSeek:Toggle({
        Title = "Auto Collect Drops", Default = false,
        Callback = function(state)
            collectDropsEnabled = state
            if dropConn then dropConn:Disconnect() dropConn = nil end
            if dropHb then dropHb:Disconnect() dropHb = nil end
            dropParts = {}
            if not state then return end
            local pickups = getPickupsFolder()
            if not pickups then return end
            for _, obj in ipairs(pickups:GetDescendants()) do addDropPart(obj) end
            dropConn = pickups.DescendantAdded:Connect(addDropPart)
            dropHb = RunService.Heartbeat:Connect(function()
                if not collectDropsEnabled then return end
                local now = tick()
                if now - lastDropFire < 0.1 then return end
                lastDropFire = now
                local _, root = getMyParts()
                if not root then return end
                for part in pairs(dropParts) do
                    if not part.Parent then
                        dropParts[part] = nil
                    else
                        pcall(function()
                            firetouchinterest(root, part, 0)
                            firetouchinterest(root, part, 1)
                        end)
                    end
                end
            end)
        end
    })

    local hsSafeZoneEnabled = false
    local hsSafeOrigin = nil

    GameplayHideSeek:Toggle({
        Title = "Safe Zone", Default = false,
        Callback = function(state)
            hsSafeZoneEnabled = state
            local _, root = getMyParts()
            if state then
                local island = getIsland()
                if not (root and island) then return end
                hsSafeOrigin = root.CFrame
                safeTeleport(island.CFrame * CFrame.new(0, 3, 0))
                task.spawn(function()
                    task.wait(0.3)
                    if hsSafeZoneEnabled and root.Parent then
                        root.AssemblyLinearVelocity = Vector3.zero
                        root.Anchored = true
                    end
                end)
            else
                if root then root.Anchored = false end
                if hsSafeOrigin then
                    safeTeleport(hsSafeOrigin)
                    hsSafeOrigin = nil
                end
            end
        end
    })

    GameplayHideSeek:Section("Hitbox")

    local hsHitboxConfig = { Blue = false, Red = false, Size = 10 }
    local hsHitboxOriginals = setmetatable({}, { __mode = "k" })
    local hsHitboxHb = nil
    local lastHitboxUpdate = 0

    local function restoreHSHitbox(root)
        local original = hsHitboxOriginals[root]
        if not original then return end
        if root.Parent then
            root.Size = original.Size
            root.Transparency = original.Transparency
            root.Color = original.Color
            root.Material = original.Material
            root.CanCollide = original.CanCollide
        end
        hsHitboxOriginals[root] = nil
    end

    local function restoreHSHitboxType(team)
        local vest = team == "Blue" and "Vest_blue" or "Vest_red"
        for root in pairs(hsHitboxOriginals) do
            local char = root.Parent
            if char and char:FindFirstChild(vest, true) then
                restoreHSHitbox(root)
            end
        end
    end

    local function updateHSHitboxes()
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                local char = plr.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if root and hum and hum.Health > 0 then
                    local enabled = (hsHitboxConfig.Blue and char:FindFirstChild("Vest_blue", true) ~= nil)
                        or (hsHitboxConfig.Red and char:FindFirstChild("Vest_red", true) ~= nil)
                    if enabled then
                        if not hsHitboxOriginals[root] then
                            hsHitboxOriginals[root] = {
                                Size = root.Size,
                                Transparency = root.Transparency,
                                Color = root.Color,
                                Material = root.Material,
                                CanCollide = root.CanCollide
                            }
                        end
                        root.Size = Vector3.new(hsHitboxConfig.Size, hsHitboxConfig.Size, hsHitboxConfig.Size)
                        root.Transparency = 0.7
                        root.Color = Color3.fromRGB(0, 100, 255)
                        root.Material = Enum.Material.Neon
                        root.CanCollide = false
                    else
                        restoreHSHitbox(root)
                    end
                elseif root then
                    restoreHSHitbox(root)
                end
            end
        end
        for root in pairs(hsHitboxOriginals) do
            if not root.Parent then hsHitboxOriginals[root] = nil end
        end
    end

    local function setHSHitboxHb(active)
        if hsHitboxHb then hsHitboxHb:Disconnect() hsHitboxHb = nil end
        if not active then
            for root in pairs(hsHitboxOriginals) do restoreHSHitbox(root) end
            return
        end
        lastHitboxUpdate = 0.2
        hsHitboxHb = RunService.Heartbeat:Connect(function(dt)
            lastHitboxUpdate += dt
            if lastHitboxUpdate < 0.2 then return end
            lastHitboxUpdate = 0
            updateHSHitboxes()
        end)
    end

    GameplayHideSeek:Slider({
        Title = "Team Hitbox Size",
        Min = 10,
        Max = 1000,
        Default = 10,
        Callback = function(value)
            hsHitboxConfig.Size = math.clamp(value, 10, 1000)
        end
    })

    GameplayHideSeek:Toggle({
        Title = "Hitbox Blue Team", Default = false,
        Callback = function(state)
            hsHitboxConfig.Blue = state
            if not state then restoreHSHitboxType("Blue") end
            setHSHitboxHb(hsHitboxConfig.Blue or hsHitboxConfig.Red)
        end
    })

    GameplayHideSeek:Toggle({
        Title = "Hitbox Red Team", Default = false,
        Callback = function(state)
            hsHitboxConfig.Red = state
            if not state then restoreHSHitboxType("Red") end
            setHSHitboxHb(hsHitboxConfig.Blue or hsHitboxConfig.Red)
        end
    })

    Players.PlayerRemoving:Connect(function(plr)
        local char = plr.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then restoreHSHitbox(root) end
    end)

    GameplayHideSeek:Section("ESP")

    local hsESPConfig = { Blue = false, Red = false }
    local hsESPData = setmetatable({}, { __mode = "k" })
    local hsESPHb = nil
    local lastHSESP = 0

    local function clearHsESP(char)
        local data = hsESPData[char]
        if not data then return end
        data.Highlight:Destroy()
        data.Billboard:Destroy()
        hsESPData[char] = nil
    end

    local function teamOfHS(char)
        if char:FindFirstChild("Vest_blue", true) then return "Blue" end
        if char:FindFirstChild("Vest_red", true) then return "Red" end
        return nil
    end

    local function updateHsESP()
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                local char = plr.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local team = char and teamOfHS(char)
                local enabled = root and hum and hum.Health > 0 and team ~= nil and hsESPConfig[team] == true
                if enabled then
                    local data = hsESPData[char]
                    if not data or data.Team ~= team or not data.Highlight.Parent then
                        clearHsESP(char)
                        local color = team == "Blue" and Color3.fromRGB(0, 170, 255) or Color3.fromRGB(255, 0, 0)
                        local hl = Instance.new("Highlight")
                        hl.Name = "KazeHSESP"
                        hl.FillColor = color
                        hl.OutlineColor = color
                        hl.FillTransparency = 0.5
                        hl.OutlineTransparency = 0
                        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        hl.Adornee = char
                        hl.Parent = char
                        local bb = Instance.new("BillboardGui")
                        bb.Name = "KazeHSBB"
                        bb.Size = UDim2.new(0, 200, 0, 50)
                        bb.StudsOffset = Vector3.new(0, 3, 0)
                        bb.AlwaysOnTop = true
                        bb.Parent = root
                        local tl = Instance.new("TextLabel")
                        tl.Size = UDim2.new(1, 0, 1, 0)
                        tl.BackgroundTransparency = 1
                        tl.TextStrokeTransparency = 0
                        tl.TextColor3 = color
                        tl.TextSize = 14
                        tl.Font = Enum.Font.FredokaOne
                        tl.Parent = bb
                        data = { Team = team, Highlight = hl, Billboard = bb, Label = tl }
                        hsESPData[char] = data
                    end
                    data.Label.Text = team .. " Team\n" .. plr.Name .. " | " .. math.floor(hum.Health) .. " HP"
                else
                    clearHsESP(char)
                end
            end
        end
        for char in pairs(hsESPData) do
            if not char.Parent then hsESPData[char] = nil end
        end
    end

    local function setHsESPHb(active)
        if hsESPHb then hsESPHb:Disconnect() hsESPHb = nil end
        if not active then
            for char in pairs(hsESPData) do clearHsESP(char) end
            return
        end
        lastHSESP = 0.2
        hsESPHb = RunService.Heartbeat:Connect(function(dt)
            lastHSESP += dt
            if lastHSESP < 0.2 then return end
            lastHSESP = 0
            updateHsESP()
        end)
    end

    GameplayHideSeek:Toggle({
        Title = "ESP Blue Team", Default = false,
        Callback = function(state)
            hsESPConfig.Blue = state
            setHsESPHb(hsESPConfig.Blue or hsESPConfig.Red)
        end
    })

    GameplayHideSeek:Toggle({
        Title = "ESP Red Team", Default = false,
        Callback = function(state)
            hsESPConfig.Red = state
            setHsESPHb(hsESPConfig.Blue or hsESPConfig.Red)
        end
    })

    local hsDoorESPEnabled = false
    local hsDoorHighlights = setmetatable({}, { __mode = "k" })
    local hsDoorConn = nil

    local function getExitDoors()
        local map = Workspace:FindFirstChild("Map")
        local hs = map and map:FindFirstChild("HideNSeek")
        local elements = hs and hs:FindFirstChild("Elements")
        return elements and elements:FindFirstChild("ExitDoors")
    end

    local function applyDoorESP(model)
        if not model:IsA("Model") or hsDoorHighlights[model] then return end
        local hl = Instance.new("Highlight")
        hl.Name = "KazeDoorESP"
        hl.FillColor = Color3.new(1, 1, 1)
        hl.OutlineColor = Color3.new(1, 1, 1)
        hl.FillTransparency = 0.5
        hl.OutlineTransparency = 0
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Adornee = model
        hl.Parent = model
        hsDoorHighlights[model] = hl
    end

    GameplayHideSeek:Toggle({
        Title = "ESP Door", Default = false,
        Callback = function(state)
            hsDoorESPEnabled = state
            if hsDoorConn then hsDoorConn:Disconnect() hsDoorConn = nil end
            for model, hl in pairs(hsDoorHighlights) do
                hl:Destroy()
                hsDoorHighlights[model] = nil
            end
            if not state then return end
            local doors = getExitDoors()
            if not doors then return end
            for _, m in ipairs(doors:GetChildren()) do applyDoorESP(m) end
            hsDoorConn = doors.ChildAdded:Connect(applyDoorESP)
        end
    })

    local hsPickupsESPEnabled = false
    local hsPickupData = setmetatable({}, { __mode = "k" })
    local hsPickupConn = nil
    local hsPickupHb = nil
    local lastPickupLabel = 0

    local function createPickupESP(obj)
        if hsPickupData[obj] or not (obj:IsA("Model") or obj:IsA("BasePart")) then return end
        local part = obj:IsA("BasePart") and obj or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
        if not part then return end
        local hl = Instance.new("Highlight")
        hl.Name = "KazePickupESP"
        hl.FillColor = Color3.fromRGB(255, 255, 255)
        hl.OutlineColor = Color3.fromRGB(0, 0, 0)
        hl.FillTransparency = 0.5
        hl.OutlineTransparency = 0
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Adornee = obj
        hl.Parent = obj
        local bb = Instance.new("BillboardGui")
        bb.Name = "KazePickupBB"
        bb.Size = UDim2.new(0, 200, 0, 50)
        bb.StudsOffset = Vector3.new(0, 3, 0)
        bb.AlwaysOnTop = true
        bb.Parent = part
        local tl = Instance.new("TextLabel")
        tl.Size = UDim2.new(1, 0, 1, 0)
        tl.BackgroundTransparency = 1
        tl.TextStrokeTransparency = 0
        tl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        tl.TextColor3 = Color3.fromRGB(255, 255, 255)
        tl.TextSize = 14
        tl.Font = Enum.Font.FredokaOne
        tl.Text = obj.Name
        tl.Parent = bb
        hsPickupData[obj] = { Highlight = hl, Billboard = bb, Label = tl, Part = part }
    end

    local function clearPickupsESP()
        for obj, data in pairs(hsPickupData) do
            data.Highlight:Destroy()
            data.Billboard:Destroy()
            hsPickupData[obj] = nil
        end
        if hsPickupConn then hsPickupConn:Disconnect() hsPickupConn = nil end
        if hsPickupHb then hsPickupHb:Disconnect() hsPickupHb = nil end
    end

    GameplayHideSeek:Toggle({
        Title = "ESP Pickups", Default = false,
        Callback = function(state)
            hsPickupsESPEnabled = state
            clearPickupsESP()
            if not state then return end
            local pickups = getPickupsFolder()
            if not pickups then return end
            for _, obj in ipairs(pickups:GetChildren()) do createPickupESP(obj) end
            hsPickupConn = pickups.ChildAdded:Connect(createPickupESP)
            hsPickupHb = RunService.Heartbeat:Connect(function(dt)
                if not hsPickupsESPEnabled then return end
                lastPickupLabel += dt
                if lastPickupLabel < 0.2 then return end
                lastPickupLabel = 0
                local _, root = getMyParts()
                if not root then return end
                for obj, data in pairs(hsPickupData) do
                    if obj.Parent and data.Part.Parent then
                        data.Label.Text = string.format("%s [%dm]", obj.Name, math.floor((root.Position - data.Part.Position).Magnitude))
                    else
                        data.Highlight:Destroy()
                        data.Billboard:Destroy()
                        hsPickupData[obj] = nil
                    end
                end
            end)
        end
    })
end

do
    local GameplayJumpRope = GameplayAdapter:CreateSubTab({ Title = "Jump Rope", Icon = "activity", Default = false })

    GameplayJumpRope:Button({
        Title = "Auto Win",
        Callback = function()
            task.spawn(function()
                local map = Workspace:FindFirstChild("Map")
                local jumpRope = map and map:FindFirstChild("JumpRope")
                local safety = jumpRope and jumpRope:FindFirstChild("Safety")
                if safety and safety:IsA("BasePart") then
                    safeTeleport(safety.CFrame + Vector3.new(0, 3, 0))
                end
            end)
        end
    })

    local antiHitEnabled = false
    local antiHitConn = nil
    local savedRopeProps = {}

    local function applyAntiHitToObj(obj)
        if obj:IsA("TouchTransmitter") then
            obj:Destroy()
        elseif obj:IsA("BasePart") then
            if not savedRopeProps[obj] then
                savedRopeProps[obj] = { CanCollide = obj.CanCollide }
            end
            obj.CanCollide = false
        end
    end

    GameplayJumpRope:Toggle({
        Title = "Anti Hit",
        Default = false,
        Callback = function(state)
            antiHitEnabled = state
            if antiHitConn then antiHitConn:Disconnect() antiHitConn = nil end
            
            if state then
                local map = Workspace:FindFirstChild("Map")
                local jumpRope = map and map:FindFirstChild("JumpRope")
                local rope = jumpRope and jumpRope:FindFirstChild("Rope")
                local hit = rope and rope:FindFirstChild("Hit")
                
                if hit then
                    applyAntiHitToObj(hit)
                    for _, obj in ipairs(hit:GetDescendants()) do
                        applyAntiHitToObj(obj)
                    end
                end
                
                antiHitConn = Workspace.DescendantAdded:Connect(function(obj)
                    if not antiHitEnabled then return end
                    local map = Workspace:FindFirstChild("Map")
                    local jumpRope = map and map:FindFirstChild("JumpRope")
                    local rope = jumpRope and jumpRope:FindFirstChild("Rope")
                    local hit = rope and rope:FindFirstChild("Hit")
                    if hit and (obj == hit or obj:IsDescendantOf(hit)) then
                        applyAntiHitToObj(obj)
                    end
                end)
            else
                for part, props in pairs(savedRopeProps) do
                    if part.Parent then part.CanCollide = props.CanCollide end
                end
                table.clear(savedRopeProps)
            end
        end
    })
end

do
    local GameplayTugOfWar = GameplayAdapter:CreateSubTab({ Title = "Tug Of War", Icon = "flag", Default = false })

    local tugHookInstalled = false
    local tugHookOld = nil

    local function installTugHook()
        if tugHookInstalled then return end
        tugHookInstalled = true
        pcall(function()
            if hookmetamethod and newcclosure and getnamecallmethod then
                tugHookOld = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
                    local method = getnamecallmethod()
                    if method == "FireServer" and typeof(self) == "Instance" and self:IsA("RemoteEvent") then
                        local args = table.pack(...)
                        local cmd = args[1]
                        if typeof(cmd) == "string" and (cmd == "ChangeState" or cmd == "Pull" or cmd == "TugPull" or cmd == "StartTug") then
                            if args[2] ~= true then args[2] = true end
                        end
                    end
                    return tugHookOld(self, table.unpack(args, 1, args.n))
                end))
            end
        end)
    end

    local tugEnabled = false
    local tugHb = nil
    local lastTugFire = 0

    GameplayTugOfWar:Toggle({
        Title = "Auto Pull",
        Default = false,
        Callback = function(state)
            tugEnabled = state
            if tugHb then tugHb:Disconnect() tugHb = nil end
            if state then
                installTugHook()
                tugHb = RunService.Heartbeat:Connect(function()
                    if not tugEnabled then return end
                    local now = tick()
                    if now - lastTugFire < 0.05 then return end
                    lastTugFire = now
                    local tugName = LocalPlayer:GetAttribute("TUG_PULL_START") or LocalPlayer:GetAttribute("TUG_START")
                    if tugName then
                        local remote = ReplicatedStorage:FindFirstChild(tugName)
                        if remote then
                            pcall(remote.FireServer, remote, "ChangeState", true)
                        end
                    end
                end)
            end
        end
    })
end

do
    local GameplayGlass = GameplayAdapter:CreateSubTab({ Title = "Glass", Icon = "square", Default = false })

    local glassEspEnabled = false
    local glassHighlights = setmetatable({}, { __mode = "k" })
    local glassConns = {}

    local function clearGlassESP()
        for _, conn in ipairs(glassConns) do pcall(function() conn:Disconnect() end) end
        table.clear(glassConns)
        for part, hl in pairs(glassHighlights) do
            pcall(function() hl:Destroy() end)
        end
        table.clear(glassHighlights)
    end

    local function applyGlassHighlight(part)
        if not part:IsA("BasePart") or glassHighlights[part] then return end
        local hl = Instance.new("Highlight")
        hl.Name = "KazeGlassESP"
        hl.Adornee = part
        hl.FillTransparency = 0.4
        hl.OutlineTransparency = 0
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

        local function updateColor()
            if part.CanCollide then
                hl.FillColor = Color3.fromRGB(0, 255, 0)
                hl.OutlineColor = Color3.fromRGB(0, 255, 0)
            else
                hl.FillColor = Color3.fromRGB(255, 0, 0)
                hl.OutlineColor = Color3.fromRGB(255, 0, 0)
            end
        end

        updateColor()
        hl.Parent = part
        glassHighlights[part] = hl
        glassConns[#glassConns + 1] = part:GetPropertyChangedSignal("CanCollide"):Connect(updateColor)
    end

    local function watchGlassFolder(folder)
        if not folder then return end
        for _, part in ipairs(folder:GetDescendants()) do applyGlassHighlight(part) end
        glassConns[#glassConns + 1] = folder.DescendantAdded:Connect(function(part)
            if glassEspEnabled then applyGlassHighlight(part) end
        end)
    end

    GameplayGlass:Toggle({
        Title = "Glass ESP", Default = false,
        Callback = function(state)
            glassEspEnabled = state
            clearGlassESP()
            if not state then return end
            local folder = Workspace:FindFirstChild("Glasses", true) or Workspace:FindFirstChild("Glass", true)
            if folder then
                watchGlassFolder(folder)
            else
                glassConns[#glassConns + 1] = Workspace.DescendantAdded:Connect(function(inst)
                    if not glassEspEnabled then return end
                    if inst.Name == "Glasses" or inst.Name == "Glass" then
                        if inst:IsA("Folder") or inst:IsA("Model") then
                            watchGlassFolder(inst)
                        end
                    end
                end)
            end
        end
    })

    local trollGlassEnabled = false
    local trollBlocks = setmetatable({}, { __mode = "k" })
    local trollConns = {}

    local function clearTrollGlass()
        for _, conn in ipairs(trollConns) do pcall(function() conn:Disconnect() end) end
        table.clear(trollConns)
        for part, block in pairs(trollBlocks) do
            pcall(function() block:Destroy() end)
        end
        table.clear(trollBlocks)
    end

    local function applyTrollBlock(part)
        if not part:IsA("BasePart") or trollBlocks[part] or part.CanCollide then return end
        local block = Instance.new("Part")
        block.Name = "TrollSolidBlock"
        block.Size = part.Size + Vector3.new(0.5, 0.5, 0.5)
        block.CFrame = part.CFrame
        block.Anchored = true
        block.CanCollide = true
        block.Material = Enum.Material.Neon
        block.Color = Color3.fromRGB(255, 165, 0)
        block.Transparency = 0.5
        block.Parent = part
        trollBlocks[part] = block
    end

    local function watchTrollFolder(folder)
        if not folder then return end
        for _, part in ipairs(folder:GetDescendants()) do applyTrollBlock(part) end
        trollConns[#trollConns + 1] = folder.DescendantAdded:Connect(function(part)
            if trollGlassEnabled then applyTrollBlock(part) end
        end)
    end

    GameplayGlass:Toggle({
        Title = "Troll Glass", Default = false,
        Callback = function(state)
            trollGlassEnabled = state
            clearTrollGlass()
            if not state then return end
            local folder = Workspace:FindFirstChild("Glasses", true) or Workspace:FindFirstChild("Glass", true)
            if folder then
                watchTrollFolder(folder)
            else
                trollConns[#trollConns + 1] = Workspace.DescendantAdded:Connect(function(inst)
                    if not trollGlassEnabled then return end
                    if inst.Name == "Glasses" or inst.Name == "Glass" then
                        if inst:IsA("Folder") or inst:IsA("Model") then
                            watchTrollFolder(inst)
                        end
                    end
                end)
            end
        end
    })
end

do
    local GameplayEscape = GameplayAdapter:CreateSubTab({ Title = "Escape", Icon = "door-open", Default = false })

    GameplayEscape:Button({
        Title = "Escape",
        Description = "Drive The Boat Before Clicking",
        Callback = function()
            task.spawn(function()
                local map = Workspace:FindFirstChild("Map")
                local island = map and map:FindFirstChild("IslandEscape")
                local trigger = island and island:FindFirstChild("BoatCutsceneTrigger")
                local part = trigger and trigger:FindFirstChild("Part")
                if not part then return end
                
                safeTeleport(part.CFrame + Vector3.new(0, 3, 0))
                task.wait(0.3)
                
                local _, root = getMyParts()
                if root and firetouchinterest then
                    pcall(function()
                        firetouchinterest(root, part, 0)
                        task.wait(0.1)
                        firetouchinterest(root, part, 1)
                    end)
                end
            end)
        end
    })

    GameplayEscape:Button({
        Title = "Remove Mines",
        Callback = function()
            task.spawn(function()
                local map = Workspace:FindFirstChild("Map")
                local island = map and map:FindFirstChild("IslandEscape")
                local mines = island and island:FindFirstChild("Mines")
                if mines then mines:Destroy() end
            end)
        end
    })

    GameplayEscape:Button({
        Title = "Teleport Next To Boat",
        Callback = function()
            safeTeleport(CFrame.new(-2914, -786, 15470))
        end
    })
end
finishGameplay()


-- Combat: Battle / Gun / Hitbox
local makeCombatSub, finishCombat = createSubTabs("Combat", "swords")
local combatPages = { makeCombatSub("Battle"), makeCombatSub("Gun"), makeCombatSub("Hitbox") }
finishCombat()
-- Detective: Main / ESP
local makeDetectiveSub, finishDetective = createSubTabs("Detective", "search")
local detectivePages = { makeDetectiveSub("Main"), makeDetectiveSub("ESP") }
finishDetective()
-- Guard: Main / Kitchen
local makeGuardSub, finishGuard = createSubTabs("Guard", "mask")
local guardPages = { makeGuardSub("Main"), makeGuardSub("Kitchen") }
finishGuard()
-- ESP: Main
local makeESPSub, finishESP = createSubTabs("ESP", "eye")
local espPages = { makeESPSub("Main") }
finishESP()

--// Adaptador de controles do Squade_mobile para as páginas nomeadas do Monte Hub
local extraPages = {
    Combat = { ["Battle"] = combatPages[1], ["Gun"] = combatPages[2], ["Hitbox"] = combatPages[3] },
    ESP = { ["Main"] = espPages[1] },
    Detective = { ["Main"] = detectivePages[1], ["ESP"] = detectivePages[2] },
    Guard = { ["Main"] = guardPages[1], ["Kitchen"] = guardPages[2] },
}
local Window = {}
function Window:Notify(cfg) notify(cfg.Content or cfg.Title or "Aviso") end
function Window:CreateTab(cfg)
    local tabName = cfg.Title
    return { CreateSubTab = function(self, subCfg)
        local page = extraPages[tabName] and extraPages[tabName][subCfg.Title]
        if not page then error("Página não mapeada: " .. tostring(tabName) .. "/" .. tostring(subCfg.Title)) end
        local adapter = { _page = page }
        function adapter:Toggle(c) toggle(self._page, c.Title, c.Description, c.Default, c.Callback) end
        function adapter:Button(c) actionCard(self._page, nil, c.Title, c.Description or "Toque para executar", c.Callback) end
        function adapter:Slider(c) slider(self._page, c.Title, c.Min, c.Max, c.Default, c.Callback, c.Float or 1) end
        function adapter:ColorPicker(c) colorPicker(self._page, c.Title, function(color) if color then c.Callback(color) end end, c.Default) end
        function adapter:Section(c) return adapter end
        function adapter:SectionUI(c)
            return {
                ColorPicker = function(_, x) colorPicker(self._page, x.Title, function(color) if color then x.Callback(color) end end, x.Default) end,
                Slider = function(_, x) slider(self._page, x.Title, x.Min, x.Max, x.Default, x.Callback, x.Float or 0.05) end,
            }
        end
        function adapter:BoxDropdown(c)
            if type(c.Options) == "table" then
                local box = card(self._page, 50)
                box.ClipsDescendants = true
                local title = text(box, { Text = c.Title, Font = Enum.Font.GothamBold, TextSize = 13, Position = UDim2.fromOffset(12, 8), Size = UDim2.new(1,-24,0,18) })
                local sub = text(box, { Text = c.Default or "Toque para escolher", TextSize = 10, TextColor3 = THEME.sub, Position = UDim2.fromOffset(12,27), Size = UDim2.new(1,-24,0,14) })
                local holder = create("Frame", { Position = UDim2.fromOffset(8,55), Size = UDim2.new(1,-16,0,0), BackgroundTransparency = 1 }, box)
                local layout = create("UIListLayout", { Padding = UDim.new(0,4), SortOrder = Enum.SortOrder.LayoutOrder }, holder)
                local opened = false
                local function rebuild()
                    for _, ch in ipairs(holder:GetChildren()) do if ch:IsA("TextButton") then ch:Destroy() end end
                    for i, option in ipairs(c.Options) do
                        local optionName = option.Text or tostring(option)
                        local row = create("TextButton", { Size = UDim2.new(1,0,0,28), BackgroundColor3 = THEME.track, Text = optionName, TextColor3 = THEME.text, TextSize = 11, Font = Enum.Font.GothamMedium, AutoButtonColor = false, LayoutOrder = i }, holder)
                        round(row,7)
                        bind(row.Activated, function() sub.Text = optionName; c.Callback(optionName); opened = false; rebuild() end)
                    end
                    holder.Size = UDim2.new(1,0,0,layout.AbsoluteContentSize.Y)
                    box.Size = UDim2.new(1,-4,0,opened and (62+layout.AbsoluteContentSize.Y) or 50)
                end
                local head = create("TextButton", { Size = UDim2.new(1,0,0,50), BackgroundTransparency = 1, Text = "", ZIndex = 5 }, box)
                bind(head.Activated, function() opened = not opened; rebuild() end)
                rebuild()
                return
            end
            local chosen = {}
            local lastPicked = nil
            local box = card(self._page, 50)
            box.ClipsDescendants = true

            local mini = create("ImageLabel", {
                Position = UDim2.fromOffset(12, 9), Size = UDim2.fromOffset(32, 32), BackgroundColor3 = THEME.track,
                BorderSizePixel = 0, Image = "",
            }, box)
            round(mini, 16)
            local miniIcon = makeIcon(mini, "user", 16, THEME.sub).root

            local title = text(box, {
                Text = c.Title, Font = Enum.Font.GothamBold, TextSize = 13, Position = UDim2.fromOffset(54, 8),
                Size = UDim2.new(1, -96, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd,
            })
            local sub = text(box, {
                Text = "Toque para selecionar jogadores", TextSize = 10, TextColor3 = THEME.sub, Position = UDim2.fromOffset(54, 26),
                Size = UDim2.new(1, -96, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd,
            })
            local chevron = makeIcon(box, "chevron", 12, THEME.sub, { pos = UDim2.new(1, -22, 0, 25) }).root

            local holder = create("Frame", { Position = UDim2.fromOffset(6, 58), Size = UDim2.new(1, -12, 0, 0), BackgroundTransparency = 1 }, box)
            local grid = create("UIGridLayout", {
                CellSize = UDim2.fromOffset(36, 50), CellPadding = UDim2.fromOffset(4, 4),
                HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder,
            }, holder)
            local emptyLabel = text(box, {
                Position = UDim2.fromOffset(0, 60), Size = UDim2.new(1, 0, 0, 24),
                Text = "Nenhum outro jogador no servidor", TextSize = 10, TextColor3 = THEME.sub,
                TextXAlignment = Enum.TextXAlignment.Center, Visible = false,
            })
            local opened = false

            local function applySize()
                local h = grid.AbsoluteContentSize.Y
                if h < 1 then h = 26 end
                holder.Size = UDim2.new(1, -12, 0, h)
                box.Size = UDim2.new(1, -4, 0, opened and (50 + 10 + h + 8) or 50)
            end
            bind(grid:GetPropertyChangedSignal("AbsoluteContentSize"), function()
                if opened then applySize() end
            end)

            local function selectedList()
                local out = {}
                for name, on in pairs(chosen) do if on then table.insert(out, name) end end
                return out
            end

            local function refreshHeader()
                local out = selectedList()
                local plr = nil
                if lastPicked and chosen[lastPicked.Name] then
                    plr = lastPicked
                elseif #out > 0 then
                    for _, p in ipairs(Players:GetPlayers()) do
                        if chosen[p.Name] then plr = p break end
                    end
                end

                if #out == 0 then
                    title.Text = c.Title
                    sub.Text = "Toque para selecionar jogadores"
                    mini.Image = ""
                    miniIcon.Visible = true
                    lastPicked = nil
                elseif #out == 1 and plr then
                    title.Text = plr.DisplayName
                    sub.Text = "@" .. plr.Name
                    miniIcon.Visible = false
                    getThumb(plr.UserId, function(img)
                        if mini.Parent and chosen[plr.Name] then mini.Image = img end
                    end)
                else
                    if plr then
                        title.Text = plr.DisplayName
                        sub.Text = tostring(#out) .. " jogador(es) selecionado(s)"
                        miniIcon.Visible = false
                        getThumb(plr.UserId, function(img)
                            if mini.Parent and chosen[plr.Name] then mini.Image = img end
                        end)
                    else
                        title.Text = c.Title
                        sub.Text = tostring(#out) .. " jogador(es) selecionado(s)"
                        mini.Image = ""
                        miniIcon.Visible = true
                    end
                end
            end

            local function rebuild()
                for _, ch in ipairs(holder:GetChildren()) do if ch:IsA("TextButton") then ch:Destroy() end end
                local list = {}
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= lp and plr.Parent == Players then table.insert(list, plr) end
                end
                table.sort(list, function(a, b) return a.DisplayName:lower() < b.DisplayName:lower() end)
                for i, plr in ipairs(list) do
                    local isOn = chosen[plr.Name] == true
                    local cell = create("TextButton", {
                        BackgroundTransparency = 1, Text = "", LayoutOrder = i, AutoButtonColor = false,
                    }, holder)
                    local av = create("ImageLabel", {
                        Position = UDim2.new(0.5, -17, 0, 3), Size = UDim2.fromOffset(34, 34),
                        BackgroundColor3 = THEME.track, BorderSizePixel = 0, Image = "",
                    }, cell)
                    round(av, 17)
                    local ring = stroke(av, THEME.white, 2, isOn and 0 or 1)
                    accent(ring, 0, false)
                    text(cell, {
                        Position = UDim2.fromOffset(0, 39), Size = UDim2.new(1, 0, 0, 11),
                        Text = plr.DisplayName, TextSize = 8, Font = Enum.Font.GothamMedium,
                        TextColor3 = THEME.sub, TextXAlignment = Enum.TextXAlignment.Center,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    })
                    getThumb(plr.UserId, function(img)
                        if av.Parent then av.Image = img end
                    end)
                    bind(cell.Activated, function()
                        if chosen[plr.Name] then
                            chosen[plr.Name] = nil
                            if lastPicked == plr then lastPicked = nil end
                        else
                            chosen[plr.Name] = true
                            lastPicked = plr
                        end
                        local out = selectedList()
                        c.Callback(out)
                        refreshHeader()
                        -- multi-select: mantém aberto para escolher mais; visual do header já confirma
                        rebuild()
                    end)
                end
                emptyLabel.Visible = opened and (#list == 0)
                refreshHeader()
                applySize()
            end

            local head = create("TextButton", { Size = UDim2.new(1, 0, 0, 50), BackgroundTransparency = 1, Text = "", ZIndex = 5 }, box)
            bind(head.Activated, function()
                opened = not opened
                tween(chevron, 0.25, { Rotation = opened and 180 or 0 })
                rebuild()
            end)
            bind(Players.PlayerAdded, function() task.delay(0.3, rebuild) end)
            bind(Players.PlayerRemoving, function(p)
                chosen[p.Name] = nil
                if lastPicked == p then lastPicked = nil end
                task.delay(0.3, rebuild)
            end)
            rebuild()
        end
        return adapter
    end }
end

-- Tabela compartilhada: Hitbox utiliza exatamente as cores escolhidas no ESP.
local SharedESPColors = {
    Player = Color3.fromRGB(245, 245, 245),
    Guard = Color3.fromRGB(255, 65, 155),
    Detective = Color3.fromRGB(255, 190, 35),
    Frontman = Color3.fromRGB(165, 65, 225),
    BabyCarrier = Color3.fromRGB(30, 205, 185),
    Glassmaker = Color3.fromRGB(55, 155, 255),
}

do
    local CombatTab = Window:CreateTab({ Title = "Combat", Icon = "crosshair" })
    local CombatBattle = CombatTab:CreateSubTab({ Title = "Battle", Icon = "sword", Default = true })

    local function createAutoSlashToggle(toolName, title)
        local enabled = false
        local hbConn, charConn, childAddedConn, childRemovedConn = nil, nil, nil, nil
        local equippedTool = nil
        local lastSlash = 0

        local function trackCharacter(char)
            equippedTool = char:FindFirstChild(toolName)
            if childAddedConn then childAddedConn:Disconnect() end
            if childRemovedConn then childRemovedConn:Disconnect() end
            childAddedConn = char.ChildAdded:Connect(function(c) if c.Name == toolName then equippedTool = c end end)
            childRemovedConn = char.ChildRemoved:Connect(function(c) if c.Name == toolName and equippedTool == c then equippedTool = nil end end)
        end

        local function cleanup()
            if hbConn then hbConn:Disconnect() end
            if charConn then charConn:Disconnect() end
            if childAddedConn then childAddedConn:Disconnect() end
            if childRemovedConn then childRemovedConn:Disconnect() end
            equippedTool = nil
        end

        CombatBattle:Toggle({
            Title = title, Default = false,
            Callback = function(state)
                enabled = state
                cleanup()
                if not enabled then return end
                charConn = LocalPlayer.CharacterAdded:Connect(trackCharacter)
                if LocalPlayer.Character then trackCharacter(LocalPlayer.Character) end
                hbConn = RunService.Heartbeat:Connect(function()
                    if not enabled or not equippedTool then return end
                    local now = tick()
                    if now - lastSlash < 0.15 then return end
                    lastSlash = now
                    pcall(function() equippedTool:Activate() end)
                end)
            end
        })
    end

    createAutoSlashToggle("Fork", "Auto Attack (Fork)")
    createAutoSlashToggle("Knife", "Auto Attack (Knife)")
    createAutoSlashToggle("Slap", "Auto Attack (Punch)")

    local CombatGun = CombatTab:CreateSubTab({ Title = "Gun", Icon = "crosshair", Default = false })
    local currentRange = 0
    local SafePlayers = {}
    local HardcodedWhitelist = { ["Chota258"] = true, ["999jus999"] = true, ["Jus07tine29"] = true }
    local weaponFired, weaponHit
    local auraKillActive = false
    local auraKillConn = nil
    local lastAuraKill = 0

CombatGun:Toggle({
        Title = "Aura Kill", Default = false,
        Callback = function(state)
            auraKillActive = state
            if auraKillConn then auraKillConn:Disconnect() auraKillConn = nil end
            if not auraKillActive or not weaponFired or not weaponHit then return end

            auraKillConn = RunService.Heartbeat:Connect(function()
                if not auraKillActive then return end
                local now = tick()
                if now - lastAuraKill < 0.2 then return end
                lastAuraKill = now

                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                local myTeam = LocalPlayer.Team and LocalPlayer.Team.Name or "NoTeam"
                local backpack = LocalPlayer:FindFirstChild("Backpack")
                local weapon = char:FindFirstChildWhichIsA("Tool") or (backpack and backpack:FindFirstChild("MPS-5")) or (backpack and backpack:FindFirstChildWhichIsA("Tool"))
                if not weapon then return end

                local hrpPos = hrp.Position
                local bestTarget, lowestHP, bestDist, bestTorso = nil, math.huge, 0, nil

                for _, target in ipairs(Players:GetPlayers()) do
                    if target ~= LocalPlayer and not SafePlayers[target.Name] and not HardcodedWhitelist[target.Name] then
                        local targetTeam = target.Team and target.Team.Name or "NoTeam"
                        local shouldTarget = (myTeam == "Player" and targetTeam == "Guard") or (myTeam == "Guard" and (targetTeam == "Player" or targetTeam == "Detective")) or (myTeam == "Detective" and targetTeam == "Guard")

                        if shouldTarget then
                            local tChar = target.Character
                            if tChar then
                                local tHrp = tChar:FindFirstChild("HumanoidRootPart")
                                if tHrp then
                                    local dist = (tHrp.Position - hrpPos).Magnitude
                                    if dist <= currentRange then
                                        local tHumanoid = tChar:FindFirstChildOfClass("Humanoid")
                                        local tTorso = tChar:FindFirstChild("UpperTorso") or tChar:FindFirstChild("Torso")
                                        if tHumanoid and tHumanoid.Health > 0 and tTorso and tHumanoid.Health < lowestHP then
                                            lowestHP = tHumanoid.Health
                                            bestTarget = target
                                            bestDist = dist
                                            bestTorso = tTorso
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                if bestTarget and bestTorso then
                    local targetHrp = bestTarget.Character and bestTarget.Character:FindFirstChild("HumanoidRootPart")
                    local targetHumanoid = bestTarget.Character and bestTarget.Character:FindFirstChildOfClass("Humanoid")
                    if targetHrp and targetHumanoid then
                        pcall(function()
                            weaponFired:FireServer(weapon, {targetHrp.Position, Vector3.new(0, 0, -1), Vector2.new(0, 1)})
                            weaponHit:FireServer(weapon, {p = bestTorso.Position, pid = 1, part = bestTorso, d = bestDist, maxDist = bestDist, h = targetHumanoid, m = Enum.Material.Plastic, n = Vector3.new(0, 1, 0), t = 0.42, sid = 1})
                        end)
                    end
                end
            end)
        end
    })

CombatGun:BoxDropdown({
        Title = "Whitelisted (Safe from Aura)", SearchBar = true, PlayerList = true, Multi = true,
        Callback = function(list)
            local set = {}
            if type(list) == "table" then for _, name in ipairs(list) do set[name] = true end end
            SafePlayers = set
        end
    })

CombatGun:Slider({ Title = "Combat Range", Min = 0, Max = 1000, Default = 0, Callback = function(v) currentRange = v end })

    

    

    local rs = game:GetService("ReplicatedStorage")
    weaponFired = rs:FindFirstChild("Local") and rs.Local:FindFirstChild("GunSystem") and rs.Local.GunSystem:FindFirstChild("Network") and rs.Local.GunSystem.Network:FindFirstChild("WeaponFired")
    weaponHit = rs:FindFirstChild("Local") and rs.Local:FindFirstChild("GunSystem") and rs.Local.GunSystem:FindFirstChild("Network") and rs.Local.GunSystem.Network:FindFirstChild("WeaponHit")



    local CombatHitbox = CombatTab:CreateSubTab({ Title = "Hitbox", Icon = "box", Default = false })
    local HitboxConfig = {
        Names = {}, Size = 10, SelectedPlayer = false,
        Player = false, Guard = false, Detective = false, Frontman = false, BabyCarrier = false, Glassmaker = false,
        Transparency = 0.9
    }

    local OriginalProperties = setmetatable({}, {__mode = "k"})
    local RootMeta = setmetatable({}, {__mode = "k"})
    local lastUpdate = 0
    local hbConn = nil

    local function ValidName(name)
        if type(name) ~= "string" then return false end
        for _, player in ipairs(Players:GetPlayers()) do if player.Name == name then return true end end
        return false
    end

    local function HitboxRestore(root)
        local original = OriginalProperties[root]
        if not original then return end
        if root.Parent then
            root.Size = original.Size
            root.Transparency = original.Transparency
            root.Color = original.Color
            root.Material = original.Material
            root.CanCollide = original.CanCollide
        end
        OriginalProperties[root] = nil
    end

    local function HitboxRestoreAll()
        for root in pairs(OriginalProperties) do HitboxRestore(root) end
    end

    local function ComputeType(player, character)
        local teamName = player.Team and player.Team.Name or "NoTeam"
        if character:FindFirstChild("BabyBack", true) then return "BabyCarrier" end
        if player:GetAttribute("IsFrontman") or teamName == "Frontman" then return "Frontman" end
        if character:FindFirstChild("Glassmaker", true) then return "Glassmaker" end
        if teamName == "Guard" then return "Guard" end
        if teamName == "Detective" then return "Detective" end
        if teamName == "Player" then return "Player" end
    end

    local function CacheType(player, character)
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        RootMeta[root] = { Type = ComputeType(player, character) }
    end

    local function UpdateHitbox(player)
        if HardcodedWhitelist[player.Name] then
            local char = player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then HitboxRestore(root) end
            return
        end

        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not root or not humanoid then return end

        if humanoid.Health <= 0 then HitboxRestore(root) return end

        local meta = RootMeta[root]
        if not meta then
            meta = { Type = ComputeType(player, character) }
            RootMeta[root] = meta
        end

        local hitboxType = meta.Type
        local isSelected = HitboxConfig.SelectedPlayer and (HitboxConfig.Names[player.Name] or HitboxConfig.Names[player.UserId] or HitboxConfig.Names[player.DisplayName])
        local categoryEnabled = hitboxType and HitboxConfig[hitboxType]

        if not (isSelected or categoryEnabled) then HitboxRestore(root) return end

        if not OriginalProperties[root] then
            OriginalProperties[root] = {
                Size = root.Size, Transparency = root.Transparency, Color = root.Color, Material = root.Material, CanCollide = root.CanCollide
            }
        end

        local targetSize = Vector3.new(HitboxConfig.Size, HitboxConfig.Size, HitboxConfig.Size)
        if root.Size ~= targetSize then root.Size = targetSize end
        root.Transparency = HitboxConfig.Transparency
        -- A cor da hitbox acompanha a cor definida para a mesma categoria na aba ESP.
        root.Color = SharedESPColors[hitboxType] or SharedESPColors.Player
        root.Material = Enum.Material.Neon
        if root.CanCollide then root.CanCollide = false end
    end

    local function IsAnyActive()
        return HitboxConfig.SelectedPlayer or HitboxConfig.Player or HitboxConfig.Guard or HitboxConfig.Detective or HitboxConfig.Frontman or HitboxConfig.BabyCarrier or HitboxConfig.Glassmaker
    end

    local function EnsureHeartbeat()
        if IsAnyActive() then
            if hbConn then return end
            hbConn = RunService.Heartbeat:Connect(function()
                local now = tick()
                if now - lastUpdate < 0.3 then return end
                lastUpdate = now
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer then UpdateHitbox(player) end
                end
                for root in pairs(OriginalProperties) do
                    if not root.Parent then OriginalProperties[root] = nil end
                end
            end)
        else
            if hbConn then hbConn:Disconnect() hbConn = nil end
            HitboxRestoreAll()
        end
    end


    

    
    

CombatHitbox:Toggle({ Title = "Hitbox Selected Player", Default = false, Callback = function(state) HitboxConfig.SelectedPlayer = state EnsureHeartbeat() end })

CombatHitbox:BoxDropdown({
        Title = "Select Players for Hitbox", SearchBar = true, PlayerList = true, Multi = true,
        Callback = function(list)
            local set = {}
            if type(list) == "table" then for _, name in ipairs(list) do if ValidName(name) then set[name] = true end end end
            HitboxConfig.Names = set
        end
    })

CombatHitbox:Slider({ Title = "Hitbox Size", Min = 10, Max = 1000, Default = 10, Callback = function(value) HitboxConfig.Size = math.clamp(value, 10, 1000) end })

    local function AddHitboxToggle(title, key)
        CombatHitbox:Toggle({ Title = title, Default = false, Callback = function(state) HitboxConfig[key] = state EnsureHeartbeat() end })
    end

    AddHitboxToggle("Hitbox Player", "Player")
    AddHitboxToggle("Hitbox Guard", "Guard")
    AddHitboxToggle("Hitbox Detective", "Detective")
    AddHitboxToggle("Hitbox Frontman", "Frontman")
    AddHitboxToggle("Hitbox Baby Carrier", "BabyCarrier")
    AddHitboxToggle("Hitbox Glassmaker", "Glassmaker")


    Players.PlayerAdded:Connect(function(plr)
        plr.CharacterAdded:Connect(function(char)
            task.wait(0.1)
            CacheType(plr, char)
            if IsAnyActive() then UpdateHitbox(plr) end
        end)
        plr:GetPropertyChangedSignal("Team"):Connect(function()
            local char = plr.Character
            if char then CacheType(plr, char) end
        end)
    end)

    Players.PlayerRemoving:Connect(function(player)
        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if root then HitboxRestore(root) end
        RootMeta[root] = nil
    end)
end

do
    local ESPTab = Window:CreateTab({ Title = "ESP", Icon = "eye" })
    local ESPMain = ESPTab:CreateSubTab({ Title = "Main", Icon = "house", Default = true })

    local ESPConfig = { Player = false, Guard = false, Detective = false, Frontman = false, BabyCarrier = false, Glassmaker = false }

    local ESPColors = SharedESPColors

    local activeHighlights = setmetatable({}, {__mode = "k"})
    local activeBillboards = setmetatable({}, {__mode = "k"})
    local updateAccumulator = 0

    local function clearESP(char)
        if not char then return end
        if activeHighlights[char] then
            for _, hl in pairs(activeHighlights[char]) do hl:Destroy() end
            activeHighlights[char] = nil
        end
        if activeBillboards[char] then
            for _, bb in pairs(activeBillboards[char]) do bb:Destroy() end
            activeBillboards[char] = nil
        end
    end

    local function createESP(char, espKey, color, text)
        activeHighlights[char] = activeHighlights[char] or {}
        activeBillboards[char] = activeBillboards[char] or {}

        local hl = activeHighlights[char][espKey]
        if not hl or not hl.Parent then
            hl = Instance.new("Highlight")
            hl.Name = espKey .. "ESP"
            hl.FillColor = color
            hl.OutlineColor = color
            hl.FillTransparency = 0.5
            hl.OutlineTransparency = 0
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            hl.Adornee = char
            hl.Parent = char
            activeHighlights[char][espKey] = hl
        else
            hl.FillColor = color
            hl.OutlineColor = color
        end

        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end

        local bb = activeBillboards[char][espKey]
        if not bb or not bb.Parent then
            if bb then bb:Destroy() end
            bb = Instance.new("BillboardGui")
            bb.Name = espKey .. "BB"
            bb.Size = UDim2.new(0, 200, 0, 50)
            bb.StudsOffset = Vector3.new(0, 3, 0)
            bb.AlwaysOnTop = true
            bb.Parent = root

            local tl = Instance.new("TextLabel")
            tl.Name = "TextLabel"
            tl.Size = UDim2.new(1, 0, 1, 0)
            tl.BackgroundTransparency = 1
            tl.TextStrokeTransparency = 0
            tl.TextColor3 = color
            tl.TextSize = 13
            tl.Font = Enum.Font.FredokaOne
            tl.Parent = bb
            activeBillboards[char][espKey] = bb
        end

        local tl = bb:FindFirstChild("TextLabel")
        if tl then
            tl.TextColor3 = color
            tl.Text = text
        end
    end

    local function removeESP(char, espKey)
        if activeHighlights[char] and activeHighlights[char][espKey] then
            activeHighlights[char][espKey]:Destroy()
            activeHighlights[char][espKey] = nil
        end
        if activeBillboards[char] and activeBillboards[char][espKey] then
            activeBillboards[char][espKey]:Destroy()
            activeBillboards[char][espKey] = nil
        end
    end

    ESPMain:ColorPicker({ Title = "Player Color", Default = ESPColors.Player, Callback = function(color) ESPColors.Player = color end })
    ESPMain:ColorPicker({ Title = "Guard Color", Default = ESPColors.Guard, Callback = function(color) ESPColors.Guard = color end })
    ESPMain:ColorPicker({ Title = "Detective Color", Default = ESPColors.Detective, Callback = function(color) ESPColors.Detective = color end })
    ESPMain:ColorPicker({ Title = "Frontman Color", Default = ESPColors.Frontman, Callback = function(color) ESPColors.Frontman = color end })
    ESPMain:ColorPicker({ Title = "Baby Carrier Color", Default = ESPColors.BabyCarrier, Callback = function(color) ESPColors.BabyCarrier = color end })
    ESPMain:ColorPicker({ Title = "Glassmaker Color", Default = ESPColors.Glassmaker, Callback = function(color) ESPColors.Glassmaker = color end })

    ESPMain:Toggle({ Title = "ESP Player", Default = false, Callback = function(state) ESPConfig.Player = state end })
    ESPMain:Toggle({ Title = "ESP Guard", Default = false, Callback = function(state) ESPConfig.Guard = state end })
    ESPMain:Toggle({ Title = "ESP Detective", Default = false, Callback = function(state) ESPConfig.Detective = state end })
    ESPMain:Toggle({ Title = "ESP Frontman", Default = false, Callback = function(state) ESPConfig.Frontman = state end })
    ESPMain:Toggle({ Title = "ESP Baby Carrier", Default = false, Callback = function(state) ESPConfig.BabyCarrier = state end })
    ESPMain:Toggle({ Title = "ESP Glassmaker", Default = false, Callback = function(state) ESPConfig.Glassmaker = state end })

    RunService.Heartbeat:Connect(function(dt)
        local anyEnabled = ESPConfig.Player or ESPConfig.Guard or ESPConfig.Detective or ESPConfig.Frontman or ESPConfig.BabyCarrier or ESPConfig.Glassmaker
        
        if not anyEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer then clearESP(plr.Character) end
            end
            return
        end
        
        updateAccumulator += dt
        if updateAccumulator < 0.2 then return end
        updateAccumulator = 0

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                local char = plr.Character
                if not char then continue end
                local root = char:FindFirstChild("HumanoidRootPart")
                local hum = char:FindFirstChildOfClass("Humanoid")
                if not root or not hum then continue end

                local teamName = plr.Team and plr.Team.Name or "NoTeam"
                local isPlayerTeam = (teamName == "Player")
                local isGuard = (teamName == "Guard")
                local isDetective = (teamName == "Detective")
                local isFrontman = plr:GetAttribute("IsFrontman") or (teamName == "Frontman")
                local babyBack = char:FindFirstChild("BabyBack", true)
                local glassmaker = char:FindFirstChild("Glassmaker", true)
                local hpText = "\n" .. plr.Name .. " | " .. math.floor(hum.Health) .. " HP"

                local label = nil
                local color = nil
                local espKey = nil

                if glassmaker and babyBack then
                    if ESPConfig.Glassmaker and ESPConfig.BabyCarrier then
                        label = "Glassmaker|Baby"
                        color = ESPColors.Glassmaker
                        espKey = "Glassmaker"
                    elseif ESPConfig.Glassmaker then
                        label = "Glassmaker"
                        color = ESPColors.Glassmaker
                        espKey = "Glassmaker"
                    elseif ESPConfig.BabyCarrier then
                        label = "Carried Baby"
                        color = ESPColors.BabyCarrier
                        espKey = "BabyCarrier"
                    end
                elseif glassmaker then
                    if ESPConfig.Glassmaker then
                        label = "Glassmaker"
                        color = ESPColors.Glassmaker
                        espKey = "Glassmaker"
                    end
                elseif babyBack then
                    if ESPConfig.BabyCarrier then
                        label = "Carried Baby"
                        color = ESPColors.BabyCarrier
                        espKey = "BabyCarrier"
                    end
                elseif isFrontman and isGuard then
                    if ESPConfig.Frontman and ESPConfig.Guard then
                        label = "Frontman|Guard"
                        color = ESPColors.Frontman
                        espKey = "Frontman"
                    elseif ESPConfig.Frontman then
                        label = "Frontman"
                        color = ESPColors.Frontman
                        espKey = "Frontman"
                    elseif ESPConfig.Guard then
                        label = "Guard"
                        color = ESPColors.Guard
                        espKey = "Guard"
                    end
                elseif isFrontman then
                    if ESPConfig.Frontman then
                        label = "Frontman"
                        color = ESPColors.Frontman
                        espKey = "Frontman"
                    end
                elseif isGuard then
                    if ESPConfig.Guard then
                        label = "Guard"
                        color = ESPColors.Guard
                        espKey = "Guard"
                    end
                elseif isDetective then
                    if ESPConfig.Detective then
                        label = "Detective"
                        color = ESPColors.Detective
                        espKey = "Detective"
                    end
                elseif isPlayerTeam then
                    if ESPConfig.Player then
                        label = "Player"
                        color = ESPColors.Player
                        espKey = "Player"
                    end
                end

                if label then
                    createESP(char, espKey, color, label .. hpText)
                    for _, key in ipairs({"Player", "Guard", "Detective", "Frontman", "BabyCarrier", "Glassmaker"}) do
                        if key ~= espKey then removeESP(char, key) end
                    end
                else
                    for _, key in ipairs({"Player", "Guard", "Detective", "Frontman", "BabyCarrier", "Glassmaker"}) do
                        removeESP(char, key)
                    end
                end
            end
        end
    end)

    Players.PlayerRemoving:Connect(function(plr)
        clearESP(plr.Character)
    end)
end

do
    local DetectiveTab = Window:CreateTab({ Title = "Detective", Icon = "hat-glasses" })
    local DetectiveMain = DetectiveTab:CreateSubTab({ Title = "Main", Icon = "hat-glasses", Default = true })
    local DetectiveESP = DetectiveTab:CreateSubTab({ Title = "ESP", Icon = "eye", Default = false })

    local function getExactPrompt(obj)
        if not obj then return nil end
        local p = obj:FindFirstChildOfClass("ProximityPrompt")
        if p then return p end
        for _, desc in ipairs(obj:GetChildren()) do
            local childPrompt = desc:FindFirstChildOfClass("ProximityPrompt")
            if childPrompt then return childPrompt end
        end
        return nil
    end

    local function hasGuard()
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr.Team and plr.Team.Name == "Guard" then return true end
        end
        return false
    end

    DetectiveMain:Button({
        Title = "Collect Evidence",
        Description = "Only Working If there's A Guard",
        Callback = function()
            task.spawn(function()
                if not hasGuard() then
                    Window:Notify({
                        Title = "No Guard",
                        Content = "There Is No Guard. You Will Die!",
                        Duration = 10
                    })
                    return
                end

                local char = LocalPlayer.Character
                if not char then return end
                
                local evidenceFolder = Workspace:FindFirstChild("Data") 
                    and Workspace.Data:FindFirstChild("Detective") 
                    and Workspace.Data.Detective:FindFirstChild("Evidence") 
                    and Workspace.Data.Detective.Evidence:FindFirstChild("Instances")
                
                if evidenceFolder then
                    local count = 0
                    
                    for _, ev in ipairs(evidenceFolder:GetChildren()) do
                        if count >= 8 or not char.Parent then break end
                        
                        if ev and ev.Parent then
                            local evCFrame
                            if ev:IsA("BasePart") then 
                                evCFrame = ev.CFrame
                            elseif ev:IsA("Model") then 
                                evCFrame = ev:GetPivot() 
                            end
                            
                            if evCFrame then
                                char:PivotTo(evCFrame + Vector3.new(0, 3, 0))
                                task.wait(0.5)
                                
                                local evPrompt = getExactPrompt(ev)
                                if evPrompt and evPrompt.Enabled then
                                    pcall(function()
                                        if fireproximityprompt then 
                                            fireproximityprompt(evPrompt)
                                        else 
                                            evPrompt:InputHoldBegin()
                                            task.wait(evPrompt.HoldDuration + 0.05)
                                            evPrompt:InputHoldEnd() 
                                        end
                                    end)
                                end
                                
                                task.wait(0.5)
                                count = count + 1
                            end
                        end
                    end
                end
            end)
        end
    })

    DetectiveMain:Button({
        Title = "Deposit Evidence",
        Callback = function()
            task.spawn(function()
                local char = LocalPlayer.Character
                if not char then return end
                
                local rearPart = Workspace:FindFirstChild("Data") and Workspace.Data:FindFirstChild("Detective") and Workspace.Data.Detective:FindFirstChild("Boat") and Workspace.Data.Detective.Boat:FindFirstChild("Speedy Bowrider") and Workspace.Data.Detective.Boat["Speedy Bowrider"]:FindFirstChild("RearPart")
                
                if rearPart then
                    char:PivotTo(rearPart.CFrame + Vector3.new(0, 3, 0))
                    task.wait(0.3)
                    
                    local boatPrompt = getExactPrompt(rearPart)
                    if boatPrompt and boatPrompt.Enabled then
                        pcall(function()
                            if fireproximityprompt then fireproximityprompt(boatPrompt)
                            else boatPrompt:InputHoldBegin(); task.wait(boatPrompt.HoldDuration + 0.05); boatPrompt:InputHoldEnd() end
                        end)
                    end
                    task.wait(0.5)
                end
            end)
        end
    })

    local evidenceEspEnabled = false
    local evidenceHighlights = {}
    local evidenceConnections = {}

    local function clearEvidenceESP()
        for _, conn in ipairs(evidenceConnections) do pcall(function() conn:Disconnect() end) end
        table.clear(evidenceConnections)
        for _, hl in pairs(evidenceHighlights) do pcall(function() hl:Destroy() end) end
        table.clear(evidenceHighlights)
    end

    local function applyEvidenceHighlight(obj)
        if not obj or evidenceHighlights[obj] then return end
        
        if obj:IsA("BasePart") or obj:IsA("Model") then
            local hl = Instance.new("Highlight")
            hl.Name = "EvidenceESP"
            hl.FillColor = Color3.fromRGB(255, 255, 0)
            hl.OutlineColor = Color3.fromRGB(255, 255, 0)
            hl.FillTransparency = 0.5
            hl.OutlineTransparency = 0
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            hl.Adornee = obj
            hl.Parent = obj
            
            evidenceHighlights[obj] = hl
        end
    end

    DetectiveESP:Toggle({
        Title = "ESP Evidence",
        Default = false,
        Callback = function(state)
            evidenceEspEnabled = state
            clearEvidenceESP()
            
            if not evidenceEspEnabled then return end
            
            task.spawn(function()
                local data = Workspace:FindFirstChild("Data")
                local detective = data and data:FindFirstChild("Detective")
                local evidence = detective and detective:FindFirstChild("Evidence")
                local instances = evidence and evidence:FindFirstChild("Instances")
                
                if instances then
                    for _, obj in ipairs(instances:GetChildren()) do
                        applyEvidenceHighlight(obj)
                    end
                    
                    table.insert(evidenceConnections, instances.ChildAdded:Connect(function(obj)
                        if evidenceEspEnabled then
                            applyEvidenceHighlight(obj)
                        end
                    end))
                end
            end)
        end
    })

    local detectiveActive = false
    local detectiveConn = nil

    DetectiveESP:Toggle({
        Title = "ESP Island",
        Default = false,
        Callback = function(state)
            detectiveActive = state
            if detectiveConn then detectiveConn:Disconnect() detectiveConn = nil end
            
            if not detectiveActive then
                pcall(function()
                    local det = Workspace:FindFirstChild("Data") 
                        and Workspace.Data:FindFirstChild("FinalFightTP") 
                        and Workspace.Data.FinalFightTP:FindFirstChild("DetectiveTp")
                    if det then
                        if det:FindFirstChild("KazeDetectiveESP") then
                            det.KazeDetectiveESP:Destroy()
                        end
                        if det:FindFirstChild("KazeDetectiveBillboard") then
                            det.KazeDetectiveBillboard:Destroy()
                        end
                    end
                end)
            else
                detectiveConn = RunService.Heartbeat:Connect(function()
                    if not detectiveActive then return end
                    pcall(function()
                        local det = Workspace:FindFirstChild("Data") 
                            and Workspace.Data:FindFirstChild("FinalFightTP") 
                            and Workspace.Data.FinalFightTP:FindFirstChild("DetectiveTp")
                        if det then
                            if not det:FindFirstChild("KazeDetectiveESP") then
                                local hl = Instance.new("Highlight")
                                hl.Name = "KazeDetectiveESP"
                                hl.FillColor = Color3.fromRGB(0, 255, 128)
                                hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                                hl.FillTransparency = 0.4
                                hl.OutlineTransparency = 0
                                hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                                hl.Parent = det
                            end
                            if not det:FindFirstChild("KazeDetectiveBillboard") then
                                local bb = Instance.new("BillboardGui")
                                bb.Name = "KazeDetectiveBillboard"
                                bb.Size = UDim2.new(0, 100, 0, 40)
                                bb.StudsOffset = Vector3.new(0, 3, 0)
                                bb.AlwaysOnTop = true
                                bb.Parent = det

                                local txt = Instance.new("TextLabel")
                                txt.Size = UDim2.new(1, 0, 1, 0)
                                txt.BackgroundTransparency = 1
                                txt.Font = Enum.Font.GothamBold
                                txt.Text = "Island"
                                txt.TextColor3 = Color3.fromRGB(255, 255, 255)
                                txt.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                                txt.TextStrokeTransparency = 0
                                txt.TextSize = 16
                                txt.Parent = bb
                            end
                        end
                    end)
                end)
            end
        end
    })
end

do
    local GuardTab = Window:CreateTab({ Title = "Guard", Icon = "venetian-mask" })
    local GuardMain = GuardTab:CreateSubTab({ Title = "Main", Icon = "venetian-mask", Default = true })

    local autoCleanEnabled = false
    local cleanConn = nil
    local cleanThrottle = 0

    GuardMain:Toggle({
        Title = "Auto Clean Near Dead Bodies", Default = false,
        Callback = function(state)
            autoCleanEnabled = state
            if cleanConn then cleanConn:Disconnect() cleanConn = nil end
            if not autoCleanEnabled then return end

            cleanConn = RunService.Heartbeat:Connect(function()
                if not autoCleanEnabled then return end
                local now = tick()
                if now - cleanThrottle < 0.5 then return end
                cleanThrottle = now

                local data = Workspace:FindFirstChild("Data")
                local deadFolder = data and data:FindFirstChild("DeadCharacters")
                if not deadFolder then return end

                for _, body in ipairs(deadFolder:GetChildren()) do
                    if body and body:IsA("Model") then
                        local prompt = body:FindFirstChildWhichIsA("ProximityPrompt", true)
                        if prompt and prompt.Enabled then
                            pcall(function()
                                prompt.MaxActivationDistance = 10000
                                prompt.RequiresLineOfSight = false
                            end)
                            pcall(fireproximityprompt, prompt)
                        end
                    end
                end
            end)
        end
    })

    local autoBurnEnabled = false
    local burnConn = nil
    local burnThrottle = 0
    local burnState = "tp1"

    GuardMain:Toggle({
        Title = "Auto Burn Coffins", Default = false,
        Callback = function(state)
            autoBurnEnabled = state
            if burnConn then burnConn:Disconnect() burnConn = nil end
            if not autoBurnEnabled then return end

            burnConn = RunService.Heartbeat:Connect(function()
                if not autoBurnEnabled then return end
                local now = tick()
                if now - burnThrottle < 0.2 then return end
                burnThrottle = now

                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                local data = Workspace:FindFirstChild("Data")
                local incRoom = data and data:FindFirstChild("IncinerationRoom")
                local pickupFolder = incRoom and incRoom:FindFirstChild("PickupCoffins")

                if burnState == "tp1" then
                    if pickupFolder and #pickupFolder:GetChildren() > 0 then
                        hrp.AssemblyLinearVelocity = Vector3.zero
                        hrp.AssemblyAngularVelocity = Vector3.zero
                        hrp.CFrame = CFrame.new(8119, 82, 3578)
                        burnState = "pick"
                    end
                elseif burnState == "pick" then
                    local picked = false
                    if pickupFolder then
                        for _, child in ipairs(pickupFolder:GetChildren()) do
                            local prompt = child:FindFirstChildWhichIsA("ProximityPrompt", true)
                            if prompt and prompt.Enabled then
                                pcall(fireproximityprompt, prompt)
                                picked = true
                                break
                            end
                        end
                    end
                    burnState = picked and "tp2" or "tp1"
                elseif burnState == "tp2" then
                    hrp.AssemblyLinearVelocity = Vector3.zero
                    hrp.AssemblyAngularVelocity = Vector3.zero
                    hrp.CFrame = CFrame.new(8115, 81, 3551)
                    burnState = "burn"
                elseif burnState == "burn" then
                    local nearestPrompt = nil
                    local shortestDist = 5
                    if incRoom then
                        for _, desc in ipairs(incRoom:GetDescendants()) do
                            if desc:IsA("ProximityPrompt") then
                                local parentPart = desc.Parent
                                if parentPart and parentPart:IsA("BasePart") then
                                    local dist = (parentPart.Position - hrp.Position).Magnitude
                                    if dist <= 5 and dist < shortestDist then
                                        shortestDist = dist
                                        nearestPrompt = desc
                                    end
                                end
                            end
                        end
                    end
                    if nearestPrompt and nearestPrompt.Enabled then
                        pcall(fireproximityprompt, nearestPrompt)
                    end
                    if not char:FindFirstChild("Coffin", true) then
                        burnState = "tp1"
                    end
                end
            end)
        end
    })

    local GuardKitchen = GuardTab:CreateSubTab({ Title = "Kitchen", Icon = "chef-hat", Default = false })

    GuardKitchen:Button({
        Title = "Auto Kitchen",
        Callback = function()
            task.spawn(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                local kitchen = Workspace:FindFirstChild("Data") and Workspace.Data:FindFirstChild("Kitchen")
                if not kitchen then return end
                local boxes = kitchen:FindFirstChild("Boxes")
                local pots = kitchen:FindFirstChild("Pots")
                if not boxes or not pots then return end

                local potTargets = {
                    {pos = Vector3.new(8198, 101, 3642)},
                    {pos = Vector3.new(8203, 101, 3643)},
                    {pos = Vector3.new(8207, 101, 3642)},
                    {pos = Vector3.new(8197, 101, 3656)},
                    {pos = Vector3.new(8203, 101, 3656)},
                    {pos = Vector3.new(8208, 101, 3656)}
                }

                local function triggerNearestPrompt(parentObj, targetPos)
                    local closest, dist = nil, math.huge
                    for _, desc in ipairs(parentObj:GetDescendants()) do
                        if desc:IsA("ProximityPrompt") and desc.Enabled then
                            local pPos = desc.Parent:IsA("BasePart") and desc.Parent.Position or (desc.Parent:IsA("Model") and desc.Parent:GetPivot().Position)
                            if pPos then
                                local d = (pPos - targetPos).Magnitude
                                if d < dist then
                                    dist = d
                                    closest = desc
                                end
                            end
                        end
                    end
                    if closest then pcall(fireproximityprompt, closest) end
                end

                local function grabIngredients()
                    hrp.AssemblyLinearVelocity = Vector3.zero
                    hrp.AssemblyAngularVelocity = Vector3.zero
                    hrp.CFrame = CFrame.new(8199, 101, 3628)
                    task.wait(0.25)

                    local grabbedVeg, grabbedBeef = false, false
                    for _, model in ipairs(boxes:GetChildren()) do
                        if not grabbedVeg and model.Name == "Vegetables" then
                            local prompt = model:FindFirstChildWhichIsA("ProximityPrompt", true)
                            if prompt and prompt.Enabled then
                                pcall(fireproximityprompt, prompt)
                                grabbedVeg = true
                                task.wait(0.15)
                            end
                        elseif not grabbedBeef and model.Name == "Beef" then
                            local prompt = model:FindFirstChildWhichIsA("ProximityPrompt", true)
                            if prompt and prompt.Enabled then
                                pcall(fireproximityprompt, prompt)
                                grabbedBeef = true
                                task.wait(0.15)
                            end
                        end
                        if grabbedVeg and grabbedBeef then break end
                    end
                end

                for _, target in ipairs(potTargets) do
                    grabIngredients()
                    hrp.AssemblyLinearVelocity = Vector3.zero
                    hrp.AssemblyAngularVelocity = Vector3.zero
                    hrp.CFrame = CFrame.new(target.pos)
                    task.wait(0.25)
                    triggerNearestPrompt(pots, target.pos)
                    task.wait(0.2)
                end
            end)
        end
    })

    local autoStoreEnabled = false
    local storeConn = nil
    local storeState = "idle"
    local storePot = nil

    GuardKitchen:Toggle({
        Title = "Auto Store Cooked Food", Default = false,
        Callback = function(state)
            autoStoreEnabled = state
            if storeConn then storeConn:Disconnect() storeConn = nil end
            if not autoStoreEnabled then
                storeState = "idle"
                storePot = nil
                return
            end

            storeConn = RunService.Heartbeat:Connect(function()
                if not autoStoreEnabled then return end

                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                local potsFolder = Workspace:FindFirstChild("Data") and Workspace.Data:FindFirstChild("Kitchen") and Workspace.Data.Kitchen:FindFirstChild("Pots")
                local storePart = Workspace:FindFirstChild("Data") and Workspace.Data:FindFirstChild("GuardQuarters") and Workspace.Data.GuardQuarters:FindFirstChild("Armoury") and Workspace.Data.GuardQuarters.Armoury:FindFirstChild("Misc") and Workspace.Data.GuardQuarters.Armoury.Misc:FindFirstChild("StoreFood")
                if not potsFolder or not storePart then return end

                if storeState == "idle" then
                    for _, pot in ipairs(potsFolder:GetChildren()) do
                        if pot.Name == "Pot" then
                            local takePrompt = pot:FindFirstChild("TakeFoodPrompt")
                            if takePrompt and takePrompt.Enabled then
                                storePot = pot
                                storeState = "take"
                                break
                            end
                        end
                    end
                elseif storeState == "take" then
                    local potPart = storePot:FindFirstChildWhichIsA("BasePart", true)
                    if potPart then
                        hrp.AssemblyLinearVelocity = Vector3.zero
                        hrp.AssemblyAngularVelocity = Vector3.zero
                        hrp.CFrame = potPart.CFrame + Vector3.new(0, 3, 0)
                        local takePrompt = storePot:FindFirstChild("TakeFoodPrompt")
                        if takePrompt then pcall(fireproximityprompt, takePrompt) end
                        storeState = "wait_plate"
                    end
                elseif storeState == "wait_plate" then
                    if char:FindFirstChild("Plate") then
                        storeState = "teleport"
                    end
                elseif storeState == "teleport" then
                    hrp.AssemblyLinearVelocity = Vector3.zero
                    hrp.AssemblyAngularVelocity = Vector3.zero
                    hrp.CFrame = CFrame.new(8218, 101, 3648)
                    storeState = "store"
                elseif storeState == "store" then
                    local storePrompt = storePart:FindFirstChildWhichIsA("ProximityPrompt", true)
                    if storePrompt then pcall(fireproximityprompt, storePrompt) end
                    storeState = "idle"
                    storePot = nil
                end
            end)
        end
    })
end


selectTab(1)

--// abrir / minimizar --------------------------------------------------------
local opened = false
local function setOpen(v)
    opened = v
    if v then
        shell.Visible = true
        tween(shellScale, 0.4, { Scale = 1 }, Enum.EasingStyle.Back)
        tween(shell, 0.25, { GroupTransparency = 0 })
    else
        tween(shellScale, 0.2, { Scale = 0.85 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local t = tween(shell, 0.2, { GroupTransparency = 1 })
        t.Completed:Connect(function()
            if not opened then shell.Visible = false end
        end)
    end
end

bind(btnMin.Activated, function() setOpen(false) end)
bind(btnClose.Activated, askClose)
makeDraggable(dragZone, shell)

--// ícone flutuante ----------------------------------------------------------
local iconY = math.max(56, math.floor(sh * 0.2)) -- um pouco mais para cima
icon = create("Frame", {
    Name = "Icon", Size = UDim2.fromOffset(54, 54), Position = UDim2.fromOffset(sw + 70, iconY),
    BackgroundColor3 = THEME.white, ZIndex = 20,
}, gui)
round(icon, 7)
local iconGrad = accent(icon, 45, true) -- borda em duas cores que gira (só nos primeiros 30s)
local iconScale = create("UIScale", { Scale = 1 }, icon)

-- ondas quadradas que se expandem ao redor do ícone (só nos primeiros 30s)
local waves, waveTweens = {}, {}
local function startWave(delay)
    local w = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(54, 54),
        BackgroundTransparency = 1, ZIndex = 19,
    }, icon)
    round(w, 7)
    local ws = stroke(w, THEME.white, 2, 1)
    accent(ws, 0, true)
    table.insert(waves, w)
    task.delay(delay, function()
        if not w.Parent then return end
        ws.Transparency = 0.2
        local info = TweenInfo.new(1.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1)
        local t1 = TweenService:Create(w, info, { Size = UDim2.fromOffset(90, 90) })
        local t2 = TweenService:Create(ws, info, { Transparency = 1 })
        table.insert(waveTweens, t1)
        table.insert(waveTweens, t2)
        t1:Play()
        t2:Play()
    end)
end
startWave(0)
startWave(0.9)

local inner = create("Frame", {
    Size = UDim2.new(1, -6, 1, -6), Position = UDim2.fromOffset(3, 3), BackgroundColor3 = THEME.bg, ZIndex = 21,
}, icon)
round(inner, 5)
-- A imagem é o único conteúdo do ícone desde a criação: sem letra ou fallback visual.
local iconImage = create("ImageLabel", {
    Size = UDim2.new(1, -4, 1, -4), Position = UDim2.fromOffset(2, 2), BackgroundTransparency = 1,
    Image = "rbxthumb://type=Asset&id=122002617940595&w=420&h=420",
    ImageTransparency = 0, ScaleType = Enum.ScaleType.Fit, ZIndex = 23,
}, inner)
round(iconImage, 4)

task.spawn(function()
    local ContentProvider = game:GetService("ContentProvider")
    local candidates = {
        "rbxthumb://type=Asset&id=122002617940595&w=420&h=420",
        "rbxassetid://122002617940595",
    }

    for _, imageUri in ipairs(candidates) do
        if not iconImage.Parent then return end
        iconImage.Image = imageUri
        local loaded = false
        local ok = pcall(function()
            ContentProvider:PreloadAsync({ iconImage }, function(_, status)
                if status == Enum.AssetFetchStatus.Success then loaded = true end
            end)
        end)
        if ok and (loaded or iconImage.IsLoaded) then
            iconImage.ImageTransparency = 0
            return
        end
    end
    -- Se o Roblox não disponibilizar o asset, mantém o espaço sem exibir outro símbolo.
    iconImage.Image = ""
end)

-- depois de 30 segundos a animação para e o ícone fica parado
task.delay(30, function()
    for _, tw in ipairs(waveTweens) do tw:Cancel() end
    for _, w in ipairs(waves) do
        if w.Parent then w:Destroy() end
    end
    for i = #spinners, 1, -1 do
        if spinners[i] == iconGrad then table.remove(spinners, i) end
    end
    iconGrad.Rotation = 45
end)

local iconHit = create("TextButton", {
    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 30,
}, icon)

local function snapIcon()
    local s = screen()
    local cx = icon.Position.X.Offset + 27
    local x = (cx < s.X / 2) and 10 or (s.X - 64)
    tween(icon, 0.4, { Position = UDim2.fromOffset(x, icon.Position.Y.Offset) }, Enum.EasingStyle.Back)
end

makeDraggable(iconHit, icon, {
    onTap = function()
        tween(iconScale, 0.1, { Scale = 0.88 }).Completed:Connect(function()
            tween(iconScale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
        end)
        setOpen(not opened)
    end,
    onDrop = snapIcon,
})

--// animação contínua das bordas ---------------------------------------------
bind(RunService.Heartbeat, function(dt)
    for _, g in ipairs(spinners) do
        if g.Parent then g.Rotation = (g.Rotation + dt * 70) % 360 end
    end
end)

--// entrada ------------------------------------------------------------------
tween(icon, 0.6, { Position = UDim2.fromOffset(sw - 64, iconY) }, Enum.EasingStyle.Back)
task.delay(0.5, function()
    if gui.Parent then
        setOpen(true)
        notify("MONTE carregado")
    end
end)
