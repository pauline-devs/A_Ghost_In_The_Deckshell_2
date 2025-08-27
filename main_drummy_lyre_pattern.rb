use_bpm 82
use_synth :pluck

define :lyre_note do |note, amp=0.5, rel=0.6|
  with_fx :reverb, mix: 0.7, room: 0.8 do
    with_fx :echo, phase: 0.375, mix: 0.4 do
      play note, amp: amp, release: rel
    end
  end
end

lyre_pattern = (ring :e4, :g4, :b4, :a4, :g4, :e4, :d4, :b3)

live_loop :main_lyre_drums do
  8.times do |i|
    lyre_note lyre_pattern[i], 0.5, 0.6
    sleep 0.5
  end
end

live_loop :water_drops_drums do
  use_synth :beep
  with_fx :reverb, room: 1, mix: 0.6 do
    with_fx :echo, phase: 0.25, mix: 0.3 do
      play (scale :e4, :minor_pentatonic).choose, release: 0.1, amp: 0.15, pan: rrand(-0.5, 0.5)
    end
  end
  sleep [0.25, 0.5].choose
end

live_loop :drum_kick do
  sample :bd_tek, amp: 0.3, rate: 0.9
  sleep 1.5
  sample :bd_tek, amp: 0.25, rate: 1.1
  sleep 1
end

live_loop :drum_snare do
  sleep 0.75
  sample :sn_dub, amp: 0.15, rate: 1.5
  sleep 0.75
  sample :sn_dub, amp: 0.12, rate: 1.3
  sleep 1.5
end

live_loop :drum_shaker do
  sample :drum_cymbal_closed, amp: 0.1, rate: 1.5, pan: rrand(-0.7, 0.7)
  sleep 0.25
end
