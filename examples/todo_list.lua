-- Todo List Manager
-- Demonstrates tables, functions, and file I/O concepts

local todos = {}

-- Function to add a todo
local function addTodo(task)
    table.insert(todos, {
        task = task,
        completed = false,
        created = os.date("%Y-%m-%d %H:%M:%S")
    })
    print("✓ Added: " .. task)
end

-- Function to list all todos
local function listTodos()
    if #todos == 0 then
        print("\nNo todos yet! Add some tasks.")
        return
    end
    
    print("\n" .. string.rep("=", 50))
    print("TODO LIST")
    print(string.rep("=", 50))
    
    for i, todo in ipairs(todos) do
        local status = todo.completed and "[✓]" or "[ ]"
        print(string.format("%d. %s %s", i, status, todo.task))
    end
    print(string.rep("=", 50))
end

-- Function to complete a todo
local function completeTodo(index)
    if index > 0 and index <= #todos then
        todos[index].completed = true
        print("✓ Completed: " .. todos[index].task)
    else
        print("✗ Invalid todo number!")
    end
end

-- Function to delete a todo
local function deleteTodo(index)
    if index > 0 and index <= #todos then
        local task = todos[index].task
        table.remove(todos, index)
        print("✓ Deleted: " .. task)
    else
        print("✗ Invalid todo number!")
    end
end

-- Function to show menu
local function showMenu()
    print("\n" .. string.rep("-", 50))
    print("1. Add Todo")
    print("2. List Todos")
    print("3. Complete Todo")
    print("4. Delete Todo")
    print("5. Exit")
    print(string.rep("-", 50))
end

-- Main program loop
print("=================================")
print("    Todo List Manager")
print("=================================")

while true do
    showMenu()
    
    io.write("\nChoice: ")
    local choice = io.read("*n")
    io.read()  -- Clear buffer
    
    if choice == 1 then
        io.write("Enter task: ")
        local task = io.read()
        if task and task ~= "" then
            addTodo(task)
        else
            print("✗ Task cannot be empty!")
        end
        
    elseif choice == 2 then
        listTodos()
        
    elseif choice == 3 then
        listTodos()
        io.write("\nEnter todo number to complete: ")
        local index = io.read("*n")
        io.read()
        if index then
            completeTodo(index)
        end
        
    elseif choice == 4 then
        listTodos()
        io.write("\nEnter todo number to delete: ")
        local index = io.read("*n")
        io.read()
        if index then
            deleteTodo(index)
        end
        
    elseif choice == 5 then
        print("\nGoodbye!")
        break
        
    else
        print("✗ Invalid choice! Please choose 1-5.")
    end
end
