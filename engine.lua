-- engine.lua : runtime que executa projetos do Pocket Code (Catrobat) no LÖVE.
-- Os scripts de cada cena são gerados em scenes/sN.lua pelo transpile.py.

local R = {}

R.W, R.H = 2400, 1080          -- resolução virtual do palco (ajustada em R.init)
R.vars = {}                    -- variáveis do programa (globais, como no Pocket Code)
R.cur = nil                    -- thread em execução
R.curInst = nil                -- instância de cena em execução
R.instances = {}               -- nome da cena -> instância (ativa ou pausada)
R.current = nil                -- instância visível
R.pending = nil                -- troca de cena solicitada

local floor, max, min = math.floor, math.max, math.min

------------------------------------------------------------------ conversões
local function num(x)
  local t = type(x)
  if t == "number" then return x end
  if t == "boolean" then return x and 1 or 0 end
  if t == "string" then return tonumber(x) or 0 end
  return 0
end
R.N = num

local function str(x)
  local t = type(x)
  if t == "string" then return x end
  if t == "number" then
    if x ~= x then return "NaN" end
    if x == math.huge then return "Infinity" end
    if x == -math.huge then return "-Infinity" end
    if x == floor(x) and math.abs(x) < 1e15 then return string.format("%d", x) end
    local s = string.format("%.10f", x):gsub("0+$", ""):gsub("%.$", "")
    return s
  end
  if t == "boolean" then return x and "1" or "0" end
  return "0"
end
R.S = str

function R.VAL(x)
  if type(x) == "boolean" then return x and 1 or 0 end
  return x
end

function R.T(x)
  local t = type(x)
  if t == "boolean" then return x end
  if t == "number" then return x ~= 0 end
  if t == "string" then return num(x) ~= 0 end
  return false
end

-- numérico se for número, booleano ou string numérica
local function asnum(x)
  local t = type(x)
  if t == "number" then return x end
  if t == "boolean" then return x and 1 or 0 end
  if t == "string" then return tonumber(x) end
  return nil
end

function R.eq(a, b)
  local na, nb = asnum(a), asnum(b)
  if na and nb then return na == nb end
  return str(a) == str(b)
end
function R.ne(a, b) return not R.eq(a, b) end
function R.lt(a, b) return num(a) < num(b) end
function R.gt(a, b) return num(a) > num(b) end
function R.le(a, b) return num(a) <= num(b) end
function R.ge(a, b) return num(a) >= num(b) end
function R.mod(a, b) return a - floor(a / b) * b end
function R.round(x) return floor(x + 0.5) end
function R.sin(x) return math.sin(math.rad(x)) end
function R.cos(x) return math.cos(math.rad(x)) end
function R.tan(x) return math.tan(math.rad(x)) end
function R.length(x) return #str(x) end

function R.rand(a, b)
  if a > b then a, b = b, a end
  if a == floor(a) and b == floor(b) then
    return math.random(a, b)
  end
  return a + math.random() * (b - a)
end

------------------------------------------------------------------ sprite
local Sprite = {}
Sprite.__index = Sprite

function Sprite:setLook(i)
  if i >= 1 and i <= #self.looks then self.look = i end
end
function Sprite:nextLook()
  local n = #self.looks
  if n > 0 then self.look = self.look % n + 1 end
end
function Sprite:prevLook()
  local n = #self.looks
  if n > 0 then self.look = (self.look - 2) % n + 1 end
end
function Sprite:setSize(v) self.size = max(0, v) end
function Sprite:setGhost(v) self.ghost = max(0, min(100, v)) end

local function newSprite(def)
  return setmetatable({
    def = def, name = def.name, looks = def.looks,
    x = 0, y = 0, size = 100, rot = 0, ghost = 0, visible = true,
    look = (#def.looks > 0) and 1 or 0,
    running = {}, threads = {}, condState = {},
  }, Sprite)
end

------------------------------------------------------------------ threads (scripts)
local function spawn(inst, sp, scr)
  local old = sp.running[scr]
  if old then old.dead = true end
  local th = { co = coroutine.create(scr.fn), wake = inst.time, scr = scr, sp = sp }
  sp.running[scr] = th
  sp.threads[#sp.threads + 1] = th
  return th
end

local function runThread(inst, sp, th)
  R.cur, R.curInst = th, inst
  local ok, err = coroutine.resume(th.co, sp)
  if not ok then
    print("[script error] " .. sp.name .. ": " .. tostring(err))
    R.lastError = sp.name .. ": " .. tostring(err)
    th.dead = true
  elseif coroutine.status(th.co) == "dead" then
    th.dead = true
  end
  if th.dead and sp.running[th.scr] == th then sp.running[th.scr] = nil end
end

function R.wait(sec)
  local th = R.cur
  th.wake = R.curInst.time + (sec > 0 and sec or 0)
  coroutine.yield()
end

function R.frame()
  local th = R.cur
  th.wake = R.curInst.time
  coroutine.yield()
end

function R.glide(sp, x, y, dur)
  if dur <= 0 then sp.x, sp.y = x, y; return end
  local inst = R.curInst
  local x0, y0, t0 = sp.x, sp.y, inst.time
  while true do
    R.frame()
    local e = inst.time - t0
    if e >= dur then sp.x, sp.y = x, y; return end
    local k = e / dur
    sp.x, sp.y = x0 + (x - x0) * k, y0 + (y - y0) * k
  end
end

function R.broadcast(msg)
  local inst = R.curInst
  for _, sp in ipairs(inst.sprites) do
    for _, scr in ipairs(sp.def.scripts) do
      if scr.t == "msg" and scr.m == msg then spawn(inst, sp, scr) end
    end
  end
end

------------------------------------------------------------------ textos de variáveis
function R.showText(name, x, y, size, color, align)
  local inst = R.curInst
  local t = inst.texts[name] or {}
  t.x, t.y = x, y
  if size then t.size = size end
  if color then t.color = color end
  if align then t.align = align end
  t.size = t.size or 100
  inst.texts[name] = t
  inst.textOrder = nil
end
function R.hideText(name)
  local inst = R.curInst
  inst.texts[name] = nil
  inst.textOrder = nil
end

------------------------------------------------------------------ persistência (variáveis do aparelho)
local DEV_FILE = "devicevars.lua"

local function serialize(t)
  local out = { "return {" }
  for k, v in pairs(t) do
    if type(v) == "number" then
      out[#out + 1] = string.format("[%q]=%.14g,", k, v)
    else
      out[#out + 1] = string.format("[%q]=%q,", k, tostring(v))
    end
  end
  out[#out + 1] = "}"
  return table.concat(out, "\n")
end

function R.readDevice(name)
  local key = R.game.devkeys[name]
  if key then
    local v = R.device[key]
    if v ~= nil then R.vars[name] = v end
  end
end

function R.writeDevice(name)
  local key = R.game.devkeys[name]
  if key then
    R.device[key] = R.vars[name]
    pcall(love.filesystem.write, DEV_FILE, serialize(R.device))
  end
end

------------------------------------------------------------------ imagens (cache com limite de memória)
local imginfo
local texCache, texBytes, frameNo = {}, 0, 0
-- No navegador (love.js) a memória é bem menor que no desktop/Android.
local TEX_BUDGET = (love.system.getOS() == "Web" and 160 or 420) * 1024 * 1024

local function getTexture(file)
  local c = texCache[file]
  if c then c.used = frameNo; return c.img end
  local ok, img = pcall(love.graphics.newImage, file)
  if not ok then
    print("[imagem] falhou: " .. file)
    texCache[file] = { img = false, used = frameNo, bytes = 0 }
    return false
  end
  local info = imginfo[file]
  local bytes = info and (info[1] * info[2] * 4) or 0
  texCache[file] = { img = img, used = frameNo, bytes = bytes }
  texBytes = texBytes + bytes
  return img
end

local function trimTextures()
  if texBytes <= TEX_BUDGET then return end
  local list = {}
  for f, c in pairs(texCache) do
    if c.img and c.used < frameNo - 120 then list[#list + 1] = { f, c.used } end
  end
  table.sort(list, function(a, b) return a[2] < b[2] end)
  for _, e in ipairs(list) do
    if texBytes <= TEX_BUDGET * 0.8 then break end
    local c = texCache[e[1]]
    texBytes = texBytes - c.bytes
    c.img:release()
    texCache[e[1]] = nil
  end
end

------------------------------------------------------------------ sons
local function getSource(inst, sp, idx)
  local sd = sp.def.sounds[idx]
  if not sd then return nil end
  local src = inst.sources[sd.file]
  if not src then
    local kind = (sd.dur and sd.dur > 8) and "stream" or "static"
    local ok, s = pcall(love.audio.newSource, sd.file, kind)
    if not ok then print("[som] falhou: " .. sd.file); return nil end
    src = s
    inst.sources[sd.file] = src
  end
  return src
end

function R.playSound(sp, idx)
  local src = getSource(R.curInst, sp, idx)
  if src then src:stop(); src:play() end
end

function R.stopSound(sp, idx)
  local src = getSource(R.curInst, sp, idx)
  if src then src:stop() end
end

------------------------------------------------------------------ cenas
local sceneDefs = {}

local function loadSceneDef(name)
  local d = sceneDefs[name]
  if d then return d end
  for i, n in ipairs(R.game.scenes) do
    if n == name then
      d = require("scenes.s" .. i)
      sceneDefs[name] = d
      return d
    end
  end
  error("cena não encontrada: " .. tostring(name))
end

local function destroyInstance(inst)
  for _, src in pairs(inst.sources) do src:stop() end
  inst.dead = true
  for _, sp in ipairs(inst.sprites) do
    for _, th in ipairs(sp.threads) do th.dead = true end
  end
end

local function newInstance(name)
  local def = loadSceneDef(name)
  local inst = {
    name = name, def = def, sprites = {}, time = 0, paused = false, dead = false,
    texts = {}, sources = {}, resumeList = nil,
  }
  for i, od in ipairs(def.objects) do
    inst.sprites[i] = newSprite(od)
  end
  -- StartScripts começam todos no primeiro quadro, na ordem dos objetos
  for _, sp in ipairs(inst.sprites) do
    for _, scr in ipairs(sp.def.scripts) do
      if scr.t == "start" then spawn(inst, sp, scr) end
    end
  end
  -- primeira fatia dos StartScripts roda já, antes de qualquer condição ser avaliada
  for _, sp in ipairs(inst.sprites) do
    for _, th in ipairs(sp.threads) do
      if not th.dead then runThread(inst, sp, th) end
    end
  end
  return inst
end

local function pauseInstance(inst)
  inst.paused = true
  inst.resumeList = {}
  for _, src in pairs(inst.sources) do
    if src:isPlaying() then
      src:pause()
      inst.resumeList[#inst.resumeList + 1] = src
    end
  end
end

local function resumeInstance(inst)
  inst.paused = false
  for _, src in ipairs(inst.resumeList or {}) do src:play() end
  inst.resumeList = nil
end

local function switchScene(kind, name)
  local cur = R.current
  if cur then pauseInstance(cur) end
  local inst
  if kind == "transition" and R.instances[name] and not R.instances[name].dead then
    inst = R.instances[name]
    resumeInstance(inst)
  else
    if R.instances[name] then destroyInstance(R.instances[name]) end
    inst = newInstance(name)
    R.instances[name] = inst
  end
  R.current = inst
end

-- "Iniciar cena": começa a cena do zero e deixa a atual pausada.
function R.sceneStart(name)
  R.pending = R.pending or { "start", name }
  R.frame()
end

-- "Continuar cena": volta para a cena (de onde parou) ou inicia se ainda não existe.
function R.sceneTransition(name)
  R.pending = R.pending or { "transition", name }
  R.frame()
end

function R.exit()
  love.event.quit()
end

------------------------------------------------------------------ passo de simulação
local function stepInstance(inst, dt)
  inst.time = inst.time + min(dt, 0.1)
  for _, sp in ipairs(inst.sprites) do
    -- condições: dispara a cada transição falso -> verdadeiro
    for _, scr in ipairs(sp.def.scripts) do
      if scr.t == "cond" then
        local ok, v = pcall(scr.c, sp)
        if not ok then
          print("[cond error] " .. sp.name .. ": " .. tostring(v))
          v = false
        end
        if v and not sp.condState[scr] then spawn(inst, sp, scr) end
        sp.condState[scr] = v
      end
    end
    -- executa as threads do sprite
    local list = sp.threads
    local n = #list
    for i = 1, n do
      local th = list[i]
      if not th.dead and th.wake <= inst.time then
        runThread(inst, sp, th)
        if R.pending then return end
      end
    end
    -- compacta
    local j = 0
    for i = 1, #list do
      local th = list[i]
      if not th.dead then j = j + 1; list[j] = th end
    end
    for i = #list, j + 1, -1 do list[i] = nil end
  end
end

function R.update(dt)
  frameNo = frameNo + 1
  local inst = R.current
  if inst and not inst.paused then
    stepInstance(inst, dt)
  end
  if R.pending then
    local p = R.pending
    R.pending = nil
    switchScene(p[1], p[2])
  end
  if frameNo % 60 == 0 then trimTextures() end
end

------------------------------------------------------------------ toque
local function stageTransform()
  local w, h = love.graphics.getDimensions()
  local sc = min(w / R.W, h / R.H)
  local ox, oy = (w - R.W * sc) / 2, (h - R.H * sc) / 2
  return sc, ox, oy
end

local function hitSprite(sp, tx, ty)
  if not sp.visible or sp.look < 1 then return false end
  local file = sp.looks[sp.look]
  local info = file and imginfo[file]
  if not info then return false end
  local scale = sp.size / 100
  if scale <= 0 then return false end
  local vx, vy = tx - sp.x, -(ty - sp.y)     -- vetor em coordenadas de tela (y para baixo)
  local th = math.rad(sp.rot)
  local c, s = math.cos(th), math.sin(th)
  local lx = (vx * c + vy * s) / scale + info[1] / 2
  local ly = (-vx * s + vy * c) / scale + info[2] / 2
  if lx < 0 or ly < 0 or lx >= info[1] or ly >= info[2] then return false end
  local gx = floor(lx / info[1] * info[3])
  local gy = floor(ly / info[2] * info[4])
  return info[5]:byte(gy * info[3] + gx + 1) == 49
end

function R.press(px, py)
  local inst = R.current
  if not inst or inst.paused then return end
  local sc, ox, oy = stageTransform()
  local tx = (px - ox) / sc - R.W / 2
  local ty = R.H / 2 - (py - oy) / sc
  for i = #inst.sprites, 1, -1 do
    local sp = inst.sprites[i]
    if hitSprite(sp, tx, ty) then
      for _, scr in ipairs(sp.def.scripts) do
        if scr.t == "tap" then spawn(inst, sp, scr) end
      end
      return sp
    end
  end
end

------------------------------------------------------------------ desenho
local fonts = {}
local function getFont(px)
  px = max(8, floor(px + 0.5))
  local f = fonts[px]
  if not f then f = love.graphics.newFont(px); fonts[px] = f end
  return f
end

local function parseColor(c)
  c = tostring(c or "#FFFFFF")
  local r, g, b = c:match("^#?(%x%x)(%x%x)(%x%x)")
  if not r then return 1, 1, 1 end
  return tonumber(r, 16) / 255, tonumber(g, 16) / 255, tonumber(b, 16) / 255
end

local BASE_FONT = 40

function R.draw()
  local w, h = love.graphics.getDimensions()
  local sc, ox, oy = stageTransform()
  love.graphics.clear(0, 0, 0, 1)
  local inst = R.current
  if not inst then return end

  love.graphics.push()
  love.graphics.translate(ox, oy)
  love.graphics.scale(sc, sc)
  love.graphics.setScissor(ox, oy, R.W * sc, R.H * sc)

  local cx0, cy0 = R.W / 2, R.H / 2
  for _, sp in ipairs(inst.sprites) do
    if sp.visible and sp.look >= 1 and sp.ghost < 100 and sp.size > 0 then
      local file = sp.looks[sp.look]
      local img = file and getTexture(file)
      if img then
        love.graphics.setColor(1, 1, 1, 1 - sp.ghost / 100)
        local iw, ih = img:getDimensions()
        local s = sp.size / 100
        love.graphics.draw(img, cx0 + sp.x, cy0 - sp.y, math.rad(sp.rot), s, s, iw / 2, ih / 2)
      end
    end
  end

  -- textos de variáveis ficam acima de tudo
  for name, t in pairs(inst.texts) do
    local font = getFont(BASE_FONT * t.size / 100)
    love.graphics.setFont(font)
    love.graphics.setColor(parseColor(t.color))
    local text = str(R.vars[name])
    local tw = font:getWidth(text)
    local x = cx0 + t.x
    if t.align == 1 then x = x - tw / 2 elseif t.align == 2 then x = x - tw end
    love.graphics.print(text, x, cy0 - t.y)
  end

  love.graphics.setScissor()
  love.graphics.pop()
  love.graphics.setColor(1, 1, 1, 1)
end

------------------------------------------------------------------ inicialização
function R.init(game, info)
  R.game, imginfo = game, info
  R.W, R.H = game.width, game.height
  for _, n in ipairs(game.vars) do R.vars[n] = 0 end
  -- variáveis do aparelho: valores iniciais do projeto, sobrescritos pelo save
  R.device = {}
  for k, v in pairs(game.device) do R.device[k] = v end
  if love.filesystem.getInfo(DEV_FILE) then
    local ok, chunk = pcall(love.filesystem.load, DEV_FILE)
    if ok and chunk then
      local ok2, saved = pcall(chunk)
      if ok2 and type(saved) == "table" then
        for k, v in pairs(saved) do R.device[k] = v end
      end
    end
  end
  math.randomseed(os.time())
  love.graphics.setDefaultFilter("linear", "linear")
end

function R.start()
  R.curInst = nil
  local name = R.game.scenes[1]
  local inst = newInstance(name)
  R.instances[name] = inst
  R.current = inst
end

return R
