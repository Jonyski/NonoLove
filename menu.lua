----------------------------------------------------
-- Módulo para os componentes do menu principal
----------------------------------------------------
require("utils")

function PlayNonoAction()
	print("JOGANDO NONOGRAMA")
end

function CreateNonoAction()
	print("CRIANDO NONOGRAMA")
end

function HandleMenuClicks(x, y)
	local createNonoHit = ClickHit(NewPosition(x, y), NewObjBound(CreateNonoBtn.pos, CreateNonoBtn.size))
	local playNonoHit = ClickHit(NewPosition(x, y), NewObjBound(PlayNonoBtn.pos, PlayNonoBtn.size))

	if createNonoHit then
		CreateNonoBtn.action()
	end
	if playNonoHit then
		PlayNonoBtn.action()
	end
end

function RenderMenu()
	local x = CreateNonoBtn.pos.x
	local y = CreateNonoBtn.pos.y
	local w = CreateNonoBtn.size.width
	local h = CreateNonoBtn.size.height

	local font = love.graphics.newFont(math.min(h / 3, w / 6))
	font:setFilter("nearest")
	love.graphics.setFont(font)

	local c = CreateNonoBtn.color
	love.graphics.setColor(c.r, c.g, c.b, c.a)
	love.graphics.rectangle("fill", x, y, w, h)
	love.graphics.setColor({ 1, 1, 1, 1 })
	love.graphics.print(CreateNonoBtn.label, x + w / 6, y + h / 3)

	c = PlayNonoBtn.color
	love.graphics.setColor(c.r, c.g, c.b, c.a)
	x = PlayNonoBtn.pos.x
	y = PlayNonoBtn.pos.y
	w = PlayNonoBtn.size.width
	h = PlayNonoBtn.size.height
	love.graphics.rectangle("fill", x, y, w, h)
	love.graphics.setColor({ 1, 1, 1, 1 })
	love.graphics.print(PlayNonoBtn.label, x + w / 4, y + h / 3)
end

function ResizeMenu(window)
	CreateNonoBtn.pos = GetPosFrac(window, { 1 / 8, 3 / 4 })
	CreateNonoBtn.size = GetSizeFrac(window, { 2 / 8, 1 / 8 })

	PlayNonoBtn.pos = GetPosFrac(window, { 5 / 8, 3 / 4 })
	PlayNonoBtn.size = GetSizeFrac(window, { 2 / 8, 1 / 8 })
end
