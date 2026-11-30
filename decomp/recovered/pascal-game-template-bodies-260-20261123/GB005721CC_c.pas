unit GB005721CC_c;
//SYM TX.sub_005721CC
interface
type
PCP = ^Integer;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Pointer;
  Pad1: array[0..7] of Byte;
  F1C: Integer;
  F20: Pointer;
  Pad2: array[0..3] of Byte;
  F28: array[0..1] of Integer;
  Pad3: array[0..$32A-$30-1] of Byte;
  F32A: Boolean;
  procedure dep_00572250;
  procedure sub_005721CC;
end;
function dep_005707AC: Boolean;
procedure dep_00412B18(var Obj);
procedure dep_00402EAC(P: Pointer);
implementation
uses GC005721CCc;
function dep_005707AC: Boolean; begin Result := False; end;
procedure dep_00412B18(var Obj); begin end;
procedure dep_00402EAC(P: Pointer); begin end;
procedure TX.dep_00572250; begin end;
procedure TX.sub_005721CC;
var P: Pointer;
begin
  dep_00572250;
  if F10 <> nil then begin
    if dep_005707AC then
      dep_009037BC(@F28);
    if F32A then
      dep_00412B18(F10)
    else
      F10 := nil;
  end;
  P := F20;
  if P <> nil then begin
    dep_00402EAC(P);
    F20 := nil;
    F1C := 0;
  end;
  F32A := False;
end;
end.
