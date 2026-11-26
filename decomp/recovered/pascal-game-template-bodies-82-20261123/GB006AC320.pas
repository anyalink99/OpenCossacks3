unit GB006AC320;
interface
type
TM = class(TObject)
  Pad0: array[0..$F0-5] of Byte;
  FF0: Boolean;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TM;
end;
function dep_00705944: TG;
function dep_0043DC3C(H: Cardinal; Op, F, P, D: PChar; Show: Integer): Cardinal; stdcall;
procedure sub_006AC320(const A, B: AnsiString); stdcall;
implementation
function dep_00705944: TG; begin Result := nil; end;
function dep_0043DC3C(H: Cardinal; Op, F, P, D: PChar; Show: Integer): Cardinal; stdcall; begin Result := 0; end;
procedure sub_006AC320(const A, B: AnsiString); stdcall;
begin
  dep_0043DC3C(0, 'open', PChar(A), PChar(B), nil, 1);
  dep_00705944.F4C.FF0 := True;
end;
end.
