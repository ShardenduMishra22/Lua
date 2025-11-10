package main

import (
	"fmt"
	"log"

	lua "github.com/yuin/gopher-lua"
)

func main() {
	L := lua.NewState()
	defer L.Close()

	L.SetGlobal("greet", L.NewFunction(greetFromGo))

	fmt.Println("=== Executing Lua Script from script.lua ===")
	fmt.Println()

	if err := L.DoFile("script.lua"); err != nil {
		log.Fatal(err)
	}

	ret := L.Get(-1)
	if tbl, ok := ret.(*lua.LTable); ok {
		fmt.Println("\n=== Values Returned from Lua to Go ===")

		tbl.ForEach(func(key, value lua.LValue) {
			fmt.Printf("%s: %s\n", key.String(), value.String())
		})
	}

	fmt.Println("\n=== Program Completed ===")
}

func greetFromGo(L *lua.LState) int {
	name := L.ToString(1)

	message := fmt.Sprintf("Hello from Go, %s! 🚀", name)
	fmt.Println(message)

	L.Push(lua.LString(message))
	return 1
}
