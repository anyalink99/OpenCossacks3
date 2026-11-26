unit GB004CB748;
interface
type
TV = class(TObject)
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
  procedure V7C(I: Integer; S: TObject); virtual;
  procedure V80(S: TObject; N: Integer); virtual;
  function dep_004C9D90: Integer;
end;
TW = class(TObject)
  procedure dep_004CFEF4;
  procedure dep_004CFEF8;
end;
TS = class(TObject) public
  FPad: array[0..$53] of Byte; F58: TV; F5C: TW;
  function dep_004CB730: Integer;
  procedure sub_004CB748(I: Integer);
end;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V16; begin end;
procedure TV.V17; begin end;
procedure TV.V18; begin end;
procedure TV.V19; begin end;
procedure TV.V20; begin end;
procedure TV.V21; begin end;
procedure TV.V22; begin end;
procedure TV.V23; begin end;
procedure TV.V24; begin end;
procedure TV.V25; begin end;
procedure TV.V26; begin end;
procedure TV.V27; begin end;
procedure TV.V28; begin end;
procedure TV.V29; begin end;
procedure TV.V30; begin end;
procedure TV.V7C(I: Integer; S: TObject); begin end;
procedure TV.V80(S: TObject; N: Integer); begin end;
function TV.dep_004C9D90: Integer; begin Result := 0; end;
procedure TW.dep_004CFEF4; begin end;
procedure TW.dep_004CFEF8; begin end;
function TS.dep_004CB730: Integer; begin Result := 0; end;
procedure TS.sub_004CB748(I: Integer);
var O: TV; N: Integer;
begin
  O := F58;
  if O <> nil then begin
    if I < 0 then I := 0;
    N := O.dep_004C9D90;
    if I >= N then I := N - 1;
    if I <> dep_004CB730 then begin
      if F5C <> nil then F5C.dep_004CFEF4;
      with F58 do begin
        V80(Self, 0);
        V7C(I, Self);
      end;
      if F5C <> nil then F5C.dep_004CFEF8;
    end;
  end;
end;
end.
