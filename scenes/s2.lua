-- GERADO automaticamente por transpile.py (Pocket Code -> LÖVE). Não edite à mão.
local R = require("engine")
local vars, N, S, T, VAL = R.vars, R.N, R.S, R.T, R.VAL
local EQ, NE, LT, GT, LE, GE, MOD, RAND = R.eq, R.ne, R.lt, R.gt, R.le, R.ge, R.mod, R.rand
local wait, frame, glide, broadcast = R.wait, R.frame, R.glide, R.broadcast

return {
  name = "Levels",
  objects = {
    {
      name = "Fundo", kind = "Sprite",
      looks = {"img/3de7f4dc9a.png"},
      sounds = {{file="snd/503ede56f7.ogg", dur=1.15}},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(135)
        end},
        {t = "start", fn = function(s)
        vars["Zumbilians Apocalypse"] = VAL(false)
        R.readDevice("Frescura")
        R.readDevice("Infinito")
        end},
        {t = "cond", c = function(s) return T(NE(vars["Infinito"], 2)) end, fn = function(s)
        vars["Infinito"] = VAL(1)
        end},
        {t = "cond", c = function(s) return T(NE(vars["Infinito"], 1)) end, fn = function(s)
        vars["Infinito"] = VAL(2)
        end},
        {t = "cond", c = function(s) return T(NE(vars["Frescura"], false)) end, fn = function(s)
        vars["Frescura"] = VAL(true)
        end},
        {t = "cond", c = function(s) return T(NE(vars["Dificuldade"], "casual")) end, fn = function(s)
        vars["Dificuldade"] = VAL("normal")
        end},
        {t = "cond", c = function(s) return T(NE(vars["Dificuldade"], "viruz")) end, fn = function(s)
        vars["Dificuldade"] = VAL("normal")
        end},
        {t = "cond", c = function(s) return T(NE(vars["Frescura"], true)) end, fn = function(s)
        vars["Frescura"] = VAL(false)
        end},
        {t = "start", fn = function(s)
        R.readDevice("Frescura")
        end},
        {t = "start", fn = function(s)
        vars["Vida"] = VAL(4)
        R.readDevice("Dificuldade")
        end},
        {t = "start", fn = function(s)
        vars["Pontos"] = VAL(0)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Infinito"], 1)) end, fn = function(s)
        vars["Timer"] = VAL(120)
        end},
        {t = "start", fn = function(s)
        while true do
          wait(0.2)
          R.writeDevice("Pontos")
          wait(0.2)
          R.readDevice("Pontos")
          frame()
        end
        end},
        {t = "start", fn = function(s)
        R.showText("Pontos", 93, 440, 250, "#471506", 1)
        end},
        {t = "start", fn = function(s)
        R.writeDevice("Levels")
        R.readDevice("Levels")
        end},
        {t = "msg", m = "Clock", fn = function(s)
        R.playSound(s, 1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Vida"], 0)) end, fn = function(s)
        wait(0.2)
        R.sceneStart("Game over")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Ataque "], (-3))) end, fn = function(s)
        vars["Ataque "] = VAL(0)
        end},
        {t = "cond", c = function(s) return T(GT(vars["Levels"], 1)) end, fn = function(s)
        if T(EQ(vars["Dificuldade"], "normal")) then
          while true do
            wait(0.3)
            vars["Skeletoon spawn"] = VAL(RAND(1, 65))
            frame()
          end
        else
          if T(EQ(vars["Dificuldade"], "viruz")) then
            while true do
              wait(0.3)
              vars["Skeletoon spawn"] = VAL(RAND(1, 50))
              frame()
            end
          else
            if T(EQ(vars["Dificuldade"], "casual")) then
              while true do
                wait(0.3)
                vars["Skeletoon spawn"] = VAL(RAND(1, 85))
                frame()
              end
            end
          end
        end
        end},
        {t = "cond", c = function(s) return T(GT(vars["Levels"], 1)) end, fn = function(s)
        if T(EQ(vars["Dificuldade"], "normal")) then
          while true do
            wait(0.3)
            vars["Skeletoon move"] = VAL(RAND(1, 3))
            frame()
          end
        else
          if T(EQ(vars["Dificuldade"], "viruz")) then
            while true do
              wait(0.2)
              vars["Skeletoon move"] = VAL(RAND(1, 3))
              frame()
            end
          else
            if T(EQ(vars["Dificuldade"], "casual")) then
              while true do
                wait(0.5)
                vars["Skeletoon move"] = VAL(RAND(1, 3))
                frame()
              end
            end
          end
        end
        end},
        {t = "start", fn = function(s)
        wait(0.08)
        if T(GT(vars["Timer"], 60)) then
          vars["Zumbilians Apocalypse"] = VAL(true)
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Infinito"], 1)) end, fn = function(s)
        vars["Timer"] = VAL(120)
        while true do
          wait(1)
          vars["Timer"] = N(vars["Timer"]) + (-1)
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["On and off debug"], 1)) end, fn = function(s)
        while true do
          R.hideText("Timer")
          R.hideText("Bonus zombie")
          R.hideText("Ataque ")
          R.hideText("Vida")
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["On and off debug"], 2)) end, fn = function(s)
        while true do
          R.showText("Timer", 73, 407)
          R.showText("Bonus zombie", (-344), 469)
          R.showText("Ataque ", (-20), 470)
          R.showText("Vida", 413, 427)
          frame()
        end
        end},
        {t = "start", fn = function(s)
        vars["Vida"] = VAL(4)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Ataque "], 10)) end, fn = function(s)
        vars["Ataque "] = VAL(0)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Ataque "], 6)) end, fn = function(s)
        vars["Vida"] = N(vars["Vida"]) + (-1)
        end},
        {t = "cond", c = function(s) return T(GT(vars["Vida"], 4)) end, fn = function(s)
        vars["Vida"] = VAL(4)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Bonus zombie"], 100)) end, fn = function(s)
        broadcast("Mostrar bonus")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Bonus zombie"], 50)) end, fn = function(s)
        broadcast("Mostrar bonus")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Bonus zombie"], 1000)) end, fn = function(s)
        broadcast("Mostrar bonus")
        end},
        {t = "start", fn = function(s)
        while true do
          wait(0.1)
          vars["Bonus zombie"] = VAL(RAND(1, 2000))
          frame()
        end
        end},
      },
    },
    {
      name = "coração", kind = "Sprite",
      looks = {"img/141f0567cf.png", "img/24ce0c52a1.png", "img/d0b4cb2ed9.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 458; s.y = 72
        s:setSize(150)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], true)) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], false)) end, fn = function(s)
        s.visible = true
        while true do
          local _n1 = math.floor(5)
          for _i1 = 1, _n1 do
            wait(0.09)
            s:setGhost(s.ghost + 16)
            if _i1 < _n1 then frame() end
          end
          wait(0.09)
          s:setGhost(0)
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], false)) end, fn = function(s)
        while true do
          wait(0.05)
          glide(s, 583, 212, 0.6)
          wait(0.05)
          s.x = 458; s.y = 72
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], false)) end, fn = function(s)
        while true do
          wait(0.1)
          s:nextLook()
          frame()
        end
        end},
      },
    },
    {
      name = "coração (1)", kind = "Sprite",
      looks = {"img/141f0567cf.png", "img/24ce0c52a1.png", "img/d0b4cb2ed9.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 458; s.y = 72
        s:setSize(150)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], true)) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], false)) end, fn = function(s)
        s.visible = true
        wait(0.2)
        while true do
          local _n1 = math.floor(5)
          for _i1 = 1, _n1 do
            wait(0.09)
            s:setGhost(s.ghost + 16)
            if _i1 < _n1 then frame() end
          end
          wait(0.09)
          s:setGhost(0)
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], false)) end, fn = function(s)
        wait(0.2)
        while true do
          wait(0.05)
          glide(s, 583, 212, 0.6)
          wait(0.05)
          s.x = 458; s.y = 72
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], false)) end, fn = function(s)
        while true do
          wait(0.1)
          s:nextLook()
          frame()
        end
        end},
      },
    },
    {
      name = "beijocas zumbilians", kind = "Sprite",
      looks = {"img/9d42c2cb05.png", "img/b04e92565c.png", "img/8fd4517bb3.png", "img/d645884ff1.png", "img/8c0d16ccd9.png"},
      sounds = {{file="snd/efacc63d00.ogg", dur=7.17}},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 420; s.y = 5
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], true)) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], false)) end, fn = function(s)
        s.visible = true
        while true do
          R.playSound(s, 1)
          wait(7)
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], false)) end, fn = function(s)
        while true do
          wait(0.1)
          vars["Beijo"] = VAL(RAND(1, 6))
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Beijo"], 5)) end, fn = function(s)
        s:setLook(5)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Beijo"], 4)) end, fn = function(s)
        s:setLook(4)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Beijo"], 3)) end, fn = function(s)
        s:setLook(3)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Beijo"], 2)) end, fn = function(s)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Beijo"], 1)) end, fn = function(s)
        s:setLook(1)
        end},
      },
    },
    {
      name = "Grupo", kind = "GroupSprite",
      looks = {},
      sounds = {},
      scripts = {
      },
    },
    {
      name = "Zumbilian", kind = "GroupItemSprite",
      looks = {"img/666c18bcda.png", "img/93b74ae784.png", "img/e0e469d57c.png", "img/09d0e9506f.png", "img/70b4a6dd57.png", "img/175e16e04c.png", "img/f3673dcf19.png", "img/e7b8d5a6b6.png", "img/3efa077408.png", "img/d37481aa30.png", "img/e72721bd3d.png"},
      sounds = {{file="snd/ffa5839909.ogg", dur=1.19}, {file="snd/590a4b4740.ogg", dur=1.19}},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(257)
        s.x = (-753); s.y = (-230)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Dificuldade"], "viruz")) end, fn = function(s)
        while true do
          wait(0.3)
          vars["Ataque "] = N(vars["Ataque "]) + 1
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Dificuldade"], "casual")) end, fn = function(s)
        while true do
          wait(1.3)
          vars["Ataque "] = N(vars["Ataque "]) + 1
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Dificuldade"], "normal")) end, fn = function(s)
        while true do
          wait(0.7)
          vars["Ataque "] = N(vars["Ataque "]) + 1
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Die gore")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Die")) end, fn = function(s)
        vars["Ataque "] = N(vars["Ataque "]) + (-1)
        R.playSound(s, 2)
        s:setLook(1)
        wait(0.1)
        s:setLook(2)
        wait(0.08)
        s:setLook(3)
        wait(0.09)
        glide(s, (-605), (-338), 0.09)
        s:setLook(4)
        wait(0.06)
        s:setLook(5)
        wait(0.1)
        s.visible = false
        vars["Animation zumbilian"] = VAL("Respawn")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Respawn")) end, fn = function(s)
        s.x = (-546); s.y = (-274)
        wait(0.5)
        s.visible = true
        s:setLook(1)
        glide(s, (-753), (-230), 0.09)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Idle")) end, fn = function(s)
        s:setLook(1)
        end},
      },
    },
    {
      name = "75148", kind = "GroupItemSprite",
      looks = {"img/5cfdf29d02.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = (-753); s.y = (-200)
        s.visible = false
        end},
        {t = "msg", m = "fall", fn = function(s)
        glide(s, (-753), (-950), 0.2)
        end},
        {t = "msg", m = "fall", fn = function(s)
        local _n1 = math.floor(11)
        for _i1 = 1, _n1 do
          wait(0.04)
          s.rot = s.rot - 5
          if _i1 < _n1 then frame() end
        end
        s.rot = s.rot + 55
        s.x = (-753); s.y = (-200)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["RNG gore 1"], 1)) end, fn = function(s)
        s.visible = false
        wait(0.3)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Respawn")) end, fn = function(s)
        wait(0.3)
        s.visible = false
        end},
      },
    },
    {
      name = "Zumbilian (3)", kind = "GroupItemSprite",
      looks = {"img/666c18bcda.png", "img/175e16e04c.png", "img/f3673dcf19.png", "img/e7b8d5a6b6.png", "img/3efa077408.png", "img/d37481aa30.png", "img/e72721bd3d.png"},
      sounds = {{file="snd/ffa5839909.ogg", dur=1.19}, {file="snd/590a4b4740.ogg", dur=1.19}, {file="snd/5006251519.ogg", dur=4.01}},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Die gore")) end, fn = function(s)
        s.x = (-753); s.y = (-230)
        s.visible = true
        s:setSize(257)
        vars["Ataque "] = N(vars["Ataque "]) + (-2)
        R.playSound(s, 3)
        s:setLook(2)
        wait(0.3)
        s:setSize(100)
        s.x = (-753); s.y = (-200)
        s:setLook(3)
        wait(0.09)
        s:setLook(4)
        wait(0.1)
        s:setLook(5)
        wait(0.08)
        s:setLook(6)
        wait(0.08)
        s:setLook(7)
        wait(0.1)
        broadcast("fall")
        glide(s, (-887), (-335), 0.08)
        s.visible = false
        s:setSize(257)
        vars["RNG gore 1"] = VAL(0)
        vars["Animation zumbilian"] = VAL("Respawn")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Respawn")) end, fn = function(s)
        s.x = 380; s.y = 865
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Idle")) end, fn = function(s)
        s:setLook(1)
        end},
      },
    },
    {
      name = "75149", kind = "GroupItemSprite",
      looks = {"img/4f29fde2f8.png", "img/ac12434466.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s.x = (-712); s.y = (-213)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Die gore")) end, fn = function(s)
        s.visible = true
        s:setLook(1)
        wait(0.2)
        s:setLook(2)
        wait(0.1)
        s.visible = false
        s:setLook(1)
        end},
      },
    },
    {
      name = "Grupo (1)", kind = "GroupSprite",
      looks = {},
      sounds = {},
      scripts = {
      },
    },
    {
      name = "Zumbilian (1)", kind = "GroupItemSprite",
      looks = {"img/666c18bcda.png", "img/93b74ae784.png", "img/e0e469d57c.png", "img/09d0e9506f.png", "img/70b4a6dd57.png", "img/175e16e04c.png", "img/f3673dcf19.png", "img/e7b8d5a6b6.png", "img/3efa077408.png", "img/d37481aa30.png", "img/e72721bd3d.png"},
      sounds = {{file="snd/ffa5839909.ogg", dur=1.19}, {file="snd/590a4b4740.ogg", dur=1.19}},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(257)
        s.x = 0; s.y = (-230)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Dificuldade"], "viruz")) end, fn = function(s)
        while true do
          wait(0.6)
          vars["Ataque "] = N(vars["Ataque "]) + 1
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Dificuldade"], "casual")) end, fn = function(s)
        while true do
          wait(1.6)
          vars["Ataque "] = N(vars["Ataque "]) + 1
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Dificuldade"], "normal")) end, fn = function(s)
        while true do
          wait(1.3)
          vars["Ataque "] = N(vars["Ataque "]) + 1
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian 2"], "Die 2")) end, fn = function(s)
        vars["Ataque "] = N(vars["Ataque "]) + (-1)
        R.playSound(s, 2)
        s:setLook(1)
        wait(0.1)
        s:setLook(2)
        wait(0.08)
        s:setLook(3)
        wait(0.09)
        glide(s, 137, (-376), 0.09)
        s:setLook(4)
        wait(0.06)
        s:setLook(5)
        wait(0.1)
        s.visible = false
        vars["Animation zumbilian 2"] = VAL("Respawn 2")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian 2"], "Respawn 2")) end, fn = function(s)
        s.x = 341; s.y = (-322)
        wait(0.5)
        s.visible = true
        s:setLook(1)
        glide(s, 0, (-230), 0.09)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian 2"], "Idle 2")) end, fn = function(s)
        s:setLook(1)
        end},
      },
    },
    {
      name = "Grupo (2)", kind = "GroupSprite",
      looks = {},
      sounds = {},
      scripts = {
      },
    },
    {
      name = "Zumbilian (2)", kind = "GroupItemSprite",
      looks = {"img/666c18bcda.png", "img/93b74ae784.png", "img/e0e469d57c.png", "img/09d0e9506f.png", "img/70b4a6dd57.png"},
      sounds = {{file="snd/ffa5839909.ogg", dur=1.19}, {file="snd/590a4b4740.ogg", dur=1.19}},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(257)
        s.x = 744; s.y = (-230)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Dificuldade"], "viruz")) end, fn = function(s)
        while true do
          wait(0.9)
          vars["Ataque "] = N(vars["Ataque "]) + 1
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Dificuldade"], "casual")) end, fn = function(s)
        while true do
          wait(2.2)
          vars["Ataque "] = N(vars["Ataque "]) + 1
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Dificuldade"], "normal")) end, fn = function(s)
        while true do
          wait(1.5)
          vars["Ataque "] = N(vars["Ataque "]) + 1
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian 3"], "Die 3")) end, fn = function(s)
        vars["Ataque "] = N(vars["Ataque "]) + (-2)
        R.playSound(s, 2)
        s:setLook(1)
        wait(0.09)
        s:setLook(2)
        wait(0.07)
        s:setLook(3)
        wait(0.08)
        glide(s, 929, (-434), 0.09)
        s:setLook(4)
        wait(0.05)
        s:setLook(5)
        wait(0.1)
        s.visible = false
        vars["Animation zumbilian 3"] = VAL("Respawn 3")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian 3"], "Respawn 3")) end, fn = function(s)
        s.x = 1098; s.y = (-375)
        wait(0.5)
        s.visible = true
        s:setLook(1)
        glide(s, 774, (-230), 0.09)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian 3"], "Idle 3")) end, fn = function(s)
        s:setLook(1)
        end},
      },
    },
    {
      name = "Hitbox zumbilian (2)", kind = "Sprite",
      looks = {"img/3939ecff64.png"},
      sounds = {{file="snd/3eef952f32.ogg", dur=1.25}, {file="snd/2d624cb9df.ogg", dur=1.25}},
      scripts = {
        {t = "start", fn = function(s)
        s:setGhost(99)
        s:setSize(257)
        s.x = 774; s.y = (-230)
        end},
        {t = "tap", fn = function(s)
        R.playSound(s, 2)
        end},
        {t = "tap", fn = function(s)
        s.visible = false
        if T(EQ(vars["Animation zumbilian 3"], "Respawn 3")) then
          s.visible = true
        end
        end},
        {t = "tap", fn = function(s)
        vars["Animation zumbilian 3"] = VAL("Die 3")
        vars["Pontos"] = N(vars["Pontos"]) + 1
        R.writeDevice("Pontos")
        R.readDevice("Pontos")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian 3"], "Die 3")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian 3"], "Respawn 3")) end, fn = function(s)
        wait(0.5)
        s.visible = true
        end},
      },
    },
    {
      name = "Hitbox zumbilian (1)", kind = "Sprite",
      looks = {"img/3939ecff64.png"},
      sounds = {{file="snd/3eef952f32.ogg", dur=1.25}, {file="snd/2d624cb9df.ogg", dur=1.25}},
      scripts = {
        {t = "start", fn = function(s)
        s:setGhost(99)
        s:setSize(257)
        s.x = 0; s.y = (-230)
        end},
        {t = "tap", fn = function(s)
        R.playSound(s, 2)
        end},
        {t = "tap", fn = function(s)
        s.visible = false
        if T(EQ(vars["Animation zumbilian 2"], "Respawn 2")) then
          s.visible = true
        end
        end},
        {t = "tap", fn = function(s)
        vars["Animation zumbilian 2"] = VAL("Die 2")
        vars["Pontos"] = N(vars["Pontos"]) + 1
        R.writeDevice("Pontos")
        R.readDevice("Pontos")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian 2"], "Die 2")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian 2"], "Respawn 2")) end, fn = function(s)
        wait(0.5)
        s.visible = true
        end},
      },
    },
    {
      name = "Hitbox zumbilian gore", kind = "Sprite",
      looks = {"img/3939ecff64.png"},
      sounds = {{file="snd/3eef952f32.ogg", dur=1.25}, {file="snd/2d624cb9df.ogg", dur=1.25}},
      scripts = {
        {t = "start", fn = function(s)
        s:setGhost(99)
        s:setSize(257)
        s.visible = true
        s.x = (-753); s.y = (-230)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], false)) end, fn = function(s)
        s.x = (-753); s.y = (-230)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], true)) end, fn = function(s)
        s.visible = false
        s.x = (-574); s.y = 1308
        end},
        {t = "tap", fn = function(s)
        if T(EQ(vars["Frescura"], false)) then
          R.playSound(s, 2)
        end
        end},
        {t = "tap", fn = function(s)
        s.visible = false
        if T(EQ(vars["Animation zumbilian"], "Respawn")) then
          s.visible = true
        end
        end},
        {t = "tap", fn = function(s)
        vars["RNG gore 1"] = VAL(RAND(1, 50))
        if T(EQ(vars["RNG gore 1"], 1)) then
          vars["Animation zumbilian"] = VAL("Die gore")
          vars["Pontos"] = N(vars["Pontos"]) + 2
          R.writeDevice("Pontos")
          R.readDevice("Pontos")
          vars["RNG gore 1"] = VAL(0)
        else
          vars["Animation zumbilian"] = VAL("Die")
          vars["Pontos"] = N(vars["Pontos"]) + 1
          R.writeDevice("Pontos")
          R.readDevice("Pontos")
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Die")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Respawn")) end, fn = function(s)
        wait(0.5)
        s.visible = true
        end},
      },
    },
    {
      name = "Hitbox zumbilian NO GORE", kind = "Sprite",
      looks = {"img/3939ecff64.png"},
      sounds = {{file="snd/3eef952f32.ogg", dur=1.25}, {file="snd/2d624cb9df.ogg", dur=1.25}},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 187; s.y = 1312
        s:setGhost(99)
        s:setSize(257)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], false)) end, fn = function(s)
        s.visible = false
        s.x = 187; s.y = 1312
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Frescura"], true)) end, fn = function(s)
        s.visible = true
        s.x = (-753); s.y = (-230)
        end},
        {t = "tap", fn = function(s)
        s.visible = false
        if T(EQ(vars["Animation zumbilian"], "Respawn")) then
          s.visible = true
        end
        end},
        {t = "tap", fn = function(s)
        vars["Animation zumbilian"] = VAL("Die")
        vars["Pontos"] = N(vars["Pontos"]) + 1
        R.writeDevice("Pontos")
        R.readDevice("Pontos")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Die")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Animation zumbilian"], "Respawn")) end, fn = function(s)
        wait(0.5)
        s.visible = true
        end},
      },
    },
    {
      name = "Bonus zombie", kind = "Sprite",
      looks = {"img/d603bd1c95.png", "img/3aef552f98.png", "img/1e4ea12789.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(257)
        s:setGhost(60)
        s.x = (-753); s.y = (-230)
        end},
        {t = "start", fn = function(s)
        while true do
          local _n1 = math.floor(5)
          for _i1 = 1, _n1 do
            wait(0.1)
            s:setGhost(s.ghost + 10)
            if _i1 < _n1 then frame() end
          end
          local _n1 = math.floor(5)
          for _i1 = 1, _n1 do
            wait(0.1)
            s:setGhost(s.ghost + (-10))
            if _i1 < _n1 then frame() end
          end
          frame()
        end
        end},
        {t = "start", fn = function(s)
        while true do
          wait(0.06)
          s:nextLook()
          frame()
        end
        end},
        {t = "tap", fn = function(s)
        s.visible = false
        broadcast("Bonus ad")
        vars["Animation zumbilian"] = VAL("Die")
        vars["Animation zumbilian 3"] = VAL("Die 3")
        vars["Animation zumbilian 2"] = VAL("Die 2")
        vars["Ataque "] = VAL((-1))
        vars["Vida"] = VAL(3)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Local bonus"], 3)) end, fn = function(s)
        s.x = 744; s.y = (-230)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Local bonus"], 2)) end, fn = function(s)
        s.x = 0; s.y = (-230)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Local bonus"], 1)) end, fn = function(s)
        s.x = (-753); s.y = (-230)
        end},
        {t = "msg", m = "Mostrar bonus", fn = function(s)
        s.visible = true
        vars["Local bonus"] = VAL(RAND(1, 3))
        wait(4.5)
        s.visible = false
        end},
      },
    },
    {
      name = "ghostdog fumaça ", kind = "Sprite",
      looks = {"img/6e7ead09d7.png", "img/85e3b8d0c2.png", "img/68ac5859dd.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s.x = (-554); s.y = 18
        s:setSize(150)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 3)) end, fn = function(s)
        while true do
          glide(s, 142, 18, 0.4)
          wait(0.4)
          glide(s, 624, 18, 0.5)
          wait(0.5)
          glide(s, (-554), 18, 0.4)
          frame()
        end
        end},
        {t = "tap", fn = function(s)
        vars["Ghosdog"] = VAL("Hide HP")
        local _n1 = math.floor(20)
        for _i1 = 1, _n1 do
          wait(0.05)
          s:setGhost(s.ghost + 5)
          if _i1 < _n1 then frame() end
        end
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 3)) end, fn = function(s)
        while true do
          local _n1 = math.floor(2)
          for _i1 = 1, _n1 do
            s:nextLook()
            wait(0.06)
            if _i1 < _n1 then frame() end
          end
          local _n1 = math.floor(2)
          for _i1 = 1, _n1 do
            s:prevLook()
            wait(0.06)
            if _i1 < _n1 then frame() end
          end
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Ghosdog aparição"], 20)) end, fn = function(s)
        s.visible = true
        wait(1.3)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Ghosdog aparição"], 10)) end, fn = function(s)
        s.visible = true
        wait(1.2)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Ghosdog aparição"], 5)) end, fn = function(s)
        s.visible = true
        wait(1)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 3)) end, fn = function(s)
        while true do
          wait(0.6)
          vars["Ghosdog aparição"] = VAL(RAND(1, 50))
          wait(0.3)
          frame()
        end
        end},
      },
    },
    {
      name = "Skeletoon", kind = "Sprite",
      looks = {"img/7c3c0a4253.png", "img/feafc0791d.png", "img/fbf5214157.png", "img/7d3ba2bdda.png", "img/7d8c5582dc.png", "img/5caa7995b0.png", "img/6c4fa2cabf.png", "img/92f9258fb2.png", "img/906f9f390b.png", "img/a4bee238ff.png", "img/a3f875b05e.png", "img/29b67f6d44.png", "img/d64a95b05d.png", "img/e563930bbc.png"},
      sounds = {{file="snd/d389f5a332.mp3", dur=3.31}},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(310)
        s.x = 108; s.y = 23
        end},
        {t = "tap", fn = function(s)
        vars["Skeletoon animation"] = VAL("Boo")
        end},
        {t = "tap", fn = function(s)
        if T(EQ(vars["Dificuldade"], "normal")) then
          vars["Pontos"] = N(vars["Pontos"]) + RAND((-5), (-50))
          vars["Vida"] = N(vars["Vida"]) + 0
        else
          if T(EQ(vars["Dificuldade"], "casual")) then
            vars["Pontos"] = N(vars["Pontos"]) + RAND((-1), (-25))
            vars["Vida"] = N(vars["Vida"]) + 0
          else
            if T(EQ(vars["Dificuldade"], "viruz")) then
              vars["Vida"] = N(vars["Vida"]) + RAND(1, 2)
              vars["Pontos"] = N(vars["Pontos"]) + RAND((-25), (-99))
            end
          end
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Skeletoon spawn"], 50)) end, fn = function(s)
        s:setLook(12)
        wait(0.09)
        s:setLook(13)
        wait(0.08)
        s:setLook(14)
        wait(0.07)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Skeletoon spawn"], 20)) end, fn = function(s)
        s:setLook(12)
        wait(0.09)
        s:setLook(13)
        wait(0.08)
        s:setLook(14)
        wait(0.07)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Skeletoon spawn"], 15)) end, fn = function(s)
        s:setLook(12)
        wait(0.09)
        s:setLook(13)
        wait(0.08)
        s:setLook(14)
        wait(0.07)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Skeletoon spawn"], 15)) end, fn = function(s)
        s.visible = true
        s:setGhost(0)
        wait(2.5)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Skeletoon spawn"], 20)) end, fn = function(s)
        s.visible = true
        s:setGhost(0)
        wait(2.5)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Skeletoon spawn"], 50)) end, fn = function(s)
        s.visible = true
        s:setGhost(0)
        wait(2.5)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Skeletoon move"], 2)) end, fn = function(s)
        if T(EQ(vars["Dificuldade"], "normal")) then
          glide(s, 145, 45, 0.5)
        else
          if T(EQ(vars["Dificuldade"], "casual")) then
            glide(s, 145, 45, 0.7)
          else
            if T(EQ(vars["Dificuldade"], "viruz")) then
              glide(s, 145, 45, 0.3)
            end
          end
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Skeletoon move"], 3)) end, fn = function(s)
        if T(EQ(vars["Dificuldade"], "normal")) then
          glide(s, 765, 54, 0.5)
        else
          if T(EQ(vars["Dificuldade"], "casual")) then
            glide(s, 765, 54, 0.7)
          else
            if T(EQ(vars["Dificuldade"], "viruz")) then
              glide(s, 765, 54, 0.3)
            end
          end
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Skeletoon move"], 1)) end, fn = function(s)
        if T(EQ(vars["Dificuldade"], "normal")) then
          glide(s, (-685), 32, 0.5)
        else
          if T(EQ(vars["Dificuldade"], "casual")) then
            glide(s, (-685), 32, 0.7)
          else
            if T(EQ(vars["Dificuldade"], "viruz")) then
              glide(s, (-685), 32, 0.3)
            end
          end
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Skeletoon animation"], "Boo")) end, fn = function(s)
        s.visible = true
        R.playSound(s, 1)
        wait(0.07)
        s.visible = true
        s:setLook(2)
        s.visible = true
        wait(0.08)
        s.visible = true
        s:setLook(3)
        s.visible = true
        wait(0.08)
        s.visible = true
        s:setLook(4)
        s.visible = true
        wait(0.09)
        s.visible = true
        s:setLook(5)
        s.visible = true
        wait(0.06)
        s.visible = true
        s:setLook(6)
        s.visible = true
        wait(0.09)
        s.visible = true
        s:setLook(7)
        s.visible = true
        wait(0.1)
        s.visible = true
        s:setLook(8)
        s.visible = true
        wait(0.1)
        s.visible = true
        s:setLook(9)
        s.visible = true
        wait(0.5)
        local _n1 = math.floor(10)
        for _i1 = 1, _n1 do
          vars["Skeletoon VFX"] = VAL(2)
          s:setLook(10)
          wait(0.1)
          s:setLook(11)
          wait(0.1)
          if _i1 < _n1 then frame() end
        end
        vars["Skeletoon animation"] = VAL("Idle")
        vars["Skeletoon VFX"] = VAL(0)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Skeletoon animation"], "Idle")) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Skeletoon VFX"], 2)) end, fn = function(s)
        local _n1 = math.floor(10)
        for _i1 = 1, _n1 do
          wait(0.05)
          s:setGhost(s.ghost + 10)
          if _i1 < _n1 then frame() end
        end
        end},
      },
    },
    {
      name = "Barra de vida", kind = "Sprite",
      looks = {"img/74aa39ce63.png", "img/4481e25f5a.png", "img/e09e7a30f3.png", "img/c683519ca4.png", "img/3673f584bd.png", "img/bfad8f4bb9.png", "img/0b305e43bd.png", "img/10da41370a.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(70)
        s.x = (-740); s.y = 359
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Vida"], 3)) end, fn = function(s)
        s:setLook(4)
        wait(0.1)
        s:setLook(3)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Vida"], 4)) end, fn = function(s)
        s:setLook(3)
        wait(0.06)
        s:setLook(2)
        wait(0.06)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Vida"], 2)) end, fn = function(s)
        s:setLook(2)
        wait(0.1)
        s:setLook(3)
        wait(0.06)
        s:setLook(4)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Vida"], 1)) end, fn = function(s)
        s:setLook(5)
        wait(0.1)
        s:setLook(6)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Vida"], 0)) end, fn = function(s)
        s:setLook(8)
        wait(0.03)
        s:setLook(7)
        wait(0.02)
        R.sceneStart("Game over")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Vida"], 2.5)) end, fn = function(s)
        s:setLook(3)
        end},
      },
    },
    {
      name = "ghostdog cobridor", kind = "Sprite",
      looks = {"img/b869228395.png", "img/c80ed631c6.png", "img/21f1f5e4e9.png", "img/9f4c9b9ba0.png", "img/84450227bb.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(120)
        s.x = (-606); s.y = 338
        s.visible = false
        end},
        {t = "msg", m = "Desaparecer", fn = function(s)
        local _n1 = math.floor(25)
        for _i1 = 1, _n1 do
          s:setGhost(s.ghost + 5)
          if _i1 < _n1 then frame() end
        end
        s.visible = false
        end},
        {t = "start", fn = function(s)
        while true do
          local _n1 = math.floor(5)
          for _i1 = 1, _n1 do
            wait(0.05)
            s:setGhost(s.ghost + 3)
            if _i1 < _n1 then frame() end
          end
          local _n1 = math.floor(5)
          for _i1 = 1, _n1 do
            wait(0.05)
            s:setGhost(s.ghost + (-5))
            if _i1 < _n1 then frame() end
          end
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Ghosdog"], "Hide HP")) end, fn = function(s)
        s.visible = true
        s:setLook(2)
        wait(0.07)
        s:setLook(3)
        wait(0.08)
        s:setLook(4)
        wait(0.06)
        s:setLook(5)
        wait(0.03)
        broadcast("Outro ghosdog")
        end},
      },
    },
    {
      name = "ghostdog cobridor 2", kind = "Sprite",
      looks = {"img/b869228395.png", "img/c80ed631c6.png", "img/21f1f5e4e9.png", "img/9f4c9b9ba0.png", "img/84450227bb.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(100)
        s.x = (-425); s.y = 293
        end},
        {t = "msg", m = "Desaparecer", fn = function(s)
        local _n1 = math.floor(25)
        for _i1 = 1, _n1 do
          s:setGhost(s.ghost + 5)
          if _i1 < _n1 then frame() end
        end
        s.visible = false
        end},
        {t = "start", fn = function(s)
        while true do
          local _n1 = math.floor(5)
          for _i1 = 1, _n1 do
            wait(0.05)
            s:setGhost(s.ghost + 3)
            if _i1 < _n1 then frame() end
          end
          local _n1 = math.floor(5)
          for _i1 = 1, _n1 do
            wait(0.05)
            s:setGhost(s.ghost + (-5))
            if _i1 < _n1 then frame() end
          end
          frame()
        end
        end},
        {t = "msg", m = "Outro ghosdog", fn = function(s)
        s.visible = true
        s:setLook(2)
        wait(0.07)
        s:setLook(3)
        wait(0.08)
        s:setLook(4)
        wait(0.06)
        s:setLook(2)
        wait(0.03)
        broadcast("Último ghosdog")
        end},
      },
    },
    {
      name = "ghostdog cobridor 3", kind = "Sprite",
      looks = {"img/b869228395.png", "img/c80ed631c6.png", "img/21f1f5e4e9.png", "img/9f4c9b9ba0.png", "img/84450227bb.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(130)
        s.x = (-70); s.y = 342
        end},
        {t = "msg", m = "Desaparecer", fn = function(s)
        local _n1 = math.floor(25)
        for _i1 = 1, _n1 do
          s:setGhost(s.ghost + 5)
          if _i1 < _n1 then frame() end
        end
        s.visible = false
        end},
        {t = "start", fn = function(s)
        while true do
          local _n1 = math.floor(5)
          for _i1 = 1, _n1 do
            wait(0.05)
            s:setGhost(s.ghost + 3)
            if _i1 < _n1 then frame() end
          end
          local _n1 = math.floor(5)
          for _i1 = 1, _n1 do
            wait(0.05)
            s:setGhost(s.ghost + (-5))
            if _i1 < _n1 then frame() end
          end
          frame()
        end
        end},
        {t = "msg", m = "Último ghosdog", fn = function(s)
        s:setLook(2)
        s.visible = true
        wait(0.07)
        s:setLook(3)
        wait(0.08)
        s:setLook(4)
        wait(0.06)
        s:setLook(5)
        wait(8.5)
        broadcast("Desaparecer")
        end},
      },
    },
    {
      name = "ghostdog risada", kind = "Sprite",
      looks = {"img/72d00dd9b4.png", "img/98dc37bf27.png", "img/f0f232e477.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s.x = 17; s.y = 49
        s:setSize(150)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Ghosdog"], "Hide HP")) end, fn = function(s)
        wait(0.3)
        local _n1 = math.floor(25)
        for _i1 = 1, _n1 do
          wait(0.07)
          s:setGhost(s.ghost + 5)
          if _i1 < _n1 then frame() end
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Ghosdog"], "Hide HP")) end, fn = function(s)
        s.visible = true
        local _n1 = math.floor(7)
        for _i1 = 1, _n1 do
          wait(0.07)
          s:setLook(2)
          wait(0.1)
          s:setLook(3)
          wait(0.07)
          if _i1 < _n1 then frame() end
        end
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Ghosdog"], "Hide HP")) end, fn = function(s)
        local _n1 = math.floor(10)
        for _i1 = 1, _n1 do
          wait(0.07)
          s:setSize(s.size + 5)
          if _i1 < _n1 then frame() end
        end
        end},
      },
    },
    {
      name = "Curar", kind = "Sprite",
      looks = {"img/911f572f71.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(35)
        s.x = 908; s.y = (-364)
        end},
        {t = "tap", fn = function(s)
        vars["Vida"] = N(vars["Vida"]) + 1
        end},
      },
    },
    {
      name = "Curar bloqueado ", kind = "Sprite",
      looks = {"img/9f76a42a98.png"},
      sounds = {{file="snd/2e6378c512.mp3", dur=1.04}},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(35)
        s.x = 908; s.y = (-364)
        end},
        {t = "msg", m = "Bonus ad", fn = function(s)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        R.playSound(s, 1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Vida"], 4)) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Vida"], 3)) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Vida"], 2)) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(LT(vars["Vida"], 2)) end, fn = function(s)
        s.visible = false
        end},
      },
    },
    {
      name = "Bonus ad", kind = "Sprite",
      looks = {"img/72929c063e.png", "img/8ad599f02e.png", "img/67e2c4c92d.png", "img/954b101e77.png", "img/670f8cb39d.png", "img/8d6cc8c2b5.png", "img/ccb244ac51.png", "img/03679f7d84.png", "img/6764f68f55.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(150)
        s.visible = false
        s.x = (-768); s.y = 0
        s:setGhost(100)
        end},
        {t = "msg", m = "Bonus ad", fn = function(s)
        s.visible = true
        local _n1 = math.floor(10)
        for _i1 = 1, _n1 do
          s:setGhost(s.ghost + (-10))
          if _i1 < _n1 then frame() end
        end
        end},
        {t = "msg", m = "Bonus ad", fn = function(s)
        s:setLook(2)
        wait(0.05)
        s:setLook(3)
        wait(0.05)
        s:setLook(4)
        glide(s, (-74), 0, 0.3)
        wait(0.05)
        s:setLook(5)
        wait(0.05)
        s:setLook(6)
        wait(0.05)
        s:setLook(7)
        wait(0.05)
        s:setLook(8)
        wait(0.05)
        s:setLook(9)
        wait(0.05)
        s:setLook(8)
        wait(0.05)
        s:setLook(7)
        local _n1 = math.floor(10)
        for _i1 = 1, _n1 do
          wait(0.06)
          s:setGhost(s.ghost + 10)
          if _i1 < _n1 then frame() end
        end
        s:setGhost(0)
        s.visible = false
        s.x = (-768); s.y = 0
        end},
      },
    },
    {
      name = "49596", kind = "Sprite",
      looks = {"img/e612732c62.png", "img/668b5010d5.png", "img/8cc2afd498.png", "img/e22f1f5407.png", "img/92c9b18d0a.png", "img/9259b93c2b.png", "img/458d91fd5a.png", "img/a19b0cf0c6.png", "img/e6625a5c78.png", "img/bfb5e56221.png", "img/90250b4aae.png", "img/388d0b88a6.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(150)
        s.x = 43; s.y = 351
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Timer"], 12)) end, fn = function(s)
        glide(s, 43, 142, 0.4)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Timer"], 12)) end, fn = function(s)
        local _n1 = math.floor(11)
        for _i1 = 1, _n1 do
          wait(1)
          broadcast("Clock")
          s:nextLook()
          if _i1 < _n1 then frame() end
        end
        wait(1)
        R.sceneStart("resultados")
        end},
      },
    },
    {
      name = "Pause", kind = "Sprite",
      looks = {"img/9830b52b9d.png", "img/9566d026ff.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(150)
        s.x = 1054; s.y = 407
        end},
        {t = "tap", fn = function(s)
        R.sceneStart("pause")
        end},
      },
    },
    {
      name = "98970", kind = "Sprite",
      looks = {"img/dbb2e9274d.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 80; s.y = 316
        s:setSize(65)
        end},
      },
    },
  },
}
