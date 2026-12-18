function love.conf(t)
  t.identity = "somente-um-cemiterio"   -- pasta de saves (variáveis do aparelho)
  t.version = "11.4"
  t.window.title = "Somente um cemitério bem normal"
  t.window.width = 1200
  t.window.height = 540
  t.window.resizable = true
  t.window.minwidth = 400
  t.window.minheight = 180
  t.window.vsync = 1
  t.modules.physics = false
  t.modules.joystick = false
  t.modules.video = false
end
