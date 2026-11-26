unit GB006EA590;
interface
type
TD00404544 = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  function Get(I: Integer): AnsiString; virtual;
  procedure v4; virtual;
  function GetCount: Integer; virtual;
end;
TD00404544C = class of TD00404544;
T74 = class(TObject)
  procedure dep_00895878;
  procedure dep_008971C4(const A, B: AnsiString);
end;
TM = class(TObject)
  Pad0: array[0..$74-$4-1] of Byte;
  F74: T74;
  procedure dep_0070ADAC(S: TObject; L: TD00404544);
end;
var
  dep_004229D8: TD00404544C;
function sub_006EA590(S: TObject): Boolean; stdcall;
function dep_00705944: TM;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TD00404544.v0; begin end;
procedure TD00404544.v1; begin end;
procedure TD00404544.v2; begin end;
function TD00404544.Get(I: Integer): AnsiString; begin end;
procedure TD00404544.v4; begin end;
function TD00404544.GetCount: Integer; begin Result := 0; end;
procedure T74.dep_00895878; begin end;
procedure T74.dep_008971C4(const A, B: AnsiString); begin end;
procedure TM.dep_0070ADAC(S: TObject; L: TD00404544); begin end;
function dep_00705944: TM; begin Result := nil; end;
function dep_0040C758(V: Integer): AnsiString; begin end;
function sub_006EA590(S: TObject): Boolean; stdcall;
var L: TD00404544; I: Integer;
begin
  Result := False;
  if dep_00705944.F74 <> nil then
  begin
    dep_00705944.F74.dep_00895878;
    L := dep_004229D8.Create;
    dep_00705944.dep_0070ADAC(S, L);
    for I := 0 to L.GetCount - 1 do
      dep_00705944.F74.dep_008971C4(dep_0040C758(I), L.Get(I));
    L.Free;
    Result := True;
  end;
end;
end.
