unit GB00653990;
interface
type
TStr = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  function IndexOf(const S: string): Integer; virtual;
end;
TD = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  Pad1: array[0..2] of Byte;
  F1C: TStr;
  F20: TStr;
  F24: TStr;
  F28: TStr;
end;
TE = class(TObject)
  function dep_0083F060(I: Integer): TD;
end;
TF = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TE;
  function dep_00846754(E: TE): Boolean;
end;
TOb = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TF;
  function dep_007C7CD4: Integer;
  function dep_007C749C: Integer;
  function dep_007C7CA4: AnsiString;
end;
TW1 = class(TObject)
  function dep_00706090(A: Integer): TOb;
end;
function dep_00705944: TW1;
function sub_00653990(A, K: Integer): Boolean; stdcall;
implementation
procedure TStr.V0; begin end;
procedure TStr.V1; begin end;
procedure TStr.V2; begin end;
procedure TStr.V3; begin end;
procedure TStr.V4; begin end;
procedure TStr.V5; begin end;
procedure TStr.V6; begin end;
procedure TStr.V7; begin end;
procedure TStr.V8; begin end;
procedure TStr.V9; begin end;
procedure TStr.V10; begin end;
procedure TStr.V11; begin end;
procedure TStr.V12; begin end;
procedure TStr.V13; begin end;
procedure TStr.V14; begin end;
procedure TStr.V15; begin end;
procedure TStr.V16; begin end;
procedure TStr.V17; begin end;
procedure TStr.V18; begin end;
procedure TStr.V19; begin end;
procedure TStr.V20; begin end;
function TStr.IndexOf(const S: string): Integer; begin Result := 0; end;
function TE.dep_0083F060(I: Integer): TD; begin Result := nil; end;
function TF.dep_00846754(E: TE): Boolean; begin Result := False; end;
function TOb.dep_007C7CD4: Integer; begin Result := 0; end;
function TOb.dep_007C749C: Integer; begin Result := 0; end;
function TOb.dep_007C7CA4: AnsiString; begin end;
function TW1.dep_00706090(A: Integer): TOb; begin Result := nil; end;
function dep_00705944: TW1; begin Result := nil; end;
function sub_00653990(A, K: Integer): Boolean; stdcall;
var O: TOb; D: TD;
begin
  Result := False;
  O := dep_00705944.dep_00706090(A);
  if O <> nil then
    if O.FC8.dep_00846754(O.FC8.F24) then
      if O.dep_007C7CD4 >= 0 then
      begin
        D := O.FC8.F24.dep_0083F060(O.dep_007C749C);
        if (D <> nil) and D.F18 then
          case K of
            0: Result := D.F1C.IndexOf(O.dep_007C7CA4) > -1;
            1: Result := D.F20.IndexOf(O.dep_007C7CA4) > -1;
            2: Result := D.F24.IndexOf(O.dep_007C7CA4) > -1;
            3: Result := D.F28.IndexOf(O.dep_007C7CA4) > -1;
          end;
      end;
end;
end.
