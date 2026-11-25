unit GB007C78B0;
interface
type
TB = class(TObject)
  Pad0: array[0..$1B8-5] of Byte;
  F1B8: Integer;
end;
TA = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TB;
  Pad1: array[0..$B8-$A4-1] of Byte;
  FB8, FBC, FC0, FC4: Integer;
  FC8: Integer;
  FCC: Integer;
  FD0: Byte;
  Pad2: array[0..$F8-$D1-1] of Byte;
  FF8: Integer;
  Pad3: array[0..$128-$FC-1] of Byte;
  F128: Byte;
  procedure dep_0056A5F4(const S: AnsiString);
  procedure dep_0056A0B0(X: TA);
  procedure dep_0056A364;
  procedure dep_00569EB0;
  function dep_0056A5A0: AnsiString;
  procedure dep_00569C6C(const S: AnsiString; B: Boolean);
end;
TP = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Byte;
  F12: Boolean;
end;
TQ = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TP;
  function dep_00846754(P: TP): Boolean;
end;
TV = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TV;
  Pad1: array[0..$A0-$5C-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..2] of Byte;
  FA4: TA;
  Pad3: array[0..$C8-$A8-1] of Byte;
  FC8: TQ;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TV;
  procedure sub_007C78B0(const A: AnsiString);
end;
implementation
procedure TA.dep_0056A5F4(const S: AnsiString); begin end;
procedure TA.dep_0056A0B0(X: TA); begin end;
procedure TA.dep_0056A364; begin end;
procedure TA.dep_00569EB0; begin end;
function TA.dep_0056A5A0: AnsiString; begin end;
procedure TA.dep_00569C6C(const S: AnsiString; B: Boolean); begin end;
function TQ.dep_00846754(P: TP): Boolean; begin Result := False; end;
function TV.dep_004C9D90: Integer; begin Result := 0; end;
function TV.dep_004C9D70(I: Integer): TV; begin Result := nil; end;
procedure TV.sub_007C78B0(const A: AnsiString);
var P: TP; I: Integer; C: Byte; D, Src: TA;
begin
  P := FC8.F3C;
  if FC8.dep_00846754(P) then begin
    if FA0 then begin
      FA4.dep_0056A5F4(A);
      if P.F12 then
        for I := 1 to dep_004C9D90 - 1 do
          dep_004C9D70(I).sub_007C78B0(A);
    end else begin
      C := P.F11;
      if (C = 0) or (C = 1) then begin
        FA4.dep_0056A0B0(F58.FA4);
        if F58.FA4.FA0.F1B8 <> FA4.FA0.F1B8 then FA4.dep_0056A364;
      end else if C = 2 then begin
        D := FA4;
        Src := F58.FA4;
        D.FC4 := Src.FC4;
        D.FC0 := Src.FC0;
        D.F128 := Src.F128;
        D.FF8 := Src.FF8;
        D.FB8 := Src.FB8;
        D.FD0 := Src.FD0;
        if Src.FBC <> -1 then D.dep_00569EB0;
        D.dep_00569C6C(Src.dep_0056A5A0, True);
      end else if C = 3 then
        FA4.dep_0056A5F4(A);
    end;
    if P.F12 then
      for I := 1 to dep_004C9D90 - 1 do
        dep_004C9D70(I).sub_007C78B0(FA4.dep_0056A5A0);
  end;
end;
end.
