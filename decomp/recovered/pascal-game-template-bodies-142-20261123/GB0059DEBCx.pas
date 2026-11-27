unit GB0059DEBCx;
interface
type
TR = class(TObject)
  F4: Pointer;
  F8: Pointer;
end;
TM = class(TObject)
  function dep_007E8A44(K: Integer): TR;
end;
TQ = class(TObject)
  Pad: array[4..$1B] of Byte;
  F1C: Integer;
end;
TF = class(TObject)
  Pad: array[4..$27] of Byte;
  F28: Single;
  Pad2: array[$2C..$13B] of Byte;
  F13C: TM;
  function dep_007EB634: Boolean;
  function dep_007EB6F0: TQ;
end;
TA = class(TObject)
  procedure dep_005806FC(A, B: Pointer; C: Single);
end;
TB = class(TObject)
  procedure dep_00583D7C(A, B: Pointer; C: Single; D: Integer);
end;
TX = class(TObject)
  Pad: array[4..$B7] of Byte;
  FB8: TA;
  FBC: TB;
  Pad2: array[$C0..$F3] of Byte;
  FF4: Integer;
  Pad3: array[$F8..$FF] of Byte;
  F100: TF;
  procedure sub_0059DEBC(P: Integer);
end;
implementation
function TM.dep_007E8A44(K: Integer): TR; begin Result := nil; end;
function TF.dep_007EB634: Boolean; begin Result := False; end;
function TF.dep_007EB6F0: TQ; begin Result := nil; end;
procedure TA.dep_005806FC(A, B: Pointer; C: Single); begin end;
procedure TB.dep_00583D7C(A, B: Pointer; C: Single; D: Integer); begin end;
procedure TX.sub_0059DEBC(P: Integer);
var A, B, X: TR; M: TM; D: Integer;
begin
  D := P; D := P; D := P; D := P; D := P; D := P; D := P; D := P; D := P; D := P; D := P; D := P; 
  if (F100 <> nil) and F100.dep_007EB634 then
  begin
    M := F100.F13C;
    A := M.dep_007E8A44(FF4);
    with F100 do B := F13C.dep_007E8A44(dep_007EB6F0.F1C);
    X := A; X := B; X := A; X := B; X := A; X := B; X := A; X := B; X := A; X := B; X := A; X := B; X := A; X := B; X := A; X := B; X := A; X := B; X := A; X := B; 
    if (A <> nil) and (B <> nil) then
    begin
      FB8.dep_005806FC(A.F4, B.F4, F100.F28);
      FBC.dep_00583D7C(A.F8, B.F8, F100.F28, P);
    end;
  end;
end;
end.
