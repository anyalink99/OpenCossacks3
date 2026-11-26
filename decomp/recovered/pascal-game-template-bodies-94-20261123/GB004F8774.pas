unit GB004F8774;
interface
type
TR = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; 
  function vC: Integer; virtual; abstract;
  procedure v10; virtual; abstract;
  function v14: AnsiString; virtual; abstract;
end;
TQ = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TObject;
end;
TP = class(TObject)
  procedure M(P: TR); virtual;
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$64-$10-1] of Byte;
  F64: Integer;
  F68: AnsiString;
  F6C: Integer;
  procedure dep_0089D870(V: Integer);
  function dep_004F8944(I: Integer): TQ;
  procedure M(P: TR); override;
end;
implementation
procedure TP.M(P: TR); begin end;
procedure TX.dep_0089D870(V: Integer); begin end;
function TX.dep_004F8944(I: Integer): TQ; begin Result := nil; end;
procedure TX.M(P: TR);
var V, I: Integer;
begin
  inherited M(P);
  V := P.vC;
  if V = 0 then begin
    F68 := P.v14;
    F64 := P.vC;
    F6C := P.vC;
  end else
    dep_0089D870(V);
  for I := 0 to FC - 1 do
    dep_004F8944(I).F60 := Self;
end;
end.
