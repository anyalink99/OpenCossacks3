unit GB0076B7F4;
interface
type
TV0076B7F4 = class;
TW0076B7F4 = class;
TV0076B7F4 = class(TObject) Pad0: array[0..699] of Byte; FX: TW0076B7F4; procedure sub_0076B7F4(B: Pointer); end;
TW0076B7F4 = class(TObject)  procedure dep_00862854(B: Pointer); end;
implementation
procedure TW0076B7F4.dep_00862854(B: Pointer);
begin end;
procedure TV0076B7F4.sub_0076B7F4(B: Pointer);
begin if FX <> nil then FX.dep_00862854(B); end;
end.
