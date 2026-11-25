unit GB006E06F0;
interface
type
TC006C8FAC = class(TObject)
end;
TR = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  Pad1: array[0..3] of Byte;
  F18: Byte;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  procedure dep_006D8050(const S: AnsiString);
end;
TL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  function V6(C: TClass): Boolean; virtual;
  function dep_004C4A80(C: TClass): TR;
  function dep_004C4C38(const S: AnsiString; C: TClass): Integer;
  function dep_004CCCA0(I: Integer): TR;
  function dep_004C4A74(C: TClass): TR;
end;
TOb = class(TObject)
  function dep_004CC430: TL;
end;
TW3 = class(TObject)
  Pad0: array[0..$EC-5] of Byte;
  FEC: Integer;
end;
TW2 = class(TObject)
  function dep_007101F0: TW3;
end;
TW1 = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TW2;
  function dep_00706090(A: Integer): TOb;
end;
function dep_00705944: TW1;
function sub_006E06F0(A: Integer; S1: AnsiString; B: Byte; S2: AnsiString): TR; stdcall;
implementation
procedure TR.V0; begin end;
procedure TR.V1; begin end;
procedure TR.V2; begin end;
procedure TR.V3(const S: AnsiString); begin end;
procedure TR.dep_006D8050(const S: AnsiString); begin end;
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
procedure TL.V5; begin end;
function TL.V6(C: TClass): Boolean; begin Result := False; end;
function TL.dep_004C4A80(C: TClass): TR; begin Result := nil; end;
function TL.dep_004C4C38(const S: AnsiString; C: TClass): Integer; begin Result := 0; end;
function TL.dep_004CCCA0(I: Integer): TR; begin Result := nil; end;
function TL.dep_004C4A74(C: TClass): TR; begin Result := nil; end;
function TOb.dep_004CC430: TL; begin Result := nil; end;
function TW2.dep_007101F0: TW3; begin Result := nil; end;
function TW1.dep_00706090(A: Integer): TOb; begin Result := nil; end;
function dep_00705944: TW1; begin Result := nil; end;
function sub_006E06F0(A: Integer; S1: AnsiString; B: Byte; S2: AnsiString): TR; stdcall;
var R: TR; O: TOb; I: Integer;
begin
  R := nil;
  O := dep_00705944.dep_00706090(A);
  if O <> nil then
  begin
    if S1 = '' then
      R := O.dep_004CC430.dep_004C4A80(TC006C8FAC)
    else
    begin
      I := O.dep_004CC430.dep_004C4C38(S1, TC006C8FAC);
      if I >= 0 then
        R := O.dep_004CC430.dep_004CCCA0(I)
      else if O.dep_004CC430.V6(TC006C8FAC) then
      begin
        R := O.dep_004CC430.dep_004C4A74(TC006C8FAC);
        if R <> nil then
          R.V3(S1);
      end;
    end;
    if R <> nil then
      with TR(R) do
      begin
        F10 := dep_00705944.F4C.dep_007101F0.FEC;
        dep_006D8050(S2);
        F18 := B;
      end;
  end;
  Result := R;
end;
end.
