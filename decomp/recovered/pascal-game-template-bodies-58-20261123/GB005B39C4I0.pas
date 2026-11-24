unit GB005B39C4I0;
interface
type
TW005B39C4_0 = class;
TV005B39C4 = class;
TW005B39C4_2 = class;
TW005B39C4_3 = class;
TW005B39C4_5 = class;
TW005B39C4_6 = class;
TW005B39C4_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TV005B39C4 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TW005B39C4_5;
  F10: Integer;
  F14: Byte;
  F15: Byte;
  Pad0: array[0..1] of Byte;
  F18: Integer;
  F1C: Byte;
  F1D: Byte;
  Pad1: array[0..1] of Byte;
  F20: Integer;
  function dep_005B3980: TW005B39C4_0;
  function dep_005B395C: Integer;
  procedure sub_005B39C4(A: TW005B39C4_2);
end;
TW005B39C4_2 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; P1: Integer);
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  procedure dep_00896E90(const P0: AnsiString; P1: Byte);
  function dep_00895430(const P0: AnsiString): TW005B39C4_3;
end;
TW005B39C4_3 = class(TObject)

end;
TW005B39C4_5 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW005B39C4_6;
end;
TW005B39C4_6 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
procedure dep_008CE250(P0: Integer; const P1: AnsiString);
function dep_00895430(P0: TObject; const P1: AnsiString): TW005B39C4_3;
procedure dep_008957BC(P0: TObject; P1: Integer);
implementation
function TV005B39C4.dep_005B3980: TW005B39C4_0;
begin Result := nil; end;
function TV005B39C4.dep_005B395C: Integer;
begin Result := 0; end;
procedure TW005B39C4_2.dep_008971C4(const P0: AnsiString; P1: Integer);
begin end;
procedure TW005B39C4_2.dep_008970B0(const P0: AnsiString; P1: Integer);
begin end;
procedure TW005B39C4_2.dep_00896E90(const P0: AnsiString; P1: Byte);
begin end;
function TW005B39C4_2.dep_00895430(const P0: AnsiString): TW005B39C4_3;
begin Result := nil; end;
function TW005B39C4_5.dep_0089DF30(P0: Integer): TW005B39C4_6;
begin Result := nil; end;
procedure dep_008CE250(P0: Integer; const P1: AnsiString);
begin end;
function dep_00895430(P0: TObject; const P1: AnsiString): TW005B39C4_3;
begin Result := nil; end;
procedure dep_008957BC(P0: TObject; P1: Integer);
begin end;
procedure TV005B39C4.sub_005B39C4(A: TW005B39C4_2);
var S0: TW005B39C4_3; I1: Integer; T0: Integer;
begin
  if Pointer(dep_005B3980) = nil then begin
dep_008CE250(0, 'Master=nil');
end else begin
A.dep_008971C4('GameName', F4);
A.dep_008971C4('MapName', F8);
A.dep_008970B0('MaxPlayers', F10);
A.dep_008970B0('Money', F18);
A.dep_008970B0('Master', dep_005B3980.F10);
A.dep_008970B0('Clients', dep_005B395C);
A.dep_00896E90('Locked', F1C);
A.dep_00896E90('Closed', F1D);
A.dep_008970B0('BattleField', F14);
A.dep_00896E90('FogOfWar', F15);
S0 := A.dep_00895430('ClientsList');
for I1 := 0 to ((FC.FC) - 1) do begin
dep_008957BC(dep_00895430(S0, '*'), FC.dep_0089DF30(I1).F10);
end;
T0 := F20;
if Pointer(T0) = nil then Exit;
A.dep_008970B0('SessionID', T0);
end;
end;
end.
