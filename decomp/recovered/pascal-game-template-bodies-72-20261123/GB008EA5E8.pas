unit GB008EA5E8;
interface
type
TCtl = class(TObject)
  procedure dep_00479174;
  procedure dep_0047916C;
  procedure dep_0048BB64(const S: AnsiString);
end;
TEv = procedure(Sender: TObject) of object;
TL = class(TObject)
  function dep_008E86E4: Integer;
  function dep_008E8730: Integer;
  function dep_008E8780: Integer;
  function dep_008E87D4: Integer;
  function dep_008E8820: Integer;
  function dep_008E8870: Integer;
  function dep_008E88C4: Integer;
  function dep_008E8910: Integer;
  function dep_008E8960: Integer;
end;
TV008EA5E8 = class(TObject)
  Pad0: array[0..$368-5] of Byte;
  F368: TL;
  Pad1: array[0..$37C-$36C-1] of Byte;
  F37C: Integer;
  F380: Integer;
  F384: Integer;
  F388: Boolean;
  function dep_008ECE08: Integer;
  function dep_008EA368(const S: AnsiString): WideString;
  function dep_008EC7A8(B: Boolean; Ev: TEv): Integer;
  procedure dep_008ECDE8(Sender: TObject);
  procedure dep_008EABC8;
  procedure dep_008EAB7C;
  procedure dep_008EAC64;
  procedure dep_008EAC18;
  procedure dep_008EA4C0;
  procedure dep_008EDE4C;
  procedure sub_008EA5E8;
end;
function dep_008E9374: TCtl;
implementation
procedure TCtl.dep_00479174; begin end;
procedure TCtl.dep_0047916C; begin end;
procedure TCtl.dep_0048BB64(const S: AnsiString); begin end;
function TL.dep_008E86E4: Integer; begin Result := 0; end;
function TL.dep_008E8730: Integer; begin Result := 0; end;
function TL.dep_008E8780: Integer; begin Result := 0; end;
function TL.dep_008E87D4: Integer; begin Result := 0; end;
function TL.dep_008E8820: Integer; begin Result := 0; end;
function TL.dep_008E8870: Integer; begin Result := 0; end;
function TL.dep_008E88C4: Integer; begin Result := 0; end;
function TL.dep_008E8910: Integer; begin Result := 0; end;
function TL.dep_008E8960: Integer; begin Result := 0; end;
function TV008EA5E8.dep_008ECE08: Integer; begin Result := 0; end;
function TV008EA5E8.dep_008EA368(const S: AnsiString): WideString; begin end;
function TV008EA5E8.dep_008EC7A8(B: Boolean; Ev: TEv): Integer; begin Result := 0; end;
procedure TV008EA5E8.dep_008ECDE8(Sender: TObject); begin end;
procedure TV008EA5E8.dep_008EABC8; begin end;
procedure TV008EA5E8.dep_008EAB7C; begin end;
procedure TV008EA5E8.dep_008EAC64; begin end;
procedure TV008EA5E8.dep_008EAC18; begin end;
procedure TV008EA5E8.dep_008EA4C0; begin end;
procedure TV008EA5E8.dep_008EDE4C; begin end;
function dep_008E9374: TCtl; begin Result := nil; end;
procedure TV008EA5E8.sub_008EA5E8;
var N: Integer;
begin
  N := dep_008ECE08;
  dep_008E9374.dep_00479174;
  dep_008E9374.dep_0048BB64(dep_008EA368('CFG.PROGRESS.CAPTION'));
  F380 := dep_008EC7A8(False, dep_008ECDE8);
  F384 := dep_008EC7A8(True, dep_008ECDE8);
  dep_008E9374.dep_0047916C;
  if (N > F368.dep_008E86E4) and (F368.dep_008E8730 < F380) and (F368.dep_008E8780 < F384) then
  begin
    F37C := 3;
    dep_008EABC8;
  end
  else if (N > F368.dep_008E87D4) and (F368.dep_008E8820 < F380) and (F368.dep_008E8870 < F384) then
  begin
    F37C := 2;
    dep_008EAB7C;
  end
  else if (N > F368.dep_008E88C4) and (F368.dep_008E8910 < F380) and (F368.dep_008E8960 < F384) then
  begin
    F37C := 1;
    dep_008EAC64;
  end
  else
  begin
    F37C := 0;
    dep_008EAC18;
  end;
  dep_008EA4C0;
  if F388 then
    dep_008EDE4C;
end;
end.
