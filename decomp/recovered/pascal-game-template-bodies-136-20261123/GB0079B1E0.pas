unit GB0079B1E0;
interface
type
T4 = class(TObject) Pad: Integer; F8, FC: Integer; end;
T3 = class(TObject) Pad: array[4..$5B] of Byte; F5C: T4; end;
T2 = class(TObject) Pad: array[4..$33] of Byte; F34: T3; end;
T1 = class(TObject) F4: T2; end;
TX = class(TObject)
  F4, F8, FC: Integer;
  F10: T1;
  F14: Byte;
  F15: Boolean;
  F18, F1C, F20, F24, F28, F2C: Single;
  function sub_0079B1E0(V: Single): Single;
end;
function dep_004A6E64(V, A, B: Single): Single;
implementation
function dep_004A6E64(V, A, B: Single): Single; begin Result := 0; end;
function TX.sub_0079B1E0(V: Single): Single;
var A, B: Single; N: Integer;
begin
  if F15 then begin
    A := F18;
    B := F24;
  end else begin
    with F10.F4.F34.F5C do begin
      A := -F8 div 2;
      B := F8 div 2;
    end;
  end;
  Result := dep_004A6E64(V, A, B);
end;
end.
