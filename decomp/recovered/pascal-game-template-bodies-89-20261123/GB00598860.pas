unit GB00598860;
interface
type
TVec = record X, Y, Z: Single; end;
TSA = array[0..0] of Single;
PSA = ^TSA;
T14 = class(TObject)
  function dep_004AFA90(X: Single): TVec;
end;
T10 = class(TObject)
  function dep_00890D28: TVec;
end;
T59 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: T10;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: T14;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: PSA;
  F4C: Integer;
  F50: Single;
  function dep_00598698: Integer;
  function dep_005994B8(I: Integer): T59;
  function sub_00598860(T: Single): TVec;
end;
implementation
function T14.dep_004AFA90(X: Single): TVec; begin end;
function T10.dep_00890D28: TVec; begin end;
function TX.dep_00598698: Integer; begin Result := 0; end;
function TX.dep_005994B8(I: Integer): T59; begin Result := nil; end;
function TX.sub_00598860(T: Single): TVec;
var A, B: Single; I: Integer;
begin
  if F50 <> 0 then
  begin
    I := 0;
    A := 0;
    B := F48^[0];
    while B <= T do
    begin
      A := A + F48^[I];
      Inc(I);
      B := B + F48^[I];
    end;
    Result := F14.dep_004AFA90((I + dep_00598698) + (T - A) / (B - A));
  end
  else
    Result := dep_005994B8(0).F10.dep_00890D28;
end;
end.
