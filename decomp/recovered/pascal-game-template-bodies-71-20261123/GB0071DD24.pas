//sym TV0071DD24.sub_0071DD24
unit GB0071DD24;
interface
type
TQ = class(TObject)
  Pad0: array[0..275] of Byte;
  F118: Single;
  Pad1: array[0..63] of Byte;
  F15C: Boolean;
end;
TP = class(TObject)
  Pad0: array[0..207] of Byte;
  FD4, FD8: Integer;
  Pad1: array[0..11] of Byte;
  FE8: TQ;
end;
TX = class(TObject)
  function dep_007101F8: TP;
end;
TF4 = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..15] of Byte;
  F1C: Integer;
  Pad1: array[0..55] of Byte;
  F58, F5C, F60: Integer;
end;
TV0071DD24 = class(TObject)
  F4: TF4;
  Pad0: array[0..7] of Byte;
  F10: TX;
  Pad1: array[0..11] of Byte;
  F20, F24, F28: Integer;
  F2C: Boolean;
  function dep_0071D89C: TP;
  procedure dep_0071DA24;
  procedure sub_0071DD24;
end;
function dep_00439FEC(X: Extended): Integer;
function dep_0043A01C(X: Extended): Extended;
function dep_00439FBC(X: Extended): Integer;
function dep_0043A02C(B, E: Extended): Extended;
function dep_004A6A5C(S: Single): Integer;
function dep_004A6D18(A, B: Integer): Integer;
implementation
function TX.dep_007101F8: TP; begin Result := nil; end;
function TV0071DD24.dep_0071D89C: TP; begin Result := nil; end;
procedure TV0071DD24.dep_0071DA24; begin end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
function dep_0043A01C(X: Extended): Extended; begin Result := 0; end;
function dep_00439FBC(X: Extended): Integer; begin Result := 0; end;
function dep_0043A02C(B, E: Extended): Extended; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_004A6D18(A, B: Integer): Integer; begin Result := 0; end;
procedure TV0071DD24.sub_0071DD24;
var K: Integer;
begin
  if F10 <> nil then begin
    F2C := dep_0071D89C.FE8.F15C;
    if F2C then begin
      with F4 do begin
        F58 := F1C * 3;
        F5C := 0;
        F60 := F1C * 3 - 1;
      end;
      K := dep_00439FEC(dep_0071D89C.FE8.F118);
      F20 := dep_0071D89C.FD4 + K * 2;
      F24 := dep_0071D89C.FD8 + K * 2;
      F28 := 3;
    end else begin
      with F4 do begin
        F58 := F1C;
        F5C := F1C;
        F60 := F1C * 2 - 1;
      end;
      K := 0;
      F20 := dep_0071D89C.FD4;
      F24 := dep_0071D89C.FD8;
      F28 := 1;
    end;
    with F10.dep_007101F8 do
      K := dep_004A6D18(K * 2 + FD4, K * 2 + FD8);
    K := dep_00439FBC(dep_0043A01C(K));
    F4.F8 := dep_004A6A5C(dep_0043A02C(2, K));
    dep_0071DA24;
  end;
end;
end.
