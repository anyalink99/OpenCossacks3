unit MiniMapRefresh;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TQuad = array[0..3] of TVec3;
TMeth = procedure of object;
TF24 = class(TObject) procedure V0; virtual; abstract; procedure V1; virtual; abstract; procedure V2; virtual; abstract; procedure V3; virtual; abstract; procedure V4; virtual; abstract; procedure V5; virtual; abstract;
  function V18: Integer; virtual; abstract; function V1C: Integer; virtual; abstract; end;
TA = class(TObject) Pad0: array[0..$24-$4-1] of Byte; F24: TF24; procedure dep_004ED22C; end;
TB = class(TObject) procedure dep_004C0710; end;
TO11C = class(TObject) Pad0: array[0..$18-$4-1] of Byte; F18: TVec4; procedure dep_004E9A90(const V: TVec4); end;
{$A1}
T30 = class(TObject) Pad0: array[0..$110-$4-1] of Byte; F110: Byte; F111: Byte; F112: Byte; Pad1: array[0..$114-$113-1] of Byte; F114: Integer; Pad2: array[0..$11C-$118-1] of Byte; F11C: TO11C; Pad3: array[0..$123-$120-1] of Byte; F123: Word; F125: Byte; Pad4: array[0..$1A0-$126-1] of Byte; F1A0: Byte;
  procedure V0; virtual; abstract; procedure V1; virtual; abstract; procedure V2; virtual; abstract; procedure V3; virtual; abstract; procedure V4(X: T30); virtual; abstract;
  procedure dep_004D274C(I: Integer); procedure dep_004D27B4(W: Word); procedure dep_004D27F0(B: Byte); procedure dep_004D2800(B: Byte); procedure dep_004D285C(B: Byte); procedure dep_004D286C(B: Byte); end;
{$A8}
T5C = class(TObject) Pad:array[4..$4f] of Byte; Surface:T30; procedure dep_004CFF0C; end;
T10 = class(TObject) Pad0: array[0..$5C-$4-1] of Byte; F5C: T5C; end;
T44 = class(TObject) procedure dep_00890D34(I: Integer; S: Single); procedure dep_00890C10(A, B, C: Single); end;
T188 = class(TObject) Pad0: array[0..$44-$4-1] of Byte; F44: T44; F48: T44; F4C: T44; Pad1: array[0..$A8-$50-1] of Byte; FA8: Integer; Pad2: array[0..$C8-$AC-1] of Byte; FC8: Byte; Pad3: array[0..$E0-$C9-1] of Byte; FE0: TMeth;
  procedure dep_004CE9E4(B: Byte); procedure dep_004CEA9C(S: Single); procedure dep_004CE8BC(S: Single); procedure dep_004CE890(S: Single);
  procedure V0; virtual; abstract; procedure V1; virtual; abstract; procedure V2; virtual; abstract; procedure V3; virtual; abstract; procedure V4; virtual; abstract; procedure V5; virtual; abstract; procedure V6; virtual; abstract; procedure V7; virtual; abstract; procedure V8; virtual; abstract; procedure V9; virtual; abstract; procedure V10; virtual; abstract; procedure V11; virtual; abstract; procedure V12; virtual; abstract; procedure V13; virtual; abstract; procedure V14; virtual; abstract; procedure W15; virtual; abstract; procedure W16; virtual; abstract; procedure W17; virtual; abstract; procedure W18; virtual; abstract; procedure W19; virtual; abstract; procedure W20; virtual; abstract; procedure W21; virtual; abstract; procedure W22; virtual; abstract; procedure W23; virtual; abstract; procedure W24; virtual; abstract; procedure W25; virtual; abstract; procedure W26; virtual;
  abstract; procedure W27; virtual; abstract; procedure W28; virtual; abstract; procedure W29; virtual; abstract; procedure W30; virtual; abstract; procedure W31; virtual; abstract; procedure W32; virtual; abstract; procedure W33; virtual; abstract; procedure V88; virtual; abstract; procedure V8C; virtual; abstract; end;
TX = class;
T184 = class(TObject) Pad0: array[0..$30-$4-1] of Byte; F30: T30;
procedure Slot0; virtual; abstract; procedure Slot1; virtual; abstract; procedure Slot2; virtual; abstract; procedure Slot3; virtual; abstract; procedure Slot4; virtual; abstract; procedure Slot5; virtual; abstract; procedure Slot6; virtual; abstract; procedure Slot7; virtual; abstract; procedure Slot8; virtual; abstract; procedure Slot9; virtual; abstract; procedure Slot10; virtual; abstract; procedure Slot11; virtual; abstract; procedure Slot12; virtual; abstract; procedure Slot13; virtual; abstract; procedure Slot14; virtual; abstract; procedure RenderView(V:T10); virtual; abstract; procedure RenderImage(V:TA); virtual; abstract;
procedure dep_004D2B84(X: T188); procedure dep_004D2CBC(A: TA; B: TB; C: T10); end;
TV = class(TObject) Pad0: array[0..$64-$4-1] of Byte; F64: Byte; procedure V0; virtual; abstract; procedure V1; virtual; abstract; procedure V2; virtual; abstract; procedure V3; virtual; abstract; procedure V4; virtual; abstract; procedure V5; virtual; abstract; procedure V6; virtual; abstract; procedure V7; virtual; abstract; procedure V8; virtual; abstract; procedure V9; virtual; abstract; procedure V10; virtual; abstract; procedure V11; virtual; abstract; procedure V12; virtual; abstract; procedure V13; virtual; abstract; procedure V38(B: Byte); virtual; abstract; end;
TB0 = class(TObject) Pad0: array[0..$E8-$4-1] of Byte; FE8: TQuad; procedure V0; virtual; abstract; procedure V1; virtual; abstract; procedure V2; virtual; abstract; procedure V3; virtual; abstract; procedure V4; virtual; abstract; procedure V5; virtual; abstract; procedure V6; virtual; abstract; procedure V7; virtual; abstract; procedure V8; virtual; abstract; procedure V9; virtual; abstract; procedure V10; virtual; abstract; procedure V11; virtual; abstract; procedure V12; virtual; abstract; procedure V13; virtual; abstract; procedure V38(B: Boolean); virtual; abstract; end;
T10b = class(TObject) Pad0: array[0..$170-$4-1] of Byte; F170: Byte; end;
TE0 = class(TObject) Pad0: array[0..$10-$4-1] of Byte; F10: T10b; end;
TFA0 = class(TObject) F4: Integer; F8: Integer; end;
TCC = class(TObject) Pad0: array[0..$A0-$4-1] of Byte; FA0: TFA0; Pad1: array[0..$CC-$A4-1] of Byte; FCC: TQuad; Pad2: array[0..$150-$FC-1] of Byte; F150: Byte; procedure dep_00818690(B: Byte); end;
TB4 = class(TObject) Pad0: array[0..$CC-$4-1] of Byte; FCC: TCC; Pad1: array[0..$E0-$D0-1] of Byte; FE0: TE0; end;
T190 = class(TObject) Pad0: array[0..$30-$4-1] of Byte; F30: Byte; procedure dep_004EB804(B: Byte); end;
TC4 = class(TObject) Pad0: array[0..$A0-$4-1] of Byte; FA0: Byte; Pad1: array[0..$190-$A1-1] of Byte; F190: T190; function dep_0081C014: Byte; end;
T144 = class(TObject) Pad0: array[0..$104-$4-1] of Byte; F104: Byte; end;
TColorVector=class(TObject) function dep_00588988: TVec4; end;
TColorOwner=class(TObject) Pad:array[4..$a7] of Byte; Color:TColorVector; end;
T180 = class(TObject) Pad0: array[0..$B0-$4-1] of Byte; FB0: TB0; FB4: TB4; Colors:TColorOwner; Pad1:array[$bc..$c3] of Byte; FC4: TC4; Pad2: array[0..$E8-$C8-1] of Byte; FE8: TV; Pad3: array[0..$138-$EC-1] of Byte; F138: TV; Pad4: array[0..$144-$13C-1] of Byte; F144: T144; Pad5: array[0..$14D-$148-1] of Byte; F14D: Byte; procedure dep_005DB274(B: Byte); end;
TImage = class(TObject) function dep_004EF158:TA; end;
TX = class(TObject) Pad0: array[0..$5C-$4-1] of Byte; F5C: T5C; Pad1: array[$60..$9f] of Byte; Image:TImage; PadC:array[$a4..$17f] of Byte; F180: T180; F184: T184; F188: T188; Pad2:array[$18c..$18f] of Byte; Complete:Boolean; PadX:array[$191..$193] of Byte; Width,Height:Integer; PadY:array[$19c..$203] of Byte; F204: Integer; F208:Integer; PadZ:array[$20c..$227] of Byte; Destination:TB;
  function dep_007763F0: Boolean; procedure dep_007730CC(A: TA; B: TB; P14: T30; P10: T10; PC, P8: Byte); procedure dep_00771CFC; procedure dep_0077621C;
  function dep_00771CE4: T10; procedure dep_007763B4;
  function dep_00771C38:Boolean; procedure dep_00771C0C; procedure dep_00771BE0;
  procedure Refresh;
end;
function dep_0043A1F4(A, B: Integer): Integer;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
implementation
function TX.dep_00771C38:Boolean; begin Result:=False; end;
procedure TX.dep_00771C0C; begin end;
procedure TX.dep_00771BE0; begin end;
function dep_004B004C: Byte; begin Result:=0; end;
function dep_004B016C: Integer; begin Result:=0; end;
function dep_008912AC(R,G,B:Byte):Integer; begin Result:=0; end;
function TImage.dep_004EF158:TA; begin Result:=nil; end;
function TColorVector.dep_00588988:TVec4; begin end;
function dep_0043A1F4(A, B: Integer): Integer; begin Result := 0; end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure TA.dep_004ED22C; begin end;
procedure TB.dep_004C0710; begin end;
procedure TO11C.dep_004E9A90(const V: TVec4); begin end;
procedure T30.dep_004D274C(I: Integer); begin end;
procedure T30.dep_004D27B4(W: Word); begin end;
procedure T30.dep_004D27F0(B: Byte); begin end;
procedure T30.dep_004D2800(B: Byte); begin end;
procedure T30.dep_004D285C(B: Byte); begin end;
procedure T30.dep_004D286C(B: Byte); begin end;
procedure T5C.dep_004CFF0C; begin end;
procedure T44.dep_00890D34(I: Integer; S: Single); begin end;
procedure T44.dep_00890C10(A, B, C: Single); begin end;
procedure T188.dep_004CE9E4(B: Byte); begin end;
procedure T188.dep_004CEA9C(S: Single); begin end;
procedure T188.dep_004CE8BC(S: Single); begin end;
procedure T188.dep_004CE890(S: Single); begin end;
procedure T184.dep_004D2B84(X: T188); begin end;
procedure T184.dep_004D2CBC(A: TA; B: TB; C: T10); begin end;
procedure TCC.dep_00818690(B: Byte); begin end;
procedure T190.dep_004EB804(B: Byte); begin end;
function TC4.dep_0081C014: Byte; begin Result := 0; end;
procedure T180.dep_005DB274(B: Byte); begin end;
function TX.dep_007763F0: Boolean; begin Result := False; end;
procedure TX.dep_007730CC(A: TA; B: TB; P14: T30; P10: T10; PC, P8: Byte); begin end;
procedure TX.dep_00771CFC; begin end;
procedure TX.dep_0077621C; begin end;
function TX.dep_00771CE4: T10; begin Result := nil; end;
procedure TX.dep_007763B4; begin end;
procedure TX.Refresh;
var L5:Boolean; L8,LE,L9,LB,LC,LA: Byte; L18:Integer; R,L7C:TQuad; W:TB4;
begin
  if (F5C=nil) or (F5C.Surface=nil) then Exit;
  if not dep_007763F0 then begin
    try Image.dep_004EF158.dep_004ED22C; Destination.dep_004C0710;
      dep_007730CC(Image.dep_004EF158,Destination,F5C.Surface,dep_00771CE4,1,0);
    except end;
    try F5C.Surface.V4(F5C.Surface); except end;
    Complete:=True; Exit;
  end;
  if (F188=nil) or (F184=nil) then Exit;
  L5:=(F180<>nil) and (F180.FB4<>nil);
  F184.dep_004D2B84(F188);
  F188.V88;
  F188.dep_004CEA9C(0.1);
  F188.dep_004CE8BC(dep_0043A1F4(Width,Height) / 128 * 50);
  F188.dep_004CE890(dep_0043A1F4(F204, F208) * 4);
  F188.F44.dep_00890D34(0, 0);
  F188.F44.dep_00890D34(1, dep_0043A1F4(F204, F208) * 3);
  F188.F44.dep_00890D34(2, 0);
  F188.F48.dep_00890C10(0, -1, 0);
  F188.F4C.dep_00890C10(0, 0, -1);
  F184.F30.F11C.F18 := F180.Colors.Color.dep_00588988;
  if L5 then begin
    W := F180.FB4;
    W := W; W := W; W := W; W := W;
    L7C := W.FCC.FCC;
    dep_004A2188(R[0], -W.FCC.FA0.F4 div 2, 0, -W.FCC.FA0.F8 div 2);
    dep_004A2188(R[1], W.FCC.FA0.F4 div 2, 0, -W.FCC.FA0.F8 div 2);
    dep_004A2188(R[2], W.FCC.FA0.F4 div 2, 0, W.FCC.FA0.F8 div 2);
    dep_004A2188(R[3], -W.FCC.FA0.F4 div 2, 0, W.FCC.FA0.F8 div 2);
    W.FCC.FCC := R;
    F180.FB0.FE8 := R;
    L8 := F180.FC4.dep_0081C014;
    LE := F180.F14D;
    L9 := F180.FC4.F190.F30;
    LA := F180.F144.F104;
    LB := F180.F138.F64;
    LC := F180.FE8.F64;

    F180.F144.F104 := 0;
    F180.dep_005DB274(0);
    F180.FC4.F190.dep_004EB804(0);
    F180.FC4.FA0 := 0;
    F180.F138.V38(0);
    F180.FE8.V38(0);
    with F184.F30 do begin L18:=F114; dep_004D274C(dep_008912AC($26,$26,$26)); end;
  end;
  F180.FB4.FE0.F10.F170:=1; F184.F30.F1A0:=2;
  dep_0077621C;
  try
    if (not dep_00771C38) or ((dep_004B004C=2) and (dep_004B016C <= $D4)) then begin
      dep_00771C0C; F184.RenderView(dep_00771CE4); F184.RenderImage(Image.dep_004EF158);
    end else begin
      dep_00771BE0; F184.dep_004D2CBC(Image.dep_004EF158,Destination,dep_00771CE4);
    end;
  except
    if (dep_00771CE4<>nil) and (dep_00771CE4.F5C<>nil) then dep_00771CE4.F5C.dep_004CFF0C
    else if F5C<>nil then F5C.dep_004CFF0C;
  end;
  dep_007763B4; F188.V8C;
  if L5 then begin
    F180.FB4.FCC.FCC := L7C;
    F180.FB0.FE8 := L7C;
    F180.F144.F104 := LA;
    F180.FC4.FA0 := L8;
    F180.dep_005DB274(LE);
    F180.FC4.F190.dep_004EB804(L9);
    F180.F138.V38(LB);
    F180.FE8.V38(LC);
    F184.F30.dep_004D274C(L18);
  end;
  Complete:=True;
end;
end.
