unit GB00534A98;
//keep ["TC0052EFB4"]
interface
type
TC0052EFB4 = class(TObject)
  F4: Pointer;
  F8: Pointer;
  FC: AnsiString;
end;
T4 = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TL = class(TObject)
  F4: T4;
  function dep_0052F344(const S: AnsiString): Pointer;
end;
TX = class(TObject)
  procedure V0(const S: AnsiString; A, B: Integer); virtual;
  function dep_0052F5A8: Boolean;
  function dep_0052F588: TL;
  function dep_00534C80: Boolean;
  function sub_00534A98(const S: AnsiString; P2: Pointer; P3: Pointer): Boolean;
end;
implementation
procedure T4.dep_0089DD90(O: TObject); begin end;
function TL.dep_0052F344(const S: AnsiString): Pointer; begin Result := nil; end;
procedure TX.V0(const S: AnsiString; A, B: Integer); begin end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_0052F588: TL; begin Result := nil; end;
function TX.dep_00534C80: Boolean; begin Result := False; end;
function TX.sub_00534A98(const S: AnsiString; P2: Pointer; P3: Pointer): Boolean;
var O: TC0052EFB4; PA: Pointer absolute P2; PB: Pointer absolute P3; RA: Boolean absolute Result;
begin
  Result := False;
  if dep_0052F5A8 and (P2 <> nil) and (P3 <> nil) then begin
    if dep_0052F588.dep_0052F344(S) <> nil then
      V0('Syntax error: Line: %d, Column: %d: Loop name redefinition', 0, 0)
    else begin
      O := TC0052EFB4.Create;
      O.F4 := P2;
      O.F8 := P3;
      O.FC := S;
      dep_0052F588.F4.dep_0089DD90(O);
      Result := dep_00534C80;
    end;
  end;
end;
end.
