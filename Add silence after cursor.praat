# Add silence after cursor
# Author: José María Lahoz-Bengoechea
# License: GPL-3.0-or-later

# This script adds a silence after the cursor or after the end of the selection.
# Silence length is specified by the user.
# This is a Sound Editor script.

include auxiliary.praat

form Add silence after cursor...
positive length 0.015
endform

# Get cursor
t = Get end of selection

@getinfo: 0
endeditor

@selobj: 1, 0
nchan = Get number of channels
fs = Get sampling frequency

# Create silence
if nchan = 1
sil = Create Sound from formula... sil Mono 0 'length' 'fs' 0
elsif nchan = 2
sil = Create Sound from formula... sil Stereo 0 'length' 'fs' 0
endif

# Shift to Editor window (silence), and copy silence
View & Edit
editor Sound sil
Select... 0 'length'
Copy selection to Sound clipboard
endeditor

# Shift to Editor window (original), and paste silence
select so
editor Sound 'data_name$'
Move cursor to... 't'
Paste after selection
endeditor

# Remove silence object
select sil
Remove

# Restore workspace
@restorews
