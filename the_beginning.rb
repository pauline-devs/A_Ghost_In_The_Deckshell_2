# A Ghost In The Deckshell ~Episode 2
# The Womb of mother matrix

# Imagine a 5.0 human race, living in a vibrational world.
# A remembrance of Atlantean, Lemurian, and lost wisdom mysteries.
# An ode to the womb of the mother matrix:
# A space where soul realms meet their source.
# Welcome to Terra Nova: an abyssal island, where neodruidic transmissions and the Tao of Water
# trace the cradle of a mother civilization 5.0.
# Here, vibrational science is the foundation of life.
# And matter-architecture, a water-based system coded by the energetic Amazons.
# You are hearing the call of the Light Vessel ~ a land of resonance, portal networks,
# and biotechnology. A center of wisdom that forms the future
# Empire of the Sun.

use_bpm 80

# Durée de l’intro en secondes
intro_duration = 120
intro_start = Time.now

# === INTRO : Ambiance aquatique extraterrestre ===

live_loop :alien_water_drift do
  stop if Time.now - intro_start > intro_duration
  use_synth :noise
  with_fx :lpf, cutoff: rrand(60, 90) do
    with_fx :hpf, cutoff: rrand(40, 60) do
      with_fx :echo, phase: 0.75, mix: 0.4 do
        play :c2, amp: 0.04, attack: 1, sustain: 3, release: 2
      end
    end
  end
  sleep 6
end

live_loop :alien_drips do
  stop if Time.now - intro_start > intro_duration
  use_synth :beep
  n = (scale :e3, :minor_pentatonic).choose
  with_fx :reverb, room: 1, mix: 0.6 do
    with_fx :echo, phase: 0.25, mix: 0.3 do
      play n, release: 0.1, amp: 0.15, pan: rrand(-1, 1)
    end
  end
  sleep [0.25, 0.5, 0.75, 1].choose
end

live_loop :alien_bubbles do
  stop if Time.now - intro_start > intro_duration
  use_synth :growl
  with_fx :slicer, phase: 0.125, mix: 0.3 do
    with_fx :reverb, mix: 0.5, room: 0.9 do
      play rrand_i(40, 52), amp: 0.08, release: 1.5
    end
  end
  sleep [1.5, 2, 3].choose
end

live_loop :submerged_pulse do
  stop if Time.now - intro_start > intro_duration
  use_synth :hollow
  n = (scale :c1, :minor_pentatonic).choose
  with_fx :ixi_techno, phase: 4, mix: 0.3 do
    play n, attack: 2, release: 4, amp: 0.08, pan: rrand(-0.8, 0.8)
  end
  sleep 8
end

live_loop :clapotis_digital do
  stop if Time.now - intro_start > intro_duration
  sample [:kalimba, :sc808_congamid].choose,
    rate: rrand(0.8, 1.2), amp: 0.04, pan: rrand(-1, 1)
  sleep [0.125, 0.25, 0.5, 1].choose
end

# === TRANSITION DOUCE ===

# Joué une fois quand l’intro est terminée
in_thread do
  sleep intro_duration
  8.times do |i|
    with_fx :reverb, mix: 0.6, room: 1 do
      sample :ambi_glass_hum, rate: 0.3, amp: 0.08 + (i * 0.01)
    end
    sleep 4
  end
end

# === KALIMBA ET AMBIANCE MÉDITATIVE ===

use_synth :pluck
define :kalimba_note do |note|
  with_fx :reverb, mix: 0.5, room: 0.8 do
    with_fx :echo, phase: 0.375, mix: 0.5 do
      play note, amp: 0.45, release: 0.6
    end
  end
end

scale_notes = scale(:e4, :minor_pentatonic, num_octaves: 2)

live_loop :kalimba_melody do
  sleep intro_duration  # attend la fin de l’intro
  kalimba_note scale_notes.choose
  sleep [0.25, 0.5, 0.75].choose
end

live_loop :underwater_ambience, sync: :kalimba_melody do
  sleep intro_duration  # attend la fin de l’intro
  with_fx :slicer, phase: 0.25, mix: 0.2 do
    with_fx :reverb, room: 1 do
      sample :ambi_soft_buzz, rate: 0.3, amp: 0.3
    end
  end
  sleep 8
end
