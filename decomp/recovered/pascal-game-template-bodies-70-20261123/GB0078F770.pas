unit GB0078F770;
interface
type
TV0078F770 = class;
TW0078F770_2 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: TV0078F770;
  Pad1: array[0..203] of Byte;
  F178: Single;
end;
TW0078F770_1 = class(TObject)
  function dep_0078E100: Integer;
  function dep_0078DC3C(I: Integer): TW0078F770_2;
end;
TW0078F770_3 = class(TObject)
  Pad0: array[0..415] of Byte;
  F1A4: Single;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(L: TObject); virtual;
end;
TW0078F770_4 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_007C00F0(I: Integer): TW0078F770_3;
end;
TW0078F770_5 = class(TObject)
  procedure dep_0089E038(P: TObject);
  procedure dep_0089DD90(P: TObject);
end;
TW0078F770_7 = class(TObject)
  procedure dep_00789F58(L: TObject);
end;
TW0078F770_6 = class(TObject)
  function dep_0078A374: Integer;
  function dep_0078A03C(I: Integer): TW0078F770_7;
end;
TV0078F770 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0078F770_1;
  Pad1: array[0..19] of Byte;
  F30: TW0078F770_4;
  Pad2: array[0..51] of Byte;
  F68: TW0078F770_6;
  Pad3: array[0..7] of Byte;
  F74: TW0078F770_5;
  F78: TW0078F770_5;
  procedure dep_0078EC30(U: TW0078F770_2);
  procedure sub_0078F770(Other: TV0078F770);
end;
implementation
function TW0078F770_1.dep_0078E100: Integer;
begin Result := 0; end;
function TW0078F770_1.dep_0078DC3C(I: Integer): TW0078F770_2;
begin Result := nil; end;
procedure TW0078F770_3.V0;
begin end;
procedure TW0078F770_3.V1;
begin end;
procedure TW0078F770_3.V2;
begin end;
procedure TW0078F770_3.V3;
begin end;
procedure TW0078F770_3.V4(L: TObject);
begin end;
function TW0078F770_4.dep_00425DDC: Integer;
begin Result := 0; end;
function TW0078F770_4.dep_007C00F0(I: Integer): TW0078F770_3;
begin Result := nil; end;
procedure TW0078F770_5.dep_0089E038(P: TObject);
begin end;
procedure TW0078F770_5.dep_0089DD90(P: TObject);
begin end;
procedure TW0078F770_7.dep_00789F58(L: TObject);
begin end;
function TW0078F770_6.dep_0078A374: Integer;
begin Result := 0; end;
function TW0078F770_6.dep_0078A03C(I: Integer): TW0078F770_7;
begin Result := nil; end;
procedure TV0078F770.dep_0078EC30(U: TW0078F770_2);
begin end;
procedure TV0078F770.sub_0078F770(Other: TV0078F770);
var I: Integer; U: TW0078F770_2;
begin
  if (Other <> nil) and (Other <> Self) then begin
    for I := F18.dep_0078E100 - 1 downto 0 do begin
      U := F18.dep_0078DC3C(I);
      if U <> nil then begin
        if U.F178 > 0 then begin
          F74.dep_0089E038(U);
          Other.F74.dep_0089DD90(U);
        end;
        Other.dep_0078EC30(U);
        U.FA8 := Other;
      end;
    end;
    for I := F30.dep_00425DDC - 1 downto 0 do begin
      if F30.dep_007C00F0(I).F1A4 > 0 then begin
        F78.dep_0089E038(F30.dep_007C00F0(I));
        Other.F78.dep_0089DD90(F30.dep_007C00F0(I));
      end;
      F30.dep_007C00F0(I).V4(Other.F30);
    end;
    for I := F68.dep_0078A374 - 1 downto 0 do
      F68.dep_0078A03C(I).dep_00789F58(Other.F68);
  end;
end;
end.
