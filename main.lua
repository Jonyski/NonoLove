-----------------------------------------------------------------------
-- Um jogo sobre criar e resolver nonogramas baseados em pixel art
-----------------------------------------------------------------------
require("button")
require("utils")
require("menu")
require("nonogram")
require("nonocreator")

local window = {}
CreateNonoBtn = {}
PlayNonoBtn = {}
CurrentNonogram = {}
ActivePage = CREATE_NONO

function love.load()
	window.width = 1000
	window.height = 1000

	CreateNonoBtn = Button.new(
		GetPosFrac(window, { 1 / 8, 3 / 4 }),
		GetSizeFrac(window, { 2 / 8, 1 / 8 }),
		NewColor(1, 0.3, 0.66, 1),
		"CREATE",
		CreateNonoAction
	)
	PlayNonoBtn = Button.new(
		GetPosFrac(window, { 5 / 8, 3 / 4 }),
		GetSizeFrac(window, { 2 / 8, 1 / 8 }),
		NewColor(0.46, 0.38, 1, 1),
		"PLAY",
		PlayNonoAction
	)

	InitializePalette(window)
	CurrentNonogram = Nonogram.newEmpty(10, window)

	love.window.setMode(window.width, window.height, { resizable = true, fullscreen = false })
end

function love.update(dt)
	if ActivePage == CREATE_NONO then
		NonoCreatorUpdate(CurrentNonogram)
	end
end

function love.draw()
	if ActivePage == MENU then
		RenderMenu()
	elseif ActivePage == CREATE_NONO then
		renderNonogramCreator(CurrentNonogram)
	else
	end
end

function love.mousepressed(x, y, button, istouch, presses)
	if button == 1 then
		if ActivePage == MENU then
			HandleMenuClicks(x, y)
		elseif ActivePage == CREATE_NONO then
			HandleNonoCreateClicks(x, y, CurrentNonogram)
		end
	end
end

function love.resize(w, h)
	window.width = w
	window.height = h
	if ActivePage == MENU then
		ResizeMenu(window)
	else
		CurrentNonogram:resizeNono(window)
		NonoCreateResize(window)
	end
end

function love.keypressed(key, scancode, isrepeat)
	if key == "escape" then
		love.event.quit()
	end
	if ActivePage == CREATE_NONO then
		HandleNonoCreateKeys(key, CurrentNonogram)
	end
end