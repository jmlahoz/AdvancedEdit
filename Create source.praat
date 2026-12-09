# Create source
# Author: José María Lahoz-Bengoechea
# License: GPL-3.0-or-later

# This script creates a glottal source.

form Create source...
positive duration 0.500
positive initial_pitch 150
positive final_pitch 100
natural sampling_frequency 44100
positive adaptation 0.6
positive maximum_period 0.050
positive open_phase 0.7
positive collision_phase 0.03
positive power1 3.0
positive power2 4.0
endform

pitchTier = Create PitchTier... source 0 'duration'
Add point... 0 'initial_pitch'
Add point... 'duration' 'final_pitch'
pulses = To PointProcess
Remove points between... 0 0.02
Remove points between... 'duration'-0.02 'duration'
source = To Sound (phonation)... 'sampling_frequency' 'adaptation' 'maximum_period' 'open_phase' 'collision_phase' 'power1' 'power2'
select pitchTier
plus pulses
Remove
select source