unit GB00761510;
interface
type
TN = class(TObject)
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_00896BAC(const Name, D: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; D: Integer): Integer;
end;
TL = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual;
  procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual; procedure V16; virtual; procedure V17; virtual;
  procedure V18; virtual; procedure V19; virtual; procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25; virtual; procedure V26(N: TN); virtual;
end;
TV00761510 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: AnsiString;
  F18: TL;
  F1C: TL;
  F20: TL;
  F24: TL;
  F28: TL;
  F2C: TL;
  F30: TL;
  F34: TL;
  F38: TL;
  procedure dep_007611EC(const S: AnsiString);
  function sub_00761510(N: TN): Boolean;
end;
implementation
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_00896BAC(const Name, D: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_00896A8C(const Name: AnsiString; D: Integer): Integer; begin Result := 0; end;
procedure TL.V0; begin end; procedure TL.V1; begin end; procedure TL.V2; begin end; procedure TL.V3; begin end; procedure TL.V4; begin end; procedure TL.V5; begin end;
procedure TL.V6; begin end; procedure TL.V7; begin end; procedure TL.V8; begin end; procedure TL.V9; begin end; procedure TL.V10; begin end; procedure TL.V11; begin end;
procedure TL.V12; begin end; procedure TL.V13; begin end; procedure TL.V14; begin end; procedure TL.V15; begin end; procedure TL.V16; begin end; procedure TL.V17; begin end;
procedure TL.V18; begin end; procedure TL.V19; begin end; procedure TL.V20; begin end; procedure TL.V21; begin end; procedure TL.V22; begin end; procedure TL.V23; begin end;
procedure TL.V24; begin end; procedure TL.V25; begin end; procedure TL.V26(N: TN); begin end;
procedure TV00761510.dep_007611EC(const S: AnsiString); begin end;
function TV00761510.sub_00761510(N: TN): Boolean;
begin
  Result := False;
  if N.dep_008959F8('source') = nil then F18.V26(N)
  else F18.V26(N.dep_008959F8('source'));
  F1C.V26(N.dep_008959F8('fire'));
  F20.V26(N.dep_008959F8('tracer'));
  F24.V26(N.dep_008959F8('thor'));
  F28.V26(N.dep_008959F8('fountain'));
  F2C.V26(N.dep_008959F8('trail'));
  F30.V26(N.dep_008959F8('atmosphere'));
  F34.V26(N.dep_008959F8('sprite'));
  F38.V26(N.dep_008959F8('animatedsprite'));
  F14 := N.dep_00896BAC('LibManagerName', '');
  FC := N.dep_00896A8C('LibSourceID', 0);
  dep_007611EC(N.dep_00896BAC('LibSourceName', ''));
end;
end.
