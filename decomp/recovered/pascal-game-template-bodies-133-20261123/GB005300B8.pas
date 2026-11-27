unit GB005300B8;
interface
type
TS = set of 0..7;
TT = class(TObject)
end;
TP = class(TObject)
  procedure v00; virtual;
  procedure v04; virtual;
  procedure v08; virtual;
  procedure v0C; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  procedure v1C; virtual;
  procedure v20; virtual;
  procedure v24; virtual;
  procedure v28; virtual;
  procedure v2C; virtual;
  procedure v30; virtual;
  procedure v34; virtual;
  procedure v38; virtual;
  procedure v3C; virtual;
  procedure v40; virtual;
  procedure v44; virtual;
  function v48(T: TT; Q: Integer): Boolean; virtual;
end;
TD0052F2B8 = class(TT) constructor dep_0052F2B8(P: TP); end;
TD0052F2B8C = class of TD0052F2B8;
TL = class(TObject)
  procedure dep_0089DD90(T: TT);
end;
TM = class(TObject)
  function dep_0052E74C(P: TP): TObject;
end;
TN = class(TObject)
  function dep_0052AEE4(I: Integer; B: Boolean): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TS;
  Pad1: array[0..$18-$11-1] of Byte;
  F18: TM;
  F1C: TObject;
  F20: TN;
  F24: TL;
  procedure v00(const S: AnsiString; A, B: Integer); virtual;
  function dep_0052F560: Integer;
  function dep_00534C80: Boolean;
  function sub_005300B8(P: TP; Q: Integer): Boolean;
end;
var
  dep_0052F028: TD0052F2B8C;
implementation
const SErr = 'Internal error: Line: %d, Column: %d: Unknown error category';
procedure TP.v00; begin end;
procedure TP.v04; begin end;
procedure TP.v08; begin end;
procedure TP.v0C; begin end;
procedure TP.v10; begin end;
procedure TP.v14; begin end;
procedure TP.v18; begin end;
procedure TP.v1C; begin end;
procedure TP.v20; begin end;
procedure TP.v24; begin end;
procedure TP.v28; begin end;
procedure TP.v2C; begin end;
procedure TP.v30; begin end;
procedure TP.v34; begin end;
procedure TP.v38; begin end;
procedure TP.v3C; begin end;
procedure TP.v40; begin end;
procedure TP.v44; begin end;
function TP.v48(T: TT; Q: Integer): Boolean; begin Result := False; end;
constructor TD0052F2B8.dep_0052F2B8(P: TP); begin end;
procedure TL.dep_0089DD90(T: TT); begin end;
function TM.dep_0052E74C(P: TP): TObject; begin Result := nil; end;
function TN.dep_0052AEE4(I: Integer; B: Boolean): Boolean; begin Result := False; end;
procedure TX.v00(const S: AnsiString; A, B: Integer); begin end;
function TX.dep_0052F560: Integer; begin Result := 0; end;
function TX.dep_00534C80: Boolean; begin Result := False; end;
function TX.sub_005300B8(P: TP; Q: Integer): Boolean;
var T: TT;
begin
  Result := False;
  if P <> nil then begin
    T := dep_0052F028.dep_0052F2B8(P);
    F24.dep_0089DD90(T);
    if P.v48(T, Q) then begin
      P := P;
      T := TT(F18.dep_0052E74C(P));
      F1C := T;
      F20 := TN(T);
      if dep_0052F560 <> 0 then begin
        if not dep_00534C80 then begin
          v00(SErr, 0, 0);
          Exit;
        end;
        if not F20.dep_0052AEE4(dep_0052F560, 6 in F10) then begin
          v00(SErr, 0, 0);
          Exit;
        end;
      end;
      Result := True;
    end;
  end;
end;
end.
