unit GB004E683C;
{$G+}
interface
uses GC004E683C;
type
TSet = set of 0..31;
TD00449354 = class(TObject)
  Pad0: array[0..$5C-$4-1] of Byte;
  F5C: TSet;
  Pad1: array[0..$70-$60-1] of Byte;
  F70: AnsiString;
  Pad2: array[0..$78-$74-1] of Byte;
  F78: AnsiString;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v14; virtual;
  function Execute: Boolean; virtual;
  constructor dep_00449354(AOwner: TObject);
  function dep_0043F5B8: AnsiString;
end;
TD00449354C = class of TD00449354;
var
  dep_0044904C: TD00449354C;
function sub_004E683C(var FileName: AnsiString; const Filter: AnsiString): Boolean;
implementation
procedure TD00449354.v0; begin end;
procedure TD00449354.v1; begin end;
procedure TD00449354.v2; begin end;
procedure TD00449354.v3; begin end;
procedure TD00449354.v4; begin end;
procedure TD00449354.v5; begin end;
procedure TD00449354.v6; begin end;
procedure TD00449354.v7; begin end;
procedure TD00449354.v8; begin end;
procedure TD00449354.v9; begin end;
procedure TD00449354.v10; begin end;
procedure TD00449354.v11; begin end;
procedure TD00449354.v12; begin end;
procedure TD00449354.v13; begin end;
procedure TD00449354.v14; begin end;
function TD00449354.Execute: Boolean; begin Result := False; end;
constructor TD00449354.dep_00449354(AOwner: TObject); begin end;
function TD00449354.dep_0043F5B8: AnsiString; begin end;
function sub_004E683C(var FileName: AnsiString; const Filter: AnsiString): Boolean;
var D: TD00449354;
begin
  D := dep_0044904C.dep_00449354(dep_00900034);
  try
    D.F5C := [2, 3, 12];
    if Filter <> '' then D.F70 := Filter;
    D.F78 := FileName;
    Result := D.Execute;
    if Result then FileName := D.dep_0043F5B8;
  finally
    D.Free;
  end;
end;
end.
