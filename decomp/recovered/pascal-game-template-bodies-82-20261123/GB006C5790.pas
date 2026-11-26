unit GB006C5790;
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  function V2: Integer; virtual;
end;
TB = class(TObject)
  function dep_0052012C: Integer;
end;
TG = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: TB;
  function dep_0070AFA0(I: Integer): TV;
end;
function dep_00705944: TG;
function sub_006C5790: Integer;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
function TV.V2: Integer; begin Result := 0; end;
function TB.dep_0052012C: Integer; begin Result := 0; end;
function TG.dep_0070AFA0(I: Integer): TV; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_006C5790: Integer;
var I: Integer;
begin
  Result := 0;
  for I := 0 to dep_00705944.FB4.dep_0052012C - 1 do
    Result := Result + dep_00705944.dep_0070AFA0(I).V2;
end;
end.
