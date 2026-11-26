unit GB008EAC18;
interface
type
TA = class(TObject)
  function dep_008E9020: TObject;
end;
TfrmConfig = class(TObject)
  Pad0: array[0..$368-5] of Byte;
  F368: TA;
  Pad1: array[0..$370-$36C-1] of Byte;
  F370: Boolean;
  procedure dep_008EA7C0(P: TObject);
  procedure dep_008EA4C0;
  procedure sub_008EAC18;
end;
function dep_008959F8(P: TObject; const S: AnsiString): TObject;
implementation
function TA.dep_008E9020: TObject; begin Result := nil; end;
function dep_008959F8(P: TObject; const S: AnsiString): TObject; begin Result := nil; end;
procedure TfrmConfig.dep_008EA7C0(P: TObject); begin end;
procedure TfrmConfig.dep_008EA4C0; begin end;
procedure TfrmConfig.sub_008EAC18;
begin
  dep_008EA7C0(dep_008959F8(F368.dep_008E9020, 'SpeedButtonLow'));
  dep_008EA4C0;
  F370 := True;
end;
end.