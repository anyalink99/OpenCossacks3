unit GB007E5F80;
interface
type TD007E49BC = class(TObject) constructor dep_007E49BC; end; TD007E49BCC = class of TD007E49BC;
type
TV007E5F80 = class;
TW007E5F80_1 = class;
TV007E5F80 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..11] of Byte;
  F1C: Integer;
  procedure dep_0089DD90(P0: TObject);
  function sub_007E5F80: Integer;
end;
TW007E5F80_1 = class(TObject)

end;
var dep_007E41B4: TD007E49BCC;
implementation
constructor TD007E49BC.dep_007E49BC;
begin end;
procedure TV007E5F80.dep_0089DD90(P0: TObject);
begin end;
function TV007E5F80.sub_007E5F80: Integer;
var L0: TD007E49BC;
begin
  L0 := dep_007E41B4.dep_007E49BC;
  dep_0089DD90(L0);
  F1C := (FC - 1);
  Result := Integer(L0);
end;
end.
