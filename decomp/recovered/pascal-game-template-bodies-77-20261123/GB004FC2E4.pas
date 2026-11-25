unit GB004FC2E4;
interface
type
TS8 = set of 0..7;
TMat = array[0..15] of Single;
TMatArr = array[0..1000] of TMat;
PMatArr = ^TMatArr;
TG = class(TObject)
  Pad0: array[0..$108-$4-1] of Byte;
  F108: TS8;
end;
TA = record
  Pad0: array[0..$64-1] of Byte;
  F64: TG;
end;
TM = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  procedure dep_004F83CC(var M: TMat; I: Integer; A, B: Integer; C: Single);
end;
TV004FC2E4 = class(TObject)
  Pad0: array[0..$60-$4-1] of Byte;
  F60: TM;
  Pad1: array[0..$A4-$64-1] of Byte;
  FA4: PMatArr;
  procedure dep_004FE168(var A: TA);
  procedure dep_004FD314(var A: TA);
  procedure dep_004FCAB0(var A: TA);
  procedure dep_004FC528(var A: TA);
  procedure sub_004FC2E4(P1, P2, P3, P4: Integer; P5, P6: Single; var R: TA);
end;
function dep_0040BC58(Size: Integer): Pointer;
procedure dep_004A2C34(const A, B: TMat; var R: TMat; F: Single);
var dep_008F5C78: Integer;
implementation
function dep_0040BC58(Size: Integer): Pointer; begin Result := nil; end;
procedure dep_004A2C34(const A, B: TMat; var R: TMat; F: Single); begin end;
procedure TM.dep_004F83CC(var M: TMat; I: Integer; A, B: Integer; C: Single); begin end;
procedure TV004FC2E4.dep_004FE168(var A: TA); begin end;
procedure TV004FC2E4.dep_004FD314(var A: TA); begin end;
procedure TV004FC2E4.dep_004FCAB0(var A: TA); begin end;
procedure TV004FC2E4.dep_004FC528(var A: TA); begin end;
procedure TV004FC2E4.sub_004FC2E4(P1, P2, P3, P4: Integer; P5, P6: Single; var R: TA);
var M1, M2: TMat;
  I: Integer;
begin
  if FA4 = nil then
    FA4 := dep_0040BC58(F60.FC shl 6);
  for I := F60.FC - 1 downto 0 do
  begin
    F60.dep_004F83CC(M1, I, P3, P4, P5);
    F60.dep_004F83CC(M2, I, P1, P2, P5);
    dep_004A2C34(M1, M2, FA4^[I], P6);
  end;
  if 1 in R.F64.F108 then
  begin
    if 0 in R.F64.F108 then
      dep_004FE168(R)
    else
      dep_004FD314(R);
  end
  else if 0 in R.F64.F108 then
    dep_004FCAB0(R)
  else
    dep_004FC528(R);
  Inc(dep_008F5C78);
end;
end.
