use_synth :prophet

live_loop :beepbeep do
  sample :elec_blip, amp: 0.8
  sleep 0.25
end

sleep 2

live_loop :drum_beat do
  sample :drum_bass_soft
  sleep 0.25
  sample :drum_bass_hard
  sleep 0.25
  sample :sn_dub, amp: 0.7
  sleep 0.5
end

sleep 2

live_loop :dudududu do
  sample :bass_trance_c, amp: 0.4
  sleep 0.5
  sample :bass_woodsy_c, amp: 0.8
  sleep 0.5
end

sleep 4

live_loop :plimplom do
  sample :guit_em9
  sleep 3
end

sleep 1

live_loop :$$ do
  sleep 6
  sample :perc_till
end
