unit GB0054353C;
//SYM TX.sub_0054353C
interface
type
TS = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function Get(I: Integer): AnsiString; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure Put(I: Integer; const S: AnsiString); virtual;
end;
TV = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual;
  procedure V5; virtual; procedure V6; virtual; procedure V7; virtual; procedure V8; virtual;
  procedure SetText(const S: AnsiString); virtual;
end;
TW = class(TObject) Pad: array[4..$23] of Byte; F24: TV; end;
TF18 = class(TObject) function dep_004EF158: TW; end;
TR = class(TObject) Pad: array[4..$17] of Byte; F18: TF18; end;
TL = class(TObject) function dep_004F0BE4(I: Integer): TR; end;
TC = class(TObject) Pad: array[4..$33] of Byte; F34: TL; end;
TX = class(TObject)
  F4: TC; F8: TS;
  function dep_00543408(const A: AnsiString): Integer;
  function dep_00543488(const A, B: AnsiString): TR;
  function sub_0054353C(A, B: AnsiString): TR;
end;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
procedure TS.V0; begin end; procedure TS.V1; begin end; procedure TS.V2; begin end;
function TS.Get(I: Integer): AnsiString; begin Result := ''; end;
procedure TS.V4; begin end; procedure TS.V5; begin end; procedure TS.V6; begin end; procedure TS.V7; begin end;
procedure TS.Put(I: Integer; const S: AnsiString); begin end;
procedure TV.V0; begin end; procedure TV.V1; begin end; procedure TV.V2; begin end; procedure TV.V3; begin end; procedure TV.V4; begin end;
procedure TV.V5; begin end; procedure TV.V6; begin end; procedure TV.V7; begin end; procedure TV.V8; begin end;
procedure TV.SetText(const S: AnsiString); begin end;
function TF18.dep_004EF158: TW; begin Result := nil; end;
function TL.dep_004F0BE4(I: Integer): TR; begin Result := nil; end;
function TX.dep_00543408(const A: AnsiString): Integer; begin Result := 0; end;
function TX.dep_00543488(const A, B: AnsiString): TR; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0054353C(A, B: AnsiString): TR;
var I: Integer;
begin
  I := dep_00543408(A);
  if I > -1 then
  begin
    Result := F4.F34.dep_004F0BE4(I);
    if dep_004C3618(B) then
      if F8.Get(I) <> B then
      begin
        Result.F18.dep_004EF158.F24.SetText(B);
        F8.Put(I, B);
      end;
  end
  else
    Result := dep_00543488(A, B);
end;
end.
