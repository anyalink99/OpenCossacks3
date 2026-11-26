unit GB004E6AB0;
interface
type
TP = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(P: TObject); virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9(const S: AnsiString); virtual;
end;
TX = class(TObject)
  function sub_004E6AB0(P: TP): Boolean;
end;
function dep_004E683C(var S: AnsiString; A: Integer): Boolean;
implementation
procedure TP.V0; begin end;
procedure TP.V1; begin end;
procedure TP.V2; begin end;
procedure TP.V3; begin end;
procedure TP.V4(P: TObject); begin end;
procedure TP.V5; begin end;
procedure TP.V6; begin end;
procedure TP.V7; begin end;
procedure TP.V8; begin end;
procedure TP.V9(const S: AnsiString); begin end;
function dep_004E683C(var S: AnsiString; A: Integer): Boolean; begin Result := False; end;
function TX.sub_004E6AB0(P: TP): Boolean;
var S: AnsiString;
begin
  S := '';
  Result := dep_004E683C(S, 0);
  if Result then begin
    P.V9(S);
    P.V4(P);
  end;
end;
end.
