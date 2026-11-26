unit GB004CE7FC;
interface
type
TV4 = record X, Y, Z, W: Single; end;
PV4 = ^TV4;
TQ = class(TObject)
  function dep_004CA4D8(const A: TV4): TV4;
end;
TR = class(TObject)
  procedure dep_00890CD0(const A: TV4);
end;
TX = class(TObject)
  Pad: array[0..$44-4-1] of Byte;
  F44: TR;
  Pad2: array[0..$58-$48-1] of Byte;
  F58: TQ;
  Pad3: array[0..$B4-$5C-1] of Byte;
  FB4: TX;
  function dep_004CA480: PV4;
  procedure sub_004CE7FC(A: Single);
end;
procedure dep_004A257C(const A, B: TV4; var R: TV4);
procedure dep_004A35F4(var V: TV4; S: Single);
procedure dep_004A2430(var V: TV4; const W: TV4);
implementation
function TQ.dep_004CA4D8(const A: TV4): TV4; begin end;
procedure TR.dep_00890CD0(const A: TV4); begin end;
function TX.dep_004CA480: PV4; begin Result := nil; end;
procedure dep_004A257C(const A, B: TV4; var R: TV4); begin end;
procedure dep_004A35F4(var V: TV4; S: Single); begin end;
procedure dep_004A2430(var V: TV4; const W: TV4); begin end;
procedure TX.sub_004CE7FC(A: Single);
var V: TV4;
begin
  if FB4 <> nil then
  begin
    dep_004A257C(dep_004CA480^, FB4.dep_004CA480^, V);
    dep_004A35F4(V, -(1.0 - A));
    dep_004A2430(V, dep_004CA480^);
    if F58 <> nil then
      V := F58.dep_004CA4D8(V);
    F44.dep_00890CD0(V);
  end;
end;
end.
