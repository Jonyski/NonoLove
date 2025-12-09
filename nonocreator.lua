require("nonogram")
require("utils")
require("button")

ActiveColor = {r = 1, g = 0, b = 0, a = 1}
ColorPicker = {}

Colors = {
    NewColor(0.4, 0.7, 0.3, 1),
    NewColor(0.24, 1, 0.91, 1),
    NewColor(1, 0.92, 0.42, 1),
    NewColor(1, 0.48, 0.2, 1),
    NewColor(1, 0.18, 0.18, 1),
    NewColor(1, 0.42, 0.6, 1),
    NewColor(0.62, 0.25, 1, 1),
    NewColor(0.4, 0.44, 1, 1),
    NewColor(0.4, 0.4, 0.4, 1),
    NewColor(0, 0, 0, 1)
}

function SetActiveColor(color)
    ActiveColor = {r = color.r, g = color.g, b = color.b, a = color.a}
end

function InitializePalette(window)
    ColorPicker = {}
    local width = window.height / 8
    local height = window.height / #Colors
    local x = window.width - width
    local counter = 0
    for k, c in pairs(Colors) do
        local y = counter * height
        local button = Button.new(NewPosition(x, y), NewSize(width, height), c, "", SetActiveColor)
        table.insert(ColorPicker, button)
        counter = counter + 1
    end
end

function renderNonogramCreator(nonogram)
    -- Renderiza as bordas e grade do nonograma
    love.graphics.setLineWidth(2)
    love.graphics.setColor(0.2, 0.2, 0.3, 1)
    local x1 = nonogram.pos.x
    local x2 = nonogram.pos.x + nonogram.size.width
    for i = 0, nonogram.dimension do
        local y = nonogram.pos.y + nonogram.size.height / nonogram.dimension * i
        love.graphics.line(x1, y, x2, y)
    end
    local y1 = nonogram.pos.y
    local y2 = nonogram.pos.y + nonogram.size.height
    for i = 0, nonogram.dimension do
        local x = nonogram.pos.x + nonogram.size.width / nonogram.dimension * i
        love.graphics.line(x, y1, x, y2)
    end

    local rhTopLeft = NewPosition(nonogram.pos.x - nonogram.hints.rowHintsSize.width, nonogram.pos.y)
    local rhBottomRight = NewPosition(nonogram.pos.x, nonogram.pos.y + nonogram.size.height)
    love.graphics.line(rhTopLeft.x, rhTopLeft.y, rhBottomRight.x, rhTopLeft.y)
    love.graphics.line(rhTopLeft.x, rhTopLeft.y, rhTopLeft.x, rhBottomRight.y)
    love.graphics.line(rhTopLeft.x, rhBottomRight.y, rhBottomRight.x, rhBottomRight.y)

    local chTopLeft = NewPosition(nonogram.pos.x, nonogram.pos.y - nonogram.hints.columnHintsSize.height)
    local chBottomRight = NewPosition(nonogram.pos.x + nonogram.size.width, nonogram.pos.y)
    love.graphics.line(chTopLeft.x, chTopLeft.y, chBottomRight.x, chTopLeft.y)
    love.graphics.line(chTopLeft.x, chTopLeft.y, chTopLeft.x, chBottomRight.y)
    love.graphics.line(chBottomRight.x, chTopLeft.y, chBottomRight.x, chBottomRight.y)

    -- Renderiza a paleta de cores
    for _, v in ipairs(ColorPicker) do
        local r = v.color.r
        local g = v.color.g
        local b = v.color.b
        local a = v.color.a
        love.graphics.setColor(r, g, b, a)
        love.graphics.rectangle("fill", v.pos.x, v.pos.y, v.size.width, v.size.height)
    end

    -- Renderiza as células
    for r, row in ipairs(nonogram.cells) do
        for c, cell in ipairs(row) do
            if(cell.filled) then
                local red = cell.color.r
                local green = cell.color.g
                local blue = cell.color.b
                local alpha = cell.color.a
                local pos = nonogram:getCellPos(r, c)
                local size = nonogram:getCellSize()
                love.graphics.setColor(red, green, blue, alpha)
                love.graphics.rectangle("fill", pos.x, pos.y, size.width, size.height)
            end
        end
    end
end

function NonoCreatorUpdate(nonogram)
    if love.mouse.isDown(1) then
        x, y = love.mouse.getPosition()
        HandleNonoCreateClicks(x, y, nonogram)
    end
end

function HandleNonoCreateClicks(x, y, nonogram)
    if ClickHit(NewPosition(x, y), NewObjBound(nonogram.pos, nonogram.size)) then
        local cellHit = nonogram:hitCellIndexes(x, y)
        nonogram.cells[cellHit.row][cellHit.column].color = NewColor(ActiveColor.r, ActiveColor.g, ActiveColor.b, ActiveColor.a)
        print("Active Color: ".. ActiveColor.r .. ", " .. ActiveColor.g .. ", "
            .. ActiveColor.b)
        print("New color: " .. nonogram.cells[cellHit.row][cellHit.column].color.r .. ", "
            .. nonogram.cells[cellHit.row][cellHit.column].color.g .. ", "
            .. nonogram.cells[cellHit.row][cellHit.column].color.b)
        nonogram.cells[cellHit.row][cellHit.column].filled = true
    end
    for i = 1, #ColorPicker do
        if ClickHit(NewPosition(x, y), NewObjBound(ColorPicker[i].pos, ColorPicker[i].size)) then
            ColorPicker[i].action(ColorPicker[i].color)
            --print("New color: " .. ColorPicker[i].color.r .. ", " ..
            --        ColorPicker[i].color.g .. ", ".. ColorPicker[i].color.b)
        end 
    end
end

function NonoCreateResize(window)
    InitializePalette(window)
end