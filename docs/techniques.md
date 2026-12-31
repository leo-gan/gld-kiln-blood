# Techniques

The schema stays in the program. A Frozen struct is a sequence of fields, and a list is a `u32` count followed by the elements. Dict keys are sorted by their raw bytes before they are written. A key that is out of order on read is `Type`.

The default cap is 16,777,216. A count above the cap is `Limit`. A count whose minimum byte size does not fit in the unread buffer is `Eof`, and that check happens before the element storage is allocated. Nesting deeper than 64 is `Limit`.

Multi-byte numbers are little-endian on every host. `f32` and `f64` keep their IEEE bits, including negative zero and a quiet NaN. A bool byte other than 0 or 1 is `Type`.

A version-2 tensor directory starts with `KLNT`, version 2, and the little-endian flag. Each descriptor is 128 bytes. Payload bytes begin at the next 64-byte boundary. An unknown dtype, a bad version, or a directory that does not match the descriptor table is `Frame` or `Type`, using the same codes as the golden cases.

`Writer.reset` sets the length to zero and keeps the allocation. The next encode overwrites that storage.

`kiln.emit` prints structs that call back into `encode` and `decode`. The generated file is stable: the same schema text produces the same source. A field name that is a Blood keyword is written as `r#name` in the struct and as the plain name on the wire.
