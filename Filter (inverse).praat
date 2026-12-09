# Filter (inverse)
# Author: José María Lahoz-Bengoechea
# License: GPL-3.0-or-later

# This script calculates formants and applies an inverse filter in order to obtain the original glottal source.


form Filter (inverse)...
choice sex 1
button Male
button Female
endform

if sex = 1
fs = 10000
else
fs = 11000
endif

data_name$ = selected$("Sound")
downsample = noprogress Resample... fs 50
lpc = noprogress To LPC (burg)... 10 0.025 0.005 50

select downsample
plus lpc
source = noprogress Filter (inverse)
source = Formula... -self
Rename... 'data_name$' source

select downsample
plus lpc
Remove
select source
