//keep ["TC007C3160"]
unit GB006CD560;
{$G+}
interface
uses GC006CD560;
type
TC007C3160 = class(TObject) end;
TW1 = class(TObject)
  procedure dep_007CA310(P: TObject);
end;
TW2 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual;
  procedure V14(B: Boolean); virtual;
end;
TV006CD560 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Integer;
  F2C: Boolean;
  F2D: Boolean;
  F2E: Boolean;
  F2F: Boolean;
  Pad1: array[0..$54-$30-1] of Byte;
  F54: Pointer;
  F58: Pointer;
  F5C: Boolean;
  F5D: Boolean;
  F5E: Boolean;
  F5F: Boolean;
  F60: Pointer;
  F64: TW1;
  function dep_006CD6BC: Integer;
  function dep_006D2B5C: Integer;
  function dep_004CC5C8: TW2;
  procedure sub_006CD560;
end;
implementation
procedure TW1.dep_007CA310(P: TObject); begin end;
procedure TW2.V0; begin end; procedure TW2.V1; begin end; procedure TW2.V2; begin end; procedure TW2.V3; begin end;
procedure TW2.V4; begin end; procedure TW2.V5; begin end; procedure TW2.V6; begin end; procedure TW2.V7; begin end;
procedure TW2.V8; begin end; procedure TW2.V9; begin end; procedure TW2.V10; begin end; procedure TW2.V11; begin end;
procedure TW2.V12; begin end; procedure TW2.V13; begin end; procedure TW2.V14(B: Boolean); begin end;
function TV006CD560.dep_006CD6BC: Integer; begin Result := 0; end;
function TV006CD560.dep_006D2B5C: Integer; begin Result := 0; end;
function TV006CD560.dep_004CC5C8: TW2; begin Result := nil; end;
procedure TV006CD560.sub_006CD560;
var Old: Integer; T: TW1;
begin
  Old := F28;
  F28 := dep_006CD6BC;
  if (dep_006D2B5C > 1) and F2D then begin
    if F2E then F2F := not F2F;
    if F2F and (F28 = 0) then F28 := dep_006D2B5C - 1
    else if not F2F and (dep_006D2B5C - 1 = F28) then F28 := 0;
  end;
  if Old <> F28 then begin
    if F64 <> nil then T := F64
    else if (dep_004CC5C8 <> nil) and (TObject(dep_004CC5C8) is TC007C3160) then T := TW1(dep_004CC5C8);
    if T <> nil then begin
      if F60 <> nil then T.dep_007CA310(TObject(F60));
      if (F28 = 0) and (F54 <> nil) then T.dep_007CA310(TObject(F54))
      else if (dep_006D2B5C - 1 = F28) and (F58 <> nil) then T.dep_007CA310(TObject(F58));
    end;
    if dep_006D2B5C - 1 = F28 then begin
      if F5C then F2C := False;
      if F5F then dep_004CC5C8.V14(False);
      if dep_008FA508 <> nil then begin
        if F5D then dep_008FA508.dep_00710238.dep_00828728(Self);
        if F5E then dep_008FA508.dep_00710238.dep_00828728(dep_004CC5C8);
      end;
    end;
  end;
end;
end.
