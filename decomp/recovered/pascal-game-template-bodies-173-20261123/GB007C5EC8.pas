unit GB007C5EC8;
interface
type
TQ = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: Integer;
  F38: Integer;
  Pad1: Integer;
  F40: Integer;
  destructor Destroy; override;
end;
TD007D2B88 = class(TQ) constructor dep_007D2B88(A: TObject); end;
TD007D2B88C = class of TD007D2B88;
TP = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad1: array[0..$CC-$A1-1] of Byte;
  FCC: TQ;
  Pad2: array[0..$DC-$D0-1] of Byte;
  FDC: Integer;
  FE0: Integer;
  FE4: Integer;
  procedure sub_007C5EC8(P: TP);
end;
var
  dep_008FA5D8: TQ;
  dep_007D07F0: TD007D2B88C;
implementation
destructor TQ.Destroy; begin end;
constructor TD007D2B88.dep_007D2B88(A: TObject); begin end;
procedure TX.sub_007C5EC8(P: TP);
begin
  if FA0 then begin
    if FCC = dep_008FA5D8 then
      FCC := dep_007D07F0.dep_007D2B88(Self);
    with FCC do begin
      F34 := P.FC;
      F38 := P.F10;
      F40 := P.F14;
    end;
    FDC := P.F18;
    FE0 := P.F1C;
    FE4 := P.F20;
  end else begin
    if FCC <> dep_008FA5D8 then begin
      FCC.Destroy;
      FCC := dep_008FA5D8;
    end;
  end;
end;
end.
