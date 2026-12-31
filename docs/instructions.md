# Instructions

Blood 0.0.28. The package pins that compiler.

```bash
blood pkg add github:leo-gan/gld-kiln-blood@v0.3.0
```

The import name is `kiln`. Encode and decode need no host capabilities.

From a git checkout:

```bash
export PATH="$HOME/.blood:$PATH"
blood test
bash scripts/gld-kilngen-blood.sh testdata/schema/point.json -o point.blood
```

`encode` and `decode` take a schema store, a node index, and a value. `encode_into` writes into an existing `Writer` and keeps its allocation. A numeric list may be a `Vec` of `f32`, `f64`, `i32`, `i64`, `u32`, or `u64`. `schema_from_json` reads the JSON Schema subset: booleans, integers with an optional `format`, numbers, strings, binary strings, arrays, objects, `$ref` of the form `#/$defs/Name`, and `additionalProperties` as a dict when `properties` is empty. A property omitted from `required` is optional. `kiln.emit` writes one Blood file of structs with `encode`, `decode`, and `encoded_size`. A `tensors` field is not produced from that JSON subset. Build a tensor directory with `encode_tensors` and read it with `decode_tensors`.

The generator script reads a schema path and writes Blood source. It copies this library into a temporary workspace and runs `kiln.emit` from a small tool package, so the published library can keep an empty capability list.
