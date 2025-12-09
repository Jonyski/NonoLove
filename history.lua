function NewSnapshot(pos, oldState, newState)
    return { pos = pos, oldState = oldState, newState = newState }
end

NonoHistory = {}
NonoHistory.__index = NonoHistory
function NonoHistory.new()
    local history = {}
    setmetatable(history, NonoHistory)
    history.pointer = #history
    return history
end

function NonoHistory:addSnapshot(snapshot)
    -- !! ALERTA: Isso resolve tudo atualmente, mas pode quebrar coisas no futuro
    -- Se a cor da célula não mudou, não polui o histórico
    if compColors(snapshot.oldState.color, snapshot.newState.color) then
        return
    end
    for i = self.pointer + 1, #self do
        table.remove(self, self.pointer + 1)
    end
    table.insert(self, snapshot)
    self.pointer = #self
end

function NonoHistory:prevSnapshot()
    local i = self.pointer > 0 and self.pointer or 1
    if self.pointer > 0 then
        self.pointer = self.pointer - 1
    end
    return self[i]
end

function NonoHistory:nextSnapshot()
    if self.pointer < #self then
        self.pointer = self.pointer + 1
    end

    return self[self.pointer]
end