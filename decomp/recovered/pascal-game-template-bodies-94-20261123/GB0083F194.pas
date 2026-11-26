unit GB0083F194;
interface
type
TS = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Byte;
  Pad1: array[0..$18-$11-1] of Byte;
  F18: Byte;
  Pad2: array[0..$1C-$19-1] of Byte;
  F1C, F20, F24, F28: Integer;
  function dep_0083E724: Integer;
  procedure dep_0083E728(V: Integer);
  procedure dep_0083E738(V: Integer);
  procedure dep_0083E748(V: Integer);
  procedure dep_0083E758(V: Integer);
  procedure dep_0083E768(V: Integer);
end;
TC00837834 = class(TObject)
  Pad0: array[0..$9-5] of Byte;
  F9: Boolean;
  function dep_0083F088: Integer;
  function dep_0083F060(I: Integer): TS;
  procedure dep_0083F36C;
  function dep_0083F348: TS;
  function sub_0083F194(P: TObject): Boolean;
end;
implementation
function TS.dep_0083E724: Integer; begin Result := 0; end;
procedure TS.dep_0083E728(V: Integer); begin end;
procedure TS.dep_0083E738(V: Integer); begin end;
procedure TS.dep_0083E748(V: Integer); begin end;
procedure TS.dep_0083E758(V: Integer); begin end;
procedure TS.dep_0083E768(V: Integer); begin end;
function TC00837834.dep_0083F088: Integer; begin Result := 0; end;
function TC00837834.dep_0083F060(I: Integer): TS; begin Result := nil; end;
procedure TC00837834.dep_0083F36C; begin end;
function TC00837834.dep_0083F348: TS; begin Result := nil; end;
function TC00837834.sub_0083F194(P: TObject): Boolean;
var I: Integer; D, S: TS;
begin
  if not F9 and (P <> Self) and (P is TC00837834) then begin
    dep_0083F36C;
    for I := 0 to TC00837834(P).dep_0083F088 - 1 do begin
      S := TC00837834(P).dep_0083F060(I);
      D := dep_0083F348;
      D.FC := S.FC;
      D.F10 := S.F10;
      D.dep_0083E728(S.dep_0083E724);
      D.F18 := S.F18;
      D.dep_0083E738(S.F1C);
      D.dep_0083E748(S.F20);
      D.dep_0083E758(S.F24);
      D.dep_0083E768(S.F28);
    end;
    Result := True;
  end else
    Result := False;
end;
end.
