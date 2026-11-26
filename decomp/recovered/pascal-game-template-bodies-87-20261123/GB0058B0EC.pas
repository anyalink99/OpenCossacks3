unit GB0058B0EC;
//keep ["TC0058ADA0"]
interface
type
TV4 = record X, Y, Z, W: Single; end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: TV4;
  procedure dep_00425698(Source: TObject);
  procedure sub_0058B0EC(Source: TObject);
end;
TC0058ADA0 = class(TX)
end;
implementation
procedure TX.dep_00425698(Source: TObject); begin end;
procedure TX.sub_0058B0EC(Source: TObject);
begin
  if Source is TC0058ADA0 then
    with TC0058ADA0(Source) do begin
      Self.F18 := F18;
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
    end;
  dep_00425698(Source);
end;
end.
