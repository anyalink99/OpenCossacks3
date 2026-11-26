unit GB007EFCEC;
interface
type
TEv = procedure of object;
TIt = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Integer;
  procedure dep_007ED714(A: Integer);
end;
TA0 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_004C49A8(I: Integer): TIt;
end;
TF14 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TA0;
  Pad1: array[0..35] of Byte;
  FC8: TEv;
  FD0: TEv;
  FD8: TEv;
  Pad2: array[0..39] of Byte;
  F108: TEv;
  procedure dep_007EF8AC(A: Integer);
end;
TP = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TObject;
  F14: TF14;
  procedure dep_007F83B8;
end;
TL = class(TObject)
end;
TV007EFCEC = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TL;
  Pad1: array[0..11] of Byte;
  F40: Integer;
  procedure dep_007EFA50;
  procedure dep_007EFB2C;
  procedure dep_007EFB88;
  procedure dep_007EFC64;
  procedure M(P: TP);
end;
function dep_0089DF38(L: TL; P: TP): Integer;
procedure dep_0089DD90(L: TL; P: TP);
implementation
procedure TIt.dep_007ED714(A: Integer); begin end;
function TA0.dep_004C49A8(I: Integer): TIt; begin Result := nil; end;
procedure TF14.dep_007EF8AC(A: Integer); begin end;
procedure TP.dep_007F83B8; begin end;
function dep_0089DF38(L: TL; P: TP): Integer; begin Result := 0; end;
procedure dep_0089DD90(L: TL; P: TP); begin end;
procedure TV007EFCEC.dep_007EFA50; begin end;
procedure TV007EFCEC.dep_007EFB2C; begin end;
procedure TV007EFCEC.dep_007EFB88; begin end;
procedure TV007EFCEC.dep_007EFC64; begin end;
procedure TV007EFCEC.M(P: TP);
var I: Integer;
begin
  P := P;
  P := P;
  I := I;
  I := I;
  I := I;
  if P <> nil then
    if dep_0089DF38(F30, P) < 0 then
    begin
      dep_0089DD90(F30, P);
      P.F10 := Self;
      P.F14.dep_007EF8AC(F40);
      for I := 0 to P.F14.FA0.FC - 1 do
        P.F14.FA0.dep_004C49A8(I).dep_007ED714(P.F14.FA0.dep_004C49A8(I).F28);
      with P.F14 do
      begin
        F108 := dep_007EFA50;
        FC8 := dep_007EFB2C;
        FD0 := dep_007EFB88;
        FD8 := dep_007EFC64;
      end;
      P.dep_007F83B8;
    end;
end;
end.
