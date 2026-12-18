-- GERADO automaticamente por transpile.py (Pocket Code -> LÖVE). Não edite à mão.
local R = require("engine")
local vars, N, S, T, VAL = R.vars, R.N, R.S, R.T, R.VAL
local EQ, NE, LT, GT, LE, GE, MOD, RAND = R.eq, R.ne, R.lt, R.gt, R.le, R.ge, R.mod, R.rand
local wait, frame, glide, broadcast = R.wait, R.frame, R.glide, R.broadcast

return {
  name = "Main menu",
  objects = {
    {
      name = "Fundo", kind = "Sprite",
      looks = {},
      sounds = {{file="snd/1597705cf4.ogg", dur=82.69}, {file="snd/f1a34dacdd.ogg", dur=61.97}},
      scripts = {
        {t = "start", fn = function(s)
        if T(EQ(vars["Dificuldade"], 0)) then
          vars["Dificuldade"] = VAL("normal")
        end
        end},
        {t = "cond", c = function(s) return T(NE(vars["Dificuldade"], "casual")) end, fn = function(s)
        vars["Infinito"] = VAL(1)
        vars["Dificuldade"] = VAL("normal")
        end},
        {t = "cond", c = function(s) return T(NE(vars["Dificuldade"], "viruz")) end, fn = function(s)
        vars["Dificuldade"] = VAL("normal")
        end},
        {t = "cond", c = function(s) return T(NE(vars["Frescura"], true)) end, fn = function(s)
        vars["Frescura"] = VAL(false)
        end},
        {t = "start", fn = function(s)
        vars["Frescura"] = VAL(false)
        vars["Scene menu"] = VAL(0)
        vars["Pontos"] = VAL(0)
        vars["Levels"] = VAL(0)
        end},
        {t = "start", fn = function(s)
        R.readDevice("Scene menu")
        end},
        {t = "start", fn = function(s)
        vars["Música menu"] = VAL(101)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Música menu"], 100)) end, fn = function(s)
        R.stopSound(s, 2)
        while true do
          R.playSound(s, 1)
          wait(82)
          frame()
        end
        end},
        {t = "cond", c = function(s) return T(LT(vars["Música menu"], 100)) end, fn = function(s)
        R.stopSound(s, 1)
        while true do
          R.playSound(s, 2)
          wait(61)
          frame()
        end
        end},
        {t = "start", fn = function(s)
        R.hideText("Text")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        if T(EQ(vars["Scene menu"], 0)) then
          R.showText("Text", (-519), 392)
          R.showText("Text", (-519), 392, 165, "#FF0000", 1)
          vars["Text"] = VAL("Click the Zumbilian to start")
        else
          R.hideText("Text")
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        if T(EQ(vars["Scene menu"], 0)) then
          R.showText("Text", (-519), 392)
          R.showText("Text", (-519), 392, 165, "#FF0000", 1)
          vars["Text"] = VAL("Haz clic en el Zumbilian para empezar")
        else
          R.hideText("Text")
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        if T(EQ(vars["Scene menu"], 0)) then
          R.showText("Text", (-519), 392)
          R.showText("Text", (-519), 392, 165, "#FF0000", 1)
          vars["Text"] = VAL("Clique no zumbilian para começar")
        else
          R.hideText("Text")
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        R.hideText("text engl")
        R.hideText("text espa")
        R.hideText("Text")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["mostrar sobre"], 1)) end, fn = function(s)
        R.hideText("text espa")
        R.hideText("text engl")
        R.hideText("Text")
        end},
        {t = "cond", c = function(s) return T(EQ(vars["mostrar sobre"], 2)) end, fn = function(s)
        vars["text espa"] = VAL("Debug muestra detalles técnicos de variables")
        vars["text engl"] = VAL("Debug shows technical details of variables")
        vars["Text"] = VAL("Debug mostra detalhes técnicos de variáveis")
        R.showText("text espa", (-17), 155, 130, "#F3D605", 1)
        R.showText("text engl", (-26), 8, 130, "#F3D605", 1)
        R.showText("Text", (-23), 81, 130, "#F3D605", 1)
        end},
        {t = "msg", m = "Menu", fn = function(s)
        R.hideText("Text")
        end},
      },
    },
    {
      name = "Bg", kind = "Sprite",
      looks = {"img/9df0ec1427.png", "img/72d56faf50.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(200)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s:setLook(2)
        end},
      },
    },
    {
      name = "49600", kind = "Sprite",
      looks = {"img/92dd6cde3d.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 49; s.y = (-100)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        s.visible = true
        end},
      },
    },
    {
      name = "75077", kind = "Sprite",
      looks = {"img/e43e4f55c3.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(33)
        s.x = (-944); s.y = (-392)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        s.visible = true
        end},
        {t = "tap", fn = function(s)
        R.sceneStart("Extra")
        end},
      },
    },
    {
      name = "Level 1 hitbox", kind = "Sprite",
      looks = {"img/3611b60932.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s.x = 61; s.y = 306
        s:setGhost(99)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        if T(EQ(vars["Frescura"], true)) then
          s.visible = false
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        if T(EQ(vars["Frescura"], false)) then
          s.visible = true
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        vars["Levels"] = VAL(1)
        end},
      },
    },
    {
      name = "Level 1 hitbox Frescura", kind = "Sprite",
      looks = {"img/3611b60932.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 61; s.y = 306
        s:setGhost(99)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        if T(EQ(vars["Frescura"], false)) then
          s.visible = false
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        if T(EQ(vars["Frescura"], true)) then
          s.visible = true
        end
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        if T(EQ(vars["Levels"], 1)) then
          vars["Levels"] = VAL("1 frescura")
        end
        end},
        {t = "tap", fn = function(s)
        vars["Levels"] = VAL("1 frescura")
        end},
      },
    },
    {
      name = "Level 2 Hitbox", kind = "Sprite",
      looks = {"img/3611b60932.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = (-467); s.y = 151
        s:setGhost(99)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        vars["Levels"] = VAL(2)
        end},
      },
    },
    {
      name = "Level 3 Hitbox", kind = "Sprite",
      looks = {"img/3611b60932.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = 38; s.y = (-91)
        s:setGhost(99)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        vars["Levels"] = VAL(3)
        end},
      },
    },
    {
      name = "Curiosidades", kind = "Sprite",
      looks = {"img/c500baee0d.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(35)
        s.x = 895; s.y = 399
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        R.sceneStart("Curiosidades")
        end},
      },
    },
    {
      name = "play", kind = "Sprite",
      looks = {"img/b1df73123d.png", "img/7ce6f9df14.png", "img/a03e6fd678.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(75)
        s.x = (-877); s.y = (-400)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s:setSize(75)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s:setSize(210)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s:setSize(210)
        s:setLook(3)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        vars["Scene menu"] = VAL("Level selector")
        end},
      },
    },
    {
      name = "Configurar", kind = "Sprite",
      looks = {"img/db70e6207d.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(75)
        s.x = (-348); s.y = (-400)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        vars["Frescura"] = VAL(false)
        vars["Scene menu"] = VAL("Configurar")
        end},
      },
    },
    {
      name = "sair", kind = "Sprite",
      looks = {"img/1d18541968.png", "img/7a72d05bad.png", "img/e5eb27132a.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(75)
        s.x = 174; s.y = (-400)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s:setSize(210)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s:setSize(210)
        s:setLook(3)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s:setSize(75)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        vars["Scene menu"] = VAL("Sair")
        end},
      },
    },
    {
      name = "voltar", kind = "Sprite",
      looks = {"img/a4ed49a6ad.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(75)
        s.x = 919; s.y = (-319)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        s.visible = true
        end},
        {t = "tap", fn = function(s)
        vars["Scene menu"] = VAL("Main menu")
        end},
      },
    },
    {
      name = "Art", kind = "Sprite",
      looks = {"img/55bf9fe06e.png", "img/463857609b.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(255)
        s.x = (-13); s.y = 0
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Sair")) end, fn = function(s)
        s:nextLook()
        end},
      },
    },
    {
      name = "\nLOGO", kind = "Sprite",
      looks = {"img/63ddc8515c.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(75)
        s.x = (-794); s.y = 256
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Level selector")) end, fn = function(s)
        s.visible = false
        end},
      },
    },
    {
      name = "Black", kind = "Sprite",
      looks = {"img/c7c687d050.png", "img/cadd640168.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(200)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 3)) end, fn = function(s)
        R.writeDevice("Levels")
        s.visible = true
        s.x = 0; s.y = 1216
        glide(s, 0, 0, 1.2)
        wait(0.5)
        R.sceneStart("Cutscene")
        wait(0.3)
        s.x = 81; s.y = 1740
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 2)) end, fn = function(s)
        R.writeDevice("Levels")
        s.visible = true
        s.x = 0; s.y = 1216
        glide(s, 0, 0, 1.2)
        wait(0.5)
        R.sceneStart("Cutscene")
        wait(0.3)
        s.x = 81; s.y = 1740
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], "1 frescura")) end, fn = function(s)
        R.writeDevice("Levels")
        s.visible = true
        s.x = 0; s.y = 1216
        glide(s, 0, 0, 1.2)
        wait(0.5)
        R.sceneStart("Cutscene")
        wait(0.3)
        s.x = 81; s.y = 1740
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Levels"], 1)) end, fn = function(s)
        R.writeDevice("Levels")
        s.visible = true
        s.x = 0; s.y = 1216
        glide(s, 0, 0, 1.2)
        wait(0.5)
        R.sceneStart("Cutscene")
        wait(0.3)
        s.x = 81; s.y = 1740
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Sair")) end, fn = function(s)
        s.visible = true
        s.x = 0; s.y = 1216
        glide(s, 0, 0, 1.5)
        wait(0.5)
        R.exit()
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "msg", m = "Música", fn = function(s)
        vars["Música menu"] = VAL(RAND(1, 100))
        end},
      },
    },
    {
      name = "24714", kind = "Sprite",
      looks = {"img/7e8abff0c3.png"},
      sounds = {},
      scripts = {
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s.visible = true
        end},
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(200)
        s.x = 484; s.y = (-17)
        end},
        {t = "msg", m = "Menu", fn = function(s)
        local _n1 = math.floor(10)
        for _i1 = 1, _n1 do
          wait(0.06)
          s:setGhost(s.ghost + 10)
          wait(0.01)
          if _i1 < _n1 then frame() end
        end
        s.x = 711; s.y = 1627
        broadcast("Música")
        vars["Scene menu"] = VAL("Main menu")
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        broadcast("Menu")
        end},
      },
    },
    {
      name = "On and off", kind = "Sprite",
      looks = {"img/09e67f9f86.png", "img/f8dc2a35a2.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s.x = (-972); s.y = 402
        s:setSize(65)
        vars["On and off debug"] = VAL(1)
        end},
        {t = "tap", fn = function(s)
        vars["On and off debug"] = N(vars["On and off debug"]) + 1
        end},
        {t = "cond", c = function(s) return T(EQ(vars["On and off debug"], 1)) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["On and off debug"], 2)) end, fn = function(s)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["On and off debug"], 3)) end, fn = function(s)
        vars["On and off debug"] = VAL(1)
        end},
      },
    },
    {
      name = "On and off (1)", kind = "Sprite",
      looks = {"img/09e67f9f86.png", "img/f8dc2a35a2.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s.x = (-968); s.y = (-4)
        s:setSize(65)
        vars["translate"] = VAL(false)
        end},
        {t = "tap", fn = function(s)
        vars["Idioma"] = VAL(0)
        vars["translate"] = VAL(true)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["translate"], true)) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["translate"], false)) end, fn = function(s)
        s:setLook(2)
        end},
      },
    },
    {
      name = "On and off (2)", kind = "Sprite",
      looks = {"img/09e67f9f86.png", "img/f8dc2a35a2.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s.x = (-971); s.y = (-374)
        s:setSize(65)
        vars["NO SKIP"] = VAL(1)
        end},
        {t = "tap", fn = function(s)
        vars["NO SKIP"] = N(vars["NO SKIP"]) + 1
        end},
        {t = "cond", c = function(s) return T(EQ(vars["NO SKIP"], 1)) end, fn = function(s)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["NO SKIP"], 2)) end, fn = function(s)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["NO SKIP"], 3)) end, fn = function(s)
        vars["NO SKIP"] = VAL(1)
        end},
      },
    },
    {
      name = "49624", kind = "Sprite",
      looks = {"img/534cd9e052.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(240)
        s.visible = false
        s.x = (-609); s.y = 375
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = true
        end},
      },
    },
    {
      name = "49624 (2)", kind = "Sprite",
      looks = {"img/01b36f47c2.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(240)
        s.visible = false
        s.x = (-573); s.y = 17
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = true
        end},
      },
    },
    {
      name = "49624 (3)", kind = "Sprite",
      looks = {"img/76cf866e66.png", "img/423808a57c.png", "img/a5996a0e08.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(240)
        s.visible = false
        s.x = (-591); s.y = (-389)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s:setSize(240)
        s:setLook(3)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s:setSize(265)
        s:setLook(2)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s:setSize(240)
        s:setLook(1)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = true
        end},
      },
    },
    {
      name = "52287", kind = "Sprite",
      looks = {"img/c7c687d050.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(250)
        s:setGhost(50)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["translate"], false)) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["translate"], true)) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["mostrar sobre"], 1)) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["mostrar sobre"], 2)) end, fn = function(s)
        s.visible = true
        end},
      },
    },
    {
      name = "Mostrar sobre", kind = "Sprite",
      looks = {"img/c500baee0d.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.visible = false
        s:setSize(35)
        s.x = 1071; s.y = 430
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Configurar")) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Scene menu"], "Main menu")) end, fn = function(s)
        vars["mostrar sobre"] = VAL(1)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["mostrar sobre"], 3)) end, fn = function(s)
        vars["mostrar sobre"] = VAL(1)
        end},
        {t = "tap", fn = function(s)
        vars["mostrar sobre"] = N(vars["mostrar sobre"]) + 1
        end},
      },
    },
    {
      name = "74893", kind = "Sprite",
      looks = {"img/e87a87fe2f.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s.x = (-614); s.y = (-65)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["translate"], true)) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        s.visible = false
        end},
      },
    },
    {
      name = "74889", kind = "Sprite",
      looks = {"img/f651fe854a.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(50)
        s.x = 524; s.y = (-40)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["translate"], true)) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        vars["translate"] = VAL(false)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        vars["translate"] = VAL(false)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        vars["translate"] = VAL(false)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        vars["Idioma"] = VAL("port")
        end},
      },
    },
    {
      name = "74888", kind = "Sprite",
      looks = {"img/75372bbc39.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(50)
        s.x = 524; s.y = 321
        end},
        {t = "cond", c = function(s) return T(EQ(vars["translate"], true)) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        vars["translate"] = VAL(false)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        vars["translate"] = VAL(false)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        vars["translate"] = VAL(false)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        vars["Idioma"] = VAL("ingl")
        end},
      },
    },
    {
      name = "74890", kind = "Sprite",
      looks = {"img/7e67d8f39f.png"},
      sounds = {},
      scripts = {
        {t = "start", fn = function(s)
        s:setSize(50)
        s.x = 524; s.y = (-370)
        end},
        {t = "cond", c = function(s) return T(EQ(vars["translate"], true)) end, fn = function(s)
        s.visible = true
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "ingl")) end, fn = function(s)
        vars["translate"] = VAL(false)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "espa")) end, fn = function(s)
        vars["translate"] = VAL(false)
        s.visible = false
        end},
        {t = "cond", c = function(s) return T(EQ(vars["Idioma"], "port")) end, fn = function(s)
        vars["translate"] = VAL(false)
        s.visible = false
        end},
        {t = "tap", fn = function(s)
        vars["Idioma"] = VAL("espa")
        end},
      },
    },
  },
}
