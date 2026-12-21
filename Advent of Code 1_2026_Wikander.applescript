set Listan to {}
set PoorMansHashMap to {}
set OldDelims to AppleScript's text item delimiters

tell application "Microsoft Word"
	set HelaTexten to content of text object of active document
end tell

set AppleScript's text item delimiters to {return}
set Listan to (text items of HelaTexten)
set OeverstaHittills to 0

repeat with i in Listan
	if (i as number) is greater than OeverstaHittills then set OeverstaHittills to i
end repeat

repeat with k from 1 to OeverstaHittills
	set the end of PoorMansHashMap to 0
end repeat

repeat with j from 1 to (count of Listan)
	if item j of Listan is not "" then
		set Additionen to (item (item j of Listan) of PoorMansHashMap) + 1
		set (item (item j of Listan) of PoorMansHashMap) to Additionen
	end if
end repeat

set HoegstaAntal to 0
set HoegstaNummer to 0
set NaestHoegstaAntal to 0
set NaestHoegstaNummer to 0
set TredjeHoegstaAntal to 0
set TredjeHoegstaNummer to 0
set FormerHoegstaNummer to 0
set FormerNaestHoegstaNummer to 0
set FormerTredjeHoegstaNummer to 0
set FormerHoegstaAntal to 0
set FormerNaestHoegstaAntal to 0
set FormerTredjeHoegstaAntal to 0

repeat with k from 1 to (count of PoorMansHashMap)
	
	set Kurrent to item k of PoorMansHashMap
	
	if (Kurrent is greater than HoegstaAntal) then
		set FormerHoegstaAntal to HoegstaAntal
		set FormerHoegstaNummer to HoegstaNummer
		set FormerNaestHoegstaAntal to NaestHoegstaAntal
		set FormerNaestHoegstaNummer to NaestHoegstaNummer
		set HoegstaAntal to Kurrent
		set HoegstaNummer to k
		
		if FormerHoegstaAntal is not 0 then
			set NaestHoegstaAntal to FormerHoegstaAntal
			set NaestHoegstaNummer to FormerHoegstaNummer
		end if
		
		if FormerNaestHoegstaAntal is not 0 then
			set TredjeHoegstaAntal to FormerNaestHoegstaAntal
			set TredjeHoegstaNummer to FormerNaestHoegstaNummer
		end if
		
	else
		if (Kurrent is greater than NaestHoegstaAntal) then
			set FormerNaestHoegstaAntal to NaestHoegstaAntal
			set FormerNaestHoegstaNummer to NaestHoegstaNummer
			
			set NaestHoegstaAntal to Kurrent
			set NaestHoegstaNummer to k
			
			if FormerNaestHoegstaAntal is not 0 then
				set TredjeHoegstaAntal to FormerNaestHoegstaAntal
				set TredjeHoegstaNummer to FormerNaestHoegstaNummer
			end if
			
		else
			if (Kurrent is greater than TredjeHoegstaAntal) then
				set TredjeHoegstaAntal to Kurrent
				set TredjeHoegstaNummer to k
			end if
		end if
		
	end if
	
	
	-- if Kurrent is not 0 then display dialog "Numren: " & HoegstaNummer & ", " & NaestHoegstaNummer & ", " & TredjeHoegstaNummer
end repeat

set SlutResultatet to (HoegstaNummer * NaestHoegstaNummer * TredjeHoegstaNummer)

set AppleScript's text item delimiters to OldDelims

display dialog "The three numbers most represented are " & HoegstaNummer & " (" & HoegstaAntal & "), " & NaestHoegstaNummer & " (" & NaestHoegstaAntal & ") , " & TredjeHoegstaNummer & " (" & TredjeHoegstaAntal & "); " & "multiplying all three gives: " & SlutResultatet
