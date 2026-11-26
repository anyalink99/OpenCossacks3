unit GB005F5D1C;
interface
type
TL = class(TObject)
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V4C; virtual; abstract;
  procedure V50; virtual; abstract;  function IndexOf(const S: AnsiString): Integer; virtual; abstract;
  function dep_0053E4FC(const S: WideString): Integer;
end;
{$A1}
TX = class(TObject)
  Pad: array[0..$270-4-1] of Byte;
  F270: TL;
  Pad2: array[0..$2B4-$274-1] of Byte;
  F2B4: Boolean;
  function sub_005F5D1C(const S: WideString): Integer;
end;
{$A8}
implementation
function TL.dep_0053E4FC(const S: WideString): Integer; begin Result := 0; end;
function TX.sub_005F5D1C(const S: WideString): Integer;
begin
  if F2B4 then
    Result := F270.dep_0053E4FC(S)
  else
    Result := F270.IndexOf(S);
end;
end.
