unit GB008167C8;
interface
type
TR = record
  F0: ShortInt;
  Pad: array[0..14] of Byte;
end;
TG = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0082ED00(X, Y: Integer): TR;
  function dep_0082EDCC(X, Y: Integer): Single;
end;
TP = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TG;
  function dep_0081348C(X, Y: Integer): Boolean;
  procedure Outer;
end;
function dep_0043A13C(A, B: Integer): Integer;
function dep_0082E10C(const R: TR): ShortInt;
implementation
function TG.dep_0082ED00(X, Y: Integer): TR; begin end;
function TG.dep_0082EDCC(X, Y: Integer): Single; begin Result := 0; end;
function TP.dep_0081348C(X, Y: Integer): Boolean; begin Result := False; end;
function dep_0043A13C(A, B: Integer): Integer; begin Result := 0; end;
function dep_0082E10C(const R: TR): ShortInt; begin Result := 0; end;
procedure TP.Outer;
var SA: Pointer absolute Self;
  function sub_008167C8(X, Y: Integer): Single;
  var G: TG; A, B: Integer;
  begin
    G := FA0;
    A := dep_0043A13C(X, G.F4 - 1);
    B := dep_0043A13C(Y, G.F8 - 1);
    if dep_0081348C(A * 2, (G.F8 - B) * 2) then
      Result := dep_0082E10C(G.dep_0082ED00(A, G.F8 - B)) + G.dep_0082EDCC(X, Y) + 0.5
    else
      Result := G.dep_0082ED00(A, G.F8 - B).F0 + G.dep_0082EDCC(X, Y);
  end;
begin
  sub_008167C8(0, 0);
end;
end.
