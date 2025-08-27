
##| # paysages sonores

use_bpm 82

##| # ** chimes style **
in_thread do
  loop do
    #with_fx :bitcrusher, bits: 6, sample_rate: 10000, mix: 0.25 do
    with_fx :tremolo, bits: 6, sample_rate: 10000, mix: 0.25 do
      sample :tabla_tun1  , rate: (rrand 70, 95), amp: 10
      sleep rrand(0.2, 0.3)
    end
  end
end

##| #mermaid sample
##| with_fx :echo, mix: 0.5 do
##|   sample "/Users/paulinerondeau/Desktop/a ghost in the deckshell #2/Tao de lEau - Thalasso de Pornic.mp3", amp: 0.25, attack: 2
##| end