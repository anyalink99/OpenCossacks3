unit GC007B3A80;
interface
type
  TVec = record X, Y, Z: Single; end;
  TPair = record A, B: Integer; end;
  TG4 = class(TObject)
    Pad0: array[0..219] of Byte;
    FE0: TPair;
  end;
var
  dep_008F4A98: TVec;
  dep_008FA508: TG4;
implementation
end.
