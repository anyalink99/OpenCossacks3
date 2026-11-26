unit GB008D2618;
interface
type
TOb = class(TObject)
  Pad0: array[0..$40-$4-1] of Byte;
  F40: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  function V10: Boolean; virtual;
  procedure dep_004C0464;
  procedure dep_004C04C8;
end;
TM = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: TOb;
end;
TG = class(TObject)
  Pad0: array[0..$30-$4-1] of Byte;
  F30: TM;
  procedure dep_004D2C60;
end;
TX = class(TObject)
  Pad0: array[0..$48-$4-1] of Byte;
  F48: TG;
  F4C: AnsiString;
  F50: AnsiString;
  F54: AnsiString;
  Pad1: array[0..$5C-$58-1] of Byte;
  F5C: Boolean;
  F5D: Boolean;
  procedure sub_008D2618;
end;
function dep_004AFBCC(N: Cardinal): PChar; stdcall;
function dep_0040D8E0(P: PChar): AnsiString;
function dep_0040C138(const S: AnsiString): AnsiString;
implementation
procedure TOb.V0; begin end;
procedure TOb.V1; begin end;
procedure TOb.V2; begin end;
procedure TOb.V3; begin end;
procedure TOb.V4; begin end;
procedure TOb.V5; begin end;
procedure TOb.V6; begin end;
procedure TOb.V7; begin end;
procedure TOb.V8; begin end;
procedure TOb.V9; begin end;
function TOb.V10: Boolean; begin Result := False; end;
procedure TOb.dep_004C0464; begin end;
procedure TOb.dep_004C04C8; begin end;
procedure TG.dep_004D2C60; begin end;
function dep_004AFBCC(N: Cardinal): PChar; stdcall; begin Result := nil; end;
function dep_0040D8E0(P: PChar): AnsiString; begin Result := ''; end;
function dep_0040C138(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TX.sub_008D2618;
begin
  F5C := False;
  F5D := False;
  try
    F48.dep_004D2C60;
    if (F48.F30.F20 <> nil) and F48.F30.F20.V10 then begin
      F48.F30.F20.dep_004C0464;
      F4C := dep_0040C138(dep_0040D8E0(dep_004AFBCC($1F00)));
      F50 := dep_0040C138(dep_0040D8E0(dep_004AFBCC($1F01)));
      F54 := dep_0040C138(dep_0040D8E0(dep_004AFBCC($1F02)));
      F5D := F48.F30.F20.F40;
      F48.F30.F20.dep_004C04C8;
      F5C := True;
    end;
  except
  end;
end;
end.
