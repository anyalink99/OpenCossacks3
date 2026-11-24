unit GB00568BDC;
interface
type
TV00568BDC = class;
TW00568BDC_1 = class;
TW00568BDC_2 = class;
TV00568BDC = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00568BDC_1;
  FA4: Integer;
  procedure sub_00568BDC(var A: AnsiString);
end;
TW00568BDC_1 = class(TObject)
  function dep_0056566C(P0: Integer): Boolean;
  function dep_005658F4(P0: Integer): TW00568BDC_2;
end;
TW00568BDC_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
end;
implementation
function TW00568BDC_1.dep_0056566C(P0: Integer): Boolean;
begin Result := False; end;
function TW00568BDC_1.dep_005658F4(P0: Integer): TW00568BDC_2;
begin Result := nil; end;
procedure TV00568BDC.sub_00568BDC(var A: AnsiString);
begin
  if FA0.dep_0056566C(FA4) then begin
A := FA0.dep_005658F4(FA4).F8;
Exit;
end;
  A := '';
end;
end.
