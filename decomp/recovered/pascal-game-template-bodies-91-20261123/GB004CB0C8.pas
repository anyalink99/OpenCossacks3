unit GB004CB0C8;
//SYM TX.sub_004CB0C8
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TC = class(TObject)
  Pad: array[4..$1B] of Byte; F1C: Single; F20: Single; F24: Single;
  procedure dep_00890B6C(const V: TVec4; A: Single);
  procedure dep_00890B8C;
end;
TE = class(TObject) procedure dep_00890D34(N: Integer; A: Single); end;
TB = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual;
  procedure V5; virtual; procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual;
  procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual;
  procedure V15; virtual; procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual; procedure V24; virtual;
  procedure V25; virtual; procedure V26; virtual; procedure V27; virtual; procedure V28; virtual; procedure V29; virtual;
  procedure V30; virtual; procedure V31; virtual; procedure V32; virtual; procedure V33; virtual; procedure V34; virtual;
  procedure V35; virtual; procedure V36; virtual; procedure V37; virtual; procedure V38; virtual; procedure V39; virtual;
  procedure V40; virtual; procedure V41; virtual; procedure V42; virtual;
end;
TX = class(TB)
  Pad: array[4..$47] of Byte; F48: TC; F4C: TC; Pad2: array[$50..$6F] of Byte; F70: TE; F74: Boolean;
  procedure dep_004CA558(var V: TVec4);
  procedure sub_004CB0C8(A: Single);
end;
function dep_004A64E4(A: Single): Extended;
function dep_004A31C8(A, B, C: Single): Extended;
function dep_004A6838(A: Single): Extended;
function dep_004A6520(A: Single): Extended;
implementation
procedure TC.dep_00890B6C(const V: TVec4; A: Single); begin end;
procedure TC.dep_00890B8C; begin end;
procedure TE.dep_00890D34(N: Integer; A: Single); begin end;
procedure TB.V0; begin end; procedure TB.V1; begin end; procedure TB.V2; begin end; procedure TB.V3; begin end; procedure TB.V4; begin end;
procedure TB.V5; begin end; procedure TB.V6; begin end; procedure TB.V7; begin end; procedure TB.V8; begin end; procedure TB.V9; begin end;
procedure TB.V10; begin end; procedure TB.V11; begin end; procedure TB.V12; begin end; procedure TB.V13; begin end; procedure TB.V14; begin end;
procedure TB.V15; begin end; procedure TB.V16; begin end; procedure TB.V17; begin end; procedure TB.V18; begin end; procedure TB.V19; begin end;
procedure TB.V20; begin end; procedure TB.V21; begin end; procedure TB.V22; begin end; procedure TB.V23; begin end; procedure TB.V24; begin end;
procedure TB.V25; begin end; procedure TB.V26; begin end; procedure TB.V27; begin end; procedure TB.V28; begin end; procedure TB.V29; begin end;
procedure TB.V30; begin end; procedure TB.V31; begin end; procedure TB.V32; begin end; procedure TB.V33; begin end; procedure TB.V34; begin end;
procedure TB.V35; begin end; procedure TB.V36; begin end; procedure TB.V37; begin end; procedure TB.V38; begin end; procedure TB.V39; begin end;
procedure TB.V40; begin end; procedure TB.V41; begin end; procedure TB.V42; begin end;
procedure TX.dep_004CA558(var V: TVec4); begin end;
function dep_004A64E4(A: Single): Extended; begin Result := 0; end;
function dep_004A31C8(A, B, C: Single): Extended; begin Result := 0; end;
function dep_004A6838(A: Single): Extended; begin Result := 0; end;
function dep_004A6520(A: Single): Extended; begin Result := 0; end;
procedure TX.sub_004CB0C8(A: Single);
var L: Single; V: TVec4;
begin
  F74 := True;
  A := -dep_004A64E4(A);
  dep_004CA558(V);
  F4C.dep_00890B6C(V, A);
  F4C.dep_00890B8C;
  F48.dep_00890B6C(V, A);
  F48.dep_00890B8C;
  L := -dep_004A6520(dep_004A6838(dep_004A31C8(F48.F20, F48.F1C, F48.F24)));
  if F48.F1C < 0 then
    if F48.F20 < 0 then L := 180 - L
    else L := -180 - L;
  F70.dep_00890D34(0, L);
  F74 := False;
  V42;
end;
end.
