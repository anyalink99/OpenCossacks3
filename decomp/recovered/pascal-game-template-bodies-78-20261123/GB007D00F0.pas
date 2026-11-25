unit GB007D00F0;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TMatrix = record X, Y, Z, W: TVec4; end;
PMatrix = ^TMatrix;
T144 = class(TObject)
  function dep_004F8010: Integer;
end;
{$A1}
TA0 = class(TObject)
  Pad0: array[0..$EC-$4-1] of Byte;
  FEC: Byte;
  Pad1: array[0..$144-$ED-1] of Byte;
  F144: T144;
  function dep_005530DC(I: Integer): TMatrix;
end;
TB = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TA0;
  Pad1: array[0..$B4-$A4-1] of Byte;
  FB4: Integer;
  FB8: Single;
  FBC: Integer;
  Pad2: array[0..$C8-$C0-1] of Byte;
  FC8: Integer;
  FCC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$A4-$4-1] of Byte;
  FA4: TB;
  function sub_007D00F0(var M: TMatrix): Boolean;
end;
{$A8}
var dep_008FC984: PMatrix;
function dep_004A6E64(X, Lo, Hi: Single): Single;
procedure dep_004A2C34(const A, B: TMatrix; var R: TMatrix; T: Single);
implementation
function T144.dep_004F8010: Integer; begin end;
function TA0.dep_005530DC(I: Integer): TMatrix; begin end;
function dep_004A6E64(X, Lo, Hi: Single): Single; begin end;
procedure dep_004A2C34(const A, B: TMatrix; var R: TMatrix; T: Single); begin end;
function TX.sub_007D00F0(var M: TMatrix): Boolean;
var
  T: Single;
  M1, M2: TMatrix;
  B: TB;
begin
  B := FA4;
  if (B.FA0.FEC = 3) and (B.FA0.F144.dep_004F8010 > 0) then
  begin
    if B.FBC > -1 then
    begin
      T := dep_004A6E64((B.FCC - (B.FBC + B.FB8)) / (B.FCC - B.FC8), 0, 1);
      M1 := B.FA0.dep_005530DC(B.FB4);
      M2 := B.FA0.dep_005530DC(B.FBC);
      dep_004A2C34(M1, M2, M, T);
    end
    else
      M := B.FA0.dep_005530DC(B.FB4);
    Result := True;
  end
  else
  begin
    M := dep_008FC984^;
    Result := False;
  end;
end;
end.
