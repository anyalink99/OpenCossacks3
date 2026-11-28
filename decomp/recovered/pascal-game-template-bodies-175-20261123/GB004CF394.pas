unit GB004CF394;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TV004CF394 = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TV004CF394;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  function V25(const A, B: TVec4; C, D: PVec4): Boolean; virtual;
  function dep_004CA4D8(const V: TVec4): TVec4;
  function dep_004CA518(const V: TVec4): TVec4;
  function sub_004CF394(const A, B: TVec4; C, D: PVec4): Boolean;
end;
procedure dep_004A229C(var D: TVec4; const S: TVec4);
procedure dep_004A3418(var V: TVec4);
implementation
procedure TV004CF394.V0; begin end;
procedure TV004CF394.V1; begin end;
procedure TV004CF394.V2; begin end;
procedure TV004CF394.V3; begin end;
procedure TV004CF394.V4; begin end;
procedure TV004CF394.V5; begin end;
procedure TV004CF394.V6; begin end;
procedure TV004CF394.V7; begin end;
procedure TV004CF394.V8; begin end;
procedure TV004CF394.V9; begin end;
procedure TV004CF394.V10; begin end;
procedure TV004CF394.V11; begin end;
procedure TV004CF394.V12; begin end;
procedure TV004CF394.V13; begin end;
procedure TV004CF394.V14; begin end;
procedure TV004CF394.V15; begin end;
procedure TV004CF394.V16; begin end;
procedure TV004CF394.V17; begin end;
procedure TV004CF394.V18; begin end;
procedure TV004CF394.V19; begin end;
procedure TV004CF394.V20; begin end;
procedure TV004CF394.V21; begin end;
procedure TV004CF394.V22; begin end;
procedure TV004CF394.V23; begin end;
procedure TV004CF394.V24; begin end;
function TV004CF394.V25(const A, B: TVec4; C, D: PVec4): Boolean; begin Result := False; end;
function TV004CF394.dep_004CA4D8(const V: TVec4): TVec4; begin end;
function TV004CF394.dep_004CA518(const V: TVec4): TVec4; begin end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
procedure dep_004A3418(var V: TVec4); begin end;
function TV004CF394.sub_004CF394(const A, B: TVec4; C, D: PVec4): Boolean;
var P1, P2: TVec4;
begin
  if FA4 <> nil then
  begin
    dep_004A229C(P1, dep_004CA4D8(A));
    dep_004A229C(P1, FA4.dep_004CA518(P1));
    dep_004A229C(P2, dep_004CA4D8(B));
    dep_004A229C(P2, FA4.dep_004CA518(P2));
    dep_004A3418(P2);
    Result := FA4.V25(P1, P2, C, D);
    if Result then
    begin
      if C <> nil then
      begin
        dep_004A229C(C^, FA4.dep_004CA4D8(C^));
        dep_004A229C(C^, dep_004CA518(C^));
      end;
      if D <> nil then
      begin
        dep_004A229C(D^, FA4.dep_004CA4D8(D^));
        dep_004A229C(D^, dep_004CA518(D^));
      end;
    end;
  end
  else
    Result := False;
end;
end.
