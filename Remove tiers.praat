# Remove tiers
# Author: José María Lahoz-Bengoechea
# License: GPL-3.0-or-later

# This script will show an ordered list with the names of the different tiers in a TextGrid
# so that the user can choose which tiers they want to remove (you can delete several tiers at once).

include auxiliary.praat

@getinfo: 0

endeditor

@selobj: 0, 1

ntier = Get number of tiers
for itier from 1 to ntier
tier'itier'$ = Get tier name... 'itier'
tier'itier'$ = replace$(tier'itier'$,"/","",0)
endfor

beginPause: "Remove tiers..."
for itier from 1 to ntier
tiername$ = tier'itier'$
boolean: "remove_'tiername$'",0
endfor
endPause: "OK",1

for itier from 1 to ntier
tiername$ = tier'itier'$
if remove_'tiername$' = 1
call findtierbyname 'tiername$' 1 0
tierID = findtierbyname.return
Remove tier... tierID
endif
endfor

@restorews
