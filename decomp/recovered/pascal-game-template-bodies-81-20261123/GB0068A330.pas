unit GB0068A330;
interface
type
TV = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure V38(B: Integer); virtual; abstract;
end;
TI = class(TObject)
  F4: Integer;
  F8: AnsiString;
  Pad0: array[0..$20-$C-1] of Byte;
  F20: TV;
end;
TD00864914 = class(TI) constructor dep_00864914; end;
TD00864914C = class of TD00864914;
TM = class(TObject)
  function dep_00863D4C(const S: AnsiString): TI;
  procedure dep_00863B5C(O: TI);
end;
TN = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TM;
end;
TL = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TN;
end;
TK = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TL;
end;
var
  dep_008625E4: TD00864914C;
function dep_00705944: TK;
procedure sub_0068A330(const S: AnsiString; B: Integer); stdcall;
implementation
constructor TD00864914.dep_00864914; begin end;
function TM.dep_00863D4C(const S: AnsiString): TI; begin Result := nil; end;
procedure TM.dep_00863B5C(O: TI); begin end;
function dep_00705944: TK; begin Result := nil; end;
procedure sub_0068A330(const S: AnsiString; B: Integer); stdcall;
var O: TI;
begin
  O := dep_00705944.F4C.F5C.F58.dep_00863D4C(S);
  if O = nil then begin
    O := dep_008625E4.dep_00864914;
    O.F8 := S;
    dep_00705944.F4C.F5C.F58.dep_00863B5C(O);
  end;
  O.F20.V38(B);
end;
end.
