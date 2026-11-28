unit GB00826EB8G;
interface
type
TR96 = record D: array[0..23] of Integer; end;
TP = record
  Pad0: array[0..$90-1] of Byte;
  F90: TR96;
end;
TB = class(TObject)
  Pad0: array[0..$28-$4-1] of Byte;
  F28: Boolean;
end;
TBArr = array[0..1000] of TB;
PBArr = ^TBArr;
TA = class(TObject)
  F4: Integer;
  F8: PBArr;
end;
TIC = class(TObject)
  function dep_004CA480: Pointer;
  procedure dep_007C48B4(var P: TP; V: Single);
end;
TIt = class(TObject)
  F4: Integer;
  F8: TA;
  FC: TIC;
  Pad0: array[0..$60-$10-1] of Byte;
  F60: Single;
end;
TIArr = array[0..1000] of TIt;
PIArr = ^TIArr;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
T17C = class(TObject)
  procedure dep_0055B948;
  procedure dep_0055B954(var P: TP);
  procedure dep_0055B988(var P: TP);
end;
T8 = class(TObject)
  Pad0: array[0..$17C-$4-1] of Byte;
  F17C: T17C;
  procedure dep_00566078(var P: TP; N: Integer);
  procedure dep_00566E78(var P: TP);
end;
TFC = class(TObject)
  procedure dep_004F00DC(var P: TP);
  procedure dep_004F025C(var P: TP);
end;
TQ0 = class(TObject)
  F4: TL;
end;
TQ = class(TQ0)
  F8: T8;
  FC: TFC;
end;
TX = class(TObject)
  procedure sub_00826EB8(var P: TP; Q: TQ0);
end;
function dep_004A7E38(A: Pointer; const L: TR96): Byte;
implementation
function TIC.dep_004CA480: Pointer; begin Result := nil; end;
procedure TIC.dep_007C48B4(var P: TP; V: Single); begin end;
procedure T17C.dep_0055B948; begin end;
procedure T17C.dep_0055B954(var P: TP); begin end;
procedure T17C.dep_0055B988(var P: TP); begin end;
procedure T8.dep_00566078(var P: TP; N: Integer); begin end;
procedure T8.dep_00566E78(var P: TP); begin end;
procedure TFC.dep_004F00DC(var P: TP); begin end;
procedure TFC.dep_004F025C(var P: TP); begin end;
function dep_004A7E38(A: Pointer; const L: TR96): Byte; begin Result := 0; end;
procedure TX.sub_00826EB8(var P: TP; Q: TQ0);
var L: TR96; I: Integer; X: TIt;
begin
  with TQ(Q) do
  begin
    FC.dep_004F00DC(P);
    F8.F17C.dep_0055B948;
    F8.dep_00566078(P, F4.FC);
    L := P.F90;
    for I := F4.FC - 1 downto 0 do
    begin
      X := Q.F4.F8^[I];
      if X.F8.F8^[0].F28 or (dep_004A7E38(X.FC.dep_004CA480, L) = 1) then
        X.FC.dep_007C48B4(P, X.F60);
    end;
  end;
  with TQ(Q) do
  begin
    F8.F17C.dep_0055B954(P);
    F8.dep_00566E78(P);
    F8.F17C.dep_0055B988(P);
    FC.dep_004F025C(P);
  end;
end;
end.
