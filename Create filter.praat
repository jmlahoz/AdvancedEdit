# Create filter
# Author: José María Lahoz-Bengoechea
# License: GPL-3.0-or-later

# This script creates a FormantGrid to be used as a filter for a source.

form Create filter...
positive duration 0.500
natural n_formants 10
positive initial_f1 550
positive formant_spacing 1100
positive initial_b1 60
positive bandwith_spacing 50
real new_f1_value 0
real new_f2_value 0
real new_f3_value 0
real new_f4_value 0
real new_f5_value 0
endform

filter = Create FormantGrid... filter 0 'duration' 'n_formants' 'initial_f1' 'formant_spacing' 'initial_b1' 'bandwith_spacing'

for i from 1 to 5
if new_f'i'_value != 0
new_value = new_f'i'_value
Remove formant points between... 'i' 0 'duration'
Add formant point... 'i' 0 'new_value'
endif
endfor
