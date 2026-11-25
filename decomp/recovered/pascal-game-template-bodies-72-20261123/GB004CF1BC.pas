unit GB004CF1BC;
interface
type
TS = set of 0..7;
TA = record
  Pad0: array[0..$100] of Byte;
  F101: Boolean;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure dep_004CCEF0(X: TObject; const A: TA);
end;
TW5C = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TObject;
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
  procedure V98(const A: TA; B: Boolean; P: Boolean); virtual;
  procedure V9C(I0, I1: Integer; const A: TA); virtual;
  function dep_004C9D90: Integer;
  function dep_004CC430: TL;
  function dep_004CC288: Integer;
end;
TV004CF1BC = class(TB)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TW5C;
  Pad1: array[0..$A0-$60-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..2] of Byte;
  FA4: TB;
  FA8: TS;
  procedure dep_004CB884;
  procedure sub_004CF1BC(var A: TA; B: Boolean; C: Boolean);
end;
procedure dep_004AFD7C(L: Integer); stdcall;
implementation
procedure TB.V0; begin end;
procedure TB.V1; begin end;
procedure TB.V2; begin end;
procedure TB.V3; begin end;
procedure TB.V4; begin end;
procedure TB.V5; begin end;
procedure TB.V6; begin end;
procedure TB.V7; begin end;
procedure TB.V8; begin end;
procedure TB.V9; begin end;
procedure TB.V10; begin end;
procedure TB.V11; begin end;
procedure TB.V12; begin end;
procedure TB.V13; begin end;
procedure TB.V14; begin end;
procedure TB.V15; begin end;
procedure TB.V16; begin end;
procedure TB.V17; begin end;
procedure TB.V18; begin end;
procedure TB.V19; begin end;
procedure TB.V20; begin end;
procedure TB.V21; begin end;
procedure TB.V22; begin end;
procedure TB.V23; begin end;
procedure TB.V24; begin end;
procedure TB.V25; begin end;
procedure TB.V26; begin end;
procedure TB.V27; begin end;
procedure TB.V28; begin end;
procedure TB.V29; begin end;
procedure TB.V30; begin end;
procedure TB.V31; begin end;
procedure TB.V32; begin end;
procedure TB.V33; begin end;
procedure TB.V34; begin end;
procedure TB.V35; begin end;
procedure TB.V36; begin end;
procedure TB.V37; begin end;
procedure TB.V98(const A: TA; B: Boolean; P: Boolean); begin end;
procedure TB.V9C(I0, I1: Integer; const A: TA); begin end;
function TB.dep_004C9D90: Integer; begin Result := 0; end;
function TB.dep_004CC430: TL; begin Result := nil; end;
function TB.dep_004CC288: Integer; begin Result := 0; end;
procedure TL.dep_004CCEF0(X: TObject; const A: TA); begin end;
procedure TV004CF1BC.dep_004CB884; begin end;
procedure dep_004AFD7C(L: Integer); stdcall; begin end;
procedure TV004CF1BC.sub_004CF1BC(var A: TA; B: Boolean; C: Boolean);
var Has, L: Boolean;
begin
  if FA0 then Exit;
  FA0 := True;
  Has := FA4 <> nil;
  L := Has and (0 in FA8) and (FA4.dep_004CC430.FC > 0);
  if Has and (1 in FA8) then
  begin
    Has := A.F101;
    A.F101 := True;
    if 2 in FA8 then
      dep_004AFD7C(FA4.dep_004CC288);
    FA4.V98(A, B, FA4.dep_004C9D90 > 0);
    A.F101 := Has;
  end;
  if C and (dep_004C9D90 > 0) then
    V9C(0, dep_004C9D90 - 1, A);
  if L then
    FA4.dep_004CC430.dep_004CCEF0(F5C.F50, A);
  FA0 := False;
  dep_004CB884;
end;
end.
