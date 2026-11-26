unit GB0057A3F0;
interface
type
TR = class(TObject)
  procedure dep_004D1310(A, B: Integer);
  procedure dep_004D10C8(A: Cardinal; B: Integer; C: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Integer;
  F4C: Integer;
  Pad1: array[0..$208-$50-1] of Byte;
  F208: TR;
  Pad2: Integer;
  F210: Cardinal;
  Pad3: array[0..$229-$214-1] of Byte;
  F229: Boolean;
  Pad4: array[0..$232-$22A-1] of Byte;
  F232: Boolean;
  function dep_00492324: Cardinal;
  procedure sub_0057A3F0;
end;
function dep_004089EC(H: Cardinal): Cardinal; stdcall;
implementation
procedure TR.dep_004D1310(A, B: Integer); begin end;
procedure TR.dep_004D10C8(A: Cardinal; B: Integer; C: Integer); begin end;
function TX.dep_00492324: Cardinal; begin Result := 0; end;
function dep_004089EC(H: Cardinal): Cardinal; stdcall; begin Result := 0; end;
procedure TX.sub_0057A3F0;
begin
  F232 := False;
  if F229 then begin
    F208.dep_004D1310(F48, F4C);
    F210 := dep_004089EC(dep_00492324);
    F208.dep_004D10C8(F210, 0, 1);
  end;
end;
end.
