unit GB00579FE8;
interface
type
TV = class(TObject)
  procedure dep_004D1310(A, B: Integer);
  procedure dep_004D10C8(DC: Integer; B: Integer; C: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Integer;
  F4C: Integer;
  Pad1: array[0..$208-$50-1] of Byte;
  F208: TV;
  Pad2: array[0..$210-$20C-1] of Byte;
  F210: Integer;
  Pad3: array[0..$229-$214-1] of Byte;
  F229: Boolean;
  Pad4: array[0..$232-$22A-1] of Byte;
  F232: Boolean;
  procedure dep_0048F2DC;
  function dep_00492324: Integer;
  procedure sub_00579FE8;
end;
function dep_004089EC(H: Integer): Integer; stdcall;
implementation
procedure TV.dep_004D1310(A, B: Integer); begin end;
procedure TV.dep_004D10C8(DC: Integer; B: Integer; C: Integer); begin end;
procedure TX.dep_0048F2DC; begin end;
function TX.dep_00492324: Integer; begin Result := 0; end;
function dep_004089EC(H: Integer): Integer; stdcall; begin Result := 0; end;
procedure TX.sub_00579FE8;
begin
  dep_0048F2DC;
  if F229 and not F232 then begin
    F208.dep_004D1310(F48, F4C);
    F210 := dep_004089EC(dep_00492324);
    F208.dep_004D10C8(F210, 0, 1);
  end;
end;
end.
