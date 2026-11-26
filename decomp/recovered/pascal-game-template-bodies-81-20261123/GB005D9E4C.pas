unit GB005D9E4C;
interface
type
TB = class(TObject) public
  FPad: array[0..$2F] of Byte; F34: TObject;
end;
TE = class(TObject)
  procedure dep_0089DD90(V: TObject);
end;
TC = class(TObject) public
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Integer): TE;
end;
TS = class(TObject) public
  FPad: array[0..$B3] of Byte; FB8: Integer; FBC: TB; FC0: TC;
  procedure dep_005D98CC(B: TB);
  procedure sub_005D9E4C(V: TObject; I: Integer);
end;
function dep_00425DDC(O: TObject): Integer;
implementation
procedure TE.dep_0089DD90(V: TObject); begin end;
function TC.dep_0089DF30(I: Integer): TE; begin Result := nil; end;
procedure TS.dep_005D98CC(B: TB); begin end;
function dep_00425DDC(O: TObject): Integer; begin Result := 0; end;
procedure TS.sub_005D9E4C(V: TObject; I: Integer);
var O: TB;
begin
  I := I;
  O := FBC;
  if O <> nil then begin
    if dep_00425DDC(O.F34) <> FC0.FC then dep_005D98CC(FBC);
    if (I >= 0) and (I < FC0.FC) then begin
      FC0.dep_0089DF30(I).dep_0089DD90(V);
      Inc(FB8);
    end;
  end;
end;
end.
