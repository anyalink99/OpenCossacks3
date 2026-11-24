unit GB0062A708X3;
interface
type
TW0062A708_0 = class;
TV0062A708 = class;
TW0062A708_2 = class;
TW0062A708_3 = class;
TW0062A708_4 = class;
TW0062A708_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  function dep_0062B77C: Integer;
  function dep_0062B754(P0: Integer): TW0062A708_4;
end;
TV0062A708 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0062A708_2;
  F10: Byte;
  function dep_0062B5B8: TW0062A708_3;
  procedure dep_004C43E0(P0: TObject);
  procedure sub_0062A708(A: TW0062A708_0);
end;
TW0062A708_2 = class(TObject)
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
TW0062A708_3 = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TW0062A708_4 = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TC006137F8 = class(TW0062A708_0) end;
implementation
function TW0062A708_0.dep_0062B77C: Integer;
begin Result := 0; end;
function TW0062A708_0.dep_0062B754(P0: Integer): TW0062A708_4;
begin Result := nil; end;
function TV0062A708.dep_0062B5B8: TW0062A708_3;
begin Result := nil; end;
procedure TV0062A708.dep_004C43E0(P0: TObject);
begin end;
procedure TW0062A708_2.V0;
begin end;
procedure TW0062A708_2.V1;
begin end;
procedure TW0062A708_2.V2;
begin end;
procedure TW0062A708_2.V3;
begin end;
procedure TW0062A708_2.V4;
begin end;
procedure TW0062A708_2.V5;
begin end;
procedure TW0062A708_2.V6;
begin end;
procedure TW0062A708_2.V7;
begin end;
procedure TW0062A708_2.V8;
begin end;
procedure TW0062A708_2.V9;
begin end;
procedure TW0062A708_2.V10;
begin end;
procedure TW0062A708_2.V11;
begin end;
procedure TW0062A708_2.V12;
begin end;
procedure TW0062A708_2.V13;
begin end;
procedure TW0062A708_2.V14;
begin end;
procedure TW0062A708_2.V15;
begin end;
procedure TW0062A708_2.V16;
begin end;
procedure TW0062A708_2.V17;
begin end;
procedure TW0062A708_2.V18;
begin end;
procedure TW0062A708_2.V19;
begin end;
procedure TV0062A708.sub_0062A708(A: TW0062A708_0);
var L0: Integer; I1: Integer; L2: TW0062A708_3;
begin
  if (A is TC006137F8) then begin
with TW0062A708_0(A) do begin
Self.F10 := F10;
Self.FC.V19;
L0 := dep_0062B77C;
end;
for I1 := 0 to (L0 - 1) do begin
L2 := dep_0062B5B8;
L2.F8 := A.dep_0062B754(I1).F8;
L2.F4 := A.dep_0062B754(I1).F4;
end;
end;
  dep_004C43E0(A);
end;
end.
