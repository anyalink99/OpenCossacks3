unit GB00717F94;
//sym TX.sub_00717F94
interface
type
TS = class(TObject)
  procedure dep_005BB744(D: Double);
end;
TT = class(TObject)
  Pad0: array[0..$130-5] of Byte;
  F130: TS;
  F134: TS;
end;
TA = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TT;
end;
TC = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: Int64;
  F68: Int64;
end;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TA;
  Pad1: array[0..$6C-$5C-1] of Byte;
  F6C: TC;
  procedure sub_00717F94;
end;
implementation
procedure TS.dep_005BB744(D: Double); begin end;
procedure TX.sub_00717F94;
var T: TT;
begin
  if (F58 <> nil) and (F58.F34 <> nil) then begin
    T := F58.F34;
    if T.F130 <> nil then T.F130.dep_005BB744(F6C.F68 / 1024);
    if T.F134 <> nil then T.F134.dep_005BB744(F6C.F60 / 1024);
  end;
  F6C.F68 := 0;
  F6C.F60 := 0;
end;
end.
