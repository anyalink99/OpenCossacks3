unit GB008C8154;
interface
type
TW9 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
end;
TW8 = class(TObject)
  F4: TW9;
end;
TW2 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; function V6(I: Integer): TObject; virtual;
end;
TW1 = class(TObject)
  Pad0: array[0..531] of Byte;
  F218: TW2;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual; procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual; procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual; procedure V24; virtual; procedure V25; virtual; procedure V26; virtual; procedure V27; virtual; procedure V28; virtual; procedure V29; virtual; procedure V30; virtual; procedure V31; virtual; procedure V32; virtual; procedure V33; virtual; procedure V34; virtual; procedure V35; virtual; procedure V36; virtual; procedure V37; virtual; procedure V38; virtual; procedure V39; virtual; procedure V40; virtual; procedure V41; virtual; procedure V42; virtual; procedure V43; virtual; procedure V44; virtual; procedure V45; virtual; procedure V46; virtual; procedure V47; virtual; procedure V48; virtual; procedure V49; virtual; function V50: Integer; virtual;
end;
TW3 = class(TObject)
  function dep_0048BB34: AnsiString;
end;
TV008C8154 = class(TObject)
  Pad0: array[0..967] of Byte;
  F3CC: TW1;
  Pad1: array[0..183] of Byte;
  F488: TW3;
  Pad2: array[0..123] of Byte;
  F508: Integer;
  procedure dep_008C3E68(I: Integer);
  procedure sub_008C8154(Sender: TObject);
end;
function dep_0040BD3C(const S: AnsiString): AnsiString;
implementation
function dep_0040BD3C(const S: AnsiString): AnsiString; begin Result := ''; end;
function TW3.dep_0048BB34: AnsiString; begin Result := ''; end;
procedure TV008C8154.dep_008C3E68(I: Integer); begin end;
procedure TW2.V0; begin end;
procedure TW2.V1; begin end;
procedure TW2.V2; begin end;
procedure TW2.V3; begin end;
procedure TW2.V4; begin end;
procedure TW2.V5; begin end;
function TW2.V6(I: Integer): TObject; begin Result := nil; end;
procedure TW1.V0; begin end;
procedure TW1.V1; begin end;
procedure TW1.V2; begin end;
procedure TW1.V3; begin end;
procedure TW1.V4; begin end;
procedure TW1.V5; begin end;
procedure TW1.V6; begin end;
procedure TW1.V7; begin end;
procedure TW1.V8; begin end;
procedure TW1.V9; begin end;
procedure TW1.V10; begin end;
procedure TW1.V11; begin end;
procedure TW1.V12; begin end;
procedure TW1.V13; begin end;
procedure TW1.V14; begin end;
procedure TW1.V15; begin end;
procedure TW1.V16; begin end;
procedure TW1.V17; begin end;
procedure TW1.V18; begin end;
procedure TW1.V19; begin end;
procedure TW1.V20; begin end;
procedure TW1.V21; begin end;
procedure TW1.V22; begin end;
procedure TW1.V23; begin end;
procedure TW1.V24; begin end;
procedure TW1.V25; begin end;
procedure TW1.V26; begin end;
procedure TW1.V27; begin end;
procedure TW1.V28; begin end;
procedure TW1.V29; begin end;
procedure TW1.V30; begin end;
procedure TW1.V31; begin end;
procedure TW1.V32; begin end;
procedure TW1.V33; begin end;
procedure TW1.V34; begin end;
procedure TW1.V35; begin end;
procedure TW1.V36; begin end;
procedure TW1.V37; begin end;
procedure TW1.V38; begin end;
procedure TW1.V39; begin end;
procedure TW1.V40; begin end;
procedure TW1.V41; begin end;
procedure TW1.V42; begin end;
procedure TW1.V43; begin end;
procedure TW1.V44; begin end;
procedure TW1.V45; begin end;
procedure TW1.V46; begin end;
procedure TW1.V47; begin end;
procedure TW1.V48; begin end;
procedure TW1.V49; begin end;
function TW1.V50: Integer; begin Result := 0; end;
procedure TV008C8154.sub_008C8154(Sender: TObject);
var S: AnsiString; Item: TW8; I: Integer;
begin
  S := F488.dep_0048BB34;
  Inc(F508);
  I := F508;
  if (I <= 0) or (I >= F3CC.V50 - 1) then F508 := 0;
  for I := F508 to F3CC.V50 - 1 do begin
    Item := TW8(F3CC.F218.V6(I));
    if Pos(dep_0040BD3C(S), dep_0040BD3C(Item.F4.F8)) > 0 then begin
      F508 := I;
      dep_008C3E68(I);
      Exit;
    end;
  end;
  F508 := F3CC.V50 - 1;
  if Sender <> nil then sub_008C8154(nil);
end;
end.
