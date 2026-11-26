unit GB0083F12C;
//keep ["TC00837834"]
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(P: TObject); virtual;
end;
TC00837834 = class(TObject)
  function dep_0083F088: Integer;
  function dep_0083F060(I: Integer): TObject;
  procedure dep_00839454(P: TObject);
  procedure dep_0083F36C;
  function dep_0083F348: TV;
  procedure sub_0083F12C(P: TObject);
end;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3(P: TObject); begin end;
function TC00837834.dep_0083F088: Integer; begin Result := 0; end;
function TC00837834.dep_0083F060(I: Integer): TObject; begin Result := nil; end;
procedure TC00837834.dep_00839454(P: TObject); begin end;
procedure TC00837834.dep_0083F36C; begin end;
function TC00837834.dep_0083F348: TV; begin Result := nil; end;
procedure TC00837834.sub_0083F12C(P: TObject);
var I: Integer; V: TV;
begin
  dep_00839454(P);
  if (P <> nil) and (P is TC00837834) then begin
    dep_0083F36C;
    for I := 0 to TC00837834(P).dep_0083F088 - 1 do begin
      V := dep_0083F348;
      V.V3(TC00837834(P).dep_0083F060(I));
    end;
  end;
end;
end.
