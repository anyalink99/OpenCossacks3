unit GB0086BD00;
interface
type
TQ = array[0..3] of Single;
TW0 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  procedure dep_00896F1C(const P0: AnsiString; const P1: TQ; N: Integer);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
end;
TV0086BD00 = class(TObject)
  Pad0: array[0..$183] of Byte;
  F188: Byte;
  F189: Byte;
  F18C: Integer;
  F190: Integer;
  Pad1: array[0..7] of Byte;
  F19C: TQ;
  F1AC: TQ;
  F1BC: AnsiString;
  F1C0: AnsiString;
  Pad3: array[0..4] of Byte;
  F1C9: Boolean;
  F1CC: TQ;
  F1DC: TQ;
  F1EC: TQ;
  F1FC: TQ;
  procedure dep_0086A4CC(S: TW0);
  procedure sub_0086BD00(S: TW0);
end;
var
  dep_008FACF4: array[Byte] of AnsiString;
  dep_008FACD4: array[Byte] of AnsiString;
implementation
procedure TW0.dep_008971C4(const P0: AnsiString; const P1: AnsiString); begin end;
procedure TW0.dep_008970B0(const P0: AnsiString; P1: Integer); begin end;
procedure TW0.dep_00896F1C(const P0: AnsiString; const P1: TQ; N: Integer); begin end;
procedure TW0.dep_00896E90(const P0: AnsiString; P1: Boolean); begin end;
procedure TV0086BD00.dep_0086A4CC(S: TW0); begin end;
procedure TV0086BD00.sub_0086BD00(S: TW0);
begin
  if S <> nil then begin
    dep_0086A4CC(S);
    S.dep_008971C4('TextVAlign', dep_008FACF4[F188]);
    S.dep_008971C4('TextHAlign', dep_008FACD4[F189]);
    S.dep_008970B0('TextOffsetX', F18C);
    S.dep_008970B0('TextOffsetY', F190);
    S.dep_008971C4('Caption', F1C0);
    S.dep_00896F1C('TextColor', F19C, 4);
    S.dep_00896F1C('TextBlinkColor', F1AC, 4);
    S.dep_008971C4('FontName', F1BC);
    S.dep_00896E90('Formatted', F1C9);
    S.dep_00896F1C('FormatColAtt', F1CC, 4);
    S.dep_00896F1C('FormatColInf', F1DC, 4);
    S.dep_00896F1C('FormatColExt', F1EC, 4);
    S.dep_00896F1C('FormatColWar', F1FC, 4);
  end;
end;
end.
