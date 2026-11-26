unit GB00703830;
interface
type
TBig = packed record
  F0: Int64;
  F8: Integer;
  FC: Integer;
  F10: Int64;
  F18: array[0..$99-$18-1] of Char;
  F99: array[0..$1FE0-$99-1] of Char;
  F1FE0: Int64;
  F1FE8: Int64;
  F1FF0: Integer;
  F1FF4: Integer;
  F1FF8: Byte;
  F1FF9: Byte;
  F1FFA: Byte;
  F1FFB: array[0..$2410-$1FFB-1] of Char;
  F2410: array[0..$2514-$2410-1] of Char;
  F2514: Integer;
  F2518: Integer;
  F251C: array[0..259] of Char;
end;
T44 = class(TObject)
  procedure dep_004270C4(const S: AnsiString);
end;
TOb = class(TObject)
  F4: Integer;
  F8: Int64;
  F10: Int64;
  Pad0: array[0..$20-$18-1] of Byte;
  F20: Int64;
  F28: Int64;
  F30: Integer;
  F34: Byte;
  Pad1: array[0..$38-$35-1] of Byte;
  F38: AnsiString;
  F3C: AnsiString;
  Pad2: array[0..$44-$40-1] of Byte;
  F44: T44;
  F48: AnsiString;
  F4C: Integer;
  F50: Integer;
  F54: AnsiString;
  F58: Integer;
  F5C: Byte;
end;
TE = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TOb;
  function dep_00893018: Boolean;
  procedure dep_00892FA4;
end;
TL = class(TObject)
  function dep_008935A8(K: Int64): TE;
end;
TG = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TL;
end;
PG = ^TG;
TW = class(TObject)
  procedure dep_00704920(B: Boolean; P: Integer);
end;
var dep_008FC160: PG;
var dep_0090512C: TW;
function dep_0040D8E0(P: PChar): AnsiString;
function dep_0040C138(const S: AnsiString): AnsiString;
procedure sub_00703830(R: TBig); cdecl;
implementation
procedure T44.dep_004270C4(const S: AnsiString); begin end;
function TE.dep_00893018: Boolean; begin Result := False; end;
procedure TE.dep_00892FA4; begin end;
function TL.dep_008935A8(K: Int64): TE; begin Result := nil; end;
procedure TW.dep_00704920(B: Boolean; P: Integer); begin end;
function dep_0040D8E0(P: PChar): AnsiString; begin Result := ''; end;
function dep_0040C138(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure sub_00703830(R: TBig); cdecl;
var E: TE;
begin
  E := dep_008FC160^.F34.dep_008935A8(R.F0);
  if (E <> nil) and (E.F10 <> nil) then
  begin
    E.F10.F8 := R.F0;
    E.F10.F10 := R.F10;
    E.F10.F38 := dep_0040C138(dep_0040D8E0(R.F18));
    E.F10.F3C := dep_0040C138(dep_0040D8E0(R.F99));
    E.F10.F20 := R.F1FE0;
    with E.F10 do
    begin
      F28 := R.F1FE8;
      F30 := R.F1FF4;
      F34 := R.F1FF8;
      F44.dep_004270C4(dep_0040C138(dep_0040D8E0(R.F1FFB)));
    end;
    E.F10.F48 := dep_0040C138(dep_0040D8E0(R.F2410));
    E.F10.F4C := R.F2514;
    E.F10.F50 := R.F2518;
    E.F10.F54 := dep_0040C138(dep_0040D8E0(R.F251C));
    E.F10.F58 := R.FC;
    E.F10.F5C := R.F1FF9;
    if not E.dep_00893018 then E.dep_00892FA4;
  end;
  if dep_0090512C <> nil then dep_0090512C.dep_00704920(True, 0);
end;
end.
