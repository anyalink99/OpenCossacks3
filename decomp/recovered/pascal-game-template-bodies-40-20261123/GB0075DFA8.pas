unit GB0075DFA8;
interface
type
TW0075DFA8_0 = class;
TV0075DFA8 = class;
TW0075DFA8_2 = class;
TW0075DFA8_0 = class(TObject)

end;
TV0075DFA8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0075DFA8_0;
  FC: TW0075DFA8_2;
  destructor Destroy; override;
end;
TW0075DFA8_2 = class(TObject)

end;
implementation
destructor TV0075DFA8.Destroy;
begin
  F8.Destroy;
  FC.Destroy;
  inherited Destroy;
end;
end.
