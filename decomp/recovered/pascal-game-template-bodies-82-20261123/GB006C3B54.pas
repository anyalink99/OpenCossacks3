unit GB006C3B54;
interface
type
TT = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Boolean;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure V8; virtual; abstract;
end;
TR = class(TObject)
  procedure dep_00863A64;
  function dep_00863D4C(const S: AnsiString): TT;
end;
TN = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TN;
  function dep_0056A838(A: Integer): TR;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TN;
end;
function dep_00705944: TG;
function sub_006C3B54(A: Integer; B: Boolean; const S: AnsiString): TR; stdcall;
implementation
procedure TR.dep_00863A64; begin end;
function TR.dep_00863D4C(const S: AnsiString): TT; begin Result := nil; end;
function TN.dep_0056A838(A: Integer): TR; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_006C3B54(A: Integer; B: Boolean; const S: AnsiString): TR; stdcall;
var T: TT;
begin
  Result := dep_00705944.F4C.F4C.dep_0056A838(A);
  if (Result <> nil) and B then
    if S = '' then
      Result.dep_00863A64
    else begin
      T := Result.dep_00863D4C(S);
      if (T <> nil) and not T.F11 then
        T.V8;
    end;
end;
end.
