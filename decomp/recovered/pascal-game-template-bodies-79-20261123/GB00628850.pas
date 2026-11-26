unit GB00628850;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042955C: Boolean;
  function dep_0042AD70: AnsiString;
  procedure dep_004294D4(var Buf; Count: Integer);
end;
TM = class(TObject)
  function dep_0080C874(const S: AnsiString): TObject;
end;
TG = class(TObject)
  function dep_00710220: TM;
end;
PG = ^TG;
TV = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Boolean;
  procedure dep_00629D7C;
  procedure dep_004CC5B4(R: TR);
  procedure dep_00629C6C(X: TObject; const V: TVec3);
  procedure sub_00628850(R: TR);
end;
var dep_008FC414: PG;
implementation
function TR.dep_0042A020: Integer; begin Result := 0; end;
function TR.dep_0042955C: Boolean; begin Result := False; end;
function TR.dep_0042AD70: AnsiString; begin end;
procedure TR.dep_004294D4(var Buf; Count: Integer); begin end;
function TM.dep_0080C874(const S: AnsiString): TObject; begin Result := nil; end;
function TG.dep_00710220: TM; begin Result := nil; end;
procedure TV.dep_00629D7C; begin end;
procedure TV.dep_004CC5B4(R: TR); begin end;
procedure TV.dep_00629C6C(X: TObject; const V: TVec3); begin end;
procedure TV.sub_00628850(R: TR);
var M: TM; I: Integer; S: AnsiString; V: TVec3; X: TObject;
begin
  dep_00629D7C;
  M := dep_008FC414^.dep_00710220;
  dep_004CC5B4(R);
  R.dep_0042A020;
  F10 := R.dep_0042955C;
  for I := 0 to R.dep_0042A020 - 1 do begin
    S := R.dep_0042AD70;
    R.dep_004294D4(V, 12);
    if (M <> nil) and (S <> '') then begin
      X := M.dep_0080C874(S);
      if X <> nil then dep_00629C6C(X, V);
    end;
  end;
end;
end.
