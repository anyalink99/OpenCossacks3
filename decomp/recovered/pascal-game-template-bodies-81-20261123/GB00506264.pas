unit GB00506264;
//sym TX.sub_00506264
{$G+}
interface
uses GC00506264;
type
TRec = record A: Integer; end;
PRec = ^TRec;
TG = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TObject;
end;
TQ = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TObject;
end;
TP = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TQ;
  Pad1: array[0..$102-$54-1] of Byte;
  F102: Boolean;
end;
TR = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Integer;
  procedure dep_004FA768(var R: TRec);
  procedure dep_004FA7B0(P: TP);
end;
TB = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TR;
end;
TX = class(TObject)
  F4: Integer;
  F8: TB;
  Pad0: array[0..$14-$C-1] of Byte;
  F14: Integer;
  procedure dep_00506204(I: Integer; P: TP);
  procedure sub_00506264(P: TP);
end;
function dep_004F0BE4(O: TObject): TG;
function dep_004EF158(O: TObject): Integer;
implementation
function dep_004F0BE4(O: TObject): TG; begin Result := nil; end;
function dep_004EF158(O: TObject): Integer; begin Result := 0; end;
procedure TR.dep_004FA768(var R: TRec); begin end;
procedure TR.dep_004FA7B0(P: TP); begin end;
procedure TX.dep_00506204(I: Integer; P: TP); begin end;
procedure TX.sub_00506264(P: TP);
var I: Integer;
begin
  if dep_00901B35 and not P.F102 and (P.F50 <> nil) then
    with F8.F1C do
      if F48 <> Self.F14 then begin
        F48 := Self.F14;
        I := Self.F14;
        if I >= 0 then begin
          with dep_004F0BE4(P.F50.F34) do
            Self.dep_00506204(dep_004EF158(F18), P);
          Self.F8.F1C.dep_004FA768(PRec(P)^);
        end else
          dep_004FA7B0(P);
      end;
end;
end.
