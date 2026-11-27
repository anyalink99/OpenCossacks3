unit GB004CF4E8j;
interface
uses GC004CF4E8j;
type
TVec4 = record X, Y, Z, W: Single; end;
TP004CF4E8 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TC00890314 = class(TObject)
  constructor dep_00890888(AOwner: TObject; const V: TVec4; N: Integer);
end;
TC004E6CA4 = class(TObject)
  constructor dep_004E9988(AOwner: TObject);
  procedure dep_004E9A58(const P);
end;
TV004CF4E8 = class(TP004CF4E8)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TC00890314;
  FA8: Single;
  FAC: Single;
  FB0: Single;
  FB4: Single;
  FB8: Single;
  FBC: Boolean;
  FC0: TC004E6CA4;
  FC4: TC004E6CA4;
  FC8: TC004E6CA4;
  FCC: Boolean;
  constructor Create(AOwner: TObject);
end;
function dep_004A21E8(A, B, C, D: Single): TVec4;
implementation
constructor TP004CF4E8.Create(AOwner: TObject); begin end;
constructor TC00890314.dep_00890888(AOwner: TObject; const V: TVec4; N: Integer); begin end;
constructor TC004E6CA4.dep_004E9988(AOwner: TObject); begin end;
procedure TC004E6CA4.dep_004E9A58(const P); begin end;
function dep_004A21E8(A, B, C, D: Single): TVec4; begin end;
constructor TV004CF4E8.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FBC := True;
  FA4 := TC00890314.dep_00890888(Self, dep_004A21E8(0, 0, -1, 0), 1);
  FB0 := 1;
  FB4 := 0;
  FB8 := 0;
  FAC := 180;
  FA8 := 0;
  FCC := False;
  FC0 := TC004E6CA4.dep_004E9988(Self);
  FC4 := TC004E6CA4.dep_004E9988(Self);
  FC4.dep_004E9A58(dep_008F590C);
  FC8 := TC004E6CA4.dep_004E9988(Self);
end;
end.
