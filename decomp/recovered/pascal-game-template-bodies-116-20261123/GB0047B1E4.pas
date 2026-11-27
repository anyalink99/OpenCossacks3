//SYM TX.Create
//EXTRA {"binds": {"GB0047B1E4.TP0047B1E4.Create": 4383680}}
unit GB0047B1E4;
interface
type
PPChar = ^PChar;
TNE = procedure(Sender: TObject) of object;
TP0047B1E4 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TL = class(TObject)
  constructor dep_00404544;
end;
TLC = class of TL;
TIc = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TNE;
  constructor dep_00438CE4;
  procedure dep_004390B4(H: Integer);
end;
TIcC = class of TIc;
TX = class(TP0047B1E4)
  Pad0: array[0..$34-$4-1] of Byte;
  F34: Byte;
  Pad1: array[0..$59-$35-1] of Byte;
  F59: Boolean;
  F5A: Boolean;
  F5B: Boolean;
  F5C: Integer;
  F60: Pointer;
  Pad2: array[0..$74-$64-1] of Byte;
  F74: Integer;
  F78: Integer;
  F7C: Boolean;
  Pad3: array[0..$80-$7D-1] of Byte;
  F80: Integer;
  F84: Pointer;
  F88: Boolean;
  Pad4: array[0..$8C-$89-1] of Byte;
  F8C: AnsiString;
  F90: TL;
  Pad5: array[0..$98-$94-1] of Byte;
  F98: TIc;
  Pad6: array[0..$9D-$9C-1] of Byte;
  F9D: Boolean;
  F9E: Boolean;
  Pad7: array[0..$A0-$9F-1] of Byte;
  FA0: Integer;
  Pad8: array[0..$A8-$A4-1] of Byte;
  FA8: TL;
  Pad9: array[0..$B4-$AC-1] of Byte;
  FB4: Boolean;
  procedure dep_0047C984(Sender: TObject);
  procedure dep_0047CB7C(Sender: TObject);
  procedure dep_0047D1DC(Sender: TObject);
  procedure dep_0047B500;
  procedure dep_0047D3B8;
  procedure dep_0047DDF0;
  constructor Create(AOwner: TObject);
end;
var
  dep_008FC3A4: ^TNE;
  dep_008FC74C: ^TNE;
  dep_00422354: TLC;
  dep_004309C0: TIcC;
  dep_008FBFF8: ^Integer;
  dep_008FBA60: ^Boolean;
function dep_00408C2C(hInstance: Integer; lpIconName: PChar): Integer; stdcall;
function dep_004082A4(hModule: Integer; lpFilename: PChar; nSize: Integer): Integer; stdcall;
function dep_00408C84(lpszSrc, lpszDst: PChar): LongBool; stdcall;
function dep_00411D98(Str: PChar; Chr: Char): PChar;
function dep_00411DE0(Str: PChar; Chr: Char): PChar;
function dep_0040D6CC(Dest, Source: PChar): PChar;
function dep_004087FC(P: PChar): PChar; stdcall;
function dep_004087AC(P: PChar): PChar; stdcall;
implementation
constructor TP0047B1E4.Create(AOwner: TObject); begin end;
constructor TL.dep_00404544; begin end;
constructor TIc.dep_00438CE4; begin end;
procedure TIc.dep_004390B4(H: Integer); begin end;
procedure TX.dep_0047C984(Sender: TObject); begin end;
procedure TX.dep_0047CB7C(Sender: TObject); begin end;
procedure TX.dep_0047D1DC(Sender: TObject); begin end;
procedure TX.dep_0047B500; begin end;
procedure TX.dep_0047D3B8; begin end;
procedure TX.dep_0047DDF0; begin end;
function dep_00408C2C(hInstance: Integer; lpIconName: PChar): Integer; stdcall; begin Result := 0; end;
function dep_004082A4(hModule: Integer; lpFilename: PChar; nSize: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00408C84(lpszSrc, lpszDst: PChar): LongBool; stdcall; begin Result := False; end;
function dep_00411D98(Str: PChar; Chr: Char): PChar; begin Result := nil; end;
function dep_00411DE0(Str: PChar; Chr: Char): PChar; begin Result := nil; end;
function dep_0040D6CC(Dest, Source: PChar): PChar; begin Result := nil; end;
function dep_004087FC(P: PChar): PChar; stdcall; begin Result := nil; end;
function dep_004087AC(P: PChar): PChar; stdcall; begin Result := nil; end;
constructor TX.Create(AOwner: TObject);
var
  I: TIc;
  P: PChar;
  ModuleName: array[0..255] of Char;
begin
  inherited Create(AOwner);
  if not Assigned(dep_008FC3A4^) then
    dep_008FC3A4^ := dep_0047C984;
  if not Assigned(dep_008FC74C^) then
    dep_008FC74C^ := dep_0047CB7C;
  F34 := 0;
  F90 := dep_00422354.dep_00404544;
  FA8 := dep_00422354.dep_00404544;
  F60 := nil;
  F84 := nil;
  F5C := Integer($FF000018);
  F78 := 500;
  F7C := True;
  F80 := 0;
  F74 := 2500;
  F88 := False;
  F9D := True;
  FB4 := True;
  I := dep_004309C0.dep_00438CE4;
  F98 := I;
  I.dep_004390B4(dep_00408C2C(dep_008FBFF8^, 'MAINICON'));
  F98.F10 := dep_0047D1DC;
  dep_004082A4(dep_008FBFF8^, ModuleName, SizeOf(ModuleName));
  dep_00408C84(ModuleName, ModuleName);
  P := dep_00411D98(ModuleName, #92);
  if P <> nil then dep_0040D6CC(ModuleName, P + 1);
  P := dep_00411DE0(ModuleName, '.');
  if P <> nil then P^ := #0;
  dep_004087AC(dep_004087FC(ModuleName));
  F8C := ModuleName;
  if not dep_008FBA60^ then dep_0047B500;
  F59 := True;
  F5A := True;
  F5B := True;
  F9E := True;
  FA0 := 0;
  dep_0047D3B8;
  dep_0047DDF0;
  if False then P := @P;
end;
end.
