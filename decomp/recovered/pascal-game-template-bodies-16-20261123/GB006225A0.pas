unit GB006225A0;
interface
type
TW006225A0_0 = class;
TV006225A0 = class;
TW006225A0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006225A0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  F18: Integer;
  procedure dep_00622194(P0: Integer);
  procedure dep_0062224C(P0: Integer);
  procedure dep_0062228C(P0: Integer);
  procedure dep_006222D0;
  procedure dep_006221C8(P0: Integer);
  procedure dep_006221FC(P0: Integer);
  procedure dep_00622230;
  procedure sub_006225A0(A: TW006225A0_0; B: Integer);
end;
implementation
function TW006225A0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006225A0.dep_00622194(P0: Integer);
begin end;
procedure TV006225A0.dep_0062224C(P0: Integer);
begin end;
procedure TV006225A0.dep_0062228C(P0: Integer);
begin end;
procedure TV006225A0.dep_006222D0;
begin end;
procedure TV006225A0.dep_006221C8(P0: Integer);
begin end;
procedure TV006225A0.dep_006221FC(P0: Integer);
begin end;
procedure TV006225A0.dep_00622230;
begin end;
procedure TV006225A0.sub_006225A0(A: TW006225A0_0; B: Integer);
begin
  if A.dep_0040BE30('AddObject') then begin
dep_00622194(B);
end else begin
if A.dep_0040BE30('SetTLFObject') then begin
F14 := B;
end else begin
if A.dep_0040BE30('RemoveAndDestroyObject') then begin
dep_0062224C(B);
end else begin
if A.dep_0040BE30('DeleteAndDestroyObject') then begin
dep_0062228C(B);
end else begin
if A.dep_0040BE30('CleanObjects') then begin
dep_006222D0;
end else begin
if A.dep_0040BE30('RemoveObject') then begin
dep_006221C8(B);
end else begin
if A.dep_0040BE30('DeleteObject') then begin
dep_006221FC(B);
end else begin
dep_00622230;
end;
end;
end;
end;
end;
end;
end;
  F18 := -1;
end;
end.
