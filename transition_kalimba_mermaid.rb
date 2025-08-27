# part 2.

use_bpm 80
use_synth :pluck
# use_synth :pretty_bell

define :kalimba_note do |note, amp|
  with_fx :reverb, mix: 0.6, room: 0.8 do
    with_fx :echo, phase: 0.375, mix: 0.5 do
      play note, amp: amp, release: 0.6
    end
  end
end

scale_notes = scale(:e4, :minor_pentatonic, num_octaves: 2)

# Shared variable to control volume
set :dynamic_amp, 0.1  # Start quietly

# Crescendo controller loop
live_loop :crescendo_controller do
  current_amp = get(:dynamic_amp)
  if current_amp < 0.6  # Cap the crescendo at 0.6
    set :dynamic_amp, current_amp + 0.01  # Gradually increase
  end
  sleep 0.5
end

live_loop :kalimba_melody do
  current_amp = get(:dynamic_amp)
  kalimba_note scale_notes.choose, current_amp
  sleep [0.25, 0.5, 0.75].choose
end

live_loop :underwater_ambience, sync: :kalimba_melody do
  current_amp = get(:dynamic_amp)
  with_fx :slicer, phase: 0.25, mix: 0.2 do
    with_fx :reverb, room: 1 do
      sample :ambi_soft_buzz, rate: 0.3, amp: current_amp * 0.7
    end
  end
  sleep 8
end

live_loop :mermaid_sample, sync: :kalimba_melody do
  sleep 8
  with_fx :echo, mix: 0.5 do
    sample "/Users/paulinerondeau/Desktop/a ghost in the deckshell #2/Tao de lEau - Thalasso de Pornic.mp3", amp: 0.25, attack: 2
  end
end