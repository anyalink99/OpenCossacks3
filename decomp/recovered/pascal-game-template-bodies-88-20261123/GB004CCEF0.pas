unit GB004CCEF0;
interface
type
TO1 = class(TObject)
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
  class function V7C: Boolean; virtual;
  class function V80: Boolean; virtual;
  procedure V84; virtual;
  procedure V88; virtual;
  procedure V8C; virtual;
  procedure V90(A, B: Pointer); virtual;
end;
TQ = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TObject;
end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_004C49A8(I: Integer): TO1;
  procedure sub_004CCEF0(A: TQ; B: Pointer);
end;
procedure dep_0089DD90(O: TObject; P: TObject);
implementation
procedure TO1.V0; begin end;
procedure TO1.V1; begin end;
procedure TO1.V2; begin end;
procedure TO1.V3; begin end;
procedure TO1.V4; begin end;
procedure TO1.V5; begin end;
procedure TO1.V6; begin end;
procedure TO1.V7; begin end;
procedure TO1.V8; begin end;
procedure TO1.V9; begin end;
procedure TO1.V10; begin end;
procedure TO1.V11; begin end;
procedure TO1.V12; begin end;
procedure TO1.V13; begin end;
procedure TO1.V14; begin end;
procedure TO1.V15; begin end;
procedure TO1.V16; begin end;
procedure TO1.V17; begin end;
procedure TO1.V18; begin end;
procedure TO1.V19; begin end;
procedure TO1.V20; begin end;
procedure TO1.V21; begin end;
procedure TO1.V22; begin end;
procedure TO1.V23; begin end;
procedure TO1.V24; begin end;
procedure TO1.V25; begin end;
procedure TO1.V26; begin end;
procedure TO1.V27; begin end;
procedure TO1.V28; begin end;
procedure TO1.V29; begin end;
procedure TO1.V30; begin end;
class function TO1.V7C: Boolean; begin Result := False; end;
class function TO1.V80: Boolean; begin Result := False; end;
procedure TO1.V84; begin end;
procedure TO1.V88; begin end;
procedure TO1.V8C; begin end;
procedure TO1.V90(A, B: Pointer); begin end;
function TL.dep_004C49A8(I: Integer): TO1; begin Result := nil; end;
procedure dep_0089DD90(O: TObject; P: TObject); begin end;
procedure TL.sub_004CCEF0(A: TQ; B: Pointer);
var
  I: Integer;
  O: TO1;
begin
  for I := 0 to FC - 1 do begin
    O := dep_004C49A8(I);
    if O.V7C then
      O.V90(A, B)
    else if O.V80 and (A <> nil) then
      dep_0089DD90(A.F24, dep_004C49A8(I));
  end;
end;
end.
