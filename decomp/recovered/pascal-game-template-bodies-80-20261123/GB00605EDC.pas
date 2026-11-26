//605EDC 162 OSWMovement.sub_00605EDC TX.sub_00605EDC
//keep ["TC004C6550"]
unit GB00605EDC;
interface
type
TV = record X, Y, Z: Single; end;
TQ = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TV;
  Pad1: array[0..$1C-$18-1] of Byte;
  F1C: TV;
  Pad2: array[0..$2C-$28-1] of Byte;
  F2C: Single;
  F30: Single;
  F34: Single;
end;
TOb = class(TObject)
  Pad0: array[0..$30-$4-1] of Byte;
  F30: TQ;
  F34: Boolean;
  procedure dep_0060529C(D: Double);
end;
TCc = class(TObject)
  function dep_0060590C(I: Integer): TOb;
end;
TG = class(TObject)
  procedure dep_00890CD0(V: Pointer);
end;
TP = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: Double;
end;
TC004C6550 = class(TP)
  Pad0: array[0..$44-$10-1] of Byte;
  F44: TG;
  Pad1: array[0..$50-$48-1] of Byte;
  F50: TG;
  procedure dep_004CB1B4(S: Single);
  procedure dep_004CB524(S: Single);
  procedure dep_004CB374(S: Single);
end;
T4 = class(TObject)
  F4: TObject;
end;
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$C-$8-1] of Byte;
  FC: TCc;
  Pad1: array[0..$14-$10-1] of Byte;
  F14: Integer;
  procedure sub_00605EDC(P: TP);
end;
implementation
procedure TOb.dep_0060529C(D: Double); begin end;
function TCc.dep_0060590C(I: Integer): TOb; begin Result := nil; end;
procedure TG.dep_00890CD0(V: Pointer); begin end;
procedure TC004C6550.dep_004CB1B4(S: Single); begin end;
procedure TC004C6550.dep_004CB524(S: Single); begin end;
procedure TC004C6550.dep_004CB374(S: Single); begin end;
procedure TX.sub_00605EDC(P: TP);
var O: TOb; Q: TQ; H: TC004C6550;
begin
  if (F14 >= 0) and FC.dep_0060590C(F14).F34 then
  begin
    O := FC.dep_0060590C(F14);
    O.dep_0060529C(P.F8);
    Q := O.F30;
    if Q <> nil then
    begin
      P := TP(F4.F4);
      if P is TC004C6550 then
      begin
        H := TC004C6550(P);
        H.F44.dep_00890CD0(@Q.FC);
        H.F50.dep_00890CD0(@O.F30.F1C);
        H.dep_004CB1B4(O.F30.F2C);
        H.dep_004CB524(O.F30.F30);
        H.dep_004CB374(O.F30.F34);
      end;
    end;
  end;
end;
end.
