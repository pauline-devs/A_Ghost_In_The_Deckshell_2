# A Ghost In The Deckshell n6 - Ambient Remix
# Windowlicker - aphex twin (ambient rework)

use_bpm 76  # tempo plus lent, plus flottant

# 🔊 Intro ambient : fantôme de Windowlicker
live_loop :ghost_intro, delay: 0 do
  with_fx :reverb, mix: 0.8, room: 1 do
    with_fx :echo, mix: 0.5, phase: 0.75 do
      sample "/Users/paulinerondeau/Desktop/A_GOS_capsules/n6/windowlicker1.mp3",
        rate: 0.4, amp: 1.5, start: 0.2, finish: 0.7
    end
  end
  sleep 16
end

# 🥁 Ambient glitch drum (filtré + étiré)
live_loop :glitch_drums do
  with_fx :ixi_techno, phase: 4, mix: 0.3 do
    with_fx :lpf, cutoff: 60 do
      sample :loop_amen, beat_stretch: 4, start: [0, 0.25, 0.5].choose, amp: 0.6
    end
  end
  sleep 4
end

# 🎹 Basse sombre et lente
live_loop :deep_bass, sync: :glitch_drums do
  use_synth :fm
  with_fx :reverb, mix: 0.6 do
    play :c2, release: 2, amp: 0.8, divisor: 0.3, depth: rrand(0.5, 2)
  end
  sleep 4
end

# 🌊 Synthé ambient glitché
live_loop :aqua_synth, sync: :glitch_drums do
  use_synth :mod_sine
  use_random_seed tick
  n = scale(:c4, :hungarian_minor).choose
  with_fx :reverb, mix: 0.7, room: 0.9 do
    play n, release: rrand(0.2, 0.6), pan: rrand(-0.8, 0.8), amp: 0.4,
      mod_range: rrand(1, 4), mod_phase: rrand(0.05, 0.3)
  end
  sleep [0.25, 0.5].choose
end

# 💥 FX glitch subtils
live_loop :soft_glitch_fx, sync: :glitch_drums do
  with_fx :bitcrusher, mix: 0.2, bits: 6 do
    sample :elec_blip, rate: [1, 0.5, -0.5].choose, amp: 0.2, pan: rrand(-0.4, 0.4)
  end
  sleep [1, 0.5, 0.25].choose
end

# 👻 Voix ambiantes
live_loop :ghost_voices, sync: :glitch_drums do
  if one_in(8)
    with_fx :reverb, room: 1, mix: 0.8 do
      sample :ambi_choir, rate: rrand(0.3, 0.6), amp: 1.2, cutoff: 70
    end
  end
  sleep 4
end

# 🌀 Écho glitch de Windowlicker
live_loop :window_echo, sync: :glitch_drums do
  if one_in(12)
    with_fx :echo, phase: 0.5, mix: 0.4 do
      sample "/Users/paulinerondeau/Desktop/A_GOS_capsules/n6/windowlicker1.mp3",
        rate: [0.25, 0.4].choose, amp: 1.2, start: 0.3, finish: 0.6
    end
  end
  sleep 8
end
