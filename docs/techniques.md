# Techniques

The schema stays in the program. A Frozen struct is a sequence of fields, and a list is a `u32` count followed by the elements. Dict keys are sorted by their raw bytes before they are written. A key that is out of order on read is `Type`. The read compares the key bytes on the wire, so a replaced UTF-8 sequence does not change that order.

The default cap is 16,777,216. A count above the cap is `Limit`. A count whose minimum byte size does not fit in the unread buffer is `Eof`, and that check happens before the element storage is allocated. Nesting deeper than 64 is `Limit`.

Multi-byte numbers are little-endian on every host. `f32` and `f64` keep their IEEE bits, including negative zero and a quiet NaN. A bool byte other than 0 or 1 is `Type`.

A version-2 tensor directory starts with `KLNT`, version 2, and the little-endian flag. Each descriptor is 128 bytes. Payload bytes begin at the next 64-byte boundary. An unknown dtype, a bad version, or a directory that does not match the descriptor table is `Frame` or `Type`, using the same codes as the golden cases.

`Writer.reset` sets the length to zero and keeps the allocation. The next encode overwrites that storage.

A list of `f32`, `i32`, or `u32` is stored four values at a time, as two little-endian 64-bit words, with a short tail when the length is not a multiple of four. The reader checks the byte length once, then loads each pair with one unaligned little-endian read. On the machine used while writing this codec, an Intel i7-12800H, a release build encoded one list of 262,144 `f32` values in 0.3 ms to 0.7 ms and decoded it in about 0.1 ms. Those figures are a handful of runs on a busy machine, not a benchmark-suite rank. The same count as a tensor directory is a header plus one copy of the payload bytes.

`kiln.emit` prints structs that call back into `encode` and `decode`. The generated file is stable: the same schema text produces the same source. A field name that is a Blood keyword is written as `r#name` in the struct and as the plain name on the wire.
