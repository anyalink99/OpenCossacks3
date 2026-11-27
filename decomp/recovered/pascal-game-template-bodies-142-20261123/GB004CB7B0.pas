unit GB004CB7B0;
// sym: TL004CB7B0.sub_004CB7B0
// keep: ["TC004C86F8", "TC004C8384", "TC004C6550"]
interface
type
TB = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
  procedure V50; virtual;
  procedure V54; virtual;
  procedure V58; virtual;
  procedure V5C; virtual;
  procedure V60; virtual;
  procedure V64; virtual;
  procedure V68; virtual;
  procedure V6C; virtual;
  procedure V70; virtual;
  procedure V74(O: TObject); virtual;
  procedure V78; virtual;
  procedure V7C; virtual;
  procedure V80(O: TObject; X: Pointer); virtual;
end;
TQ = class(TB)
  Pad0: array[0..$38-5] of Byte;
  F38: TB;
  F3C: TB;
end;
TC004C86F8 = class(TB) end;
TC004C8384 = class(TB) end;
TC004C6550 = class(TB) end;
TL004CB7B0 = class(TB)
  Pad0: array[0..$58-5] of Byte;
  F58: TB;
  procedure dep_0042E7F4(P: TB);
  procedure dep_004CC470(X: Pointer);
  procedure sub_004CB7B0(P: TB);
end;
implementation
procedure TB.V00; begin end; procedure TB.V04; begin end; procedure TB.V08; begin end; procedure TB.V0C; begin end; procedure TB.V10; begin end; procedure TB.V14; begin end; procedure TB.V18; begin end; procedure TB.V1C; begin end; procedure TB.V20; begin end; procedure TB.V24; begin end; procedure TB.V28; begin end; procedure TB.V2C; begin end; procedure TB.V30; begin end; procedure TB.V34; begin end; procedure TB.V38; begin end; procedure TB.V3C; begin end; procedure TB.V40; begin end; procedure TB.V44; begin end; procedure TB.V48; begin end; procedure TB.V4C; begin end; procedure TB.V50; begin end; procedure TB.V54; begin end; procedure TB.V58; begin end; procedure TB.V5C; begin end; procedure TB.V60; begin end; procedure TB.V64; begin end; procedure TB.V68; begin end; procedure TB.V6C; begin end; procedure TB.V70; begin end;
procedure TB.V74(O: TObject); begin end;
procedure TB.V78; begin end; procedure TB.V7C; begin end;
procedure TB.V80(O: TObject; X: Pointer); begin end;
procedure TL004CB7B0.dep_0042E7F4(P: TB); begin end;
procedure TL004CB7B0.dep_004CC470(X: Pointer); begin end;
procedure TL004CB7B0.sub_004CB7B0(P: TB);
var T: TB;
begin
  dep_0042E7F4(P);
  if F58 <> nil then
  begin
    F58.V80(Self, nil);
    F58 := nil;
  end;
  if P = nil then Exit;
  if P is TC004C86F8 then
  begin
    if TObject(Self) is TC004C8384 then TQ(P).F3C.V74(Self)
    else TQ(P).F38.V74(Self);
  end
  else
  begin
    T := F58;
    if (T = nil) or not (T is TB) then
      if P is TC004C6550 then T := P else T := nil;
    if T <> nil then P.V74(Self)
    else
    begin
      F58 := nil;
      dep_004CC470(nil);
    end;
  end;
end;
end.
