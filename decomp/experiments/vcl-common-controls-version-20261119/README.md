# Common Controls Version Query

The `ComCtrls.GetComCtlVersion` body totaling 30 unique bytes is installed into the build. The shared read/write cache DWORD, the `comctl32.dll` literal with its Delphi header, and the `SysUtils.GetFileVersion` call are verified. Two `finally` blocks, `version.dll` calls, and string/result passing in EAX confirm the retained ABI. [Bounds](forecast.json) · [Proofs](proof.json)

Fresh compilation of the source probe, full CFG, and byte-exact replay are verified. The version is queried via the existing RTL and Windows, while the cache field belongs to the native unit. After editing, build the [full EXE](../../recovered/README.md) and test initial and cached version reads in an isolated copy. This check remains pending.
