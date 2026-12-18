-- GERADO automaticamente por transpile.py (Pocket Code -> LÖVE). Não edite à mão.
local R = require("engine")
local vars, N, S, T, VAL = R.vars, R.N, R.S, R.T, R.VAL
local EQ, NE, LT, GT, LE, GE, MOD, RAND = R.eq, R.ne, R.lt, R.gt, R.le, R.ge, R.mod, R.rand
local wait, frame, glide, broadcast = R.wait, R.frame, R.glide, R.broadcast

return {
  name = "resultados",
  objects = {
    {
      name = "Fundo", kind = "Sprite",
      looks = {},
      sounds = {{file="snd/4b3b29634f.ogg", dur=60.65}, {file="snd/e1b6e16c36.ogg", dur=0.93}},
      scripts = {
        {t = "start", fn = function(s)
        R.readDevice("Pontos")
        end},
        {t = "msg", m = "mensagem 1", fn = function(s)
        R.stopSound(s, 2)
        R.stopSound(s, 1)
        end},
        {t = "start", fn = function(s)
        wait(0.03)
        R.playSound(s, 2)
        wait(1)
        while true do
          R.playSound(s, 1)
          wait(60)
          frame()
        end
        end},
      },
    },
    {
      name = "52283", kind = "Sprite",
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
        s:setSize(250)
        s:setGhost(50)
        end},
      },
    },
    {
      name = "52362", kind = "Sprite",
      looks = {"img/4e48cf8baf.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(200)
        end},
      },
    },
    {
      name = "52333", kind = "Sprite",
      looks = {"img/6027d3372d.png", "img/f79e2e0563.png", "img/2ce26af461.png", "img/ca520a790e.png", "img/556435bf41.png", "img/9fb9574ad7.png", "img/1cf8cb3812.png", "img/3bd5de0c4c.png", "img/462106fdcb.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 290; s.y = 72
        s:setSize(250)
        R.readDevice("Pontos")
        end},
        {t = "cond", c = function(s) return T(GE(vars["Pontos"], 455)) end, fn = function(s)
        vars["Seu rank"] = VAL("A+")
        s:setLook(9)
        end},
        {t = "cond", c = function(s) return T(GE(vars["Pontos"], 435)) end, fn = function(s)
        vars["Seu rank"] = VAL("A")
        s:setLook(8)
        end},
        {t = "cond", c = function(s) return T(GE(vars["Pontos"], 400)) end, fn = function(s)
        vars["Seu rank"] = VAL("A-")
        s:setLook(7)
        end},
        {t = "cond", c = function(s) return T(GE(vars["Pontos"], 350)) end, fn = function(s)
        vars["Seu rank"] = VAL("C+")
        s:setLook(6)
        end},
        {t = "cond", c = function(s) return T(GE(vars["Pontos"], 335)) end, fn = function(s)
        vars["Seu rank"] = VAL("C")
        s:setLook(5)
        end},
        {t = "cond", c = function(s) return T(GE(vars["Pontos"], 250)) end, fn = function(s)
        vars["Seu rank"] = VAL("C-")
        s:setLook(4)
        end},
        {t = "cond", c = function(s) return T(GE(vars["Pontos"], 200)) end, fn = function(s)
        vars["Seu rank"] = VAL("F+")
        s:setLook(3)
        end},
        {t = "cond", c = function(s) return T(GE(vars["Pontos"], 150)) end, fn = function(s)
        vars["Seu rank"] = VAL("F")
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(LE(vars["Pontos"], 149)) end, fn = function(s)
        vars["Seu rank"] = VAL("F-")
        s:setLook(1)
        end},
      },
    },
    {
      name = "52349", kind = "Sprite",
      looks = {"img/47947a26f3.png", "img/d1db0940d7.png", "img/1c6c401275.png", "img/59fec72a69.png", "img/0c08e0dac9.png", "img/6736d4d9dc.png", "img/6799f489d3.png", "img/973af8bc95.png", "img/1956fc3d3c.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 138; s.y = 988
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Seu rank"], "A+")) end, fn = function(s)
        wait(0.05)
        s.x = 138; s.y = 988
        s:setLook(8)
        glide(s, (-679), (-4), 0.3)
        s:setLook(7)
        wait(0.08)
        s:setLook(9)
        wait(0.1)
        s:setLook(7)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Seu rank"], "A")) end, fn = function(s)
        wait(0.05)
        s.x = 138; s.y = 988
        s:setLook(8)
        glide(s, (-679), (-4), 0.3)
        s:setLook(7)
        wait(0.08)
        s:setLook(9)
        wait(0.1)
        s:setLook(7)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Seu rank"], "A-")) end, fn = function(s)
        wait(0.05)
        s.x = 138; s.y = 988
        s:setLook(8)
        glide(s, (-679), (-4), 0.3)
        s:setLook(7)
        wait(0.08)
        s:setLook(9)
        wait(0.1)
        s:setLook(7)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Seu rank"], "C+")) end, fn = function(s)
        wait(0.05)
        s.x = 138; s.y = 988
        s:setLook(5)
        glide(s, (-679), (-4), 0.3)
        s:setLook(4)
        wait(0.08)
        s:setLook(6)
        wait(0.1)
        s:setLook(4)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Seu rank"], "C")) end, fn = function(s)
        wait(0.05)
        s.x = 138; s.y = 988
        s:setLook(5)
        glide(s, (-679), (-4), 0.3)
        s:setLook(4)
        wait(0.08)
        s:setLook(6)
        wait(0.1)
        s:setLook(4)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Seu rank"], "C-")) end, fn = function(s)
        wait(0.05)
        s.x = 138; s.y = 988
        s:setLook(5)
        glide(s, (-679), (-4), 0.3)
        s:setLook(4)
        wait(0.08)
        s:setLook(6)
        wait(0.1)
        s:setLook(4)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Seu rank"], "F+")) end, fn = function(s)
        wait(0.05)
        s.x = 138; s.y = 988
        s:setLook(2)
        glide(s, (-679), (-4), 0.3)
        s:setLook(1)
        wait(0.08)
        s:setLook(3)
        wait(0.1)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Seu rank"], "F")) end, fn = function(s)
        wait(0.05)
        s.x = 138; s.y = 988
        s:setLook(2)
        glide(s, (-679), (-4), 0.3)
        s:setLook(1)
        wait(0.08)
        s:setLook(3)
        wait(0.1)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Seu rank"], "F-")) end, fn = function(s)
        wait(0.05)
        s.x = 138; s.y = 988
        s:setLook(1)
        glide(s, (-679), (-4), 0.3)
        s:setLook(2)
        wait(0.08)
        s:setLook(3)
        wait(0.1)
        s:setLook(1)
        end},
      },
    },
    {
      name = "52365", kind = "Sprite",
      looks = {"img/7bd01d6b75.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 888; s.y = 432
        s:setSize(55)
        end},
        {t = "tap", fn = function(s)
        broadcast("mensagem 1")
        vars["levels completados"] = N(vars["levels completados"]) + 1
        vars["Levels"] = VAL(0)
        vars["Pontos"] = VAL(0)
        vars["mostrar sobre"] = VAL(1)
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
        s.visible = false
        s:setSize(250)
        s:setGhost(35)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["mostrar sobre"], 1)) end, fn = function(s)
        R.hideText("Pontos")
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["mostrar sobre"], 2)) end, fn = function(s)
        s.visible = true
        R.showText("Pontos", (-178), 223, 350, "#F9921C", 1)
        end},
      },
    },
    {
      name = "49625", kind = "Sprite",
      looks = {"img/c500baee0d.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        vars["mostrar sobre"] = VAL(1)
        s.x = (-952); s.y = 425
        s:setSize(30)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["mostrar sobre"], 3)) end, fn = function(s)
        vars["mostrar sobre"] = VAL(1)
        end},
        {t = "tap", fn = function(s)
        vars["mostrar sobre"] = N(vars["mostrar sobre"]) + 1
        end},
      },
    },
  },
}
