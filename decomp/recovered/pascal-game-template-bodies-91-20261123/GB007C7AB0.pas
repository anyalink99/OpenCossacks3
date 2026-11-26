unit GB007C7AB0;
interface
type
{$A1}
TP = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Byte;
  F12: Boolean;
end;
TZ = class(TObject)
  Pad0: array[0..$1B8-5] of Byte;
  F1B8: Integer;
end;
TY = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TZ;
  Pad1: array[0..$B8-$A4-1] of Byte;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: Integer;
  Pad2: array[0..$D0-$C8-1] of Byte;
  FD0: Byte;
  Pad3: array[0..$F0-$D1-1] of Byte;
  FF0: Pointer;
  Pad4: array[0..$F8-$F4-1] of Byte;
  FF8: Integer;
  Pad5: array[0..$128-$FC-1] of Byte;
  F128: Byte;
  procedure dep_0056A5FC(A: Pointer);
  procedure dep_0056A0B0(O: TY);
  procedure dep_0056A364;
  procedure dep_00569EB0;
  function dep_0056A5A0: AnsiString;
  procedure dep_00569C6C(const S: AnsiString; B: Boolean);
end;
TF58 = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TY;
end;
TQ = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TP;
  function dep_00846754(P: TP): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TF58;
  Pad1: array[0..$A0-$5C-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..2] of Byte;
  FA4: TY;
  Pad3: array[0..$C8-$A8-1] of Byte;
  FC8: TQ;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  procedure sub_007C7AB0(A: Pointer; C: Boolean);
end;
{$A8}
implementation
procedure TY.dep_0056A5FC(A: Pointer); begin end;
procedure TY.dep_0056A0B0(O: TY); begin end;
procedure TY.dep_0056A364; begin end;
procedure TY.dep_00569EB0; begin end;
function TY.dep_0056A5A0: AnsiString; begin Result := ''; end;
procedure TY.dep_00569C6C(const S: AnsiString; B: Boolean); begin end;
function TQ.dep_00846754(P: TP): Boolean; begin Result := False; end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
procedure TX.sub_007C7AB0(A: Pointer; C: Boolean);
var S: TY; I: Integer; P: TP; AA: Pointer absolute A; CA: Boolean absolute C; PA: Pointer absolute P;
begin
  with FC8 do begin P := F3C; if not dep_00846754(P) then Exit; end;
  begin
    if FA0 then begin
      FA4.dep_0056A5FC(A);
      if P.F12 then
        for I := 1 to dep_004C9D90 - 1 do
          dep_004C9D70(I).sub_007C7AB0(A, False);
    end else if (P.F11 = 0) or (P.F11 = 1) then begin
      FA4.dep_0056A0B0(F58.FA4);
      if F58.FA4.FA0.F1B8 <> FA4.FA0.F1B8 then FA4.dep_0056A364;
    end else if P.F11 = 2 then begin
      with FA4 do begin
        S := Self.F58.FA4;
        FC4 := S.FC4;
        FC0 := S.FC0;
        F128 := S.F128;
        FF8 := S.FF8;
        FB8 := S.FB8;
        FD0 := S.FD0;
        if S.FBC <> -1 then dep_00569EB0;
        dep_00569C6C(S.dep_0056A5A0, True);
      end;
    end else if C or (P.F11 = 3) then
      FA4.dep_0056A5FC(A);
    if P.F12 then
      for I := 1 to dep_004C9D90 - 1 do
        dep_004C9D70(I).sub_007C7AB0(FA4.FF0, False);
  end;
end;
end.
