unit GB0062A42C;
interface
type
TR = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042955C: Boolean;
  procedure dep_0042AD70(var S: AnsiString);
  function dep_00429E48: Single;
end;
TItem = class(TObject)
  F4: Single;
end;
TOb = class(TObject)
  function dep_007CCD38(const S: AnsiString; B: Boolean): TObject;
end;
TA = class(TObject)
  function dep_00828528(I: Integer): TOb;
end;
TL = class(TObject)
  function dep_0078F998(const S1, S2: AnsiString): TOb;
end;
TE = class(TObject)
  function dep_0080C874(const S: AnsiString): TObject;
end;
TW = class(TObject)
  Pad0: array[0..$60-4-1] of Byte;
  F60: TL;
  function dep_00710220: TE;
  function dep_00710238: TA;
end;
PW = ^Pointer;
TX = class(TObject)
  Pad0: array[0..$10-4-1] of Byte;
  F10: Boolean;
  procedure dep_004CC5B4(P: TR);
  procedure dep_0062B6B4;
  function dep_0062B5DC(O: TObject): TItem;
  procedure sub_0062A42C(P: TR);
end;
var dep_008FC414: PW;
implementation
function TR.dep_0042A020: Integer; begin Result := 0; end;
function TR.dep_0042955C: Boolean; begin Result := False; end;
procedure TR.dep_0042AD70(var S: AnsiString); begin end;
function TR.dep_00429E48: Single; begin Result := 0; end;
function TOb.dep_007CCD38(const S: AnsiString; B: Boolean): TObject; begin Result := nil; end;
function TA.dep_00828528(I: Integer): TOb; begin Result := nil; end;
function TL.dep_0078F998(const S1, S2: AnsiString): TOb; begin Result := nil; end;
function TE.dep_0080C874(const S: AnsiString): TObject; begin Result := nil; end;
function TW.dep_00710220: TE; begin Result := nil; end;
function TW.dep_00710238: TA; begin Result := nil; end;
procedure TX.dep_004CC5B4(P: TR); begin end;
procedure TX.dep_0062B6B4; begin end;
function TX.dep_0062B5DC(O: TObject): TItem; begin Result := nil; end;
procedure TX.sub_0062A42C(P: TR);
var A8: TE; AC: TA; A10: TL; S14: AnsiString; B15: Boolean; O1C: TOb; I20, I24: Integer;
  S28, S2C, S30, S34: AnsiString;
  I: Integer; Item: TItem; O: TObject; T: TObject; K: Integer;
begin
  dep_004CC5B4(P);
  dep_0062B6B4;
  if dep_008FC414^ <> nil then begin
    A8 := TW(dep_008FC414^).dep_00710220;
    AC := TW(dep_008FC414^).dep_00710238;
    A10 := TW(dep_008FC414^).F60;
  end else begin
    A8 := nil;
    AC := nil;
    A10 := nil;
  end;
  P.dep_0042A020;
  F10 := P.dep_0042955C;
  for I := 0 to P.dep_0042A020 - 1 do begin
    Item := nil;
    Item := Item; O := O;
    K := P.dep_0042A020;
    if K = 0 then begin
        O := nil;
        O1C := nil;
        B15 := P.dep_0042955C;
        I20 := P.dep_0042A020;
        P.dep_0042AD70(S28);
        P.dep_0042AD70(S2C);
        I24 := P.dep_0042A020;
        P.dep_0042AD70(S30);
        P.dep_0042AD70(S34);
        if AC <> nil then begin
          if B15 then begin
            if I20 > 0 then O := AC.dep_00828528(I20);
            if (O = nil) and (A10 <> nil) then O := A10.dep_0078F998(S28, S2C);
          end else begin
            if I24 > 0 then O1C := AC.dep_00828528(I24);
            if (O1C = nil) and (A10 <> nil) then O1C := A10.dep_0078F998(S30, S34);
            if O1C <> nil then O := O1C.dep_007CCD38(S2C, True);
          end;
        end;
        if O <> nil then Item := dep_0062B5DC(O);
      end else if K = 1 then begin
        P.dep_0042AD70(S14);
        if (A8 <> nil) and (S14 <> '') then begin
          T := A8.dep_0080C874(S14);
          if T <> nil then Item := dep_0062B5DC(T);
        end;
      end;
    if Item = nil then P.dep_00429E48
    else Item.F4 := P.dep_00429E48;
  end;
end;
end.
