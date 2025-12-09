-----------------------------------------------
-- Módulo de botões
-----------------------------------------------

Button = {}
Button.__index = Button

function Button.new(position, size, color, text, onClick)
	local button = {}
	setmetatable(button, Button)
	button.pos = position
	button.size = size
	button.color = color
	button.label = text
	button.action = onClick
	button.bounds = NewObjBound(button.pos, button.size)
	return button
end
