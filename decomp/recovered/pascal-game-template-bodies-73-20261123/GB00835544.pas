unit GB00835544;
interface
type
TEnum = (e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,e15,e16,e17,e18,e19,e20,e21,e22,e23,e24,e25);
TRec = record
  B: Boolean;
  S: Single;
  X: Integer;
end;
TN = class(TObject)
  Pad0: array[4..$13] of Byte;
  F14: AnsiString;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_008990CC(A: TN): Boolean;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TV = class(TObject)
  procedure sub_00835544(A: TN);
  function dep_008351F0: Integer;
  procedure dep_008351D4(V: Integer);
  function dep_0083529C: TEnum;
  procedure dep_00835280(V: TEnum);
  function dep_008352B4: Integer;
  procedure dep_008352CC(V: Integer);
  function dep_008352E8: Single;
  procedure dep_0083530C(V: Single);
  function dep_0083532C: Single;
  procedure dep_00835350(V: Single);
  function dep_00835370: Single;
  procedure dep_00835394(V: Single);
  function dep_008353B4: Single;
  procedure dep_008353D8(V: Single);
  function dep_008353F8: Single;
  procedure dep_0083541C(V: Single);
  function dep_00835438: Single;
  procedure dep_0083545C(V: Single);
  procedure dep_00835508(N: Integer; var R: TRec);
end;
var dep_00894E68: TD008986C0C;
  dep_008FA75C: array[TEnum] of AnsiString;
function dep_00895358(const Arr: array of AnsiString; const S: AnsiString; Def: Integer): Integer;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer;
implementation
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TN.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TN.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_008990CC(A: TN): Boolean; begin Result := False; end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function TV.dep_008351F0: Integer; begin Result := 0; end;
procedure TV.dep_008351D4(V: Integer); begin end;
function TV.dep_0083529C: TEnum; begin Result := e0; end;
procedure TV.dep_00835280(V: TEnum); begin end;
function TV.dep_008352B4: Integer; begin Result := 0; end;
procedure TV.dep_008352CC(V: Integer); begin end;
function TV.dep_008352E8: Single; begin Result := 0; end;
procedure TV.dep_0083530C(V: Single); begin end;
function TV.dep_0083532C: Single; begin Result := 0; end;
procedure TV.dep_00835350(V: Single); begin end;
function TV.dep_00835370: Single; begin Result := 0; end;
procedure TV.dep_00835394(V: Single); begin end;
function TV.dep_008353B4: Single; begin Result := 0; end;
procedure TV.dep_008353D8(V: Single); begin end;
function TV.dep_008353F8: Single; begin Result := 0; end;
procedure TV.dep_0083541C(V: Single); begin end;
function TV.dep_00835438: Single; begin Result := 0; end;
procedure TV.dep_0083545C(V: Single); begin end;
procedure TV.dep_00835508(N: Integer; var R: TRec); begin end;
function dep_00895358(const Arr: array of AnsiString; const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;
procedure TV.sub_00835544(A: TN);
var I: Integer; Node: TN; Doc: TD008986C0; R: TRec;
begin
  Doc := dep_00894E68.dep_008986C0;
  if Doc.dep_008990CC(A) and (Doc.dep_0089909C > 0) then begin
    A := Doc.dep_008990A4(0);
    dep_008351D4(A.dep_00896A8C('MaxChannels', dep_008351F0));
    dep_00835280(TEnum(dep_00895358(dep_008FA75C, A.dep_00896BAC('Environment', dep_008FA75C[dep_0083529C]), Ord(dep_0083529C))));
    dep_008352CC(A.dep_00896A8C('OutputFrequency', dep_008352B4));
    dep_0083530C(A.dep_00896B1C('UpdateFrequency', dep_008352E8));
    dep_00835350(A.dep_00896B1C('DistanceFactor', dep_0083532C));
    dep_00835394(A.dep_00896B1C('RollOffFactor', dep_00835370));
    dep_008353D8(A.dep_00896B1C('DopplerFactor', dep_008353B4));
    dep_0083541C(A.dep_00896B1C('HeightFactor', dep_008353F8));
    dep_0083545C(A.dep_00896B1C('ScaleFactor', dep_00835438));
    Node := A.dep_008959F8('groups');
    if Node <> nil then
      for I := 0 to Node.dep_008959B0 - 1 do begin
        with Node.dep_00895D5C(I) do begin
          R.B := dep_008967B4('enabled', False);
          R.S := dep_00896B1C('power', 0);
          Self.dep_00835508(dep_0040C9B4(F14, 0), R);
        end;
      end;
  end;
  Doc.Free;
end;
end.
