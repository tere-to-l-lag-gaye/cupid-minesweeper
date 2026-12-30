function buildgrid()
	for i=1,gridheight do
		local row={}
		for j=1,gridlength do
			local box={}
			box.bomb=false
			box.neighbours=0
			box.flag=false
			box.uncovered=false

			table.insert(row,box)
		end
	table.insert(grid,row)
	end
	local bomblimit=4
	if #grid==16 then bomblimit=5 end
	if #grid==30 then bomblimit=6 end
	if #grid>30 then bomblimit=6 end

	while true do
		local valid=true
		for i=1,assignbombs do
			local row=math.random(1,gridheight)
			local column=math.random(1,gridlength)
			while grid[row][column].bomb do
				row=math.random(1,gridheight)
				column=math.random(1,gridlength)
			end
			grid[row][column].bomb=true
			for x=row-1,row+1 do
				for y=column-1,column+1 do
					if ((x~=row or y~=column) and x>0 and x<=gridheight and y>0 and y<=gridlength) then
						grid[x][y].neighbours=grid[x][y].neighbours+1
						if (grid[x][y].neighbours>bomblimit) then valid=false end
					end
				end
			end
		end
		if valid then
			assignbombs=0
			break
		end
		for i=1,gridheight do
			for j=1,gridlength do
				grid[i][j].bomb=false
				grid[i][j].neighbours=0
			end
		end
	end
end
