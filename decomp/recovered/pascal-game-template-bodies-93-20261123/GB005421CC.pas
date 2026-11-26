unit GB005421CC;
interface
type
TRec = record
  Pad: array[0..39] of Byte;
end;
PRec = ^TRec;
TArr = array[0..999] of TRec;
PArr = ^TArr;
TP = class(TObject)
  Pad0: array[0..$D0-5] of Byte;
  FD0: Boolean;
  procedure Outer;
end;
implementation
procedure TP.Outer;
var SA: Pointer absolute Self; X, Y, Z, X0: Single; N: Integer; Step: Single;
  procedure dep_00542170(var A, B: Single; const R: TRec);
  begin
    if FD0 then A := B;
  end;
  procedure sub_005421CC(P1, P2: PArr);
  var I: Integer;
  begin
    X := X0;
    dep_00542170(X, Y, P2^[0]);
    dep_00542170(X, Y, P2^[0]);
    for I := 0 to N - 1 do
    begin
      dep_00542170(X, Y, P2^[I]);
      dep_00542170(X, Z, P1^[I]);
      X := X + Step;
    end;
    X := X - Step;
    dep_00542170(X, Z, P1^[N - 1]);
    dep_00542170(X, Z, P1^[N - 1]);
  end;
begin
  X := 0; Y := 0; Z := 0; X0 := 0; N := 0; Step := 0;
  sub_005421CC(nil, nil);
end;
end.
