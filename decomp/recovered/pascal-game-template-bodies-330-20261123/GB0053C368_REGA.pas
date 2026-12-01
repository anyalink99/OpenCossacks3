unit GB0053C368_REGA;

{ OSWBitmapFont: TOSWCustomBitmapFont.TextWidth - width in pixels of the first line of a text; with ParseTags the
  %tag(arg)% markup is skipped and a %<font tag>(name)% tag switches the font. }

interface

uses
  Classes, GC0053C368_REGA;

type
  TProgressTimes = record
    deltaTime, newTime: Double;
  end;

  { OSWScene base components (as in CL3's OSWSceneObjects declarations) }
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual;
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure NotifyChange(Sender: TObject); virtual;
  end;

  { OSWBitmapFont.TOSWCustomBitmapFont (VMT 0053AE94, size 54h, parent TOSWUpdateAbleComponent); fields from its
    Create 0053C250 and the published HSpace/VSpace properties of TOSWBitmapFont (fields 34h/38h, default 1) }
  TOSWCustomBitmapFont = class(TOSWUpdateAbleComponent)
  private
    FGlyphs: TObject;                            { 30: created in Create }
    FHSpace: Integer;                            { 34: extra pixels after each glyph }
    FVSpace: Integer;                            { 38 }
  public
    function dep_0053C340(Ch: Integer): Integer; { glyph width, 0 when the glyph is missing }
    function dep_0053D098(const Name: string): TOSWCustomBitmapFont; { font by name }
    function TextWidth(const S: string; ParseTags: Boolean): Integer;
  end;

var
  dep_00903000: string;                          { name of the font-switch tag }

function dep_0040BE30(const S1, S2: string): Boolean;   { SysUtils.SameText }

implementation

procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes);
begin
end;

procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject);
begin
end;

function dep_0040BE30(const S1, S2: string): Boolean;
begin
  Result := S1 = S2;
end;

function TOSWCustomBitmapFont.dep_0053C340(Ch: Integer): Integer;
begin
  Result := 0;
end;

function TOSWCustomBitmapFont.dep_0053D098(const Name: string): TOSWCustomBitmapFont;
begin
  Result := Self;
end;

function TOSWCustomBitmapFont.TextWidth(const S: string; ParseTags: Boolean): Integer;
var
  I, Len: Integer;
  C: Char;
  Font: TOSWCustomBitmapFont;
  RE: TC004AAC98;
begin
  if ParseTags then
  begin
    RE := TC004AAC98.dep_004AB874;
    RE.Expression := '%([\w]*?)\((.*?)\)%';
    RE.InputString := S;
  end;
  I := 1;
  Result := 0;
  Font := Self;
  Len := Length(S);
  while I <= Len do
  begin
    { %tag(arg)% markup }
    if ParseTags and (S[I] = '%') and RE.dep_004AEDE0(I) and (RE.MatchPos[0] = I) then
    begin
      if dep_0040BE30(dep_00903000, RE.Match[1]) then
        Font := dep_0053D098(RE.Match[2]);
      I := RE.MatchPos[0] + RE.MatchLen[0];
      Continue;
    end;
    { control characters: end of line, tabulator }
    case S[I] of
      #0..#31:
        begin
          C := S[I];
          if C = #13 then
            Break;
          if C = #9 then
            if Font.dep_0053C340(9) > 0 then
              Result := Result + Font.dep_0053C340(9) + Font.FHSpace
            else if Font.dep_0053C340(32) > 0 then
              Result := Result + Font.dep_0053C340(32) + Font.FHSpace;
          Inc(I);
          Continue;
        end;
    end;
    { printable glyph }
    if Font.dep_0053C340(Ord(S[I])) > 0 then
      Result := Result + Font.dep_0053C340(Ord(S[I])) + Font.FHSpace;
    Inc(I);
  end;
  if ParseTags then
    RE.Free;
end;

end.
