-- GERADO automaticamente por transpile.py (Pocket Code -> LÖVE). Não edite à mão.
local R = require("engine")
local vars, N, S, T, VAL = R.vars, R.N, R.S, R.T, R.VAL
local EQ, NE, LT, GT, LE, GE, MOD, RAND = R.eq, R.ne, R.lt, R.gt, R.le, R.ge, R.mod, R.rand
local wait, frame, glide, broadcast = R.wait, R.frame, R.glide, R.broadcast

return {
  name = "Cutscene",
  objects = {
    {
      name = "Fundo", kind = "Sprite",
      looks = {},
      sounds = {{file="snd/8a3d1946b3.ogg", dur=6.46}},
      scripts = {
        {t = "start", fn = function(s)
        vars["Som sedutor"] = VAL(false)
        R.readDevice("Levels")
        end},
        {t = "msg", m = "Zumbilian lícito", fn = function(s)
        R.playSound(s, 1)
        wait(7.3)
        broadcast("Level")
        end},
      },
    },
    {
      name = "background", kind = "Sprite",
      looks = {"img/fdbb9e53a4.png"},
      sounds = {{file="snd/d899ea2c7c.ogg", dur=7.62}},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(150)
        end},
        {t = "msg", m = "Busca 2", fn = function(s)
        s:setSize(175)
        end},
        {t = "msg", m = "normal", fn = function(s)
        s:setSize(150)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 3)) end, fn = function(s)
        R.playSound(s, 1)
        end},
      },
    },
    {
      name = "Black 2", kind = "Sprite",
      looks = {"img/c7c687d050.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(200)
        s:setGhost(50)
        end},
        {t = "msg", m = "Busca 2", fn = function(s)
        s:setGhost(30)
        end},
        {t = "msg", m = "normal", fn = function(s)
        s:setGhost(50)
        end},
      },
    },
    {
      name = "whille", kind = "Sprite",
      looks = {"img/3f050fa0ec.png", "img/dd0b35ebee.png", "img/d22e5af67a.png", "img/3fad3a6501.png"},
      sounds = {},
      scripts = {
        {t = "msg", m = "busca", fn = function(s)
        s:setSize(250)
        s.x = (-475); s.y = (-105)
        end},
        {t = "msg", m = "Busca 2", fn = function(s)
        s.visible = false
        end},
        {t = "start", fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 3)) end, fn = function(s)
        s.visible = true
        s:setSize(200)
        s.x = 0; s.y = 67
        wait(0.3)
        glide(s, 0, 0, 0.5)
        wait(1)
        broadcast("Pergunta")
        end},
        {t = "msg", m = "ghostdog pulo", fn = function(s)
        s:setLook(2)
        wait(0.07)
        s:setLook(3)
        wait(0.06)
        s:setLook(4)
        end},
      },
    },
    {
      name = "74993", kind = "Sprite",
      looks = {"img/58fa20c10e.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = (-1343); s.y = (-191)
        s:setSize(35)
        end},
        {t = "msg", m = "bolinha", fn = function(s)
        glide(s, 354, (-45), 0.4)
        glide(s, 433, (-693), 0.2)
        end},
      },
    },
    {
      name = "Faxineiro ", kind = "Sprite",
      looks = {"img/d015754cc8.png", "img/69ef375165.png", "img/1a92456bee.png", "img/a8817b0792.png", "img/cfba8caf94.png", "img/2fc91e52ed.png", "img/deb4b69bde.png", "img/1085e70172.png", "img/09efe89522.png", "img/081df290f4.png", "img/a3e2284b83.png", "img/e7f143f731.png", "img/203c96ebcb.png", "img/a4b4b3c74b.png", "img/e20e4dd72a.png", "img/13a7065eb3.png", "img/43998e8157.png", "img/83472aba8c.png", "img/4ae631d55b.png", "img/61b60e4b99.png", "img/21c46a9756.png", "img/d47297c849.png", "img/7fb471055b.png", "img/1df343f44d.png", "img/23b7f50af3.png", "img/8dba95b113.png", "img/9d58cfc74c.png", "img/c7ba86489b.png", "img/35618cf7cb.png", "img/1d1a2777ff.png", "img/16cc1a5ba4.png", "img/9c5d4cb727.png", "img/483289a62e.png", "img/6add6c2a7e.png"},
      sounds = {{file="snd/a31f631243.ogg", dur=8.59}, {file="snd/2e76366d41.ogg", dur=0.58}, {file="snd/48250063d0.ogg", dur=0.83}},
      scripts = {
        {t = "msg", m = "Pergunta", fn = function(s)
        wait(1.3)
        s:setLook(26)
        wait(0.1)
        s:setLook(27)
        wait(1.5)
        s:setLook(28)
        wait(0.2)
        s:setLook(29)
        wait(0.07)
        broadcast("ghostdog pulo")
        s:setLook(30)
        wait(0.08)
        s:setLook(31)
        wait(0.09)
        s:setLook(32)
        wait(1.5)
        broadcast("busca")
        end},
        {t = "msg", m = "busca", fn = function(s)
        s:setSize(250)
        s.x = (-9); s.y = (-111)
        s:setLook(33)
        wait(0.05)
        s:setLook(34)
        wait(1.6)
        broadcast("Busca 2")
        end},
        {t = "msg", m = "Busca 2", fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 3)) end, fn = function(s)
        wait(0.5)
        s:setLook(24)
        wait(0.2)
        s:setLook(25)
        wait(0.1)
        s:setLook(24)
        wait(0.06)
        s:setLook(23)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 3)) end, fn = function(s)
        s:setSize(175)
        s:setLook(23)
        s.x = 237; s.y = 91
        wait(0.3)
        glide(s, 237, 21, 0.5)
        end},
        {t = "msg", m = "Skeletoon", fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 2)) end, fn = function(s)
        s:setSize(175)
        s.x = (-642); s.y = (-12)
        local _n1 = math.floor(4)
        for _i1 = 1, _n1 do
          s:setLook(2)
          wait(0.1)
          s:setLook(3)
          wait(0.08)
          s:setLook(4)
          wait(0.5)
          s:setLook(3)
          wait(0.07)
          s:setLook(2)
          wait(0.05)
          s:setLook(1)
          if _i1 < _n1 then frame() end
        end
        wait(0.4)
        R.playSound(s, 2)
        s:setLook(5)
        wait(0.07)
        s:setLook(6)
        wait(0.06)
        s:setLook(7)
        wait(0.06)
        s:setLook(8)
        wait(0.6)
        vars["Som sedutor"] = VAL(true)
        broadcast("Skeletoon")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], "1 frescura")) end, fn = function(s)
        s:setSize(175)
        s.x = 618; s.y = (-116)
        local _n1 = math.floor(6)
        for _i1 = 1, _n1 do
          s:setLook(2)
          wait(0.1)
          s:setLook(3)
          wait(0.08)
          s:setLook(4)
          wait(0.5)
          s:setLook(3)
          wait(0.07)
          s:setLook(2)
          wait(0.05)
          s:setLook(1)
          if _i1 < _n1 then frame() end
        end
        broadcast("bolinha")
        wait(0.5)
        R.playSound(s, 2)
        s:setLook(5)
        wait(0.1)
        s:setLook(6)
        wait(0.06)
        s:setLook(7)
        s:setLook(8)
        wait(0.7)
        s:setLook(16)
        wait(0.8)
        s:setLook(17)
        wait(0.1)
        s:setLook(18)
        wait(0.07)
        s:setLook(19)
        wait(0.07)
        s:setLook(20)
        wait(0.9)
        broadcast("Zumbilian pirulito")
        glide(s, 1591, (-22), 0.8)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 1)) end, fn = function(s)
        s:setSize(175)
        s.x = 618; s.y = (-116)
        local _n1 = math.floor(6)
        for _i1 = 1, _n1 do
          s:setLook(2)
          wait(0.1)
          s:setLook(3)
          wait(0.08)
          s:setLook(4)
          wait(0.5)
          s:setLook(3)
          wait(0.07)
          s:setLook(2)
          wait(0.05)
          s:setLook(1)
          if _i1 < _n1 then frame() end
        end
        wait(0.5)
        R.playSound(s, 2)
        s:setLook(8)
        wait(0.1)
        s:setLook(6)
        wait(0.08)
        s:setLook(7)
        wait(0.07)
        s:setLook(6)
        wait(0.05)
        s:setLook(5)
        wait(0.05)
        s:setLook(8)
        wait(0.6)
        s:setLook(9)
        wait(0.1)
        R.playSound(s, 3)
        s:setLook(10)
        wait(0.1)
        s:setLook(11)
        wait(0.1)
        s:setLook(12)
        wait(0.2)
        s:setLook(13)
        wait(0.08)
        s:setLook(14)
        wait(0.05)
        s:setLook(15)
        wait(0.08)
        s:setLook(14)
        wait(0.06)
        s:setLook(13)
        wait(0.05)
        s:setLook(16)
        wait(0.8)
        R.playSound(s, 1)
        s:setLook(17)
        wait(0.1)
        s:setLook(18)
        wait(0.07)
        s:setLook(19)
        wait(0.07)
        s:setLook(20)
        wait(0.9)
        broadcast("zumbilian")
        glide(s, 1591, (-22), 0.8)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 1)) end, fn = function(s)
        wait(3.5)
        broadcast("Fumaça ")
        end},
        {t = "msg", m = "faxineiro", fn = function(s)
        s:setLook(21)
        wait(0.5)
        glide(s, 618, (-116), 1)
        wait(0.4)
        s:setLook(22)
        wait(0.7)
        broadcast("Level")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], "1 frescura")) end, fn = function(s)
        glide(s, 226, (-22), 1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 1)) end, fn = function(s)
        glide(s, 226, (-22), 1)
        end},
      },
    },
    {
      name = "zumbilian lícito ", kind = "Sprite",
      looks = {"img/64c6a2e142.png", "img/2666bdef95.png", "img/6fc607b007.png", "img/7c5d2adb0d.png", "img/6758915fc3.png", "img/025af700c3.png", "img/51207e0e8d.png", "img/7371881b04.png", "img/2a73f05c49.png", "img/c8f0586a72.png", "img/ac592e00c6.png"},
      sounds = {{file="snd/88f22ff819.ogg", dur=1.44}, {file="snd/08fceaa67e.ogg", dur=2.30}},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(225)
        s.x = (-1563); s.y = (-245)
        end},
        {t = "msg", m = "zumbilian", fn = function(s)
        wait(0.5)
        R.playSound(s, 1)
        end},
        {t = "msg", m = "Zumbilian pirulito", fn = function(s)
        s.visible = true
        glide(s, (-54), (-245), 0.8)
        wait(1.5)
        s:setLook(2)
        wait(0.08)
        s:setLook(3)
        wait(0.1)
        s:setLook(4)
        wait(0.1)
        s:setLook(5)
        wait(0.1)
        s:setLook(6)
        wait(1.5)
        broadcast("faxineiro")
        R.playSound(s, 2)
        local _n1 = math.floor(5)
        for _i1 = 1, _n1 do
          s:setLook(7)
          wait(0.07)
          s:setLook(8)
          wait(0.09)
          s:setLook(9)
          wait(0.1)
          s:setLook(10)
          if _i1 < _n1 then frame() end
        end
        end},
        {t = "msg", m = "zumbilian", fn = function(s)
        s.visible = true
        glide(s, (-54), (-245), 0.8)
        wait(1.5)
        s:setLook(2)
        wait(0.08)
        s:setLook(3)
        wait(0.1)
        s:setLook(4)
        wait(0.1)
        s:setLook(5)
        wait(0.1)
        s:setLook(6)
        wait(1.5)
        broadcast("faxineiro")
        R.playSound(s, 2)
        local _n1 = math.floor(5)
        for _i1 = 1, _n1 do
          s:setLook(7)
          wait(0.07)
          s:setLook(8)
          wait(0.09)
          s:setLook(9)
          wait(0.1)
          s:setLook(10)
          if _i1 < _n1 then frame() end
        end
        end},
        {t = "msg", m = "faxineiro", fn = function(s)
        wait(0.5)
        glide(s, (-1546), (-245), 0.8)
        end},
      },
    },
    {
      name = "ghostdog", kind = "Sprite",
      looks = {"img/a0a82431fb.png", "img/c4dcec8979.png", "img/21fe33c4b9.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(175)
        s.x = 238; s.y = (-163)
        end},
        {t = "msg", m = "ghostdog pulo 2", fn = function(s)
        glide(s, 304, (-806), 0.5)
        end},
        {t = "msg", m = "ghostdog pulo 2", fn = function(s)
        local _n1 = math.floor(6)
        for _i1 = 1, _n1 do
          wait(0.06)
          s:setSize(s.size + 17)
          if _i1 < _n1 then frame() end
        end
        end},
        {t = "msg", m = "ghostdog pulo 2", fn = function(s)
        local _n1 = math.floor(6)
        for _i1 = 1, _n1 do
          wait(0.06)
          s:setGhost(s.ghost + 17)
          if _i1 < _n1 then frame() end
        end
        end},
        {t = "msg", m = "ghostdog pulo", fn = function(s)
        s.visible = true
        wait(0.1)
        s:setLook(2)
        wait(0.1)
        s:setLook(3)
        broadcast("ghostdog pulo 2")
        end},
      },
    },
    {
      name = "Skeletoon", kind = "Sprite",
      looks = {"img/76b1342e23.png", "img/6943c30c76.png"},
      sounds = {{file="snd/4ca7be9192.ogg", dur=6.66}},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s.x = 286; s.y = (-104)
        s:setSize(235)
        end},
        {t = "msg", m = "ghosdog ostentador", fn = function(s)
        s.visible = false
        end},
        {t = "msg", m = "skeletoon porta", fn = function(s)
        s.visible = true
        s:setSize(150)
        s.x = 288; s.y = (-36)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Som sedutor"], true)) end, fn = function(s)
        R.playSound(s, 1)
        end},
        {t = "msg", m = "Skeletoon", fn = function(s)
        wait(7.5)
        broadcast("Level")
        end},
        {t = "msg", m = "Skeletoon", fn = function(s)
        s.x = 286; s.y = (-104)
        s:setSize(235)
        s.visible = true
        local _n1 = math.floor(80)
        for _i1 = 1, _n1 do
          wait(0.1)
          s:nextLook()
          if _i1 < _n1 then frame() end
        end
        s.visible = false
        end},
      },
    },
    {
      name = "Fumaça", kind = "Sprite",
      looks = {"img/77310ba086.png", "img/1af5755149.png", "img/a52d3edc36.png", "img/08018e35ee.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 1)) end, fn = function(s)
        s:setGhost(15)
        s:setSize(250)
        s.x = (-1731); s.y = 136
        end},
        {t = "msg", m = "Fumaça ", fn = function(s)
        s.visible = true
        glide(s, (-62), 68, 1)
        end},
        {t = "msg", m = "Fumaça ", fn = function(s)
        s:setGhost(20)
        s:setLook(2)
        wait(0.4)
        s:setGhost(18)
        s:setLook(3)
        wait(0.6)
        s:setGhost(12.5)
        s:setLook(4)
        end},
      },
    },
    {
      name = "duvida", kind = "Sprite",
      looks = {"img/c500baee0d.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setGhost(100)
        s.x = (-168); s.y = 165
        s:setSize(55)
        end},
        {t = "msg", m = "Pergunta", fn = function(s)
        local _n1 = math.floor(5)
        for _i1 = 1, _n1 do
          wait(0.05)
          s:setGhost(s.ghost + (-25))
          if _i1 < _n1 then frame() end
        end
        wait(0.07)
        local _n1 = math.floor(5)
        for _i1 = 1, _n1 do
          wait(0.05)
          s:setGhost(s.ghost + 25)
          if _i1 < _n1 then frame() end
        end
        end},
        {t = "msg", m = "Pergunta", fn = function(s)
        glide(s, (-84), 317, 0.1)
        end},
      },
    },
    {
      name = "Cerveja", kind = "Sprite",
      looks = {"img/c532ca03ae.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(200)
        end},
        {t = "msg", m = "skeletoon porta", fn = function(s)
        s.visible = false
        end},
        {t = "msg", m = "Zumbilian lícito", fn = function(s)
        s.visible = true
        end},
      },
    },
    {
      name = "personagens porta", kind = "Sprite",
      looks = {"img/1a5429e8fe.png", "img/4e5be32ce2.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(200)
        s.x = 74; s.y = 28
        end},
        {t = "msg", m = "skeletoon porta", fn = function(s)
        s.visible = false
        end},
        {t = "msg", m = "Zumbilian lícito", fn = function(s)
        s.visible = true
        end},
        {t = "msg", m = "ghosdog ostentador", fn = function(s)
        s.visible = true
        s:setLook(2)
        end},
      },
    },
    {
      name = "porta", kind = "Sprite",
      looks = {"img/819fb6a64a.png", "img/17290b5b36.png", "img/9273b9c19b.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(200)
        end},
        {t = "msg", m = "Busca 2", fn = function(s)
        s.visible = true
        wait(1)
        broadcast("Zumbilian lícito")
        local _n1 = math.floor(2)
        for _i1 = 1, _n1 do
          wait(0.1)
          s:nextLook()
          if _i1 < _n1 then frame() end
        end
        wait(1.5)
        local _n1 = math.floor(2)
        for _i1 = 1, _n1 do
          wait(0.1)
          s:prevLook()
          if _i1 < _n1 then frame() end
        end
        wait(0.3)
        broadcast("skeletoon porta")
        local _n1 = math.floor(2)
        for _i1 = 1, _n1 do
          wait(0.1)
          s:nextLook()
          if _i1 < _n1 then frame() end
        end
        wait(0.6)
        local _n1 = math.floor(2)
        for _i1 = 1, _n1 do
          wait(0.1)
          s:prevLook()
          if _i1 < _n1 then frame() end
        end
        wait(0.3)
        broadcast("ghosdog ostentador")
        local _n1 = math.floor(2)
        for _i1 = 1, _n1 do
          wait(0.1)
          s:nextLook()
          if _i1 < _n1 then frame() end
        end
        end},
      },
    },
    {
      name = "Black", kind = "Sprite",
      looks = {"img/c7c687d050.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(200)
        local _n1 = math.floor(7)
        for _i1 = 1, _n1 do
          wait(0.2)
          s:setGhost(s.ghost + 18)
          if _i1 < _n1 then frame() end
        end
        s.visible = false
        end},
        {t = "msg", m = "Level", fn = function(s)
        s.visible = true
        local _n1 = math.floor(7)
        for _i1 = 1, _n1 do
          wait(0.1)
          s:setGhost(s.ghost + (-18))
          if _i1 < _n1 then frame() end
        end
        wait(0.1)
        if T(EQ(vars["Levels"], "1 frescura")) then
          vars["Levels"] = VAL(1)
        end
        broadcast("normal")
        R.sceneStart("Levels")
        end},
      },
    },
    {
      name = "Botão de pause para pular cutscene", kind = "Sprite",
      looks = {"img/f99fbc7954.png", "img/f25f844d04.png", "img/ece4b489ee.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 607; s.y = (-434)
        s:setSize(90)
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
        {t = "cond", c = function(s) return T(EQ(vars["NO SKIP"], 2)) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["NO SKIP"], 1)) end, fn = function(s)
        s.visible = true
        while true do
          local _n1 = math.floor(6)
          for _i1 = 1, _n1 do
            wait(0.1)
            s:setGhost(s.ghost + 7)
            if _i1 < _n1 then frame() end
          end
          local _n1 = math.floor(6)
          for _i1 = 1, _n1 do
            wait(0.1)
            s:setGhost(s.ghost + (-7))
            if _i1 < _n1 then frame() end
          end
          frame()
        end
        end},
      },
    },
    {
      name = "Pause", kind = "Sprite",
      looks = {"img/9830b52b9d.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(150)
        s.x = 1054; s.y = 407
        end},
        {t = "cond", c = function(s) return T(EQ(vars["NO SKIP"], 2)) end, fn = function(s)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        broadcast("Pause false")
        s.visible = false
        broadcast("Level")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["NO SKIP"], 1)) end, fn = function(s)
        s.visible = true
        end},
      },
    },
    {
      name = "Pause (1)", kind = "Sprite",
      looks = {"img/9830b52b9d.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(150)
        s.x = 1054; s.y = 407
        end},
        {t = "msg", m = "Pause false", fn = function(s)
        s.visible = true
        end},
      },
    },
  },
}
