unit GB007F8CC8;
//keep ["TC007F8A14"]
interface
type
TNotifyEvent = procedure(Sender: TObject) of object;
TC007F8A14 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  F19: Boolean;
  F1A: Boolean;
  F1B: Boolean;
  function dep_004CC5C8: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TC007F8A14;
  Pad1: array[0..$177-$9C-1] of Byte;
  F177: Boolean;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure V38(B: Boolean); virtual;
end;
TM = class(TObject)
  procedure dep_00828728(A: Integer);
end;
TG = class(TObject)
  function dep_00710238: TM;
end;
PG = ^TG;
TS = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TNotifyEvent;
  procedure sub_007F8CC8(P: TX);
end;
var dep_008FC414: PG;
implementation
function TC007F8A14.dep_004CC5C8: Integer; begin Result := 0; end;
procedure TX.v0; begin end;
procedure TX.v1; begin end;
procedure TX.v2; begin end;
procedure TX.v3; begin end;
procedure TX.v4; begin end;
procedure TX.v5; begin end;
procedure TX.v6; begin end;
procedure TX.v7; begin end;
procedure TX.v8; begin end;
procedure TX.v9; begin end;
procedure TX.v10; begin end;
procedure TX.v11; begin end;
procedure TX.v12; begin end;
procedure TX.v13; begin end;

procedure TX.V38(B: Boolean); begin end;
procedure TM.dep_00828728(A: Integer); begin end;
function TG.dep_00710238: TM; begin Result := nil; end;
procedure TS.sub_007F8CC8(P: TX);
var X: TX; D: TObject;
begin
  P := P; P := P; P := P; P := P;
  X := P;
  X := X; X := X;
  D := X.F98;
  if (D <> nil) and (D is TC007F8A14) then begin
    if Assigned(F48) then F48(P);
    if X.F98.F19 then X.V38(False);
    if X.F98.F1A then X.F177 := False;
    if P.F98.F18 then P.F98.Free
    else begin
      X := P;
      if X.F98.F1B and (dep_008FC414^ <> nil) then
        dep_008FC414^.dep_00710238.dep_00828728(X.F98.dep_004CC5C8);
    end;
  end;
end;
end.
