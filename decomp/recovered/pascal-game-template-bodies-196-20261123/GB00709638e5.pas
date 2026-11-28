unit GB00709638e5;
interface
type
TV0 = class(TObject)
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
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
end;
TV = class(TV0)
  procedure V17; override;
end;
TX = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: AnsiString;
  F94: Integer;
  F98, F9C, FA0, FA4: TV;
  Pad1: array[0..$BC-$A8-1] of Byte;
  FBC, FC0, FC4, FC8, FCC, FD0: AnsiString;
  FD4, FD8, FDC, FE0, FE4, FE8: Integer;
  procedure dep_0070DB38;
  procedure dep_0070EA28(P: TX);
  procedure sub_00709638;
end;
implementation
procedure TV0.V0; begin end;
procedure TV0.V1; begin end;
procedure TV0.V2; begin end;
procedure TV0.V3; begin end;
procedure TV0.V4; begin end;
procedure TV0.V5; begin end;
procedure TV0.V6; begin end;
procedure TV0.V7; begin end;
procedure TV0.V8; begin end;
procedure TV0.V9; begin end;
procedure TV0.V10; begin end;
procedure TV0.V11; begin end;
procedure TV0.V12; begin end;
procedure TV0.V13; begin end;
procedure TV0.V14; begin end;
procedure TV0.V15; begin end;
procedure TV0.V16; begin end;
procedure TV0.V17; begin end;
procedure TV.V17; begin end;
procedure TX.dep_0070DB38; begin end;
procedure TX.dep_0070EA28(P: TX); begin end;
procedure TX.sub_00709638;
var O: TV;
begin
  Self := Self;
  Self := Self;
  Self := Self;
  Self := Self;
  Self := Self;
  O := F98; repeat if O <> nil then O.V17; until True;
  O := FA0; repeat if O <> nil then O.V17; until True;
  O := F9C; repeat if O <> nil then O.V17; until True;
  O := FA4; repeat if O <> nil then O.V17; until True;
  dep_0070DB38;
  FBC := '';
  FC0 := '';
  FC4 := '';
  FC8 := '';
  FCC := '';
  FD0 := '';
  FD4 := 0;
  FD8 := 0;
  FDC := 0;
  FE0 := 0;
  FE4 := 0;
  FE8 := 0;
  F90 := '';
  dep_0070EA28(Self);
end;
end.
