unit GB00619454;
interface
type
TW00619454_0 = class;
TV00619454 = class;
TW00619454_2 = class;
TW00619454_0 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
end;
TV00619454 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: TW00619454_2;
  F10: Integer;
  F14: Integer;
  F18: Single;
  F1C: Boolean;
  F1D: Boolean;
  function dep_00618C64: AnsiString;
  function sub_00619454(A: TW00619454_0): Boolean;
end;
TW00619454_2 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: AnsiString;
end;
implementation
procedure TW00619454_0.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TW00619454_0.dep_00896E90(const P0: AnsiString; P1: Boolean);
begin end;
procedure TW00619454_0.dep_008970B0(const P0: AnsiString; P1: Integer);
begin end;
function TV00619454.dep_00618C64: AnsiString;
begin Result := ''; end;
function TV00619454.sub_00619454(A: TW00619454_0): Boolean;
begin
  Result := False;
  if A <> nil then begin
    A.dep_008971C4('ClassName', ClassName);
    A.dep_008971C4('Name', F8);
    A.dep_00896E90('Static', F1C);
    if FC <> nil then
      A.dep_008971C4('StateMachine', FC.F20);
    A.dep_008971C4('StateName', dep_00618C64);
    A.dep_008970B0('Interval', F14);
    A.dep_00896E90('Enabled', F1D);
    Result := True;
  end;
end;
end.
