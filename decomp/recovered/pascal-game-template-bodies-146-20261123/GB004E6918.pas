unit GB004E6918;
interface
type
TC004E7118 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  function V6: Integer; virtual;
  function V7: Integer; virtual;
  procedure dep_004EA3E0(W: Integer);
  procedure dep_004EA400(H: Integer);
end;
TV004E6918 = class(TObject)
  function sub_004E6918(Sender: TObject): Boolean;
end;
function dep_0040DDF8(const Fmt: string; const Args: array of const): string;
function dep_004E6818(const ACaption, APrompt, ADefault: string): string;
procedure dep_004E6810(const Msg: string);
function dep_0040C138(const S: string): string;
function dep_0040C9B4(const S: string; Default: Integer): Integer;
implementation
procedure TC004E7118.V0; begin end;
procedure TC004E7118.V1; begin end;
procedure TC004E7118.V2; begin end;
procedure TC004E7118.V3; begin end;
procedure TC004E7118.V4; begin end;
procedure TC004E7118.V5; begin end;
function TC004E7118.V6: Integer; begin Result := 0; end;
function TC004E7118.V7: Integer; begin Result := 0; end;
procedure TC004E7118.dep_004EA3E0(W: Integer); begin end;
procedure TC004E7118.dep_004EA400(H: Integer); begin end;
function dep_0040DDF8(const Fmt: string; const Args: array of const): string; begin end;
function dep_004E6818(const ACaption, APrompt, ADefault: string): string; begin end;
procedure dep_004E6810(const Msg: string); begin end;
function dep_0040C138(const S: string): string; begin end;
function dep_0040C9B4(const S: string; Default: Integer): Integer; begin Result := 0; end;
function TV004E6918.sub_004E6918(Sender: TObject): Boolean;
var S: string; I: Integer; X: TC004E7118;
begin
  X := Sender as TC004E7118;
  S := dep_004E6818('Blank Image', 'Enter size', dep_0040DDF8('%d x %d', [X.V7, X.V6]));
  I := Pos('x', S);
  if I > 0 then begin
    X.dep_004EA3E0(dep_0040C9B4(dep_0040C138(Copy(S, 1, I - 1)), 256));
    X.dep_004EA400(dep_0040C9B4(dep_0040C138(Copy(S, I + 1, MaxInt)), 256));
    Result := True;
  end else begin
    dep_004E6810('Invalid size');
    Result := False;
  end;
end;
end.
