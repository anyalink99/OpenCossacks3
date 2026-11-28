unit GB008D22F4;
interface
uses Classes;
type
TN = class(TObject)
  function dep_00896BAC(const S: AnsiString; D: Integer): AnsiString;
end;
TL = class(TObject)
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TW = class(TObject)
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
  function dep_008D1F24(const W: WideString): Boolean;
end;
TX = class(TObject)
  Pad: array[0..$2F-4] of Byte;
  F30: TW;
  F34: TL;
  F38: Integer;
  F3C: Integer;
  F40: TNotifyEvent;
  procedure sub_008D22F4;
end;
implementation
function TN.dep_00896BAC(const S: AnsiString; D: Integer): AnsiString; begin end;
function TL.dep_0089909C: Integer; begin Result := 0; end;
function TL.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TW.V0; begin end; procedure TW.V1; begin end; procedure TW.V2; begin end; procedure TW.V3; begin end;
procedure TW.V4; begin end; procedure TW.V5; begin end; procedure TW.V6; begin end; procedure TW.V7; begin end;
procedure TW.V8; begin end; procedure TW.V9; begin end; procedure TW.V10; begin end; procedure TW.V11; begin end;
procedure TW.V12; begin end; procedure TW.V13; begin end; procedure TW.V14; begin end; procedure TW.V15; begin end;
procedure TW.V16; begin end; procedure TW.V17; begin end; procedure TW.V18; begin end; procedure TW.V19; begin end;
function TW.dep_008D1F24(const W: WideString): Boolean; begin Result := False; end;
procedure TX.sub_008D22F4;
var W: WideString;
begin
  Inc(F38);
  if (F38 < F34.dep_0089909C) and (F38 >= 0) then
  begin
    W := F34.dep_008990A4(F38).dep_00896BAC('FileName', 0);
    if F30.dep_008D1F24(W) then
      F30.V19
    else if Assigned(F40) then
      F40(Self);
  end
  else if Assigned(F40) then
    F40(Self);
end;
end.
