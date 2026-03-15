-- Lua 函数定义演示

-- 简单函数
function greet(name)
    return "Hello, " .. name .. "!"
end

print(greet("Lua"))

-- 多返回值函数
function swap(a, b)
    return b, a
end

local x, y = swap(1, 2)
print("x = " .. x .. ", y = " .. y)

-- 可变参数函数
function sum(...)
    local total = 0
    local args = {...}
    for i, v in ipairs(args) do
        total = total + v
    end
    return total
end

print("Sum: " .. sum(1, 2, 3, 4, 5))

-- 闭包
function counter()
    local count = 0
    return function()
        count = count + 1
        return count
    end
end

local c1 = counter()
local c2 = counter()
print("c1: " .. c1())  -- 1
print("c1: " .. c1())  -- 2
print("c2: " .. c2())  -- 1

-- 高阶函数
function apply(func, value)
    return func(value)
end

local result = apply(function(x) return x * 2 end, 5)
print("Double: " .. result)
