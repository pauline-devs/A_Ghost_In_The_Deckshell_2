use_bpm 93

# ─────────────────────────────
# 🎼 Helper: Lyre note function
define :lyre_note do |note, amp|
  use_synth :pluck
  with_fx :reverb, mix: 0.7, room: 0.9 do
    with_fx :echo, phase: 0.375, mix: 0.5 do
      play note, amp: amp
    end
  end
end

lyre_pattern = (ring :e5, :g5, :b5, :a5, :g5, :e5, :d5, :b4)

# ─────────────────────────────
# 👻 Ghostly Windowlicker Sample Intro
with_fx :echo, decay: 2, mix: 0.6 do
  sample "/Users/paulinerondeau/Desktop/A_GOS_capsules/n6/windowlicker1.mp3", amp: 1.8
end
sleep 4

# ─────────────────────────────
# 🥁 Glitchy drum loop
live_loop :glitch_drums do
  sample :loop_amen, beat_stretch: 2, start: [0, 0.25, 0.5].choose, amp: 1.2
  sleep 2
end

# ─────────────────────────────
# 🎹 Weird bass with water-like resonance
live_loop :weird_bass, sync: :glitch_drums do
  use_synth :fm
  use_random_seed tick
  with_fx :hpf, cutoff: 40 do
    with_fx :reverb, mix: 0.5, room: 0.8 do
      4.times do
        play :c2, release: 0.3, amp: 1.2, divisor: 0.5, depth: rrand(0, 2)
        sleep [0.25, 0.5, 0.75].choose
      end
    end
  end
end

# ─────────────────────────────
# 🌀 Glitch melody with watery pan and wobble
live_loop :synth_melody, sync: :glitch_drums do
  use_synth :mod_sine
  use_random_seed tick
  n = scale(:c3, :hungarian_minor).choose
  with_fx :wobble, phase: 4, cutoff_min: 60, cutoff_max: 100, mix: 0.2 do
    play n, release: 0.2,
      pan: rrand(-0.8, 0.8),
      amp: 0.6,
      mod_range: rrand(0.5, 3),
      mod_phase: rrand(0.05, 0.3)
  end
  sleep 0.25
end

# ─────────────────────────────
# 💥 Bitcrusher accents + water droplets
with_fx :bitcrusher, mix: 0.25, bits: 5 do
  live_loop :glitch_fx, sync: :glitch_drums do
    sample :elec_blip, rate: [1, -1, 2, 0.5].choose, amp: 0.4, pan: rrand(-0.5, 0.5)
    sleep [0.25, 0.5, 0.125].choose
  end
end

# ─────────────────────────────
# 🧞‍♂️ Vocal ambience
live_loop :vocal_fx, sync: :glitch_drums do
  if one_in(12)
    sample :ambi_choir, rate: rrand(0.4, 1), amp: 1.2, decay: 2, cutoff: 70
  end
  sleep 2
end

# ─────────────────────────────
# 📼 Echoing Windowlicker fragments
live_loop :afx, sync: :glitch_drums do
  if one_in(24)
    with_fx :echo, phase: 1, decay: 3, mix: 0.7 do
      sample "/Users/paulinerondeau/Desktop/A_GOS_capsules/n6/windowlicker1.mp3", amp: 1.6
    end
  end
  sleep 2
end

# ─────────────────────────────
# ✨ Lyre shimmer with water feel
live_loop :lyre_water, sync: :glitch_drums do
  note = lyre_pattern.tick
  lyre_note note, 0.4
  #sleep 1.5
  sleep 0.5
end


# ─────────────────────────────
# 🌊 Ambient water textures
live_loop :water_ambience do
  use_synth :beep
  n = (scale :e3, :minor_pentatonic).choose
  with_fx :reverb, room: 1, mix: 0.6 do
    with_fx :echo, phase: 0.4, decay: 2, mix: 0.4 do
      play n, release: 0.2, amp: 0.15, pan: rrand(-1, 1)
    end
  end
  sleep [0.5, 1, 1.5].choose
end

# ─────────────────────────────
# 🌌 Underwater swell
live_loop :underwater_swell do
  use_synth :hollow
  n = (scale :c2, :minor_pentatonic).choose
  with_fx :ixi_techno, phase: 6, mix: 0.25 do
    play n, attack: 3, release: 5, amp: 0.05, pan: rrand(-0.5, 0.5)
  end
  sleep 8
end
