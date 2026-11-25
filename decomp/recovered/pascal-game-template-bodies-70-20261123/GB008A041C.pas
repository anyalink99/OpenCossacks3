unit GB008A041C;
interface
type
TWF = class(TObject)
  F4: AnsiString;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure Assign(var C: AnsiString); virtual;
end;
TWE = class(TObject)
  function dep_005200B4: Integer;
  function dep_0052008C(J: Integer): TWF;
end;
TW304 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TWE;
end;
TV008A041C = class(TObject)
  Pad0: array[0..767] of Byte;
  F304: TW304;
  procedure sub_008A041C(S: AnsiString; var C: AnsiString);
end;
function dep_0040C138(const S: AnsiString): AnsiString;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
procedure TWF.V0; begin end;
procedure TWF.V1; begin end;
procedure TWF.V2; begin end;
procedure TWF.V3; begin end;
procedure TWF.V4; begin end;
procedure TWF.V5; begin end;
procedure TWF.V6; begin end;
procedure TWF.Assign(var C: AnsiString); begin end;
function TWE.dep_005200B4: Integer; begin Result := 0; end;
function TWE.dep_0052008C(J: Integer): TWF; begin Result := nil; end;
function TW304.dep_0089DF30(I: Integer): TWE; begin Result := nil; end;
function dep_0040C138(const S: AnsiString): AnsiString; begin Result := ''; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TV008A041C.sub_008A041C(S: AnsiString; var C: AnsiString);
var I, J: Integer; E: TWE;
begin
  for I := 0 to F304.FC - 1 do
    F304.dep_0089DF30(I).dep_005200B4;
  C := '';
  S := dep_0040C138(S);
  if S <> '' then
    for I := 0 to F304.FC - 1 do begin
      E := F304.dep_0089DF30(I);
      for J := 0 to E.dep_005200B4 - 1 do
        if dep_0040BE30(S, E.dep_0052008C(J).F4) then begin
          E.dep_0052008C(J).Assign(C);
          Exit;
        end;
    end;
end;
end.
