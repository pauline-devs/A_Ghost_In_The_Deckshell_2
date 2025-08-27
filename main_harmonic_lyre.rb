# part. 3

use_bpm 82
use_synth :pluck

define :lyre_note do |note, amp=0.5, rel=0.6|
  play note, amp: amp, release: rel
end

# Motifs mélodiques fixes pour la lyre (cycle de 8 notes)
lyre_pattern = (ring :e4, :g4, :b4, :a4, :g4, :e4, :d4, :b3)

# Gouttes aquatiques fixes (cycle de 4 notes)
drop_pattern = (ring :e4, :g4, :b4, :a4)

live_loop :main_lyre_clair do
  8.times do |i|
    with_fx :reverb, mix: 0.3, room: 0.5 do
      lyre_note lyre_pattern[i], 0.5, 0.3
    end
    sleep 0.5
  end
end

live_loop :water_drops_clair do
  4.times do |i|
    use_synth :beep
    with_fx :echo, phase: 0.15, mix: 0.3 do
      play drop_pattern[i], release: 0.1, amp: 0.18, pan: rrand(-0.3, 0.3)
    end
    sleep 1
  end
end

live_loop :bubble_swirl_clair do
  sample :elec_ping, amp: 0.01, rate: 1.5, pan: rrand(-0.4, 0.4)
  sleep 4
end

# part 4.
use_bpm 82
use_synth :pluck

define :lyre_note do |note, amp=0.5, rel=0.6|
  with_fx :reverb, mix: 0.7, room: 0.9 do
    with_fx :echo, phase: 0.375, mix: 0.5 do
      play note, amp: amp, release: rel
    end
  end
end

#Motifs mélodiques fixes
#lyre_pattern = (ring :e4, :g4, :b4, :a4, :g4, :e4, :d4, :b3)

#Motif lyre transposé une octave au-dessus
#lyre_pattern = (ring :e5, :g5, :b5, :a5, :g5, :e5, :d5, :b4)

#Alternative dynamique
original_lyre_pattern = (ring :e4, :g4, :b4, :a4, :g4, :e4, :d4, :b3)
lyre_pattern = original_lyre_pattern.map { |n| note(n) + 12 }  # +12 = une octave au-dessus

bass_pattern = (ring :e3, :g3, :a3, :b3)
drop_pattern = (ring :e4, :g4, :b4, :a4)

# ⚡ INTRO CONTROL
set :start_main, false  # Pour activer le morceau principal après l’intro

# 🎧 INTRO DOUCE (eau + bulles + basse légère)
live_loop :intro_ambience do
  unless get(:start_main)
    sample :ambi_soft_buzz, rate: 0.3, amp: 0.2
    sleep 8
  else
    stop
  end
end

live_loop :intro_drops do
  unless get(:start_main)
    use_synth :beep
    with_fx :reverb, room: 1, mix: 0.6 do
      with_fx :echo, phase: 0.25, mix: 0.4 do
        play drop_pattern.tick, release: 0.1, amp: 0.1, pan: rrand(-0.5, 0.5)
      end
    end
    sleep 1.5
  else
    stop
  end
end

live_loop :intro_bass do
  unless get(:start_main)
    with_fx :reverb, mix: 0.5, room: 0.8 do
      lyre_note bass_pattern.tick, 0.2, 0.8
    end
    sleep 2
  else
    stop
  end
end

# 🎬 Lancement du morceau principal après 16 temps (~8 secondes)
live_loop :starter do
  sleep 16  # Durée de l’intro
  set :start_main, true
  stop
end

# 🎼 PARTIE PRINCIPALE

live_loop :main_lyre do
  if get(:start_main)
    8.times do |i|
      lyre_note lyre_pattern[i], 0.45, 0.4
      sleep 0.5
    end
  else
    sleep 1
  end
end

live_loop :lyre_bass, sync: :main_lyre do
  if get(:start_main)
    4.times do |i|
      with_fx :echo, phase: 0.5, mix: 0.3 do
        lyre_note bass_pattern[i], 0.3, 0.6
      end
      sleep 1
    end
  else
    sleep 1
  end
end

live_loop :water_drops do
  if get(:start_main)
    4.times do |i|
      use_synth :beep
      with_fx :reverb, room: 1, mix: 0.7 do
        with_fx :echo, phase: 0.25, mix: 0.4 do
          play drop_pattern[i], release: 0.1, amp: 0.15, pan: rrand(-0.5, 0.5)
        end
      end
      sleep 1
    end
  else
    sleep 1
  end
end

live_loop :bubble_swirl do
  if get(:start_main)
    use_synth :noise
    with_fx :lpf, cutoff: 75 do
      with_fx :hpf, cutoff: 50 do
        with_fx :echo, phase: 0.75, mix: 0.4 do
          play :c2, amp: 0.035, attack: 1, sustain: 2, release: 2
        end
      end
    end
    sleep 6
  else
    sleep 1
  end
end

live_loop :clap_clap do
  if get(:start_main)
    sample :glitch_perc3, rate: 0.5, amp: 0.025, pan: rrand(-0.5, 0.5)
    sleep 0.5
  else
    sleep 1
  end
end

live_loop :deep_bubbles do
  if get(:start_main)
    use_synth :growl
    with_fx :slicer, phase: 0.125, mix: 0.3 do
      with_fx :reverb, mix: 0.5, room: 0.9 do
        play rrand_i(40, 52), amp: 0.07, release: 1.5
      end
    end
    sleep 3
  else
    sleep 1
  end
end




