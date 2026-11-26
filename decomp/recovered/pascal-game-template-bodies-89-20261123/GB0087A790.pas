unit GB0087A790;
interface
type
TPred = function(P: Pointer): Boolean;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  Pad1: array[0..2] of Byte;
  F1C: Integer;
  Pad2: array[0..$118-$20-1] of Byte;
  F118: Pointer;
  procedure sub_0087A790;
end;
function dep_00879B2C(L: Pointer; F: TPred): Integer;
function dep_0087A770(P: Pointer): Boolean;
implementation
function dep_00879B2C(L: Pointer; F: TPred): Integer; begin Result := 0; end;
function dep_0087A770(P: Pointer): Boolean; begin Result := False; end;
procedure TX.sub_0087A790;
begin
  if F18 then Dec(F1C, dep_00879B2C(F118, dep_0087A770));
end;
end.
