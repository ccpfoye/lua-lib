--[[
    Implementation of stack based off of Blequi's implementation of queue, taking advantage of metatables.
    Stack API:
    - push
    - pop
    - peek
    - clear
    - is_empty
    - iterator
]]

local function iterate(self)
    local node = self.top
    local position = 0

    local iter = function()
	if (node == nil) then
	    return nil
	end

	local res = node.value

	node = node.next
	position = position + 1

	return position, res
    end

    return iter
end

local function push(self, value)
    local node = {
	next = nil,
	value = value
    }
    
    local count = self.count

    if count > 0 then 
	node.next = self.top
	self.top = node
    else
	self.top = node
    end

    self.count = count + 1
end

local function pop(self)
    local count = self.count
    assert (count > 0, "Stack is empty")

    local head = self.top

    if (count == 1) then
	self.top = nil
    else
	self.top = head.next
    end

    self.count = count - 1

    return head.value
end

local function peek(self)
    assert(self.count > 0, "Stack is empty")
    return self.top.value
end

local function empty(self)
    return self.count == 0
end

local function clear(self)
    self.count = 0
    self.top = nil
end

local function create()
    local data = nil
    data = {
	-- properties
	count = 0,
	top = nil,

	-- methods
	push = function(self, value) return push(data, value) end,
	pop = function(self) return pop(data) end,
	peek = function(self) return peek(data) end,
	clear = function(self) clear(data) end,
	empty = function(self) return empty(data) end,
	iterate = function(self) return iterate(data) end
    }

    return setmetatable(
	{}, {
	    __index = data,
	    __newindex = function(self, key, value)
		error("This object is read-only")
	    end,
	    __metatable = false
	}
    )
end


return create
