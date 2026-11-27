unit GB004C0710;
interface
type TL1 = class(TObject)
  procedure dep_00424EEC(P: TObject);
end;
TL2 = class(TObject)
  function dep_00424DAC(P: TObject): Integer;
end;
TW = class(TObject)
  Pad: array[0..$30-5] of Byte;
  F30: TL1;
  Pad2: array[0..$3C-$34-1] of Byte;
  F3C: TL2;
  procedure dep_004C0464;
  procedure dep_004C04C8;
end;
TS = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: TW;
end;
TX = class(TObject)
  F4: TW;
  F8: Pointer;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure sub_004C0710;
end;
threadvar TPad: array[0..1] of Integer; TG10: TW;
implementation
procedure TL1.dep_00424EEC(P: TObject); begin end;
function TL2.dep_00424DAC(P: TObject): Integer; begin Result := 0; end;
procedure TW.dep_004C0464; begin end;
procedure TW.dep_004C04C8; begin end;
procedure TX.sub_004C0710;
var SA: Pointer absolute Self; W: TW; V: TW;
begin
  if F8 <> nil then begin
    F4.F30.dep_00424EEC(Self);
    if (TG10 = F4) or ((TG10 <> nil) and (TG10.F3C.dep_00424DAC(F4) >= 0)) then
      V2
    else begin
      W := TG10;
      if W <> nil then W.dep_004C04C8;
      F4.dep_004C0464;
      V := F4;
      try
        V2;
      finally
        V.dep_004C04C8;
        if W <> nil then W.dep_004C0464;
      end;
    end;
    F8 := nil;
    F4 := nil;
  end;
end;
initialization
  TPad[0] := 0;
end.
