function Uncover(x, y, button)
	local gridheight=#grid
	local gridlength=#grid[1]


	local xoff=(1920  -  720  -  3*(gridlength  -  1))/2
	local yoff=(1080  -  720  -  3*(gridheight  -  1))/2
	local xsize=720/gridlength
	local ysize=720/gridheight

	if(x < xoff or x > xoff + 720 + 3*(gridlength - 1) or y < yoff or y > yoff + 720 + 3*(gridheight - 1)) then
		-- outside grid parameters
		print("outside")
		return
	end

	if(x%(xsize+3) >= xsize or y%(ysize+3) >= ysize) then
		-- in the outlines/borders
		print("outline/border")
		return
	end

	local row=math.floor((y - yoff)/(ysize+3))+1
	local column=math.floor((x - xoff)/(xsize+3))+1

	if button==2 then

		if not grid[row][column].uncovered then
			grid[row][column].flag=true
		end

		return
	end

	if button ~= 1 then
		 -- for freaky people that may try like idk middle-button clicking
		return
	end

	if grid[row][column].flag then

		grid[row][column].flag=false

		return
	end

	 --full connected component

	local stack={}
	table.insert(stack, {row, column})
	while #stack > 0 do
		local curx=stack[#stack][1]
		local cury=stack[#stack][2]
		table.remove(stack, #stack)

		if not (curx < 1 or curx > gridheight or cury < 1 or cury > gridlength or grid[curx][cury].bomb or grid[curx][cury].uncovered) then
			grid[curx][cury].uncovered=true

			if grid[curx][cury].neighbours==0 then
				table.insert(stack, {curx - 1, cury})
				table.insert(stack, {curx+1, cury})
				table.insert(stack, {curx, cury - 1})
				table.insert(stack, {curx, cury+1})
			end

		end
	end
	print(row, column)

end
