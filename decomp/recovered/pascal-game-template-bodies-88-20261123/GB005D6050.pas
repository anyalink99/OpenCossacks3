unit GB005D6050;
interface
type
TQ = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TT = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Single;
end;
TOb = class(TObject)
  procedure dep_005D4604(C: TObject; R: TOb; S1, S2, S3: Single; B: Byte);
  procedure dep_005D41A4(C: TObject; B: Byte; S: Single);
end;
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: TObject;
  Pad1: array[0..3] of Byte;
  F14: TT;
  function dep_005D618C(I: Integer): TOb;
  procedure sub_005D6050(P1: Byte; A1: Single);
end;
function dep_007EB6F0(T: TT): TQ;
implementation
function dep_007EB6F0(T: TT): TQ; begin Result := nil; end;
procedure TOb.dep_005D4604(C: TObject; R: TOb; S1, S2, S3: Single; B: Byte); begin end;
procedure TOb.dep_005D41A4(C: TObject; B: Byte; S: Single); begin end;
function TX.dep_005D618C(I: Integer): TOb; begin Result := nil; end;
procedure TX.sub_005D6050(P1: Byte; A1: Single);
var
  O, R: TOb;
begin
  O := dep_005D618C(F8);
  if (O <> nil) and (FC <> nil) then begin
    if (F14 <> nil) and (dep_007EB6F0(F14) <> nil) then
      R := dep_005D618C(dep_007EB6F0(F14).F10)
    else
      R := nil;
    if R <> nil then
      O.dep_005D4604(FC, R, A1, A1, F14.F28, P1)
    else
      O.dep_005D41A4(FC, P1, A1);
  end;
end;
end.
