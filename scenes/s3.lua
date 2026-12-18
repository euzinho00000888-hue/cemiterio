-- GERADO automaticamente por transpile.py (Pocket Code -> LÖVE). Não edite à mão.
local R = require("engine")
local vars, N, S, T, VAL = R.vars, R.N, R.S, R.T, R.VAL
local EQ, NE, LT, GT, LE, GE, MOD, RAND = R.eq, R.ne, R.lt, R.gt, R.le, R.ge, R.mod, R.rand
local wait, frame, glide, broadcast = R.wait, R.frame, R.glide, R.broadcast

return {
  name = "Game over",
  objects = {
    {
      name = "Fundo", kind = "Sprite",
      looks = {},
      sounds = {},
      scripts = {
      },
    },
    {
      name = "52285", kind = "Sprite",
      looks = {"img/723b525752.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(300)
        end},
      },
    },
    {
      name = "52287", kind = "Sprite",
      looks = {"img/c7c687d050.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(200)
        s:setGhost(35)
        end},
        {t = "msg", m = "Mensagem 2", fn = function(s)
        s:setGhost(25)
        end},
      },
    },
    {
      name = "52269", kind = "Sprite",
      looks = {"img/60437f10ab.png", "img/76dc4c6117.png", "img/c72a882133.png", "img/d310ac2aa8.png", "img/5629be6fab.png"},
      sounds = {{file="snd/9372966cc3.ogg", dur=3.39}},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(152)
        s.x = 313; s.y = (-178)
        end},
        {t = "msg", m = "Mensagem 2 censura", fn = function(s)
        s.visible = false
        end},
        {t = "msg", m = "Mensagem 2", fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Zumbilian animação arma"], 4)) end, fn = function(s)
        s:setLook(4)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Zumbilian animação arma"], 3)) end, fn = function(s)
        s:setLook(3)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Zumbilian animação arma"], 2)) end, fn = function(s)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Zumbilian animação arma"], 1)) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "start", fn = function(s)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], true)) end, fn = function(s)
        wait(0.08)
        R.playSound(s, 1)
        local _n1 = math.floor(41)
        for _i1 = 1, _n1 do
          wait(0.08)
          vars["Zumbilian animação arma"] = VAL(RAND(1, 4))
          if _i1 < _n1 then frame() end
        end
        wait(0.5)
        s:setLook(5)
        wait(1.5)
        broadcast("Mensagem censura")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], false)) end, fn = function(s)
        wait(0.08)
        R.playSound(s, 1)
        local _n1 = math.floor(41)
        for _i1 = 1, _n1 do
          wait(0.08)
          vars["Zumbilian animação arma"] = VAL(RAND(1, 4))
          if _i1 < _n1 then frame() end
        end
        wait(0.5)
        s:setLook(5)
        wait(1.5)
        broadcast("mensagem 1")
        end},
      },
    },
    {
      name = "52274", kind = "Sprite",
      looks = {"img/d3bd610692.png", "img/9831e191db.png", "img/cc424e3bb1.png", "img/4bf1c198a5.png"},
      sounds = {{file="snd/7f1c5cda6f.ogg", dur=8.13}, {file="snd/bb0d436aac.ogg", dur=1.92}},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(135)
        s.x = 228; s.y = (-74)
        s:setGhost(100)
        end},
        {t = "msg", m = "Mensagem censura", fn = function(s)
        wait(8.5)
        R.playSound(s, 2)
        local _n1 = math.floor(3)
        for _i1 = 1, _n1 do
          wait(0.06)
          s:nextLook()
          if _i1 < _n1 then frame() end
        end
        wait(0.03)
        broadcast("Mensagem 2 censura")
        s.visible = false
        end},
        {t = "msg", m = "mensagem 1", fn = function(s)
        wait(8.5)
        R.playSound(s, 2)
        local _n1 = math.floor(3)
        for _i1 = 1, _n1 do
          wait(0.06)
          s:nextLook()
          if _i1 < _n1 then frame() end
        end
        wait(0.03)
        broadcast("Mensagem 2")
        s.visible = false
        end},
        {t = "msg", m = "Mensagem censura", fn = function(s)
        R.playSound(s, 1)
        local _n1 = math.floor(6)
        for _i1 = 1, _n1 do
          wait(0.5)
          s:setGhost(s.ghost + (-17))
          wait(0.3)
          if _i1 < _n1 then frame() end
        end
        end},
        {t = "msg", m = "mensagem 1", fn = function(s)
        R.playSound(s, 1)
        local _n1 = math.floor(6)
        for _i1 = 1, _n1 do
          wait(0.5)
          s:setGhost(s.ghost + (-17))
          wait(0.3)
          if _i1 < _n1 then frame() end
        end
        end},
      },
    },
    {
      name = "52304", kind = "Sprite",
      looks = {"img/d3b77a4edc.png", "img/67e243a9f6.png", "img/ee65bffbe7.png", "img/5167fb762f.png", "img/729614946d.png", "img/c1bddbe84e.png", "img/8ef3b852b3.png", "img/2fb6fd16aa.png"},
      sounds = {{file="snd/0f6f519e2e.ogg", dur=1.22}, {file="snd/4172bd0606.ogg", dur=0.38}, {file="snd/93d474f3eb.ogg", dur=8.13}},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(200)
        s.x = (-1991); s.y = 156
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], true)) end, fn = function(s)
        s:setLook(7)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], false)) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "msg", m = "Mensagem 2 censura", fn = function(s)
        s.x = (-40); s.y = (-35)
        wait(3.8)
        R.playSound(s, 1)
        wait(0.1)
        s:setLook(8)
        wait(4.5)
        wait(0.2)
        broadcast("Mensagem 3 censura")
        end},
        {t = "msg", m = "Mensagem 2", fn = function(s)
        s.x = (-40); s.y = (-35)
        wait(3.8)
        R.playSound(s, 1)
        wait(0.1)
        s:setLook(2)
        wait(4.5)
        s:setLook(3)
        wait(0.1)
        s:setLook(4)
        s:setSize(100)
        wait(0.1)
        broadcast("Mensagem 3")
        while true do
          s:setLook(5)
          s:setSize(100)
          wait(0.05)
          s:setSize(200)
          s:setLook(6)
          wait(0.05)
          frame()
        end
        end},
        {t = "msg", m = "Mensagem 3", fn = function(s)
        R.playSound(s, 2)
        wait(0.1)
        while true do
          R.playSound(s, 3)
          wait(8)
          frame()
        end
        end},
        {t = "msg", m = "Mensagem 3 censura", fn = function(s)
        glide(s, (-601), (-35), 1)
        end},
        {t = "msg", m = "Mensagem 3", fn = function(s)
        glide(s, (-601), (-35), 1)
        end},
      },
    },
    {
      name = "52318", kind = "Sprite",
      looks = {"img/018e82ccc4.png", "img/c77a5da9e0.png", "img/25edd4801b.png", "img/ba0456c983.png"},
      sounds = {},
      scripts = {
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s:setLook(4)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s:setLook(3)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "start", fn = function(s)
        s.x = 1679; s.y = 0
        end},
        {t = "msg", m = "Mensagem 3 censura", fn = function(s)
        glide(s, 672, 0, 1)
        end},
        {t = "msg", m = "Mensagem 3", fn = function(s)
        glide(s, 672, 0, 1)
        end},
        {t = "tap", fn = function(s)
        vars["Levels"] = VAL(0)
        vars["Scene menu"] = VAL("Level selector")
        R.writeDevice("Scene menu")
        wait(0.1)
        R.sceneTransition("Main menu")
        end},
      },
    },
    {
      name = "52287 (1)", kind = "Sprite",
      looks = {"img/c7c687d050.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(200)
        s:setGhost(0)
        wait(0.08)
        local _n1 = math.floor(7)
        for _i1 = 1, _n1 do
          wait(0.07)
          s:setGhost(s.ghost + 18)
          wait(0.07)
          if _i1 < _n1 then frame() end
        end
        s:setGhost(100)
        s.visible = false
        end},
      },
    },
  },
}
