# Kiln for Blood

Kiln is a positional little-endian codec. The caller passes the schema. `Writer` owns a buffer and reuses it. `decode` is checked. A tensor payload is a copy of the bytes in the input buffer.

The normative text is [Kiln wire v2](https://leo-gan.github.io/gld-kiln/spec/). This repo does not copy that text into a Spec page.

| Topic | Choice |
| --- | --- |
| Wire | Frozen layout and the version-2 tensor directory |
| API | `encode` / `decode`, `Writer`, `encode_tensors` / `decode_tensors`, `schema_from_json`, `emit` |
| Lengths | `u32` byte counts. Dict keys are sorted. Default cap 16777216 |
| Errors | `Frame`, `Limit`, `Eof`, `Type`, `Utf8`, `Trailing`, or `Schema`. `error_name` returns the specification token |
| Package | package `kiln`, generator `gld-kilngen-blood`, Blood 0.0.28, MIT |

`Options.check_utf8 = false` replaces an invalid UTF-8 sequence with U+FFFD and does not return `Utf8`. The default checks names, layouts, and strings and returns `Utf8`. Dict order compares the key bytes on the wire, including when the returned string has replaced those bytes. A length past the buffer is still `Eof` or `Limit`.
