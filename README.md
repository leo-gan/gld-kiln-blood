# gld-kiln-blood

>[Serialization](https://leo-gan.github.io/serialization/) is the hub for the theory, the history, and the benchmarks.

A from-scratch Kiln codec for Blood. The runtime and the code generator are Blood. They do not wrap, link, or vendor a C, C++, or Rust Kiln library.

`testdata/reference/kiln_ref.py` is a test oracle for Frozen values. It is not used at run time.

This repository is a standalone library.

Documentation: [Why Kiln](https://leo-gan.github.io/gld-kiln-blood/why-kiln/),
[Instructions](https://leo-gan.github.io/gld-kiln-blood/instructions/),
[Examples](https://leo-gan.github.io/gld-kiln-blood/examples/),
[Techniques](https://leo-gan.github.io/gld-kiln-blood/techniques/),
[Test data](https://leo-gan.github.io/gld-kiln-blood/test-data/).

## Install

Blood has no central package registry. Add the git tag:

```bash
blood pkg add github:leo-gan/gld-kiln-blood@v0.1.0
```

The import name is `kiln`. The compiler pin for this library is Blood 0.0.28. The package asks for no host capabilities, so a program can encode and decode without granting filesystem or network access.

```blood
let schemas = kiln.Schemas.empty()
let id = schemas.parse("struct{x:i32,y:i32}")?
let raw = kiln.encode(schemas, id, kiln.Value.Structure { fields: [
    kiln.FieldValue { name: "x", value: kiln.Value.Int { value: 9 } }
    kiln.FieldValue { name: "y", value: kiln.Value.Int { value: -4 } }
] }, kiln.Options {})?
let back = kiln.decode(schemas, id, raw.view_of(), kiln.Options {})?
```

`kiln.emit` reads a JSON Schema document and returns Blood source. The generator command on a checkout is `gld-kilngen-blood`, described in the instructions.

## License

MIT. Copyright (c) 2026 Leonid Ganeline.
