unit GB00847E88;

{ Source revision (WideDelimiters) of three accepted rows of the native unit IDR `_Unit354` (code 0x8467EC..0x848588).
  The native unit is not identified: no class, VMT or TypeInfo lies in its segment, in this image or in the sibling
  builds that hold the same code (Cossacks 3 editor, Real Warfare and XIII Century editor/engine), and the
  PACKAGEINFO unit list carries no order; the unit name stays the stand-in of round 80 (as in the SwapTable revision).
  * 0x847E88 (game-template-bodies-80-20261123, `GB00847E88.TX.sub_00847E88`): the index of the first string of a
    list between two indices whose trimmed lower-case text starts with the lower-case prefix, else -1. Round 80
    wrote it as a method of a borrowed class view whose fourth virtual method returns a string; that is TStrings.Get
    (TStrings' virtual slot 3), so the routine is a plain function of a string list;
  * the unit finalization 0x84852C (game-template-bodies-140-20261123) and initialization 0x848574
    (game-template-bodies-179-20261123): the compiler's lifecycle of the unit's one initialized WideString.

  The delimiter set 0x8FA7EC is an initialized WideString variable (`WordDelimiters`, identifier not evidenced; value,
  type and placement proved by the compile, owner decision Q-DATA9-1) with the text of OSWSpaceText's line-break
  delimiters. No routine of the image reads it; DCC32 emits its literal in the code section at the declaration point,
  natively 0x847E40, between 0x84757C (round 107, not revised here) and the prefix search, and its InitWideStrings
  table after the finalization (natively 0x848568). }

interface

uses
  Classes;

function sub_00847E88(List: TStrings; const S: string; AFrom, ATo: Integer): Integer;

implementation

uses
  SysUtils;

var
  { identifier not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1).
    The same characters as OSWSpaceText's line-break delimiters. }
  WordDelimiters: WideString = ' .,'#9':;<>?/\|+-*~`''"{}[]()!@#$%^&';

function sub_00847E88(List: TStrings; const S: string; AFrom, ATo: Integer): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := AFrom to ATo do
    if Pos(LowerCase(S), Trim(LowerCase(List[I]))) = 1 then
    begin
      Result := I;
      Break;
    end;
end;

end.
