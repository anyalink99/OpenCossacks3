unit GB0058ABC8;
interface
type
TP1 = class(TObject) end;
TF = class(TObject)
  function dep_00872EEC: Word;
  function dep_00872EC8: Word;
  function dep_00872EE0: Word;
end;
TZ = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TObject;
end;
TY = class(TObject)
  function dep_00587600(I: Integer): TZ;
end;
TG = class(TObject)
  procedure dep_0058486C(P: TP1);
end;
TH = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TG;
end;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TF;
  function dep_0058840C: TH;
  function dep_005882C0(I: Integer): TY;
  procedure dep_005882D8(A, B: TObject; S: Single; P: TP1);
  procedure sub_0058ABC8(P1: TP1);
end;
implementation
function TF.dep_00872EEC: Word; begin Result := 0; end;
function TF.dep_00872EC8: Word; begin Result := 0; end;
function TF.dep_00872EE0: Word; begin Result := 0; end;
function TY.dep_00587600(I: Integer): TZ; begin Result := nil; end;
procedure TG.dep_0058486C(P: TP1); begin end;
function TX.dep_0058840C: TH; begin Result := nil; end;
function TX.dep_005882C0(I: Integer): TY; begin Result := nil; end;
procedure TX.dep_005882D8(A, B: TObject; S: Single; P: TP1); begin end;
procedure dep_004A21E8(P: TP1; A, B, C, D: Single); begin end;
procedure TX.sub_0058ABC8(P1: TP1);
var V: TF;
begin
  P1 := P1;
  if dep_0058840C <> nil then dep_0058840C.FC.dep_0058486C(P1)
  else begin
    V := F34;
    if V <> nil then
      dep_005882D8(dep_005882C0(V.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0).FC,
        dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0 + 1).FC,
        F34.dep_00872EEC / 60, P1)
    else dep_004A21E8(P1, 140/255, 160/255, 180/255, 3/255);
  end;
end;
end.
