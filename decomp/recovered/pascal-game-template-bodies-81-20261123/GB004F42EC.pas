unit GB004F42EC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVArr = array[0..0] of TVec3;
PVArr = ^TVArr;
TM = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PVArr;
end;
TG = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  Pad1: array[0..$28-$20-1] of Byte;
  F28: Integer;
  F2C: Integer;
  Pad2: array[0..$34-$30-1] of Byte;
  F34: TM;
  procedure dep_004F48F0(A: Integer; const V0, V1, V2: TVec3);
  procedure sub_004F42EC;
end;
var
  dep_00902ED4: TG;
procedure dep_004F4280(I: Integer);
implementation
procedure TX.dep_004F48F0(A: Integer; const V0, V1, V2: TVec3); begin end;
procedure dep_004F4280(I: Integer); begin end;
procedure TX.sub_004F42EC;
var I: Integer;
begin
  F28 := F34.F8 div 3;
  I := 0;
  while I < F34.F8 do begin
    dep_004F48F0(F1C, F34.F24^[I], F34.F24^[I + 1], F34.F24^[I + 2]);
    if dep_00902ED4.F8 > 0 then begin
      dep_004F4280(I);
      Inc(F2C);
    end;
    Inc(I, 3);
  end;
end;
end.
