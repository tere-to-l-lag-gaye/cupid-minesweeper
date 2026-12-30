text=love.graphics.newFont(20)
function drawgrid()
	local gridheight=#grid
	local gridlength=#grid[1]


	local xoff=(1920-720-3*(gridlength-1))/2
	local yoff=(1080-720-3*(gridheight-1))/2
	local xsize=720/gridlength
	local ysize=720/gridheight
	-- print(yoff)
	love.graphics.setBackgroundColor(0,0,0)
	-- if #grid==9 then
	for i=1,gridheight do
		for j=1,gridlength do
			love.graphics.setColor(1,1,1)
			if grid[i][j].uncovered then
				love.graphics.setFont(text)
				love.graphics.rectangle("fill",(j-1)*(xsize+3)+xoff,(i-1)*(ysize+3)+yoff,xsize,ysize)
				love.graphics.setColor(0,0,0)
				love.graphics.print(grid[i][j].neighbours,(j-1)*(xsize+3)+xoff,(i-1)*(ysize+3)+yoff)
			elseif grid[i][j].flag then
				love.graphics.setFont(text)
				love.graphics.rectangle("fill",(j-1)*(xsize+3)+xoff,(i-1)*(ysize+3)+yoff,xsize,ysize)
				love.graphics.setColor(0,0,0)
				love.graphics.print("Flag",(j-1)*(xsize+3)+xoff,(i-1)*(ysize+3)+yoff)
			else
				if grid[i][j].bomb then love.graphics.setColor(1,0,0)
				elseif grid[i][j].neighbours>0 then love.graphics.setColor(1,0.5,0.5) end

				love.graphics.rectangle("fill",(j-1)*(xsize+3)+xoff,(i-1)*(ysize+3)+yoff,xsize,ysize)
				love.graphics.setColor(1,1,1)
			end
		end
	end
	-- end
end
