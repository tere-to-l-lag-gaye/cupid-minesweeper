require("Homescreen")
require("Grid Drawing")
require("Grid Building")


grid={}

function love.load()
	math.randomseed(os.time())
end


local lost=false
local won=false
local font100=love.graphics.newFont(100)

function love.update(dt)
	if not homescreen and #grid==0 then
		buildgrid()
		return
	end
	won=true
	for i=1, gridheight do
		for j=1, gridlength do
			if not grid[i][j].bomb and not grid[i][j].uncovered then
				won=false
			end
		end
	end
end

local font30=love.graphics.newFont(30)

function love.draw()
	if homescreen then
		drawhomescreen()
		return
	end
	if lost then
		love.graphics.setFont(font100)
		love.graphics.setColor(1, 1, 1)
		love.graphics.print("You Kinda Lost", 600, 400, 0, 1, 1, 0, 0, 0, 0)

		love.graphics.setFont(font30)
		love.graphics.print("Press Space to return to homescreen", 600, 600, 0, 1, 1, 0, 0, 0, 0)

		return
	end

	if won then
		love.graphics.setFont(font100)
		love.graphics.setColor(1, 1, 1)
		love.graphics.print("You Won!!!", 600, 400, 0, 1, 1, 0, 0, 0, 0)
		love.graphics.setFont(font30)
		love.graphics.print("Press Space to return to homescreen", 600, 600, 0, 1, 1, 0, 0, 0, 0)
		return
	end


	drawgrid()
end

function love.keypressed(key)
	if (won or lost) and key == "space" then

		if won then
			if #grid==9 then
				easybeaten=true
			elseif #grid==16 then
				mediumbeaten=true
			elseif#grid==30 then
				hardbeaten=true
			elseif #grid==45 then
				insanebeaten=true
			end
		end

		won=false
		lost=false
		homescreen=true


	end
end

require("Uncovering")
function love.mousepressed(x, y, button)

	if homescreen then
		if button==1 then
			homepressed(x, y, button) end
		return
	end

	Uncover(x, y, button)

	-- local xoff=(1920-720-3*(gridlength-1))/2
	-- local yoff=(1080-720-3*(gridheight-1))/2
	-- local xsize=720/gridlength
	-- local ysize=720/gridheight

	-- for i=1, gridheight do
	-- 	for j=1, gridlength do
	-- 		local curx=(j-1)*(xsize+3)+xoff
	-- 		local cury=(i-1)*(ysize+3)+yoff
	-- 		if(x > =curx and x<=curx+xsize and y > =cury and y<=cury+ysize) then
	-- 			if button==2 then
	-- 				grid[i][j].flag=true
	-- 			elseif button==1 then
	-- 				if grid[i][j].flag then
	-- 					grid[i][j].flag=false
	-- 				elseif not grid[i][j].uncovered then
	-- 					if grid[i][j].bomb then
	-- 						print("Lost!")
	-- 						lost=true
	-- 						timer=10
	-- 						-- love.graphics.setColor(0, 0, 0)
	-- 						-- love.graphics.rectangle("fill", 0, 0, 1920, 1080)
	-- 						-- homescreen=true

	-- 					else
	-- 						grid[i][j].uncovered=true
	-- 					end
	-- 				end

	-- 			end

	-- 		end
	-- 	end
	-- end
end
