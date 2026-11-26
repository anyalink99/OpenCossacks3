unit GB00745A98;
interface
type
TP = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TPR = record Obj: TP; end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_007492C4(I: Integer): Pointer;
end;
TQ = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TL;
end;
TM = class(TObject)
  function dep_00749D14(I: Integer): TQ;
end;
TN = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TM;
end;
TX = class(TObject)
  function dep_007455B0: TN;
  procedure dep_007456E4(var P: TPR; Q: Pointer);
  procedure sub_00745A98(var P: TPR; I: Integer);
end;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_007492C4(I: Integer): Pointer; begin Result := nil; end;
function TM.dep_00749D14(I: Integer): TQ; begin Result := nil; end;
function TX.dep_007455B0: TN; begin Result := nil; end;
procedure TX.dep_007456E4(var P: TPR; Q: Pointer); begin end;
procedure TX.sub_00745A98(var P: TPR; I: Integer);
var O: TQ; Q: Pointer;
begin
  O := dep_007455B0.F1C.dep_00749D14(P.Obj.FC);
  if I < O.F48.dep_00425DDC then
  begin
    Q := O.F48.dep_007492C4(I);
    dep_007456E4(P, Q);
  end;
end;
end.
