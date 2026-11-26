//@TS.sub_0057A368
unit GB0057A368;
interface
type
TB = class(TObject)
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
  function v28: Boolean; virtual;
end;
TA = class(TObject)
  Pad: array[0..$20-5] of Byte;
  F20: TB;
  function dep_004D1308: Boolean;
end;
TS = class(TObject)
  Pad: array[0..$208-5] of Byte;
  F208: TA;
  function sub_0057A368: Boolean;
end;
implementation
procedure TB.v0; begin end;
procedure TB.v1; begin end;
procedure TB.v2; begin end;
procedure TB.v3; begin end;
procedure TB.v4; begin end;
procedure TB.v5; begin end;
procedure TB.v6; begin end;
procedure TB.v7; begin end;
procedure TB.v8; begin end;
procedure TB.v9; begin end;
function TB.v28: Boolean; begin Result := False; end;
function TA.dep_004D1308: Boolean; begin Result := False; end;
function TS.sub_0057A368: Boolean;
begin
  if not F208.dep_004D1308 or not F208.F20.v28 then Result := False else Result := True;
end;
end.
