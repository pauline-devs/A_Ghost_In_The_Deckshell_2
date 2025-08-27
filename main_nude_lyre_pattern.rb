
# part.  5

use_bpm 82
use_synth :pluck

define :lyre_note do |note, amp=0.5, rel=0.6|
  with_fx :reverb, mix: 0.7, room: 0.9 do
    with_fx :echo, phase: 0.375, mix: 0.5 do
      play note, amp: amp, release: rel
    end
  end
end

# Motifs mélodiques fixes pour la lyre (cycle de 8 notes)
lyre_pattern = (ring :e4, :g4, :b4, :a4, :g4, :e4, :d4, :b3)
bass_pattern = (ring :e3, :g3, :a3, :b3)

# Gouttes aquatiques fixes (cycle de 4 notes)
drop_pattern = (ring :e4, :g4, :b4, :a4)

live_loop :main_lyre do
  8.times do |i|
    lyre_note lyre_pattern[i], 0.45, 0.4
    sleep 0.5
  end
end

live_loop :lyre_bass, sync: :main_lyre do
  4.times do |i|
    with_fx :echo, phase: 0.5, mix: 0.3 do
      lyre_note bass_pattern[i], 0.3, 0.6
    end
    sleep 1
  end
end

live_loop :water_drops do
  4.times do |i|
    use_synth :beep
    with_fx :reverb, room: 1, mix: 0.7 do
      with_fx :echo, phase: 0.25, mix: 0.4 do
        play drop_pattern[i], release: 0.1, amp: 0.15, pan: rrand(-0.5, 0.5)
      end
    end
    sleep 1
  end
end

live_loop :bubble_swirl do
  use_synth :noise
  with_fx :lpf, cutoff: 75 do
    with_fx :hpf, cutoff: 50 do
      with_fx :echo, phase: 0.75, mix: 0.4 do
        play :c2, amp: 0.035, attack: 1, sustain: 2, release: 2
      end
    end
  end
  sleep 6
end

live_loop :clap_clap do
  sample :glitch_perc3, rate: 0.5, amp: 0.025, pan: rrand(-0.5, 0.5)
  sleep 0.5
end

live_loop :deep_bubbles do
  use_synth :growl
  with_fx :slicer, phase: 0.125, mix: 0.3 do
    with_fx :reverb, mix: 0.5, room: 0.9 do
      play rrand_i(40, 52), amp: 0.07, release: 1.5
    end
  end
  sleep 3
end
