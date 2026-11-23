unit GB00616308;
interface
type
TW00616308_0 = class;
TV00616308 = class;
TW00616308_2 = class;
TW00616308_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00616308 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  Pad1: array[0..15] of Byte;
  F28: TW00616308_2;
  procedure dep_00616118(P0: Integer);
  procedure sub_00616308(A: TW00616308_0; B: Integer);
end;
TW00616308_2 = class(TObject)
  procedure dep_006174CC(P0: TObject; P1: Integer);
end;
implementation
function TW00616308_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00616308.dep_00616118(P0: Integer);
begin end;
procedure TW00616308_2.dep_006174CC(P0: TObject; P1: Integer);
begin end;
procedure TV00616308.sub_00616308(A: TW00616308_0; B: Integer);
begin
  if A.dep_0040BE30('StackInd') then begin
dep_00616118(B);
end else begin
if A.dep_0040BE30('ValInt') then begin
F14 := B;
end else begin
F28.dep_006174CC(A, B);
end;
end;
end;
end.
