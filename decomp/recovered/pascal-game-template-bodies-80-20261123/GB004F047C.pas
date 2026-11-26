unit GB004F047C;
{$G+}
interface
uses GC004F047C;
type
TP = record
  Pad0: array[0..$64-1] of Byte;
  F64: Pointer;
end;
TT = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Byte;
  function dep_004EB794(var P: TP): Boolean;
end;
TR = class(TObject)
  procedure dep_004BEB0C;
end;
TQ = class(TObject)
  Pad0: array[0..$23-5] of Byte;
  F23: Boolean;
  function dep_004ECBC8(var P: TP; A: TObject): TR;
end;
T18 = class(TObject)
  function dep_004EF158: TQ;
  procedure dep_004EFAFC(var P: TP);
end;
T74 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: T18;
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: T18;
  Pad1: array[0..$6C-$1C-1] of Byte;
  F6C: TT;
  Pad2: Integer;
  F74: T74;
  function sub_004F047C(var P: TP): Boolean;
end;
procedure dep_0088F940(P: Pointer);
implementation
function TT.dep_004EB794(var P: TP): Boolean; begin Result := False; end;
procedure TR.dep_004BEB0C; begin end;
function TQ.dep_004ECBC8(var P: TP; A: TObject): TR; begin Result := nil; end;
function T18.dep_004EF158: TQ; begin Result := nil; end;
procedure T18.dep_004EFAFC(var P: TP); begin end;
procedure dep_0088F940(P: Pointer); begin end;
function TX.sub_004F047C(var P: TP): Boolean;
var T: T74;
begin
  Result := False;
  if F6C <> nil then
    with F6C do
      case F3C of
        1: Result := dep_004EB794(P);
        2: begin Result := dep_004EB794(P); Exit; end;
      end;
  if not Result then begin
    T := F74;
    if (T <> nil) and not dep_00902E05 then
      T.F18.dep_004EF158.dep_004ECBC8(P, F74).dep_004BEB0C;
    F18.dep_004EFAFC(P);
    if not F18.dep_004EF158.F23 then
      dep_0088F940(P.F64);
    if F6C <> nil then
      with F6C do
        case F3C of
          0: Result := dep_004EB794(P);
        end;
  end;
end;
end.
