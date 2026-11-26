unit GB0053B478;
interface
type
TR = class(TObject)
  procedure dep_004AB9EC(const S: AnsiString);
  procedure dep_004AEDE8(const S: AnsiString);
  function dep_004AEDE0(I: Integer): Boolean;
  function dep_004ABAC0(I: Integer): Integer;
  function dep_004ABAF4(I: Integer): Integer;
end;
TD004AB874 = class(TR) constructor dep_004AB874; end;
TD004AB874C = class of TD004AB874;
var
  dep_004AAC98: TD004AB874C;
function sub_0053B478(const S: AnsiString; Len: Integer): Integer;
implementation
procedure TR.dep_004AB9EC(const S: AnsiString); begin end;
procedure TR.dep_004AEDE8(const S: AnsiString); begin end;
function TR.dep_004AEDE0(I: Integer): Boolean; begin Result := False; end;
function TR.dep_004ABAC0(I: Integer): Integer; begin Result := 0; end;
function TR.dep_004ABAF4(I: Integer): Integer; begin Result := 0; end;
constructor TD004AB874.dep_004AB874; begin end;
function sub_0053B478(const S: AnsiString; Len: Integer): Integer;
var L: TR; I: Integer; C: Char;
begin
  Result := 0;
  L := dep_004AAC98.dep_004AB874;
  L.dep_004AB9EC('%([\w]*?)\((.*?)\)%');
  L.dep_004AEDE8(S);
  I := 1;
  if (Pointer(S) <> nil) and (I <= Len) then
    repeat
      C := S[I];
      if (C = '%') and L.dep_004AEDE0(I) and (L.dep_004ABAC0(0) = I) then
        I := I + L.dep_004ABAF4(0);
      Inc(I);
      Inc(Result);
    until I > Len;
  L.Free;
end;
end.
