-- GERADO automaticamente por transpile.py (Pocket Code -> LÖVE). Não edite à mão.
local R = require("engine")
local vars, N, S, T, VAL = R.vars, R.N, R.S, R.T, R.VAL
local EQ, NE, LT, GT, LE, GE, MOD, RAND = R.eq, R.ne, R.lt, R.gt, R.le, R.ge, R.mod, R.rand
local wait, frame, glide, broadcast = R.wait, R.frame, R.glide, R.broadcast

return {
  name = "Curiosidades",
  objects = {
    {
      name = "Fundo", kind = "Sprite",
      looks = {},
      sounds = {{file="snd/1cabb2b8ab.ogg", dur=35.23}},
      scripts = {
        {t = "start", fn = function(s)
        vars["Mostrar curiosidades"] = VAL(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Mostrar curiosidades"], 4)) end, fn = function(s)
        vars["Mostrar curiosidades"] = VAL(1)
        end},
        {t = "start", fn = function(s)
        while true do
          R.playSound(s, 1)
          wait(35.2)
          frame()
        end
        end},
      },
    },
    {
      name = "Background", kind = "Sprite",
      looks = {"img/7a1d334d5a.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = (-80); s.y = 0
        s:setSize(500)
        end},
      },
    },
    {
      name = "Olho do faxineiro", kind = "Sprite",
      looks = {"img/b44ee695ab.png", "img/98336f5b69.png", "img/4e47888ac1.png", "img/0544bae2b0.png", "img/1cc5677f6f.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = (-80); s.y = 0
        s:setSize(500)
        end},
        {t = "start", fn = function(s)
        wait(0.5)
        while true do
          s:setLook(2)
          wait(0.1)
          s:setLook(3)
          wait(0.07)
          s:setLook(4)
          wait(0.05)
          s:setLook(5)
          wait(0.08)
          s:setLook(4)
          wait(0.09)
          s:setLook(3)
          wait(0.1)
          s:setLook(2)
          wait(0.08)
          s:setLook(1)
          wait(2.3)
          frame()
        end
        end},
      },
    },
    {
      name = "Curiosidades zumbilian", kind = "Sprite",
      looks = {"img/10600265af.png", "img/65882bb1fd.png", "img/a10728cda1.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = (-591); s.y = (-9)
        s:setSize(95)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s:setLook(3)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(GT(vars["Mostrar curiosidades"], 1)) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(LT(vars["Mostrar curiosidades"], 2)) end, fn = function(s)
        s.visible = true
        end},
        {t = "tap", fn = function(s)
        vars["Mostrar curiosidades"] = N(vars["Mostrar curiosidades"]) + 1
        end},
      },
    },
    {
      name = "Curiosidades skeletoon", kind = "Sprite",
      looks = {"img/03b61302d2.png", "img/e7d084b3f9.png", "img/63a9801bf6.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s.x = (-591); s.y = (-9)
        s:setSize(95)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s:setLook(3)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(GT(vars["Mostrar curiosidades"], 2)) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Mostrar curiosidades"], 2)) end, fn = function(s)
        s.visible = true
        end},
        {t = "tap", fn = function(s)
        vars["Mostrar curiosidades"] = N(vars["Mostrar curiosidades"]) + 1
        end},
      },
    },
    {
      name = "Curiosidades ghostdog", kind = "Sprite",
      looks = {"img/414ae497fd.png", "img/f73b4dedc6.png", "img/d83343ad66.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s.x = (-591); s.y = (-9)
        s:setSize(95)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s:setLook(3)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(LT(vars["Mostrar curiosidades"], 3)) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(GT(vars["Mostrar curiosidades"], 2)) end, fn = function(s)
        s.visible = true
        end},
        {t = "tap", fn = function(s)
        vars["Mostrar curiosidades"] = N(vars["Mostrar curiosidades"]) + 1
        end},
      },
    },
    {
      name = "Voltar", kind = "Sprite",
      looks = {"img/100be603b8.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 906; s.y = 389
        s:setSize(35)
        end},
        {t = "tap", fn = function(s)
        R.sceneTransition("Main menu")
        end},
      },
    },
  },
}
