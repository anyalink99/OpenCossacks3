unit GB00734BFC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = class(TObject)
  function dep_005B4110(A, B: Single): Single;
  function dep_005B4134(A, B: Single): TVec3;
  function dep_005B4148: Single;
  function dep_005B412C: TVec3;
  function dep_005B4180: SmallInt;
  function dep_005B40A8: Boolean;
  function dep_005B419C: AnsiString;
end;
TCC = class(TObject)
  Pad0: array[4..$163] of Byte;
  F164: Integer;
end;
TEl = class(TObject)
  Pad0: array[4..$CB] of Byte;
  FCC: TCC;
end;
TG = class(TObject)
  Pad0: array[4..$E3] of Byte;
  FE4: Integer;
  FE8: TVec3;
  FF4: Single;
  Pad1: array[$F8..$103] of Byte;
  F104: Boolean;
  Pad2: array[$105..$19F] of Byte;
  F1A0: Boolean;
  function dep_007B1F4C: Integer;
  function dep_007B1D58(I: Integer): TEl;
  procedure dep_007B50B8;
end;
TOb = class(TObject)
  function dep_0074B088(A, B: Integer): Integer;
end;
TM = class(TObject)
  function dep_00747558(const S: AnsiString): Integer;
  function dep_007481E0(X: Integer): TOb;
end;
TX70 = class(TObject)
  Pad0: array[4..$167] of Byte;
  F168: TM;
end;
TV = class(TObject)
  Pad0: array[4..$6F] of Byte;
  F70: TX70;
  Pad1: array[$74..$13B] of Byte;
  F13C: Integer;
  F140, F144: Single;
  function sub_00734BFC(R: TR): Boolean;
  procedure dep_00734250(R: TR; var G: TG; var X: Integer);
end;
implementation
function TR.dep_005B4110(A, B: Single): Single; begin Result := 0; end;
function TR.dep_005B4134(A, B: Single): TVec3; begin end;
function TR.dep_005B4148: Single; begin Result := 0; end;
function TR.dep_005B412C: TVec3; begin end;
function TR.dep_005B4180: SmallInt; begin Result := 0; end;
function TR.dep_005B40A8: Boolean; begin Result := False; end;
function TR.dep_005B419C: AnsiString; begin Result := ''; end;
function TG.dep_007B1F4C: Integer; begin Result := 0; end;
function TG.dep_007B1D58(I: Integer): TEl; begin Result := nil; end;
procedure TG.dep_007B50B8; begin end;
function TOb.dep_0074B088(A, B: Integer): Integer; begin Result := 0; end;
function TM.dep_00747558(const S: AnsiString): Integer; begin Result := 0; end;
function TM.dep_007481E0(X: Integer): TOb; begin Result := nil; end;
procedure TV.dep_00734250(R: TR; var G: TG; var X: Integer); begin end;
function TV.sub_00734BFC(R: TR): Boolean;
var RA: Boolean absolute Result; S: AnsiString; G: TG; X: Integer; I: Integer; A, B: Integer; O: TOb; T: Integer;
begin
  Result := False;
  Self := Self;
  Self := Self;
  Self := Self;
  Self := Self;
  Self := Self;
  R := R;
  R := R;
  R := R;
  R := R;
  I := I;
  I := I;
  I := I;
  I := I;
  I := I;
  I := I;
  dep_00734250(R, G, X);
  if G = nil then Exit;
  if F13C > 0 then begin
    G.FF4 := R.dep_005B4110(F140, F144);
    G.FE8 := R.dep_005B4134(F140, F144);
  end else begin
    G.FF4 := R.dep_005B4148;
    G.FE8 := R.dep_005B412C;
  end;
  G.FE4 := R.dep_005B4180;
  G.F104 := R.dep_005B40A8;
  G.F1A0 := R.dep_005B40A8;
  if TG(Pointer(G)).F1A0 then
    for I := 0 to R.dep_005B4180 - 1 do begin
      S := R.dep_005B419C;
      if S <> '' then begin
        A := R.dep_005B4180;
        B := R.dep_005B4180;
        if G.dep_007B1F4C > I then begin
          T := F70.F168.dep_00747558(S);
          O := F70.F168.dep_007481E0(T);
          if O <> nil then G.dep_007B1D58(I).FCC.F164 := O.dep_0074B088(A, B);
        end;
      end;
    end;
  G.dep_007B50B8;
  Result := True;
end;
end.
