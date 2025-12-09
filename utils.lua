----------------------------------------------------
-- Módulo principal para tipos e funções utilitárias
----------------------------------------------------

-- Enum das páginas
MENU = 1
CREATE_NONO = 2
PLAY_NONO = 3

function NewPosition(x, y)
	return { x = x, y = y }
end

function NewSize(width, height)
	return { width = width, height = height }
end

function NewColor(r, g, b, a)
	return { r = r, g = g, b = b, a = a }
end

function compColors(c1, c2)
	return c1.r == c2.r and
		   c1.g == c2.g and
		   c1.b == c2.b and
		   c1.a == c2.a
end

function NewObjBound(pos, size)
	return { pos = pos, size = size }
end

function GetSizeFrac(fullsize, frac)
	return NewSize(fullsize.width * frac[1], fullsize.height * frac[2])
end

function GetPosFrac(fullsize, frac)
	return NewPosition(fullsize.width * frac[1], fullsize.height * frac[2])
end

function ClickHit(clickPos, objBound)
	if
		clickPos.x > objBound.pos.x
		and clickPos.x < objBound.pos.x + objBound.size.width
		and clickPos.y > objBound.pos.y
		and clickPos.y < objBound.pos.y + objBound.size.height
	then
		return true
	else
		return false
	end
end

function CellState(cell)
	return { filled = cell.filled, color = cell.color }
end