//@sub_006C3EE0
unit GB006C3EE0;
interface
type
TC = class(TObject)
  function dep_00865338(B: Integer): Integer;
end;
TR = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: TC;
end;
TA = class(TObject)
  function dep_00706000(A: Integer): TR;
end;
function dep_00705944: TA;
function sub_006C3EE0(A, B: Integer): Integer; stdcall;
implementation
function TC.dep_00865338(B: Integer): Integer; begin Result := 0; end;
function TA.dep_00706000(A: Integer): TR; begin Result := nil; end;
function dep_00705944: TA; begin Result := nil; end;
function sub_006C3EE0(A, B: Integer): Integer; stdcall;
var R: TR; V: Integer;
begin
  R := dep_00705944.dep_00706000(A);
  if R <> nil then V := R.F18.dep_00865338(B);
  Result := V;
end;
end.
