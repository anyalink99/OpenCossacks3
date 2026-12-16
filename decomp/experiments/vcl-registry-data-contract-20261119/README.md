# VCL Registry Key Data and Metadata

`ReadError`, `TRegistry.GetKeyInfo`, `PutData`, and `GetData` totaling 365 unique bytes are installed. Fresh Delphi MAP, full CFG, relocations, and byte-for-byte replay are verified. [Bounds](forecast.json) · [Proof](proof.json)

The key handle stays owned by `TRegistry`, and transfer buffers stay with the caller. Metadata accounts for locale and platform fields populated by standard initializers. Proofs pin `ERegistryException` and `Exception` VMTs, resource texts, and Win32 calls.

After editing, build the [full EXE](../../recovered/README.md). Test metadata, successful data transfer, and type and access errors on a separate test key. These checks are pending.
