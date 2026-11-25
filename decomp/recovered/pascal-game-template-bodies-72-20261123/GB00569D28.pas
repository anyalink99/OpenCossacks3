unit GB00569D28;
interface
type
TV00569D28 = class;
TP = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TV00569D28;
  Pad1: array[0..$F0-$9C-1] of Byte;
  FF0: Integer;
  Pad2: array[0..$124-$F4-1] of Byte;
  F124: Integer;
  F128: Integer;
  F12C: Integer;
end;
TV00569D28 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TP;
  Pad1: array[0..$AC-$A4-1] of Byte;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: Integer;
  FC8: Integer;
  FCC: Integer;
  Pad2: array[0..$128-$D0-1] of Byte;
  F128: Boolean;
  procedure sub_00569D28;
end;
function dep_004A6E54(A, Lo, Hi: Integer): Integer;
implementation
function dep_004A6E54(A, Lo, Hi: Integer): Integer; begin Result := 0; end;
procedure TV00569D28.sub_00569D28;
var N, M, D: Integer;
begin
  with FA0 do
    if F98 = Self then
    begin
      Self.FBC := F124;
      Self.FB4 := FF0;
    end;
  if (FB4 < FB0) and (FBC = -1) and (FB0 <> FAC) then
  begin
    if FC0 < 1 then
    begin
      FBC := FB4;
      FC8 := FB4;
      FCC := FB0;
    end
    else
    begin
      N := FB0 - FAC;
      if N >= FC0 then
        N := FC0;
      if (N < FC4) or (FC4 < 0) then
        M := N
      else
        M := FC4;
      FCC := dep_004A6E54(FB4 + N, FB4, FB0);
      D := FCC - FB4;
      if D < M then
      begin
        if not F128 and (D <= M * 0.5) then
          FBC := FAC
        else
          FBC := FB4 - (M - D);
        FC8 := FBC;
        FCC := M + FBC;
      end
      else
      begin
        FBC := FB4;
        FC8 := FB4;
      end;
    end;
    if FA0.F98 = Self then
    begin
      FA0.F124 := FBC;
      FA0.F128 := FC8;
      FA0.F12C := FCC;
    end;
  end;
end;
end.
