//@TS.sub_0082E5F4
unit GB0082E5F4;
interface
type
TP = class(TObject)
  F4: Integer;
end;
TS = class(TObject)
  function dep_0082E698(K: Integer): Integer;
  procedure dep_0089DD90(P: Pointer);
  function dep_0082E6D8(P: TP): Integer;
  function sub_0082E5F4(P: TP): Integer;
end;
implementation
function TS.dep_0082E698(K: Integer): Integer; begin Result := 0; end;
procedure TS.dep_0089DD90(P: Pointer); begin end;
function TS.dep_0082E6D8(P: TP): Integer; begin Result := 0; end;
function TS.sub_0082E5F4(P: TP): Integer;
var R: Integer;
begin
  if (P <> nil) and (dep_0082E698(P.F4) < 0) then begin
    dep_0089DD90(P);
    R := dep_0082E6D8(P);
  end;
  Result := R;
end;
end.
