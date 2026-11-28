unit GB008CC4F0;
{$G+}
interface
uses Variants, GC008CC4F0;
type
TSym = class(TObject)
    procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  function GetName: string; virtual;
  function dep_0051F254: Boolean;
  function dep_0051F28C: Boolean;
end;
TDbg = class(TObject)
    procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure V42; virtual;
  procedure V43; virtual;
  procedure V44; virtual;
  procedure V45; virtual;
  procedure V46; virtual;
  procedure V47; virtual;
  procedure V48; virtual;
  procedure V49; virtual;
  function Active: Boolean; virtual;
end;
TSymTab = class(TObject)
  function dep_0051B770(const S: string; var Sym: TSym; var V: Variant): Boolean;
end;
TSynEdit = class(TObject)
  Pad: array[0..$80-5] of Byte;
  FHint: string;
  Pad2: array[0..$278-$84-1] of Byte;
  FLineHeight: Integer;
  function dep_0048B678(const P: TPoint): TPoint;
  procedure dep_0048BC84(V: Boolean);
end;
TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
TFormDWSDebugger = class(TObject)
  Pad: array[0..$390-5] of Byte;
  F390: TDbg;
  Pad2: array[0..$3B0-$394-1] of Byte;
  F3B0: TSymTab;
  function dep_008CB514: Boolean;
  function dep_008CC3A8(Sender: TObject): string;
  procedure SynEditMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
end;
implementation
procedure TSym.V0; begin end;
procedure TSym.V1; begin end;
procedure TSym.V2; begin end;
procedure TSym.V3; begin end;
procedure TSym.V4; begin end;
procedure TSym.V5; begin end;
procedure TSym.V6; begin end;
function TSym.GetName: string; begin end;
function TSym.dep_0051F254: Boolean; begin Result := False; end;
function TSym.dep_0051F28C: Boolean; begin Result := False; end;
procedure TDbg.V0; begin end;
procedure TDbg.V1; begin end;
procedure TDbg.V2; begin end;
procedure TDbg.V3; begin end;
procedure TDbg.V4; begin end;
procedure TDbg.V5; begin end;
procedure TDbg.V6; begin end;
procedure TDbg.V7; begin end;
procedure TDbg.V8; begin end;
procedure TDbg.V9; begin end;
procedure TDbg.V10; begin end;
procedure TDbg.V11; begin end;
procedure TDbg.V12; begin end;
procedure TDbg.V13; begin end;
procedure TDbg.V14; begin end;
procedure TDbg.V15; begin end;
procedure TDbg.V16; begin end;
procedure TDbg.V17; begin end;
procedure TDbg.V18; begin end;
procedure TDbg.V19; begin end;
procedure TDbg.V20; begin end;
procedure TDbg.V21; begin end;
procedure TDbg.V22; begin end;
procedure TDbg.V23; begin end;
procedure TDbg.V24; begin end;
procedure TDbg.V25; begin end;
procedure TDbg.V26; begin end;
procedure TDbg.V27; begin end;
procedure TDbg.V28; begin end;
procedure TDbg.V29; begin end;
procedure TDbg.V30; begin end;
procedure TDbg.V31; begin end;
procedure TDbg.V32; begin end;
procedure TDbg.V33; begin end;
procedure TDbg.V34; begin end;
procedure TDbg.V35; begin end;
procedure TDbg.V36; begin end;
procedure TDbg.V37; begin end;
procedure TDbg.V38; begin end;
procedure TDbg.V39; begin end;
procedure TDbg.V40; begin end;
procedure TDbg.V41; begin end;
procedure TDbg.V42; begin end;
procedure TDbg.V43; begin end;
procedure TDbg.V44; begin end;
procedure TDbg.V45; begin end;
procedure TDbg.V46; begin end;
procedure TDbg.V47; begin end;
procedure TDbg.V48; begin end;
procedure TDbg.V49; begin end;
function TDbg.Active: Boolean; begin Result := False; end;
function TSymTab.dep_0051B770(const S: string; var Sym: TSym; var V: Variant): Boolean; begin Result := False; end;
function TSynEdit.dep_0048B678(const P: TPoint): TPoint; begin end;
procedure TSynEdit.dep_0048BC84(V: Boolean); begin end;
function TFormDWSDebugger.dep_008CB514: Boolean; begin Result := False; end;
function TFormDWSDebugger.dep_008CC3A8(Sender: TObject): string; begin end;
procedure TFormDWSDebugger.SynEditMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var Sym: TSym; P: TPoint; V: Variant;
begin
  TSynEdit(Sender).FHint := '';
  if not dep_008CB514 and F390.Active then
  begin
    if F3B0.dep_0051B770(dep_008CC3A8(Sender), Sym, V) then
    begin
      if Sym.dep_0051F254 or Sym.dep_0051F28C then
      begin
        P := dep_00900070.dep_00496C34;
        with TSynEdit(Sender) do
        begin
          FHint := string(V) + #13 + Sym.GetName;
          Dec(P.Y, (FLineHeight + 1) * 3);
          if dep_0048B678(P).Y < 0 then
            P := dep_00900070.dep_00496C34;
        end;
      end
      else
      begin
        P := dep_00900070.dep_00496C34;
        with TSynEdit(Sender) do
        begin
          FHint := Sym.GetName;
          Dec(P.Y, (FLineHeight + 1) * 2);
          if dep_0048B678(P).Y < 0 then
            P := dep_00900070.dep_00496C34;
        end;
      end;
      TSynEdit(Sender).dep_0048BC84(True);
      dep_00900034.dep_0047D894(P);
    end
    else
      dep_00900034.dep_0047D594;
  end;
end;
end.
