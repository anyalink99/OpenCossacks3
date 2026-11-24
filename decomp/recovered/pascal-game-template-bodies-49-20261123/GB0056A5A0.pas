unit GB0056A5A0;
interface
type
TV0056A5A0 = class;
TW0056A5A0_1 = class;
TW0056A5A0_2 = class;
TW0056A5A0_3 = class;
TV0056A5A0 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW0056A5A0_1;
  Pad1: array[0..75] of Byte;
  FF0: Integer;
  procedure sub_0056A5A0(var A: AnsiString);
end;
TW0056A5A0_1 = class(TObject)
  Pad0: array[0..283] of Byte;
  F120: TW0056A5A0_2;
end;
TW0056A5A0_2 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0055157C(P0: Integer): TW0056A5A0_3;
end;
TW0056A5A0_3 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
end;
implementation
function TW0056A5A0_2.dep_00425DDC: Integer;
begin Result := 0; end;
function TW0056A5A0_2.dep_0055157C(P0: Integer): TW0056A5A0_3;
begin Result := nil; end;
procedure TV0056A5A0.sub_0056A5A0(var A: AnsiString);
var L0: Integer;
begin
  L0 := FF0;
  if (L0 >= 0) and (L0 < FA0.F120.dep_00425DDC) then begin
A := FA0.F120.dep_0055157C(FF0).FC;
end else begin
A := '';
end;
end;
end.
