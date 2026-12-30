homescreen=true

easybeaten=false
mediumbeaten=false
hardbeaten=false

-- drawinsane=false
drawinsane=true
insanebeaten=false

gridlength=0
gridheight=0
assignbombs=0

function drawhomescreen()
	love.graphics.setBackgroundColor(0,1,1)

	love.graphics.setColor(0,0,0)
	love.graphics.setFont(love.graphics.newFont(80))
	love.graphics.print("MineSweeper",650,100)

	if easybeaten then love.graphics.setColor(255/255,233/255,4/255)
	else love.graphics.setColor(0,1,0) end
	love.graphics.rectangle("fill",610,300,700,150)
	love.graphics.setColor(1,1,1,1)
	love.graphics.print("Easy",850,310)

	if mediumbeaten then love.graphics.setColor(255/255,233/255,4/255)
	else love.graphics.setColor(1,0.5,0) end
	love.graphics.rectangle("fill",610,480,700,150)
	love.graphics.setColor(1,1,1,1)
	love.graphics.print("Medium",800,490)

	if hardbeaten then love.graphics.setColor(255/255,233/255,4/255)
	else love.graphics.setColor(1,0,0) end
	love.graphics.rectangle("fill",610,660,700,150)
	love.graphics.setColor(1,1,1,1)
	love.graphics.print("Hard",850,670)

	if easybeaten and mediumbeaten and hardbeaten then drawinsane=true end

	if drawinsane then
		if insanebeaten then love.graphics.setColor(255/255,233/255,4/255)
		else love.graphics.setColor(167/256,0/256,200/256) end
		love.graphics.rectangle("fill",610,840,700,150)
		love.graphics.setColor(1,1,1,1)
		love.graphics.print("Insane!",830,840)
	end


end


function homepressed(x,y,button)
	if button==1 then
		if x<610 or x>1310 then return end
		if y>=300 and y<=450 then
			gridlength=9
			gridheight=9
			homescreen=false
			assignbombs=10
			print("Easy")
		end
		if y>=480 and y<=630 then
			gridlength=16
			gridheight=16
			homescreen=false
			assignbombs=40
			print("Medium")
		end
		if y>=660 and y<=810 then
			gridlength=30
			gridheight=30
			homescreen=false
			assignbombs=170
			print("Hard")
		end
		if y>=840 and y<=990 and drawinsane then
			gridlength=45
			gridheight=45
			homescreen=false
			assignbombs=450
			print("Insane")
		end
	end
end
