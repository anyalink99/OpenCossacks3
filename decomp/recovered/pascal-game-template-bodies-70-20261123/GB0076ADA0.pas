unit GB0076ADA0;
interface
type
TV0076ADA0 = class;
TW0 = class(TObject)
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  function dep_00895430(const Name: AnsiString): TW0;
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
end;
TW3 = class(TObject)
  Pad0: array[0..$16F] of Byte;
  F174: AnsiString;
end;
TW1 = class(TObject)
  F4: TW3;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V8(N: TW0); virtual;
end;
TW2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TW1;
end;
TV0076ADA0 = class(TObject)
  Pad0: array[0..$27B] of Byte;
  F280: TW2;
  Pad1: array[0..7] of Byte;
  F28C: Boolean;
  procedure dep_005A9708(A: TW0);
  procedure sub_0076ADA0(A: TW0);
end;
implementation
procedure TW0.dep_00896E90(const P0: AnsiString; P1: Boolean);
begin end;
function TW0.dep_00895430(const Name: AnsiString): TW0;
begin Result := nil; end;
procedure TW0.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TW1.V0;
begin end;
procedure TW1.V1;
begin end;
procedure TW1.V8(N: TW0);
begin end;
function TW2.dep_0089DF30(I: Integer): TW1;
begin Result := nil; end;
procedure TV0076ADA0.dep_005A9708(A: TW0);
begin end;
procedure TV0076ADA0.sub_0076ADA0(A: TW0);
var I: Integer; Item: TW1; N: TW0;
begin
  dep_005A9708(A);
  A.dep_00896E90('FullScreen', F28C);
  A := A.dep_00895430('progress');
  for I := 0 to F280.FC - 1 do begin
    Item := F280.dep_0089DF30(I);
    N := A.dep_00895430('*');
    if TObject(Item.F4) = Self then N.dep_008971C4('name', 'self')
    else N.dep_008971C4('name', Item.F4.F174);
    N.dep_008971C4('class', Item.ClassName);
    Item.V8(N);
  end;
end;
end.
