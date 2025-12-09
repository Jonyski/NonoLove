----------------------------------------------------
-- Módulo para definir a estrutura de um nonograma
----------------------------------------------------

-- Enum de status de Célula
-- Se a célula está realmente preenchida ou não

Cell = {}
Cell.__index = Cell

function Cell.new(filled, color)
    local cell = {}
    setmetatable(cell, Cell)
    cell.filled = filled
    cell.marked = false
    cell.color = color
    return cell
end

function Cell:updateState(state)
    self.filled = state.filled
    self.color = state.color
end

Hint = {}
Hint.__index = Hint

function Hint.new(celllist)
    local hint = {}
    setmetatable(hint, Hint)
    local counter = 0
    for i = 1, #celllist do
        if celllist[i].filled then
            counter = counter + 1
        elseif counter ~= 0 then
            table.insert(hint, counter)
            counter = 0
        end
    end
    return hint
end

Nonogram = {}
Nonogram.__index = Nonogram

function Nonogram.newEmpty(n, contextSize)
    local nonogram = {}
    setmetatable(nonogram, Nonogram)

    nonogram.cells = {}
    for i = 1, n do
        nonogram.cells[i] = {}
        for j = 1, n do
            nonogram.cells[i][j] = Cell.new(false, NewColor(1, 1, 1, 1))
        end
    end

    nonogram.dimension = n
    nonogram.hints = {}
    nonogram.hints.column = {}
    nonogram.hints.row = {}
    local columnHintsHeight = contextSize.height * 1 / 6
    local rowHintsWidth = columnHintsHeight

    local s = math.min(contextSize.width * 3 / 5, contextSize.height * 3 / 4)
    nonogram.size = NewSize(s, s)
    local x = (contextSize.width - s + rowHintsWidth) / 2
    local y = (contextSize.height - s + columnHintsHeight) / 2
    nonogram.pos = NewPosition(x, y)
    nonogram.hints.columnHintsSize = NewSize(s, columnHintsHeight)
    nonogram.hints.rowHintsSize = NewSize(rowHintsWidth, s)

    nonogram.bounds = NewObjBound(nonogram.pos, nonogram.size)

    return nonogram
end

function Nonogram:resizeNono(window)
    local columnHintsHeight = window.height * 1 / 6
    local rowHintsWidth = columnHintsHeight

    local s = math.min(window.width * 3 / 5, window.height * 3 / 4)
    self.size = NewSize(s, s)
    local x = (window.width - s + rowHintsWidth) / 2
    local y = (window.height - s + columnHintsHeight) / 2
    self.pos = NewPosition(x, y)
    self.hints.columnHintsSize = NewSize(s, columnHintsHeight)
    self.hints.rowHintsSize = NewSize(rowHintsWidth, s)
    self.bounds = NewObjBound(self.pos, self.size)
end

function Nonogram:hitCellIndexes(x, y)
    x = x - self.pos.x
    y = y - self.pos.y
    local i = math.ceil(y / (self.size.height / self.dimension))
    local j = math.ceil(x / (self.size.width / self.dimension))
    return { row = i, column = j }
end

function Nonogram:getCellPos(r, c)
    local x = self.pos.x + (c - 1) * self:getCellSize().width
    local y = self.pos.y + (r - 1) * self:getCellSize().height
    return NewPosition(x, y)
end

function Nonogram:getCellSize()
    local s = self.size.width / self.dimension
    return NewSize(s, s)
end

