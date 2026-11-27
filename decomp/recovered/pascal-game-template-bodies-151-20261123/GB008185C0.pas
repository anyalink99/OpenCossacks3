unit GB008185C0;
interface
type
TEv = procedure(Sender: TObject; A: Integer; X: Double; B: Integer; E: Integer) of object;
TX = class(TObject)
  Pad0: array[0..$C0-5] of Byte;
  FOnEv: TEv;
end;
procedure sub_008185C0(Obj: TX; A, B: Integer; X: Double; E: Integer);
implementation
procedure sub_008185C0(Obj: TX; A, B: Integer; X: Double; E: Integer);
begin
  Obj.FOnEv(Obj, Integer(A * 1), X, B, E);
end;
end.
