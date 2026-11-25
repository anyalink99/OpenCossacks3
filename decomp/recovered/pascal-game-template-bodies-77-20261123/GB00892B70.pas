unit GB00892B70;
interface
type
TSL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Get(Index: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function GetCount: Integer; virtual;
end;
TD1 = class(TObject) constructor dep_004A1B78(const S: AnsiString; W: Word); end;
TD1C = class of TD1;
TD2 = class(TObject) constructor dep_0042817C(const S: AnsiString; W: Word); end;
TD2C = class of TD2;
TV00892B70 = class(TObject)
  F4: AnsiString;
  Pad0: array[0..$18-$8-1] of Byte;
  F18: TSL;
  function sub_00892B70(N: Integer; W: Word; Flag: Boolean): TObject;
end;
var dep_004A1558: TD1C;
var dep_00422C0C: TD2C;
implementation
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
function TSL.Get(Index: Integer): AnsiString; begin end;
procedure TSL.V4; begin end;
function TSL.GetCount: Integer; begin Result := 0; end;
constructor TD1.dep_004A1B78(const S: AnsiString; W: Word); begin end;
constructor TD2.dep_0042817C(const S: AnsiString; W: Word); begin end;
function TV00892B70.sub_00892B70(N: Integer; W: Word; Flag: Boolean): TObject;
begin
  if (N >= 0) and (N < F18.GetCount) then
  begin
    if Flag then
      Result := dep_004A1558.dep_004A1B78(F4 + '\' + F18.Get(N), W)
    else
      Result := dep_00422C0C.dep_0042817C(F4 + '\' + F18.Get(N), W);
  end
  else
    Result := nil;
end;
end.
