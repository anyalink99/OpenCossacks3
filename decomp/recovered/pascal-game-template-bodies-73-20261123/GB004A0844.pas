unit GB004A0844;
interface
type
TLoc = packed record
  Sig: Cardinal;
  Hdr: array[0..13] of Byte;
  CompSize: Integer;
  Pad: array[0..3] of Byte;
  NameLen: Word;
  ExtraLen: Word;
  Name: AnsiString;
  Extra: AnsiString;
  Data: AnsiString;
end;
TCen = packed record
  Sig: Cardinal;
  W4: Word;
  H6: array[0..25] of Byte;
  W20, W22, W24: Word;
  D26: Integer;
  Ofs: Integer;
  Name, Extra, Comment: AnsiString;
end;
TEnd = packed record
  Sig: Cardinal;
  W4, W6, W8, WA: Word;
  Size: Integer;
  Offset: Integer;
  CLen: Word;
end;
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  function Write(const Buffer; Count: Longint): Longint; virtual;
  function dep_00427C64: Integer;
end;
{$A1}
TX = class(TObject)
  F4: array of TLoc;
  F8: array of TCen;
  FC: TEnd;
  Pad0: array[0..1] of Byte;
  F24: AnsiString;
  procedure sub_004A0844(S: TS);
end;
{$A8}
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
function TS.Write(const Buffer; Count: Longint): Longint; begin Result := 0; end;
function TS.dep_00427C64: Integer; begin Result := 0; end;
procedure TX.sub_004A0844(S: TS);
var I: Integer;
begin
  for I := 0 to High(F4) do
    with F4[I] do begin
      F8[I].Ofs := S.dep_00427C64;
      S.Write(Sig, 4);
      if Sig = $04034B50 then begin
        S.Write(Hdr, 26);
        S.Write(PChar(Name)^, NameLen);
        S.Write(PChar(Extra)^, ExtraLen);
        S.Write(PChar(Data)^, CompSize);
      end;
    end;
  FC.Offset := S.dep_00427C64;
  for I := 0 to High(F8) do
    with F8[I] do begin
      S.Write(Sig, 4);
      S.Write(W4, 2);
      S.Write(H6, 26);
      S.Write(W20, 2);
      S.Write(W22, 2);
      S.Write(W24, 2);
      S.Write(D26, 4);
      S.Write(Ofs, 4);
      S.Write(PChar(Name)^, Length(Name));
      S.Write(PChar(Extra)^, Length(Extra));
      S.Write(PChar(Comment)^, Length(Comment));
    end;
  with FC do begin
    Sig := $06054B50;
    W4 := 0;
    W6 := 0;
    W8 := High(F4) + 1;
    WA := High(F4) + 1;
    Size := S.dep_00427C64 - Offset;
    CLen := Length(F24);
  end;
  S.Write(FC, 22);
  S.Write(PChar(F24)^, Length(F24));
end;
end.
