use_bpm 120

def stravine(&block)
  with_fx :reverb, damp: 0.1 do
    with_fx :distortion, distort: 0.3, amp: 0.5 do
      with_synth :prophet do
        with_synth_defaults sustain: 2, release: 1, cutoff: 45 do
          yield
        end
      end
    end
  end
end

live_loop :drums do
  sample :drum_bass_hard, amp: 0.4
  sleep 1
end

live_loop :birds do
  t = tick
  if (t/9%4)==3 || t.odd?
    with_fx :reverb, room: 0.8 do
      sample :misc_crow, amp: rand(0.4 .. 0.7), pan: rand(-0.5 .. 0.5)
    end
  end
  sleep 1
end

live_loop :stravine do
  t = tick
  stravine do
    play_chord [:e3, :b3, :fs4]
    sleep 2
    play :g3
    sleep 2
    play_chord [:a3, :e3, :b4]
    sleep 2
    play :e3
    if t.odd?
      sleep 1
      play_chord [:a3, :cs4, :fs4]
      sleep 1
      play :e3
    end
    sleep 2
  end
end
