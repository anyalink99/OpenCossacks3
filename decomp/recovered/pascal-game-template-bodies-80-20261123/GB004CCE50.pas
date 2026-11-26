unit GB004CCE50;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TE = class(TObject)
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
  class function V30: Boolean; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35(A: Pointer; B: TObject); virtual;
end;
TO4 = class(TObject)
  function dep_004CA638(V: PVec3): Single;
end;
TB = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TVec3;
  Pad1: array[0..$105-$14-1] of Byte;
  F105: Boolean;
end;
TA = class(TObject)
  procedure dep_004D2958(O: TO4; F: Boolean; V: Single);
end;
TX = class(TObject)
  F4: TO4;
  Pad0: array[0..3] of Byte;
  FC: Integer;
  F10: Integer;
  function dep_004C49A8(I: Integer): TE;
  function sub_004CCE50(A: TA; B: TB): Boolean;
end;
implementation
procedure TE.V0; begin end;
procedure TE.V1; begin end;
procedure TE.V2; begin end;
procedure TE.V3; begin end;
procedure TE.V4; begin end;
procedure TE.V5; begin end;
procedure TE.V6; begin end;
procedure TE.V7; begin end;
procedure TE.V8; begin end;
procedure TE.V9; begin end;
procedure TE.V10; begin end;
procedure TE.V11; begin end;
procedure TE.V12; begin end;
procedure TE.V13; begin end;
procedure TE.V14; begin end;
procedure TE.V15; begin end;
procedure TE.V16; begin end;
procedure TE.V17; begin end;
procedure TE.V18; begin end;
procedure TE.V19; begin end;
procedure TE.V20; begin end;
procedure TE.V21; begin end;
procedure TE.V22; begin end;
procedure TE.V23; begin end;
procedure TE.V24; begin end;
procedure TE.V25; begin end;
procedure TE.V26; begin end;
procedure TE.V27; begin end;
procedure TE.V28; begin end;
procedure TE.V29; begin end;
procedure TE.V31; begin end;
procedure TE.V32; begin end;
procedure TE.V33; begin end;
procedure TE.V34; begin end;
class function TE.V30: Boolean; begin end;
procedure TE.V35(A: Pointer; B: TObject); begin end;
function TO4.dep_004CA638(V: PVec3): Single; begin end;
procedure TA.dep_004D2958(O: TO4; F: Boolean; V: Single); begin end;
function TX.dep_004C49A8(I: Integer): TE; begin end;
function TX.sub_004CCE50(A: TA; B: TB): Boolean;
var I: Integer; E: TE;
begin
  Self := Self; Self := Self; Self := Self;
  if (F10 > 0) and not B.F105 then
  begin
    A.dep_004D2958(F4, True, F4.dep_004CA638(PVec3(Integer(B) + 8)) + 1);
    Result := False;
  end
  else
  begin
    for I := 0 to FC - 1 do
    begin
      E := dep_004C49A8(I);
      if E.V30 then
        E.V35(A, B);
    end;
    Result := True;
  end;
end;
end.
