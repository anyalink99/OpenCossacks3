unit GC008D2FCC;
interface
var
  { Set once the display adapter has been queried, and when its vendor is one of the table's (identifiers not evidenced
    in the game; value, type and placement proved by the compile, owner decision Q-DATA9-1) }
  AdapterQueried: Boolean = False;
  AdapterVendorKnown: Boolean = False;
const
  { PCI vendor IDs of the known display adapters: NVIDIA, ATI, Intel ($163C and $8086), S3, 3Dlabs, Matrox, SiS (identifier not
    evidenced; value, type and placement proved by the compile, owner decision Q-DATA9-1) }
  KnownAdapterVendors: array[0..7] of Integer = ($10DE, $1002, $163C, $8086, $5333, $3D3D, $102B, $1039);
implementation
end.
