unit GB004F85E8;
interface
type
TS = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3: TObject; virtual;
end;
TX = class;
TI = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TX;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure dep_004F84D4(A: TS);
  procedure dep_0089D870(A: TObject);
  function dep_004F8538(I: Integer): TI;
  procedure M(A: TS);
end;
implementation
procedure TS.V0; begin end; procedure TS.V1; begin end; procedure TS.V2; begin end;
function TS.V3: TObject; begin Result := nil; end;
procedure TX.dep_004F84D4(A: TS); begin end;
procedure TX.dep_0089D870(A: TObject); begin end;
function TX.dep_004F8538(I: Integer): TI; begin Result := nil; end;
procedure TX.M(A: TS);
var O: TObject; I: Integer;
begin
  dep_004F84D4(A);
  O := A.V3;
  if O <> nil then dep_0089D870(O);
  for I := 0 to FC - 1 do
    dep_004F8538(I).F60 := Self;
end;
end.
