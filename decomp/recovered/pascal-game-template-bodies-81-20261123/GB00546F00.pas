unit GB00546F00;
interface
type
TW = class(TObject)
  procedure dep_00896E90(const N: AnsiString; B: Boolean);
  procedure dep_008971C4(const N, V: AnsiString);
  procedure dep_0089713C(const N: AnsiString; V: Single);
  function dep_00895430(const N: AnsiString): TW;
end;
TI = class(TObject)
  procedure dep_0054685C(W: TW);
end;
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Boolean;
  F29: Byte;
  Pad1: array[0..1] of Byte;
  F2C: Single;
  function dep_00546B4C: Integer;
  function dep_00546B1C(I: Integer): TI;
  procedure sub_00546F00(A: TW);
end;
var dep_008F6184: array[Byte] of AnsiString;
implementation
procedure TW.dep_00896E90(const N: AnsiString; B: Boolean); begin end;
procedure TW.dep_008971C4(const N, V: AnsiString); begin end;
procedure TW.dep_0089713C(const N: AnsiString; V: Single); begin end;
function TW.dep_00895430(const N: AnsiString): TW; begin Result := nil; end;
procedure TI.dep_0054685C(W: TW); begin end;
function TX.dep_00546B4C: Integer; begin Result := 0; end;
function TX.dep_00546B1C(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_00546F00(A: TW);
var N: TW; I: Integer;
begin
  if A <> nil then begin
    A.dep_00896E90('Enabled', F28);
    A.dep_008971C4('ChildPooled', dep_008F6184[F29]);
    A.dep_0089713C('ChildPoolMax', F2C);
    N := A.dep_00895430('List');
    for I := 0 to dep_00546B4C - 1 do
      dep_00546B1C(I).dep_0054685C(N.dep_00895430('*'));
  end;
end;
end.
