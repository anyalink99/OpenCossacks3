unit GB00886874;
{$G+}
interface
uses GC00886874;
type
TW0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean;
end;
TV00886874 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  FC: Integer;
  F10: TObject;
  F14: Boolean;
  F15: Boolean;
  F16: Boolean;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  function dep_004CC5C8: TObject;
  procedure dep_00886CC8(O: TObject);
  function sub_00886874(A: TW0): Boolean;
end;
implementation
function TW0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString; begin Result := ''; end;
function TW0.dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean; begin Result := False; end;
procedure TV00886874.V0; begin end; procedure TV00886874.V1; begin end; procedure TV00886874.V2; begin end;
procedure TV00886874.V3(const S: AnsiString); begin end;
function TV00886874.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TV00886874.dep_00886CC8(O: TObject); begin end;
function TV00886874.sub_00886874(A: TW0): Boolean;
var S: AnsiString; X: TX;
begin
  if A <> nil then begin
    V3(A.dep_00896BAC('LibSourceName', F8));
    S := A.dep_00896BAC('LibManagerName', '');
    if (S <> '') and (dep_004CC5C8 <> nil) and (dep_008F4D4C <> nil) then begin
      X := dep_008F4D4C.dep_0076046C(S);
      if (X <> nil) and (X.F10 <> nil) and (X.F10 <> F10) and (X.dep_0075F3C0 = 2) then
        dep_00886CC8(X.F10);
    end;
    F14 := A.dep_008967B4('Unscale', F14);
    F15 := A.dep_008967B4('Unrotate', F15);
    F16 := A.dep_008967B4('Unposition', F16);
    Result := True;
  end else
    Result := False;
end;
end.
