unit GB005B4EF0;
interface
type
TW005B4EF0_0 = class;
TV005B4EF0 = class;
TW005B4EF0_0 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  procedure dep_00896E90(const P0: AnsiString; P1: Byte);
end;
TV005B4EF0 = class(TObject)
  F4: AnsiString;
  F8: AnsiString;
  FC: Integer;
  F10: AnsiString;
  F14: Byte;
  Pad0: array[0..6] of Byte;
  F1C: Integer;
  F20: Integer;
  procedure sub_005B4EF0(A: TW005B4EF0_0);
end;
implementation
procedure TW005B4EF0_0.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TW005B4EF0_0.dep_008970B0(const P0: AnsiString; P1: Integer);
begin end;
procedure TW005B4EF0_0.dep_00896E90(const P0: AnsiString; P1: Byte);
begin end;
procedure TV005B4EF0.sub_005B4EF0(A: TW005B4EF0_0);
begin
  if A = nil then Exit;
  A.dep_008971C4('Name', F4);
  A.dep_008971C4('MapFile', F8);
  A.dep_008970B0('MaxPlayers', FC);
  A.dep_008970B0('ProtocolVer', F20);
  A.dep_008971C4('Host', F10);
  A.dep_008970B0('ID', F1C);
  A.dep_00896E90('Secured', F14);
end;
end.
