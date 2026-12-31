# Examples

`Point` has two `i32` fields. Kiln writes them in that order. Eight little-endian bytes, and no names.

```blood
let schemas = kiln.Schemas.empty()
let id = schemas.parse("struct{x:i32,y:i32}")?
let raw = kiln.encode(schemas, id, kiln.Value.Structure { fields: [
    kiln.FieldValue { name: "x", value: kiln.Value.Int { value: 9 } }
    kiln.FieldValue { name: "y", value: kiln.Value.Int { value: -4 } }
] }, kiln.Options {})?
```

`raw` is 8 bytes: `09 00 00 00 fc ff ff ff`.

A tensor directory keeps the numeric payload as the array. `data` is an owned copy of those bytes.

```blood
let block = kiln.encode_tensors([
    kiln.Tensor { dtype: 2, rank: 1, shape: kiln.shape8([2]), data: std.text.from_hex("0000803f000000c0")? }
])?
let directory = kiln.decode_tensors(block.view_of(), kiln.Options {})?
```

`directory.block_length` is 200. `directory.tensors[0].data` is the eight payload bytes.
