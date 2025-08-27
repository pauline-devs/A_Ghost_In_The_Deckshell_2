# part 1
use_bpm 80

# 🌊 FX globaux autour de tout
with_fx :whammy, phase: 8, pulse_width: 0.4, mix: 0.3 do
  #with_fx :krush, phase: 8, pulse_width: 0.4, mix: 0.3 do
  with_fx :bitcrusher, bits: 6, sample_rate: 10000, mix: 0.25 do
    
    # --- Ambiance liquide de fond, recréée synthétiquement ---
    live_loop :alien_water_drift do
      use_synth :noise
      with_fx :lpf, cutoff: rrand(60, 90) do
        with_fx :hpf, cutoff: rrand(40, 60) do
          with_fx :echo, phase: 0.75, mix: 0.4 do
            play :c2, amp: 0.05, attack: 1, sustain: 3, release: 2
          end
        end
      end
      sleep 6
    end
    
    # --- Gouttes synthétiques aléatoires ---
    live_loop :alien_drips do
      use_synth :beep
      n = (scale :e3, :minor_pentatonic).choose
      with_fx :reverb, room: 1, mix: 0.7 do
        with_fx :echo, phase: 0.25, mix: 0.3 do
          play n, release: 0.1, amp: 0.2, pan: rrand(-1, 1)
        end
      end
      sleep [0.25, 0.5, 0.75, 1].choose
    end
    
    # --- Glouglous artificiels ---
    live_loop :alien_bubbles do
      use_synth :growl
      with_fx :slicer, phase: 0.125, mix: 0.4 do
        with_fx :reverb, mix: 0.6, room: 0.9 do
          play rrand_i(40, 52), amp: 0.1, release: 1.5
        end
      end
      sleep [1.5, 2, 3].choose
    end
    
    # --- Sub-ondes qui simulent le courant sous-marin ---
    live_loop :submerged_pulse do
      use_synth :hollow
      n = (scale :c1, :minor_pentatonic).choose
      with_fx :ixi_techno, phase: 4, mix: 0.3 do
        play n, attack: 2, release: 4, amp: 0.1, pan: rrand(-0.8, 0.8)
      end
      sleep 8
    end
    
    # --- Clapotis digitaux ---
    live_loop :clapotis_digital do
      sample [:kalimba, :sc808_congamid].choose,
        rate: rrand(0.8, 1.2), amp: 0.05, pan: rrand(-1, 1)
      sleep [0.125, 0.25, 0.5, 1].choose
    end
    
  end
end

