unit GB00789008;
interface
type
TT = class(TObject)
  FX: Integer;
  function dep_004ED28C: Integer;
  function dep_004ED284: Boolean;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  function dep_V14: Integer; virtual; abstract;
end;
TR = class(TObject)
  Pad0: array[0..$10-4-1] of Byte;
  F10: Integer;
  procedure dep_004C0710;
  procedure dep_004C18C0(Target: Integer; H: Integer; A, B, C, D: Integer);
end;
TM = class(TObject)
  function dep_004EF158: TT;
end;
TD = class(TObject)
  Pad0: array[0..$A0-4-1] of Byte;
  FA0: TM;
end;
TX = class(TObject)
  Pad0: array[0..$DC-4-1] of Byte;
  FDC: TD;
  Pad1: array[$E0..$107] of Byte;
  F108: TR;
  procedure sub_00789008(T: TObject; Target: Integer);
end;
implementation
uses GC00901B8D, GC00902C00;
procedure dep_004AFC34(Target, Level, IFormat, W, H, Border, Format, AType: Integer; P: Pointer); stdcall; begin end;
function TT.dep_004ED28C: Integer; begin Result := 0; end;
function TT.dep_004ED284: Boolean; begin Result := False; end;
procedure TR.dep_004C0710; begin end;
procedure TR.dep_004C18C0(Target: Integer; H: Integer; A, B, C, D: Integer); begin end;
function TM.dep_004EF158: TT; begin Result := nil; end;
procedure TX.sub_00789008(T: TObject; Target: Integer);
var F: Integer;
begin
  T := T;
  T := T;
  T := T;
  if T = FDC.FA0.dep_004EF158 then
    with F108, TT(T) do
    begin
      F := FX;
      F := F10;
      F := dep_004ED28C;
      dep_004AFC34(Target, 0, F, 512, 512, 0, $1907, $1401, nil);
      if dep_00901B8D then
      begin
        if dep_004ED284 then
          dep_00902C00(Target);
        dep_004C0710;
        dep_004C18C0(Target, dep_V14, 512, 512, F10, 0);
      end;
    end;
end;
end.
