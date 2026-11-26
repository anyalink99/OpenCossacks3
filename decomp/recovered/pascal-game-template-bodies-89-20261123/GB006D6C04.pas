unit GB006D6C04;
interface
type
TSL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function GetCount: Integer; virtual;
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
  procedure Delete(I: Integer); virtual;
end;
TL4 = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_004AA714(V: Integer): Integer;
  procedure dep_004AA56C(V: Integer);
  procedure dep_004AA620(V: Integer);
  procedure dep_004A96E8(V: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TL4;
  F48: Integer;
  F4C: TSL;
  F50: Integer;
  F54: TSL;
  procedure sub_006D6C04(const Name: AnsiString; V: Integer);
end;
implementation
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
procedure TSL.V3; begin end;
procedure TSL.V4; begin end;
procedure TSL.V6; begin end;
procedure TSL.V7; begin end;
procedure TSL.V8; begin end;
procedure TSL.V9; begin end;
procedure TSL.V10; begin end;
procedure TSL.V11; begin end;
procedure TSL.V12; begin end;
procedure TSL.V13; begin end;
procedure TSL.V14; begin end;
procedure TSL.V15; begin end;
procedure TSL.V16; begin end;
procedure TSL.V17; begin end;
function TSL.GetCount: Integer; begin Result := 0; end;
procedure TSL.Delete(I: Integer); begin end;
function TL4.dep_004AA714(V: Integer): Integer; begin Result := 0; end;
procedure TL4.dep_004AA56C(V: Integer); begin end;
procedure TL4.dep_004AA620(V: Integer); begin end;
procedure TL4.dep_004A96E8(V: Integer); begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_006D6C04(const Name: AnsiString; V: Integer);
begin
  if dep_0040BE30(Name, 'FilterRaceTagAdd') and (F44.dep_004AA714(V) = -1) then F44.dep_004AA56C(V)
  else if dep_0040BE30(Name, 'FilterRaceTagRemove') then F44.dep_004AA620(V)
  else if dep_0040BE30(Name, 'FilterRaceTagDelete') and (V >= 0) and (V < F44.F8) then F44.dep_004A96E8(V)
  else if dep_0040BE30(Name, 'FilterPlrNameDelete') and (V >= 0) and (V < F4C.GetCount) then F4C.Delete(V)
  else if dep_0040BE30(Name, 'FilterBasNameDelete') and (V >= 0) and (V < F54.GetCount) then F54.Delete(V);
end;
end.