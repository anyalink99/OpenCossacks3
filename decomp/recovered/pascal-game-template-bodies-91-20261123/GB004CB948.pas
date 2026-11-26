unit GB004CB948;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TOX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec4;
  procedure dep_00890B8C;
  function dep_00890BDC: Single;
end;
TV004CB948 = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TOX;
  F4C: TOX;
  Pad1: array[0..$74-$50-1] of Byte;
  F74: Boolean;
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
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
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure VA8; virtual;
  procedure sub_004CB948(Sender: TOX);
end;
var dep_008FBD74: PVec4;
var dep_008FC1B8: PVec4;
var dep_008FC030: Pointer;
function dep_004A2A94(const V1, V2: TVec4): TVec4;
function dep_004A3224(const V: TVec4): Single;
implementation
procedure TOX.dep_00890B8C; begin end;
function TOX.dep_00890BDC: Single; begin Result := 0; end;
procedure TV004CB948.V00; begin end;
procedure TV004CB948.V01; begin end;
procedure TV004CB948.V02; begin end;
procedure TV004CB948.V03; begin end;
procedure TV004CB948.V04; begin end;
procedure TV004CB948.V05; begin end;
procedure TV004CB948.V06; begin end;
procedure TV004CB948.V07; begin end;
procedure TV004CB948.V08; begin end;
procedure TV004CB948.V09; begin end;
procedure TV004CB948.V10; begin end;
procedure TV004CB948.V11; begin end;
procedure TV004CB948.V12; begin end;
procedure TV004CB948.V13; begin end;
procedure TV004CB948.V14; begin end;
procedure TV004CB948.V15; begin end;
procedure TV004CB948.V16; begin end;
procedure TV004CB948.V17; begin end;
procedure TV004CB948.V18; begin end;
procedure TV004CB948.V19; begin end;
procedure TV004CB948.V20; begin end;
procedure TV004CB948.V21; begin end;
procedure TV004CB948.V22; begin end;
procedure TV004CB948.V23; begin end;
procedure TV004CB948.V24; begin end;
procedure TV004CB948.V25; begin end;
procedure TV004CB948.V26; begin end;
procedure TV004CB948.V27; begin end;
procedure TV004CB948.V28; begin end;
procedure TV004CB948.V29; begin end;
procedure TV004CB948.V30; begin end;
procedure TV004CB948.V31; begin end;
procedure TV004CB948.V32; begin end;
procedure TV004CB948.V33; begin end;
procedure TV004CB948.V34; begin end;
procedure TV004CB948.V35; begin end;
procedure TV004CB948.V36; begin end;
procedure TV004CB948.V37; begin end;
procedure TV004CB948.V38; begin end;
procedure TV004CB948.V39; begin end;
procedure TV004CB948.V40; begin end;
procedure TV004CB948.V41; begin end;
procedure TV004CB948.VA8; begin end;
function dep_004A2A94(const V1, V2: TVec4): TVec4; begin end;
function dep_004A3224(const V: TVec4): Single; begin Result := 0; end;
procedure TV004CB948.sub_004CB948(Sender: TOX);
var V: TVec4; P: PVec4;
begin
  if not F74 then
  begin
    F74 := True;
    if Sender = F48 then
    begin
      if F48.dep_00890BDC = 0 then
      begin
        P := dep_008FBD74;
        with F48 do F1C := P^;
      end;
      F48.dep_00890B8C;
      V := dep_004A2A94(F48.F1C, F4C.F1C);
      if dep_004A3224(V) < 1E-5 then
      begin
        V := dep_004A2A94(dep_008FBD74^, F4C.F1C);
        if dep_004A3224(V) < 1E-5 then
          V := dep_004A2A94(dep_008FC1B8^, F4C.F1C);
      end;
      F4C.F1C := dep_004A2A94(V, F48.F1C);
      F4C.dep_00890B8C;
    end
    else if Sender = F4C then
    begin
      if F4C.dep_00890BDC = 0 then
      begin
        P := dep_008FC030;
        with F4C do F1C := P^;
      end;
      F4C.dep_00890B8C;
      V := dep_004A2A94(F48.F1C, F4C.F1C);
      if dep_004A3224(V) < 1E-5 then
      begin
        V := dep_004A2A94(dep_008FBD74^, F4C.F1C);
        if dep_004A3224(V) < 1E-5 then
          V := dep_004A2A94(dep_008FC1B8^, F4C.F1C);
      end;
      F48.F1C := dep_004A2A94(F4C.F1C, V);
      F48.dep_00890B8C;
    end;
    VA8;
    F74 := False;
  end;
end;
end.
