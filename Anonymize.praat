# Anonymize
# Author: José María Lahoz-Bengoechea
# License: GPL-3.0-or-later

# This script clears the labels of intervals or points within selected range,
# inserts a text to mark anonymization (such as "info"),
# and substitutes a beep for the original sound during the selected range.
# This is an editor script

include auxiliary.praat

ini = Get start of selection
end = Get end of selection
tone_dur = end - ini


@getinfo: 0

endeditor

@selobj: 0, 1

ntier = Get number of tiers
for itier from 1 to ntier
tier'itier'$ = Get tier name... 'itier'
tier'itier'$ = replace$(tier'itier'$,"/","",0)
endfor

beginPause: "Anonymize..."
comment: "Which label do you want to use as a mark of anonymization?"
choice: "mark", 2
option: "DON'T SUBSTITUTE ANY LABEL"
option: "info"
option: "voz del menor"
text: "other_label", ""
comment: "On which tier number do you want that label?"
natural: "label_tier", 3
comment: "Do you want to merge and clear intervals within selected range? On which tiers?"
for itier from 1 to ntier
tiername$ = tier'itier'$
boolean: "clear_'tiername$'",0
endfor
endPause: "OK", 1



if mark > 1

if other_label$ != ""
lab$ = other_label$
else
lab$ = mark$
endif

tiername$ = tier'label_tier'$
call findtierbyname 'tiername$' 1 1
tierID = findtierbyname.return
fromint = Get high interval at time... tierID ini
toint = Get low interval at time... tierID end
nremove = toint - fromint
if fromint < toint
for iremove from 1 to nremove
Remove right boundary... tierID fromint
endfor
endif

Set interval text... tierID fromint 'lab$'

endif



for itier from 1 to ntier
tiername$ = tier'itier'$
if clear_'tiername$' = 1
call findtierbyname 'tiername$' 1 0
tierID = findtierbyname.return
isint = findtierbyname.isint
@get_high_index: 'tierID', 'isint', 'ini'
fromindex = get_high_index.return
@get_low_index: 'tierID', 'isint', 'end'
toindex = get_low_index.return
for iindex from fromindex to toindex
if isint = 1 and iindex < toindex
Remove right boundary... tierID fromindex
elsif isint = 0
Remove point... tierID iindex
endif
endfor

if isint = 1
Set interval text... tierID fromindex 
endif

endif
endfor



@selobj: 1, 0
nch = Get number of channels
fs = Get sampling frequency
soini = Get start time
soend = Get end time
part1 = Extract part... soini ini rectangular 1 no
tone = Create Sound from formula... tone nch 0 tone_dur fs 1/8*sin(2*pi*400*x)
@selobj: 1, 0
part2 = Extract part... end soend rectangular 1 no

@selobj: 1, 0
Remove
select part1
plus tone
plus part2
so = Concatenate
Rename... 'data_name$'
select part1
plus tone
plus part2
Remove

select so
plus tg
View & Edit

editor
Close


