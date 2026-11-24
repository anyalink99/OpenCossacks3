unit GB0062B6C0I0;
interface
type
TW0062B6C0_0 = class;
TV0062B6C0 = class;
TW0062B6C0_2 = class;
TW0062B6C0_3 = class;
TW0062B6C0_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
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
end;
TV0062B6C0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0062B6C0_0;
  function dep_0062B754(P0: Integer): TW0062B6C0_2;
  procedure sub_0062B6C0;
end;
TW0062B6C0_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0062B6C0_3;
end;
TW0062B6C0_3 = class(TObject)

end;
implementation
procedure TW0062B6C0_0.V0;
begin end;
procedure TW0062B6C0_0.V1;
begin end;
procedure TW0062B6C0_0.V2;
begin end;
procedure TW0062B6C0_0.V3;
begin end;
procedure TW0062B6C0_0.V4;
begin end;
procedure TW0062B6C0_0.V5;
begin end;
procedure TW0062B6C0_0.V6;
begin end;
procedure TW0062B6C0_0.V7;
begin end;
procedure TW0062B6C0_0.V8;
begin end;
procedure TW0062B6C0_0.V9;
begin end;
procedure TW0062B6C0_0.V10;
begin end;
procedure TW0062B6C0_0.V11;
begin end;
procedure TW0062B6C0_0.V12;
begin end;
procedure TW0062B6C0_0.V13;
begin end;
procedure TW0062B6C0_0.V14;
begin end;
procedure TW0062B6C0_0.V15;
begin end;
procedure TW0062B6C0_0.V16;
begin end;
procedure TW0062B6C0_0.V17;
begin end;
procedure TW0062B6C0_0.V18;
begin end;
procedure TW0062B6C0_0.V19;
begin end;
function TV0062B6C0.dep_0062B754(P0: Integer): TW0062B6C0_2;
begin Result := nil; end;
procedure TV0062B6C0.sub_0062B6C0;
var I1: Integer;
begin
  for I1 := 0 to ((FC.FC) - 1) do begin
if (dep_0062B754(I1).F8 <> nil) and (dep_0062B754(I1).F8 <> nil) then begin
dep_0062B754(I1).F8.Free;
end;
end;
  FC.V19;
end;
end.
