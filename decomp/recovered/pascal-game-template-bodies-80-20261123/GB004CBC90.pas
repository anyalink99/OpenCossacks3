unit GB004CBC90;
interface
type
TX = class;
{$A1}
TL = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TX;
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  Pad0: array[0..$60-$C-1] of Byte;
  F60: TL;
  function sub_004CBC90(const Name: AnsiString; Flag: Boolean): TX;
end;
{$A8}
function dep_0040BDDC(const A, B: AnsiString): Integer;
implementation
function TL.dep_0089DF30(I: Integer): TX; begin Result := nil; end;
function dep_0040BDDC(const A, B: AnsiString): Integer; begin Result := 0; end;
function TX.sub_004CBC90(const Name: AnsiString; Flag: Boolean): TX;
var Found: TX; I: Integer;
begin
  Found := nil;
  Result := nil;
  if F60 <> nil then
  begin
    for I := 0 to F60.FC - 1 do
      if dep_0040BDDC(F60.dep_0089DF30(I).F8, Name) = 0 then
      begin
        Found := F60.dep_0089DF30(I);
        Break;
      end;
    if not Flag then
      for I := 0 to F60.FC - 1 do
      begin
        Result := F60.dep_0089DF30(I).sub_004CBC90(Name, Flag);
        if Result <> nil then Break;
      end;
    if Result = nil then Result := Found;
  end;
end;
end.
