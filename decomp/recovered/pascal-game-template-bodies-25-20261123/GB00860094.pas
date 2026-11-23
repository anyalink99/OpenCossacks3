unit GB00860094;
interface
type
TV00860094 = class;
TW00860094_1 = class;
TW00860094_2 = class;
TW00860094_3 = class;
TV00860094 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  FC: AnsiString;
  F10: Byte;
  F11: Byte;
  Pad1: array[0..1] of Byte;
  F14: TW00860094_3;
  F18: TW00860094_2;
  procedure sub_00860094(A: TW00860094_1; B: Integer);
end;
TW00860094_1 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
  function dep_008967B4(const P0: AnsiString; P1: Integer): Integer;
  function dep_008959F8(const P0: AnsiString): Integer;
end;
TW00860094_2 = class(TObject)
  procedure dep_0086066C(P0: Integer);
end;
TW00860094_3 = class(TObject)
  procedure dep_00862988(P0: Integer; P1: Integer);
end;
implementation
function TW00860094_1.dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
begin Result := ''; end;
function TW00860094_1.dep_008967B4(const P0: AnsiString; P1: Integer): Integer;
begin Result := 0; end;
function TW00860094_1.dep_008959F8(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TW00860094_2.dep_0086066C(P0: Integer);
begin end;
procedure TW00860094_3.dep_00862988(P0: Integer; P1: Integer);
begin end;
procedure TV00860094.sub_00860094(A: TW00860094_1; B: Integer);
var T0: Integer;
begin
  F8 := A.dep_00896BAC('TriggerName', 0);
  FC := A.dep_00896BAC('TriggerDescription', 0);
  F10 := A.dep_008967B4('Enabled', 0);
  F11 := A.dep_008967B4('FreeEventOnEnd', 0);
  F18.dep_0086066C(A.dep_008959F8('TriggerEvents'));
  T0 := A.dep_008959F8('StateMachine');
  if T0 = 0 then Exit;
  F14.dep_00862988(T0, 0);
end;
end.
