unit GB00697194;
interface
type
  TF = class(TObject)
    function dep_008653AC(K: Integer; A, B, C: Single): AnsiString;
  end;
  TS = class(TObject)
    Pad: array[0..$9B-4] of Byte;
    F9C: TF;
  end;
  TL = class(TObject)
    function dep_0078A03C(W: Integer): TS;
  end;
  TE = class(TObject)
    Pad: array[0..$67-4] of Byte;
    F68: TL;
    F6C: TL;
  end;
  TM = class(TObject)
    function dep_00706180(P: Integer): TE;
  end;
function dep_00705944: TM;
function dep_0089A5D4(const S: AnsiString): Extended;
function sub_00697194(P1: Integer; W: Integer; B: Boolean; K: Integer): Single; stdcall;
implementation
function TF.dep_008653AC(K: Integer; A, B, C: Single): AnsiString; begin Result := ''; end;
function TL.dep_0078A03C(W: Integer): TS; begin Result := nil; end;
function TM.dep_00706180(P: Integer): TE; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function dep_0089A5D4(const S: AnsiString): Extended; begin Result := 0; end;
function sub_00697194(P1: Integer; W: Integer; B: Boolean; K: Integer): Single; stdcall;
var E: TE; S: TS; V, L: Integer;
begin
  E := dep_00705944.dep_00706180(P1);
  V := W;
  if not B then
    S := E.F68.dep_0078A03C(V)
  else
    S := E.F6C.dep_0078A03C(V);
  if (E <> nil) and (S <> nil) then
  begin
    L := K;
    Result := dep_0089A5D4(S.F9C.dep_008653AC(L, 0, 0, 0));
  end
  else
    Result := 0;
end;
end.
