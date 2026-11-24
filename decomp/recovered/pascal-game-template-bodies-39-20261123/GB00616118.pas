unit GB00616118;
interface
type
TV00616118 = class;
TW00616118_1 = class;
TW00616118_2 = class;
TV00616118 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Integer;
  function dep_006160C4: TW00616118_1;
  procedure sub_00616118(A: Integer; B: Integer);
end;
TW00616118_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00616118_2;
end;
TW00616118_2 = class(TObject)
  function dep_00865374(P0: Integer): AnsiString;
end;
implementation
function TV00616118.dep_006160C4: TW00616118_1;
begin Result := nil; end;
function TW00616118_2.dep_00865374(P0: Integer): AnsiString;
begin Result := ''; end;
procedure TV00616118.sub_00616118(A: Integer; B: Integer);
begin
  F10 := A;
  if Pointer(dep_006160C4) <> nil then begin
FC := dep_006160C4.F18.dep_00865374(F10);
end else begin
FC := '';
end;
end;
end.
