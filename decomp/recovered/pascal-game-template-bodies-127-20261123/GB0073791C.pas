unit GB0073791C;
interface
type
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TObject;
end;
TDoc = class(TObject)
  constructor dep_008986C0;
  function dep_008990CC(const S: AnsiString): Boolean;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TDocC = class of TDoc;
TSL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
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
  function V21(const S: AnsiString): Integer; virtual;
end;
T8 = class(TObject)
  procedure dep_00711518(O: TObject);
end;
T18 = class(TObject)
  procedure dep_00865F30(O: TObject);
end;
T1C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: T18;
end;
T20 = class(TObject)
  procedure dep_00895878;
  procedure dep_00898270(O: TObject; B: Boolean);
end;
TX = class(TObject)
  F4: AnsiString;
  F8: T8;
  Pad0: array[0..$18-$C-1] of Byte;
  F18: TSL;
  F1C: T1C;
  F20: T20;
  function dep_00737424(P: TObject): Boolean;
  procedure dep_00737384(P: TObject; var S: AnsiString);
  function dep_00737498: AnsiString;
  procedure dep_00737548(const S: AnsiString);
  procedure dep_007375EC(A, B: Boolean);
  procedure dep_00738134;
  procedure dep_00738260;
  procedure dep_00738390;
  procedure dep_00738544;
  function sub_0073791C(P: TObject): Boolean;
end;
var dep_00894E68: TDocC;
implementation
function TN.dep_008959F8(const S: AnsiString): TObject; begin Result := nil; end;
constructor TDoc.dep_008986C0; begin end;
function TDoc.dep_008990CC(const S: AnsiString): Boolean; begin Result := False; end;
function TDoc.dep_0089909C: Integer; begin Result := 0; end;
function TDoc.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
function TSL.V3(I: Integer): AnsiString; begin Result := ''; end;
procedure TSL.V4; begin end;
procedure TSL.V5; begin end;
procedure TSL.V6; begin end;
procedure TSL.V7; begin end;
procedure TSL.V8; begin end;
procedure TSL.V9; begin end;
procedure TSL.V10; begin end;
procedure TSL.V11; begin end;
procedure TSL.V12; begin end;
procedure TSL.V13; begin end;
procedure TSL.V14; begin end;
procedure TSL.V15; begin end;
procedure TSL.V16; begin end;
procedure TSL.V17; begin end;
procedure TSL.V18; begin end;
procedure TSL.V19; begin end;
procedure TSL.V20; begin end;
function TSL.V21(const S: AnsiString): Integer; begin Result := 0; end;
procedure T8.dep_00711518(O: TObject); begin end;
procedure T18.dep_00865F30(O: TObject); begin end;
procedure T20.dep_00895878; begin end;
procedure T20.dep_00898270(O: TObject; B: Boolean); begin end;
function TX.dep_00737424(P: TObject): Boolean; begin Result := False; end;
procedure TX.dep_00737384(P: TObject; var S: AnsiString); begin end;
function TX.dep_00737498: AnsiString; begin Result := ''; end;
procedure TX.dep_00737548(const S: AnsiString); begin end;
procedure TX.dep_007375EC(A, B: Boolean); begin end;
procedure TX.dep_00738134; begin end;
procedure TX.dep_00738260; begin end;
procedure TX.dep_00738390; begin end;
procedure TX.dep_00738544; begin end;
function TX.sub_0073791C(P: TObject): Boolean;
var S: AnsiString; Doc: TDoc; N: TN; I: Integer;
begin
  Result := False;
  if dep_00737424(P) then begin
    dep_00737384(P, S);
    if S <> '' then begin
      Doc := dep_00894E68.dep_008986C0;
      try
        if not Doc.dep_008990CC(dep_00737498 + S + '\' + 'profile.cfg') or (Doc.dep_0089909C = 0) then begin
          dep_00737548(S);
          Doc.dep_008990CC('.\data\resources\config.res');
          F4 := S;
          N := Doc.dep_008990A4(0);
          F8.dep_00711518(N.dep_008959F8('Engine.static'));
          F1C.F18.dep_00865F30(N.dep_008959F8('Game.static'));
          F20.dep_00895878;
          Result := True;
        end else begin
          F4 := S;
          N := Doc.dep_008990A4(0);
          F8.dep_00711518(N.dep_008959F8('Engine'));
          F1C.F18.dep_00865F30(N.dep_008959F8('Variables'));
          F20.dep_00895878;
          F20.dep_00898270(N.dep_008959F8('UserStruct'), True);
          Result := False;
        end;
        if not Doc.dep_008990CC(dep_00737498 + S + '\' + 'profile.dat') or (Doc.dep_0089909C = 0) then
          Result := True
        else begin
          N := Doc.dep_008990A4(0);
          F1C.F18.dep_00865F30(N.dep_008959F8('Variables'));
          F20.dep_00895878;
          F20.dep_00898270(N.dep_008959F8('UserStruct'), True);
        end;
        if Result then dep_007375EC(True, True);
      finally
        Doc.Free;
      end;
      dep_00738134;
      dep_00738260;
      dep_00738390;
      dep_00738544;
      I := F18.V21(F4);
      if I >= 0 then F4 := F18.V3(I);
      Result := True;
    end;
  end;
end;
end.
