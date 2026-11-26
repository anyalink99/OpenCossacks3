unit GB005F5CA8;
interface
type
TC = class(TObject)
  procedure V00; virtual; procedure V01; virtual; procedure V02; virtual; procedure V03; virtual;
  procedure V04; virtual; procedure V05; virtual; procedure V06; virtual; procedure V07; virtual;
  procedure V08; virtual; procedure V09; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual;
  function V21(const S: AnsiString): Integer; virtual;
  function dep_0053E4FC(const S: WideString): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$270-5] of Byte;
  F270: TC;
  Pad1: array[0..$2B4-$274-1] of Byte;
  F2B4: Boolean;
  function sub_005F5CA8(const S: AnsiString): Integer;
end;
implementation
procedure TC.V00; begin end; procedure TC.V01; begin end; procedure TC.V02; begin end; procedure TC.V03; begin end;
procedure TC.V04; begin end; procedure TC.V05; begin end; procedure TC.V06; begin end; procedure TC.V07; begin end;
procedure TC.V08; begin end; procedure TC.V09; begin end; procedure TC.V10; begin end; procedure TC.V11; begin end;
procedure TC.V12; begin end; procedure TC.V13; begin end; procedure TC.V14; begin end; procedure TC.V15; begin end;
procedure TC.V16; begin end; procedure TC.V17; begin end; procedure TC.V18; begin end; procedure TC.V19; begin end;
procedure TC.V20; begin end;
function TC.V21(const S: AnsiString): Integer; begin Result := 0; end;
function TC.dep_0053E4FC(const S: WideString): Integer; begin Result := 0; end;
function TX.sub_005F5CA8(const S: AnsiString): Integer;
begin
  if F2B4 then
    Result := F270.dep_0053E4FC(S)
  else
    Result := F270.V21(S);
end;
end.
