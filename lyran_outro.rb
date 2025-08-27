##| # A Ghost In The Deckshell n6
##| # Windowlicker remix - aphex twin
##| # aphex twin landscape
##| # ref à windowlicker dans la mise en scène


##| use_bpm 93  # tempo semi-lent, comme l'original

##| with_fx :echo do
##|   sample "/Users/paulinerondeau/Desktop/A_GOS_capsules/n6/windowlicker1.mp3", amp: 2
##| end

##| sleep 4
##| # 🥁 Rythme cut-up / broken
##| live_loop :glitch_drums do
##|   sample :loop_amen, beat_stretch: 2, start: [0, 0.25, 0.5].choose, amp: 1.5
##|   sleep 2
##| end

##| # 🎹 Basse chelou et syncopée
##| live_loop :weird_bass, sync: :glitch_drums do
##|   use_synth :fm
##|   use_random_seed tick
##|   4.times do
##|     play :c2, release: 0.2, amp: 1.5, divisor: 0.5, depth: rrand(0, 3)
##|     sleep [0.25, 0.5, 0.75].choose
##|   end
##| end

##| # 🌀 Synthé glitché
##| live_loop :synth_melody, sync: :glitch_drums do
##|   use_synth :mod_sine
##|   use_random_seed tick
##|   n = scale(:c3, :hungarian_minor).choose
##|   play n, release: 0.1, pan: rrand(-1, 1), amp: 0.7,
##|     mod_range: rrand(0.1, 5), mod_phase: rrand(0.01, 0.5)
##|   sleep 0.125
##| end

##| # 🔊 FX destructurés (bitcrusher style)
##| with_fx :bitcrusher, mix: 0.3, bits: 4 do
##|   live_loop :glitch_fx, sync: :glitch_drums do
##|     sample :elec_blip, rate: [1, -1, 2, 0.5].choose, amp: 0.5
##|     sleep [0.25, 0.5, 0.125].choose
##|   end
##| end

##| ##| # 🎛️ Glitchy Percussive Noises
##| ##| live_loop :glitch_perc, sync: :glitch_drums do
##| ##|   use_synth [:cnoise, :pluck].choose
##| ##|   use_synth_defaults release: rrand(0.01, 0.08), cutoff: rrand(40, 120)
##| ##|   play scale(48 - 12, :minor_pentatonic, num_octaves: 3).choose,
##| ##|     pan: rdist(0.25) if spread(4, 5).choose
##| ##|   sleep 0.125
##| ##| end

##| # 👻 Experimental Vocals
##| live_loop :vocal_fx, sync: :glitch_drums do
##|   if one_in(16)
##|     sample :ambi_choir, rate: rrand(0.5, 1.5), amp: 1.5, decay: 2, cutoff: 60
##|   end
##|   sleep 1
##| end


##| live_loop :afx, sync: :glitch_drums do
##|   if one_in(32)
##|     with_fx :echo do
##|       sample "/Users/paulinerondeau/Desktop/A_GOS_capsules/n6/windowlicker1.mp3", amp: 2
##|     end
##|   end
##|   sleep 1
##| end

use_bpm 82
use_synth :pluck

# ─────────────────────────────
# 🎼 Lyre Note Helper
define :lyre_note do |note, amp=0.5, rel=0.6|
  with_fx :reverb, mix: 0.7, room: 0.8 do
    with_fx :echo, phase: 0.375, mix: 0.4 do
      play note, amp: amp, release: rel
    end
  end
end

# ─────────────────────────────
# 🎵 Motifs
lyre_pattern = (ring :e4, :g4, :b4, :a4, :g4, :e4, :d4, :b3)
bass_pattern = (ring :e3, :g3, :a3, :b3)
drop_pattern = (ring :e4, :g4, :b4, :a4)

# ─────────────────────────────
# 🥁 Percussive Section (Intro de l'outro)
live_loop :outro_drums, stop: false do
  16.times do
    sample :bd_tek, amp: 0.3
    sleep 0.5
    sample :sn_dub, amp: 0.15 if one_in(2)
    sleep 0.5
  end
  stop  # Cette loop s’arrête ensuite
end

live_loop :outro_shaker, sync: :outro_drums do
  32.times do
    sample :drum_cymbal_closed, amp: 0.1, rate: 1.5, pan: rrand(-0.7, 0.7)
    sleep 0.25
  end
  stop
end

# ─────────────────────────────
# 💧 Transition vers l’ambiance aquatique
live_loop :outro_lyre, delay: 8 do
  2.times do
    8.times do |i|
      lyre_note lyre_pattern[i], 0.45, 0.4
      sleep 0.5
    end
  end
  stop
end

live_loop :outro_lyre_bass, sync: :outro_lyre do
  2.times do
    4.times do |i|
      with_fx :echo, phase: 0.5, mix: 0.3 do
        lyre_note bass_pattern[i], 0.3, 0.6
      end
      sleep 1
    end
  end
  stop
end

# ─────────────────────────────
# 🌊 Eau et textures profondes
live_loop :outro_water_drops, delay: 16 do
  4.times do
    use_synth :beep
    with_fx :reverb, room: 1, mix: 0.7 do
      with_fx :echo, phase: 0.25, mix: 0.4 do
        play drop_pattern.tick, release: 0.1, amp: 0.15, pan: rrand(-0.5, 0.5)
      end
    end
    sleep 1
  end
  stop
end

live_loop :outro_bubble_swirl, delay: 16 do
  use_synth :noise
  with_fx :lpf, cutoff: 75 do
    with_fx :hpf, cutoff: 50 do
      with_fx :echo, phase: 0.75, mix: 0.4 do
        play :c2, amp: 0.035, attack: 1, sustain: 2, release: 2
      end
    end
  end
  sleep 6
  stop
end

live_loop :outro_deep_bubbles, delay: 18 do
  use_synth :growl
  with_fx :slicer, phase: 0.125, mix: 0.3 do
    with_fx :reverb, mix: 0.5, room: 0.9 do
      play rrand_i(40, 52), amp: 0.07, release: 1.5
    end
  end
  sleep 3
  stop
end
