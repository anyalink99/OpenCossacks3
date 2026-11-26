unit GB0076A5C4;
interface
type
TZ = class(TObject)
  procedure dep_00897D88;
end;
TY = class(TObject)
  function dep_008959F8(const S: AnsiString): TZ;
end;
TP = class(TObject)
  procedure M1(P: TY);
end;
TXProgressBarTypeRandomText = class(TP)
  Pad0: array[0..$14-5] of Byte;
  F14: TZ;
  procedure M1(P: TY);
end;
implementation
procedure TZ.dep_00897D88; begin end;
function TY.dep_008959F8(const S: AnsiString): TZ; begin Result := nil; end;
procedure TP.M1(P: TY); begin end;
procedure TXProgressBarTypeRandomText.M1(P: TY);
begin
  inherited M1(P);
  F14.Free;
  F14 := P.dep_008959F8('setup');
  if F14 <> nil then F14.dep_00897D88;
end;
end.
