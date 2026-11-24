unit GB006216E0;
interface
type
TV006216E0 = class;
TW006216E0_1 = class;
TV006216E0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Boolean;
  procedure dep_004CC5B4(P0: TObject);
  procedure sub_006216E0(A: TW006216E0_1);
end;
TW006216E0_1 = class(TObject)
  procedure dep_0042A020;
  function dep_00429E48: Single;
  function dep_0042955C: Boolean;
end;
implementation
procedure TV006216E0.dep_004CC5B4(P0: TObject);
begin end;
procedure TW006216E0_1.dep_0042A020;
begin end;
function TW006216E0_1.dep_00429E48: Single;
begin Result := 0; end;
function TW006216E0_1.dep_0042955C: Boolean;
begin Result := False; end;
procedure TV006216E0.sub_006216E0(A: TW006216E0_1);
begin
  dep_004CC5B4(A);
  A.dep_0042A020;
  FC := A.dep_00429E48;
  F10 := A.dep_00429E48;
  F14 := A.dep_00429E48;
  F18 := A.dep_0042955C;
end;
end.
