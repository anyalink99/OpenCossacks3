unit GB0079B2B8;
//keep ["TC00849A4C","TC00849924"]
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TS8 = class(TObject)
  procedure dep_0084A150(A, B, C: Integer);
end;
TC00849924 = class(TObject)
  constructor dep_00849FCC(A, B: Integer);
end;
TC00849A4C = class(TObject)
  F4: Integer;
  F8: TS8;
  Pad0: array[0..$14-$C-1] of Byte;
  F14: Integer;
  Pad1: array[0..$26-$18-1] of Byte;
  F26: set of TE;
  F27: Byte;
  F28: Byte;
  constructor dep_0084A3E8;
  procedure dep_0084DC04(P: TC00849924);
end;
TP0079B2B8 = class(TObject)
  constructor Create;
end;
TXFormationLogicClassicDefence = class(TP0079B2B8)
  Pad0: array[0..$34-5] of Byte;
  F34: Integer;
  F38: TC00849A4C;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  constructor Create;
end;
implementation
procedure TS8.dep_0084A150(A, B, C: Integer); begin end;
constructor TC00849924.dep_00849FCC(A, B: Integer); begin end;
constructor TC00849A4C.dep_0084A3E8; begin end;
procedure TC00849A4C.dep_0084DC04(P: TC00849924); begin end;
constructor TP0079B2B8.Create; begin end;
constructor TXFormationLogicClassicDefence.Create;
var Q: TC00849A4C;
begin
  inherited Create;
  F34 := 0;
  Q := TC00849A4C.dep_0084A3E8;
  F38 := Q;
  Q.dep_0084DC04(TC00849924.dep_00849FCC(1, 1));
  F38.F8.dep_0084A150(0, 0, 1);
  with F38 do begin
    F26 := [e0];
    F14 := 90;
    F27 := 1;
    F28 := 6;
  end;
  F3C := 0;
  F40 := 0;
  F44 := 0;
end;
end.
