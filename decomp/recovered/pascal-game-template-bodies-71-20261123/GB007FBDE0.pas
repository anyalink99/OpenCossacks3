unit GB007FBDE0;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TW2 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TW1 = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TW2;
  Pad1: array[0..$D8-$D0-1] of Byte;
  FD8: TW2;
  Pad2: array[0..$E8-$DC-1] of Byte;
  FE8: TW2;
  function dep_00876CCC: TVec4;
end;
TV007FBDE0 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TW1;
  procedure sub_007FBDE0(const Name: AnsiString; var R, G, B, A: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function TW1.dep_00876CCC: TVec4; begin Result.X := 0; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TV007FBDE0.sub_007FBDE0(const Name: AnsiString; var R, G, B, A: Single);
var C: TVec4;
begin
  if dep_0040BE30(Name, 'StartColor') then begin
    R := F14.FCC.F18; G := F14.FCC.F1C; B := F14.FCC.F20; A := F14.FCC.F24;
  end else if dep_0040BE30(Name, 'LifeColor') then begin
    R := F14.FD8.F18; G := F14.FD8.F1C; B := F14.FD8.F20; A := F14.FD8.F24;
  end else if dep_0040BE30(Name, 'EndColor') then begin
    R := F14.FE8.F18; G := F14.FE8.F1C; B := F14.FE8.F20; A := F14.FE8.F24;
  end else if dep_0040BE30(Name, 'CurrTimeColor') then begin
    C := F14.dep_00876CCC;
    R := C.X; G := C.Y; B := C.Z; A := C.W;
  end else begin
    R := 0; G := 0; B := 0; A := 0;
  end;
end;
end.
