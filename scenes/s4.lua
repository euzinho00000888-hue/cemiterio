-- GERADO automaticamente por transpile.py (Pocket Code -> LÖVE). Não edite à mão.
local R = require("engine")
local vars, N, S, T, VAL = R.vars, R.N, R.S, R.T, R.VAL
local EQ, NE, LT, GT, LE, GE, MOD, RAND = R.eq, R.ne, R.lt, R.gt, R.le, R.ge, R.mod, R.rand
local wait, frame, glide, broadcast = R.wait, R.frame, R.glide, R.broadcast

return {
  name = "pause",
  objects = {
    {
      name = "Fundo", kind = "Sprite",
      looks = {},
      sounds = {{file="snd/f2f0f68c13.ogg", dur=75.60}},
      scripts = {
        {t = "start", fn = function(s)
        while true do
          R.playSound(s, 1)
          wait(75)
          frame()
        end
        end},
      },
    },
    {
      name = "49555", kind = "Sprite",
      looks = {"img/57c332d452.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(200)
        end},
      },
    },
    {
      name = "Meu ator ou objeto", kind = "Sprite",
      looks = {"img/c7c687d050.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(250)
        s:setGhost(35)
        end},
      },
    },
    {
      name = "Voltar ao jogo", kind = "Sprite",
      looks = {"img/7fc4269995.png", "img/a6b7047617.png", "img/409f6a8b9f.png", "img/acbe216193.png", "img/200532f5b2.png", "img/6126d19540.png", "img/052bcf19fa.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = (-455); s.y = 239
        s:setSize(500)
        end},
        {t = "tap", fn = function(s)
        R.sceneTransition("Levels")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s.x = (-725); s.y = 240
        while true do
          s:setLook(3)
          wait(0.1)
          s:setLook(4)
          wait(0.09)
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s.x = (-455); s.y = 239
        while true do
          s:setLook(1)
          wait(0.1)
          s:setLook(2)
          wait(0.09)
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s.x = (-455); s.y = 239
        while true do
          s:setLook(5)
          wait(0.1)
          s:setLook(6)
          wait(0.09)
          frame()
        end
        end},
      },
    },
    {
      name = "Voltar ao menu", kind = "Sprite",
      looks = {"img/1e207befd2.png", "img/2b4b052e07.png", "img/87593868ff.png", "img/eabf7a0bed.png", "img/718c2bd4f9.png", "img/8802f90f00.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = (-457); s.y = (-83)
        s:setSize(500)
        end},
        {t = "tap", fn = function(s)
        vars["Levels"] = VAL(0)
        wait(0.01)
        R.sceneTransition("Main menu")
        end},
        {t = "tap", fn = function(s)
        s:prevLook()
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        while true do
          s:setLook(5)
          wait(0.1)
          s:setLook(6)
          wait(0.09)
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        while true do
          s:setLook(1)
          wait(0.1)
          s:setLook(2)
          wait(0.09)
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        while true do
          s:setLook(3)
          wait(0.1)
          s:setLook(4)
          wait(0.09)
          frame()
        end
        end},
      },
    },
  },
}
