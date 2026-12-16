require("Homescreen")
require("Grid Drawing")
require("Grid Building")


grid={}

function love.load()
	math.randomseed(os.time())
end


local timer=-1000
local lost=false
local font=love.graphics.newFont(100)

function love.update(dt)
	if lost then
		timer=timer-dt
		return
	end
	if not homescreen and #grid==0 then
		buildgrid()
	end
end

function love.draw()
	if lost then
		if timer>0 then
			-- print(timer)
			love.graphics.setFont(font)
			love.graphics.setColor(1,1,1)
			love.graphics.print("You Kinda Lost",600,400,0,1,1,0,0,0,0)
		end

		return
	end
	if homescreen then
		drawhomescreen()
		return
	end
	drawgrid()
end

function love.keypressed(key)

end

function love.mousepressed(x, y, button)
	if homescreen then
		if button==1 then pressed(x,y,button) end
		return
	end
	xoff=(1920-720-3*(gridlength-1))/2
	yoff=(1080-720-3*(gridheight-1))/2
	xsize=720/gridlength
	ysize=720/gridheight

	for i=1,gridheight do
		for j=1,gridlength do
			curx=(j-1)*(xsize+3)+xoff
			cury=(i-1)*(ysize+3)+yoff
			if(x>=curx and x<=curx+xsize and y>=cury and y<=cury+ysize) then
				if button==2 then
					grid[i][j].flag=true
				elseif button==1 then
					if grid[i][j].flag then
						grid[i][j].flag=false
					elseif not grid[i][j].uncovered then
						if grid[i][j].bomb then
							print("Lost!")
							lost=true
							timer=10
							-- love.graphics.setColor(0,0,0)
							-- love.graphics.rectangle("fill",0,0,1920,1080)
							-- homescreen=true

						else
							grid[i][j].uncovered=true
						end
					end

				end

			end
		end
	end
end
