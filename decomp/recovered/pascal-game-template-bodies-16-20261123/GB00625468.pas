unit GB00625468;
interface
type
TW00625468_0 = class;
TV00625468 = class;
TW00625468_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00625468 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  F18: Integer;
  procedure dep_0062504C(P0: Integer);
  procedure dep_00625104(P0: Integer);
  procedure dep_00625144(P0: Integer);
  procedure dep_00625188;
  procedure dep_00625080(P0: Integer);
  procedure dep_006250B4(P0: Integer);
  procedure dep_006250E8;
  procedure sub_00625468(A: TW00625468_0; B: Integer);
end;
implementation
function TW00625468_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00625468.dep_0062504C(P0: Integer);
begin end;
procedure TV00625468.dep_00625104(P0: Integer);
begin end;
procedure TV00625468.dep_00625144(P0: Integer);
begin end;
procedure TV00625468.dep_00625188;
begin end;
procedure TV00625468.dep_00625080(P0: Integer);
begin end;
procedure TV00625468.dep_006250B4(P0: Integer);
begin end;
procedure TV00625468.dep_006250E8;
begin end;
procedure TV00625468.sub_00625468(A: TW00625468_0; B: Integer);
begin
  if A.dep_0040BE30('AddObject') then begin
dep_0062504C(B);
end else begin
if A.dep_0040BE30('SetTLFObject') then begin
F14 := B;
end else begin
if A.dep_0040BE30('RemoveAndDestroyObject') then begin
dep_00625104(B);
end else begin
if A.dep_0040BE30('DeleteAndDestroyObject') then begin
dep_00625144(B);
end else begin
if A.dep_0040BE30('CleanObjects') then begin
dep_00625188;
end else begin
if A.dep_0040BE30('RemoveObject') then begin
dep_00625080(B);
end else begin
if A.dep_0040BE30('DeleteObject') then begin
dep_006250B4(B);
end else begin
dep_006250E8;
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
