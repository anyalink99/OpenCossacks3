unit GB00622FC0;
interface
type
TV00622FC0 = class;
TW00622FC0_1 = class;
TV00622FC0 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Single;
  F54: Single;
  F58: Boolean;
  F59: Boolean;
  F5A: Boolean;
  Pad1: array[0..0] of Byte;
  F5C: Integer;
  Pad2: array[0..7] of Byte;
  F68: AnsiString;
  F6C: AnsiString;
  F70: Single;
  F74: Single;
  F78: Boolean;
  procedure dep_00620310(P0: TObject);
  procedure sub_00622FC0(A: TW00622FC0_1; B: Integer);
end;
TW00622FC0_1 = class(TObject)
  function dep_0042A020: Integer;
  function dep_00429E48: Single;
  function dep_0042955C: Boolean;
  procedure dep_004294D4(var P0; P1: Integer);
  function dep_0042AD70: AnsiString;
end;
implementation
procedure TV00622FC0.dep_00620310(P0: TObject);
begin end;
function TW00622FC0_1.dep_0042A020: Integer;
begin Result := 0; end;
function TW00622FC0_1.dep_00429E48: Single;
begin Result := 0; end;
function TW00622FC0_1.dep_0042955C: Boolean;
begin Result := False; end;
procedure TW00622FC0_1.dep_004294D4(var P0; P1: Integer);
begin end;
function TW00622FC0_1.dep_0042AD70: AnsiString;
begin Result := ''; end;
procedure TV00622FC0.sub_00622FC0(A: TW00622FC0_1; B: Integer);
var L0: Integer;
begin
  dep_00620310(A);
  L0 := A.dep_0042A020;
  F50 := A.dep_00429E48;
  F54 := A.dep_00429E48;
  F58 := A.dep_0042955C;
  F59 := A.dep_0042955C;
  F5A := A.dep_0042955C;
  A.dep_004294D4(F5C, 12);
  F68 := A.dep_0042AD70;
  F6C := A.dep_0042AD70;
  F70 := A.dep_00429E48;
  F74 := A.dep_00429E48;
  if L0 <= 0 then Exit;
  F78 := A.dep_0042955C;
end;
end.
