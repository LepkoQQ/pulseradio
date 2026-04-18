# PulseRadio

on the host:

```sh
# create virtual sink output
pactl load-module module-null-sink sink_name=virt_sink sink_properties=device.description=VirtualSink

# run volume control to change the output of the app
pavucontrol

# remove virtual sink
pactl unload-module module-null-sink
```

to listen go to:

```
http://localhost:8000/stream/mp3
```

---

currently the problem is that if you change the sink in `pavucontrol` it will create all new audio streams on that sink and if you change back to a different one it will create all new audio streams on that one. this means if you set youtube, spotify or similar to the virtual sink, it will recreate the stream on each video/song change, setting it to the last sink you set.
