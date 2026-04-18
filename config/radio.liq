# p = playlist("/app/data")
# s = fallback(track_sensitive=false, [p, blank()])

pulse_dev = "virt_sink.monitor"
s = input.pulseaudio(device=pulse_dev)
s = fallback(track_sensitive=false, [s, blank()])

# s = normalize(replaygain=true, s)

output.icecast(
  %mp3(bitrate=128, stereo=false),
  host="localhost",
  port=8000,
  password="changeme",
  mount="/stream/mp3",
  name="Local MP3 Radio",
  s
)
