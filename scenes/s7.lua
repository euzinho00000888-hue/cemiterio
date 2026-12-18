-- GERADO automaticamente por transpile.py (Pocket Code -> LÖVE). Não edite à mão.
local R = require("engine")
local vars, N, S, T, VAL = R.vars, R.N, R.S, R.T, R.VAL
local EQ, NE, LT, GT, LE, GE, MOD, RAND = R.eq, R.ne, R.lt, R.gt, R.le, R.ge, R.mod, R.rand
local wait, frame, glide, broadcast = R.wait, R.frame, R.glide, R.broadcast

return {
  name = "Extra",
  objects = {
    {
      name = "Fundo", kind = "Sprite",
      looks = {"img/972a49eda6.png"},
      sounds = {{file="snd/fc239b53dd.ogg", dur=10.31}, {file="snd/5f653cb88e.ogg", dur=101.01}},
      scripts = {
        {t = "start", fn = function(s)
        R.playSound(s, 1)
        wait(10.2)
        while true do
          R.playSound(s, 2)
          wait(100.9)
          frame()
        end
        end},
        {t = "start", fn = function(s)
        vars["Extra"] = VAL("select extra")
        end},
        {t = "msg", m = "mensagem 1", fn = function(s)
        R.stopSound(s, 2)
        R.stopSound(s, 1)
        end},
      },
    },
    {
      name = "75081", kind = "Sprite",
      looks = {"img/3adf76e874.png", "img/a720731c45.png", "img/ea40bde051.png", "img/2979eb503c.png", "img/1bd21b8d5d.png", "img/0f97d3ff6d.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 96; s.y = 0
        s:setSize(135)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        if T(EQ(vars["Frescura"], false)) then
          s:setLook(5)
        else
          s:setLook(6)
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        if T(EQ(vars["Frescura"], false)) then
          s:setLook(3)
        else
          s:setLook(4)
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        if T(EQ(vars["Frescura"], false)) then
          s:setLook(1)
        else
          s:setLook(2)
        end
        end},
      },
    },
    {
      name = "98606", kind = "Sprite",
      looks = {"img/bb0a3a2bce.png", "img/16b6339979.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 869; s.y = 2
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "start", fn = function(s)
        s:setSize(97)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(NE(vars["Idioma"], "port")) end, fn = function(s)
        s.visible = true
        end},
      },
    },
    {
      name = "75091", kind = "Sprite",
      looks = {"img/8908261d58.png", "img/c235bee66c.png", "img/3a67c4aa07.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(75)
        s.x = (-619); s.y = 291
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Extra"], "select extra")) end, fn = function(s)
        s:setSize(75)
        s.x = (-619); s.y = 291
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s:setLook(3)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "tap", fn = function(s)
        s:setSize(50)
        s.x = (-619); s.y = 326
        vars["Extra"] = VAL("Dificuldades")
        end},
      },
    },
    {
      name = "75129", kind = "Sprite",
      looks = {"img/1c47f602ea.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(60)
        s.x = (-610); s.y = 163
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Extra"], "select extra")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Extra"], "Dificuldades")) end, fn = function(s)
        s.visible = true
        end},
        {t = "tap", fn = function(s)
        vars["Extra"] = VAL("select extra")
        vars["Dificuldade"] = VAL("viruz")
        R.writeDevice("Dificuldade")
        end},
      },
    },
    {
      name = "75129 (1)", kind = "Sprite",
      looks = {"img/e27c79775f.png", "img/cac152148a.png", "img/1c47f602ea.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(60)
        s.x = (-604); s.y = 12
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Extra"], "select extra")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Extra"], "Dificuldades")) end, fn = function(s)
        s.visible = true
        end},
        {t = "tap", fn = function(s)
        vars["Extra"] = VAL("select extra")
        vars["Dificuldade"] = VAL("normal")
        R.writeDevice("Dificuldade")
        end},
      },
    },
    {
      name = "75129 (2)", kind = "Sprite",
      looks = {"img/cac152148a.png", "img/e27c79775f.png", "img/1c47f602ea.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(60)
        s.x = (-585); s.y = (-172)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Extra"], "select extra")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Extra"], "Dificuldades")) end, fn = function(s)
        s.visible = true
        end},
        {t = "tap", fn = function(s)
        vars["Extra"] = VAL("select extra")
        vars["Dificuldade"] = VAL("casual")
        R.writeDevice("Dificuldade")
        end},
      },
    },
    {
      name = "75091 (1)", kind = "Sprite",
      looks = {"img/d899ae2074.png", "img/fbb9058d88.png"},
      sounds = {},
      scripts = {
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "start", fn = function(s)
        s:setSize(75)
        s.x = (-626); s.y = 71
        vars["Infinito"] = VAL(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Infinito"], 3)) end, fn = function(s)
        vars["Infinito"] = VAL(1)
        end},
        {t = "tap", fn = function(s)
        R.writeDevice("Infinito")
        R.readDevice("Infinito")
        end},
        {t = "tap", fn = function(s)
        vars["Infinito"] = N(vars["Infinito"]) + 1
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Extra"], "Dificuldades")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Extra"], "select extra")) end, fn = function(s)
        s.visible = true
        end},
      },
    },
    {
      name = "75171", kind = "Sprite",
      looks = {"img/4399530d5b.png", "img/9555affce5.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(40)
        s.x = (-590); s.y = (-160)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Infinito"], 2)) end, fn = function(s)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Infinito"], 1)) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Extra"], "Dificuldades")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Extra"], "select extra")) end, fn = function(s)
        s.visible = true
        end},
      },
    },
    {
      name = "75103", kind = "Sprite",
      looks = {"img/100be603b8.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(40)
        s.x = 909; s.y = (-363)
        end},
        {t = "tap", fn = function(s)
        broadcast("mensagem 1")
        R.sceneTransition("Main menu")
        end},
      },
    },
    {
      name = "75075", kind = "Sprite",
      looks = {"img/f1e9b1006b.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(350)
        wait(0.06)
        local _n1 = math.floor(10)
        for _i1 = 1, _n1 do
          wait(0.09)
          s:setGhost(s.ghost + 18)
          if _i1 < _n1 then frame() end
        end
        end},
      },
    },
  },
}
