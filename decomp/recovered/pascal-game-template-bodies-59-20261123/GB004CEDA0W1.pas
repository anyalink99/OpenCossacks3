unit GB004CEDA0W1;
interface
type
TW004CEDA0_0 = class;
TV004CEDA0 = class;
TW004CEDA0_0 = class(TObject)
  Pad0: array[0..115] of Byte;
  F78: Integer;
  F7C: Integer;
  Pad1: array[0..39] of Byte;
  FA8: Byte;
  Pad2: array[0..6] of Byte;
  FB0: Integer;
  FB4: Integer;
  FB8: Boolean;
end;
TV004CEDA0 = class(TObject)
  Pad0: array[0..115] of Byte;
  F78: Integer;
  F7C: Integer;
  Pad1: array[0..47] of Byte;
  FB0: Integer;
  FB4: Integer;
  FB8: Boolean;
  procedure dep_004CEE2C(P0: Byte);
  procedure dep_004CD084(P0: TObject);
  procedure sub_004CEDA0(A: TW004CEDA0_0);
end;
TC004C78AC = class(TW004CEDA0_0) end;
implementation
procedure TV004CEDA0.dep_004CEE2C(P0: Byte);
begin end;
procedure TV004CEDA0.dep_004CD084(P0: TObject);
begin end;
procedure TV004CEDA0.sub_004CEDA0(A: TW004CEDA0_0);
begin
  if (A is TC004C78AC) then begin
with TW004CEDA0_0(A) do begin
dep_004CEE2C(FA8);
Self.FB0 := FB0;
Self.FB4 := FB4;
Self.F78 := F78;
Self.F7C := F7C;
Self.FB8 := FB8;
end;
end;
  dep_004CD084(A);
end;
end.
