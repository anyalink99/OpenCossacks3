unit GB00724E48;
interface
type
TCv = class(TObject)
  function dep_00432BBC(X, Y: Integer): Integer;
end;
TB = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  function GetHeight: Integer; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  function GetWidth: Integer; virtual;
  function dep_00437600: TCv;
end;
TQ = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Single;
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TQ;
  function sub_00724E48(B: TB; X, Y: Integer): Integer;
end;
function dep_00439FEC(const X: Extended): Integer;
function dep_004A6B30(V, Lo, Hi: Single): Boolean;
implementation
function TCv.dep_00432BBC(X, Y: Integer): Integer; begin Result := 0; end;
procedure TB.V0; begin end; procedure TB.V1; begin end; procedure TB.V2; begin end; procedure TB.V3; begin end;
procedure TB.V4; begin end; procedure TB.V5; begin end; procedure TB.V6; begin end; procedure TB.V7; begin end;
function TB.GetHeight: Integer; begin Result := 0; end; procedure TB.V9; begin end; procedure TB.V10; begin end;
function TB.GetWidth: Integer; begin Result := 0; end;
function TB.dep_00437600: TCv; begin Result := nil; end;
function dep_00439FEC(const X: Extended): Integer; begin Result := 0; end;
function dep_004A6B30(V, Lo, Hi: Single): Boolean; begin Result := False; end;
function TX.sub_00724E48(B: TB; X, Y: Integer): Integer;
var XI, YI: Integer;
begin
  XI := dep_00439FEC(B.GetWidth div 2 + X / F5C.F30);
  YI := dep_00439FEC(B.GetHeight div 2 + Y / F5C.F30);
  if dep_004A6B30(XI, 0, B.GetWidth - 1) and dep_004A6B30(YI, 0, B.GetHeight - 1) then
    Result := B.dep_00437600.dep_00432BBC(XI, YI)
  else
    Result := $FFFFFF;
end;
end.
