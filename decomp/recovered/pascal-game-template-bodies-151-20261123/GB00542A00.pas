unit GB00542A00;
interface
type
TEv = procedure(Sender: TObject; A: Integer; X: Double; B: Integer; E: Integer) of object;
TX = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FOnEv: TEv;
  property OnEv: TEv read FOnEv;
  procedure sub_00542A00(A, B: Integer; X: Double; E: Integer);
end;
implementation
procedure TX.sub_00542A00(A, B: Integer; X: Double; E: Integer);
begin
  FOnEv(Self, Integer(A * 1), X, B, E);
end;
end.
