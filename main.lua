-- Somente um cemitério bem normal  (port do Pocket Code para LÖVE 2D)
local R

function love.load()
  R = require("engine")
  local game = require("game")
  local info = require("imginfo")
  love.window.setTitle(game.title)
  love.window.setDisplaySleepEnabled(false)
  R.init(game, info)
  R.start()
end

function love.update(dt)
  R.update(dt)
end

function love.draw()
  R.draw()
end

-- No Android o toque também gera "mouse", então só usamos mousepressed.
function love.mousepressed(x, y, button)
  if button == 1 then R.press(x, y) end
end

function love.keypressed(key)
  -- no navegador, "quit" deixaria a página travada num canvas vazio
  if key == "escape" and love.system.getOS() ~= "Web" then love.event.quit() end
end
