unit GB007CE3CC;
interface
type
TV007CE3CC = class;
TW007CE3CC_1 = class;
TW007CE3CC_2 = class;
TV007CE3CC = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: TW007CE3CC_2;
  function dep_007CE3C0: Integer;
  function sub_007CE3CC(A: Integer): Integer;
end;
TW007CE3CC_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TW007CE3CC_2 = class(TObject)
  function dep_0081FBCC(P0: Integer): TW007CE3CC_1;
end;
implementation
function TV007CE3CC.dep_007CE3C0: Integer;
begin Result := 0; end;
function TW007CE3CC_2.dep_0081FBCC(P0: Integer): TW007CE3CC_1;
begin Result := nil; end;
function TV007CE3CC.sub_007CE3CC(A: Integer): Integer;
begin
  if A >= 0 then begin
if A < dep_007CE3C0 then begin
Result := F98.dep_0081FBCC(A).FC;
Exit;
end;
end;
  Result := 0;
end;
end.
