unit GB0088C634;
//keep ["TC00422354"]
interface
type
TR = record A: array[0..2] of Single; end;
TC00422354 = class(TObject)
  procedure dep_00424F38(N: Integer);
  procedure dep_00424BA4(P: TObject);
end;
TS = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0088C214(I: Integer): TObject;
  function dep_0088C284: Boolean;
  function dep_0088C2C4: Boolean;
  procedure dep_0088C304;
end;
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TR;
end;
TOb = class(TObject)
  Pad0: array[0..$C4-5] of Byte;
  FC4: TQ;
end;
TL = class(TObject)
  F4, F8: Integer;
  FC: Integer;
  function dep_0089DED4: TOb;
end;
TM = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TL;
end;
TN = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TM;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TN;
  Pad1: array[0..$88-$3C-1] of Byte;
  F88: TS;
  F8C: TC00422354;
  F90: Boolean;
  F91: Boolean;
  Pad2: array[0..$A0-$92-1] of Byte;
  FA0: Boolean;
  Pad3: array[0..$A8-$A1-1] of Byte;
  FA8: TR;
  procedure sub_0088C634;
end;
procedure dep_004A21A0(var A: TR; const B: TR);
implementation
procedure TC00422354.dep_00424F38(N: Integer); begin end;
procedure TC00422354.dep_00424BA4(P: TObject); begin end;
function TS.dep_00425DDC: Integer; begin Result := 0; end;
function TS.dep_0088C214(I: Integer): TObject; begin Result := nil; end;
function TS.dep_0088C284: Boolean; begin Result := False; end;
function TS.dep_0088C2C4: Boolean; begin Result := False; end;
procedure TS.dep_0088C304; begin end;
function TL.dep_0089DED4: TOb; begin Result := nil; end;
procedure dep_004A21A0(var A: TR; const B: TR); begin end;
procedure TX.sub_0088C634;
var N, I: Integer;
begin
  N := F88.dep_00425DDC;
  F8C := TC00422354.Create;
  F8C.dep_00424F38(N);
  for I := 0 to N - 1 do
    F8C.dep_00424BA4(F88.dep_0088C214(I));
  F90 := F88.dep_0088C284;
  F91 := F88.dep_0088C2C4;
  F88.dep_0088C304;
  if FA0 and (F38.F5C.F44.FC > 0) and (F38.F5C.F44.dep_0089DED4 <> nil) then
    dep_004A21A0(FA8, F38.F5C.F44.dep_0089DED4.FC4.F18);
end;
end.
