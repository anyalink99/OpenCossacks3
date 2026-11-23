unit GB008601F0;
interface
type
TV008601F0 = class;
TW008601F0_1 = class;
TW008601F0_2 = class;
TW008601F0_3 = class;
TV008601F0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Byte;
  F11: Byte;
  Pad1: array[0..1] of Byte;
  F14: TW008601F0_3;
  F18: TW008601F0_2;
  procedure sub_008601F0(A: TW008601F0_1);
end;
TW008601F0_1 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; P1: Integer);
  procedure dep_00896E90(const P0: AnsiString; P1: Byte);
  function dep_00895430(const P0: AnsiString): Integer;
end;
TW008601F0_2 = class(TObject)
  procedure dep_0086084C(P0: Integer);
end;
TW008601F0_3 = class(TObject)
  procedure dep_00862CC4(P0: Integer);
end;
implementation
procedure TW008601F0_1.dep_008971C4(const P0: AnsiString; P1: Integer);
begin end;
procedure TW008601F0_1.dep_00896E90(const P0: AnsiString; P1: Byte);
begin end;
function TW008601F0_1.dep_00895430(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TW008601F0_2.dep_0086084C(P0: Integer);
begin end;
procedure TW008601F0_3.dep_00862CC4(P0: Integer);
begin end;
procedure TV008601F0.sub_008601F0(A: TW008601F0_1);
begin
  A.dep_008971C4('TriggerName', F8);
  A.dep_008971C4('TriggerDescription', FC);
  A.dep_00896E90('Enabled', F10);
  A.dep_00896E90('FreeEventOnEnd', F11);
  F18.dep_0086084C(A.dep_00895430('TriggerEvents'));
  F14.dep_00862CC4(A.dep_00895430('StateMachine'));
end;
end.
