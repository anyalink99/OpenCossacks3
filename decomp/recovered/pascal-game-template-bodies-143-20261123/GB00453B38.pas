unit GB00453B38;
interface
type
  TRect = record Left, Top, Right, Bottom: Integer; end;
  PRect = ^TRect;
  TNMHdr = record hwndFrom: Cardinal; idFrom: Cardinal; code: Integer; end;
  PNMHdr = ^TNMHdr;
  TNMCustomDraw = record hdr: TNMHdr; dwDrawStage: Cardinal; hdc: Cardinal; rc: TRect; dwItemSpec: Cardinal; uItemState: Cardinal; lItemlParam: Integer; end;
  PNMCustomDraw = ^TNMCustomDraw;
  TWMNotify = record Msg: Cardinal; IDCtrl: Integer; NMHdr: PNMHdr; Result: Integer; end;
  TTE = (te0, te1);
  TThemedElementDetails = record Element: TTE; Part, State: Integer; end;
  PThemedElementDetails = ^TThemedElementDetails;
  TTB = (tb0, tb1, tb2, tb3, tb4, tb5, tb6, tb7, tb8, tb9, tb10, tb11, tb12, tb13, tb14, tb15, tb16, tb17, tb18, tb19, tb20, tb21, tb22, tb23, tb24, tb25, tb26, tb27, tb28, tb29, tb30, tb31, tb32, tb33, tb34, tb35, tb36, tb37, tb38, tb39, tb40);
  TTS = class(TObject)
    function dep_00460C7C: Boolean;
    function dep_00460E14(Window: Cardinal; Target: Cardinal; Details: PThemedElementDetails; OnlyIfTransparent: Boolean; Bounds: PRect): Boolean;
    function dep_00461154(D: TTB): TThemedElementDetails;
  end;
  TX = class(TObject)
    Pad0: array[0..$208-5] of Byte;
    F208: Boolean;
    procedure Dy0; dynamic;
    procedure Dy1; dynamic;
    procedure Dy2; dynamic;
    procedure Dy3; dynamic;
    procedure Dy4; dynamic;
    procedure Dy5; dynamic;
    procedure Dy6; dynamic;
    procedure Dy7; dynamic;
    procedure Dy8; dynamic;
    procedure Dy9; dynamic;
    procedure Dy10; dynamic;
    procedure Dy11; dynamic;
    procedure Dy12; dynamic;
    procedure Dy13; dynamic;
    procedure Dy14; dynamic;
    procedure Dy15; dynamic;
    procedure Dy16; dynamic;
    procedure Dy17; dynamic;
    procedure Dy18; dynamic;
    procedure Dy19; dynamic;
    procedure Dy20; dynamic;
    procedure Dy21; dynamic;
    procedure Dy22; dynamic;
    procedure Dy23; dynamic;
    procedure Dy24; dynamic;
    procedure Dy25; dynamic;
    procedure Dy26; dynamic;
    procedure Dy27; dynamic;
    procedure Dy28; dynamic;
    procedure Dy29; dynamic;
    procedure Dy30; dynamic;
    procedure Dy31; dynamic;
    procedure Dy32; dynamic;
    procedure Dy33; dynamic;
    procedure Dy34; dynamic;
    procedure Dy35; dynamic;
    procedure Dy36; dynamic;
    procedure Dy37; dynamic;
    procedure Dy38; dynamic;
    procedure Dy39; dynamic;
    procedure Dy40; dynamic;
    procedure Dy41; dynamic;
    procedure Dy42; dynamic;
    procedure Dy43; dynamic;
    procedure Dy44; dynamic;
    procedure Dy45; dynamic;
    procedure Dy46; dynamic;
    procedure Dy47; dynamic;
    procedure Dy48; dynamic;
    procedure Dy49; dynamic;
    procedure Dy50; dynamic;
    procedure Dy51; dynamic;
    procedure Dy52; dynamic;
    procedure Dy53; dynamic;
    procedure Dy54; dynamic;
    procedure Dy55; dynamic;
    procedure Dy56; dynamic;
    procedure Dy57; dynamic;
    procedure Dy58; dynamic;
    procedure Dy59; dynamic;
    procedure Dy60; dynamic;
    procedure Dy61; dynamic;
    procedure Dy62; dynamic;
    procedure Dy63; dynamic;
    procedure Dy64; dynamic;
    procedure Dy65; dynamic;
    procedure Dy66; dynamic;
    procedure Dy67; dynamic;
    procedure Dy68; dynamic;
    procedure Dy69; dynamic;
    procedure Dy70; dynamic;
    procedure Dy71; dynamic;
    procedure Dy72; dynamic;
    procedure Dy73; dynamic;
    function D75: Boolean; dynamic;
    function dep_0048CCF0(Msg: Cardinal; W, L: Integer): Integer;
    function dep_00492324: Cardinal;
    procedure CNNotify(var Message: TWMNotify); message $BC4E;
    procedure V0; virtual;
    procedure V4; virtual;
    procedure V8; virtual;
    procedure VC; virtual;
    procedure V10; virtual;
    procedure V14; virtual;
    procedure V18; virtual;
    procedure V1C; virtual;
    procedure V20; virtual;
    procedure V24; virtual;
    procedure V28; virtual;
    procedure V2C; virtual;
    procedure V30; virtual;
    procedure V34; virtual;
    procedure V38; virtual;
    procedure V3C; virtual;
    procedure V40; virtual;
    function GetClientRect: TRect; virtual;
  end;
function dep_00460B9C: TTS;
function dep_00408B74(var R: TRect; dx, dy: Integer): LongBool; stdcall;
function dep_00408D2C(H, Msg: Cardinal; W, L: Integer): Integer; stdcall;
function dep_00408524(L, T, R, B: Integer): Cardinal; stdcall;
function dep_004086DC(DC, Rgn: Cardinal): Integer; stdcall;
function dep_00408544(H: Cardinal): LongBool; stdcall;
implementation
function TTS.dep_00460C7C: Boolean; begin Result := False; end;
function TTS.dep_00460E14(Window: Cardinal; Target: Cardinal; Details: PThemedElementDetails; OnlyIfTransparent: Boolean; Bounds: PRect): Boolean; begin Result := False; end;
function TTS.dep_00461154(D: TTB): TThemedElementDetails; begin end;
procedure TX.V0; begin end;
procedure TX.V4; begin end;
procedure TX.V8; begin end;
procedure TX.VC; begin end;
procedure TX.V10; begin end;
procedure TX.V14; begin end;
procedure TX.V18; begin end;
procedure TX.V1C; begin end;
procedure TX.V20; begin end;
procedure TX.V24; begin end;
procedure TX.V28; begin end;
procedure TX.V2C; begin end;
procedure TX.V30; begin end;
procedure TX.V34; begin end;
procedure TX.V38; begin end;
procedure TX.V3C; begin end;
procedure TX.V40; begin end;
function TX.GetClientRect: TRect; begin end;
procedure TX.Dy0; begin end;
procedure TX.Dy1; begin end;
procedure TX.Dy2; begin end;
procedure TX.Dy3; begin end;
procedure TX.Dy4; begin end;
procedure TX.Dy5; begin end;
procedure TX.Dy6; begin end;
procedure TX.Dy7; begin end;
procedure TX.Dy8; begin end;
procedure TX.Dy9; begin end;
procedure TX.Dy10; begin end;
procedure TX.Dy11; begin end;
procedure TX.Dy12; begin end;
procedure TX.Dy13; begin end;
procedure TX.Dy14; begin end;
procedure TX.Dy15; begin end;
procedure TX.Dy16; begin end;
procedure TX.Dy17; begin end;
procedure TX.Dy18; begin end;
procedure TX.Dy19; begin end;
procedure TX.Dy20; begin end;
procedure TX.Dy21; begin end;
procedure TX.Dy22; begin end;
procedure TX.Dy23; begin end;
procedure TX.Dy24; begin end;
procedure TX.Dy25; begin end;
procedure TX.Dy26; begin end;
procedure TX.Dy27; begin end;
procedure TX.Dy28; begin end;
procedure TX.Dy29; begin end;
procedure TX.Dy30; begin end;
procedure TX.Dy31; begin end;
procedure TX.Dy32; begin end;
procedure TX.Dy33; begin end;
procedure TX.Dy34; begin end;
procedure TX.Dy35; begin end;
procedure TX.Dy36; begin end;
procedure TX.Dy37; begin end;
procedure TX.Dy38; begin end;
procedure TX.Dy39; begin end;
procedure TX.Dy40; begin end;
procedure TX.Dy41; begin end;
procedure TX.Dy42; begin end;
procedure TX.Dy43; begin end;
procedure TX.Dy44; begin end;
procedure TX.Dy45; begin end;
procedure TX.Dy46; begin end;
procedure TX.Dy47; begin end;
procedure TX.Dy48; begin end;
procedure TX.Dy49; begin end;
procedure TX.Dy50; begin end;
procedure TX.Dy51; begin end;
procedure TX.Dy52; begin end;
procedure TX.Dy53; begin end;
procedure TX.Dy54; begin end;
procedure TX.Dy55; begin end;
procedure TX.Dy56; begin end;
procedure TX.Dy57; begin end;
procedure TX.Dy58; begin end;
procedure TX.Dy59; begin end;
procedure TX.Dy60; begin end;
procedure TX.Dy61; begin end;
procedure TX.Dy62; begin end;
procedure TX.Dy63; begin end;
procedure TX.Dy64; begin end;
procedure TX.Dy65; begin end;
procedure TX.Dy66; begin end;
procedure TX.Dy67; begin end;
procedure TX.Dy68; begin end;
procedure TX.Dy69; begin end;
procedure TX.Dy70; begin end;
procedure TX.Dy71; begin end;
procedure TX.Dy72; begin end;
procedure TX.Dy73; begin end;
function TX.D75: Boolean; begin Result := False; end;
function TX.dep_0048CCF0(Msg: Cardinal; W, L: Integer): Integer; begin Result := 0; end;
function TX.dep_00492324: Cardinal; begin Result := 0; end;
function dep_00460B9C: TTS; begin Result := nil; end;
function dep_00408B74(var R: TRect; dx, dy: Integer): LongBool; stdcall; begin Result := False; end;
function dep_00408D2C(H, Msg: Cardinal; W, L: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00408524(L, T, R, B: Integer): Cardinal; stdcall; begin Result := 0; end;
function dep_004086DC(DC, Rgn: Cardinal): Integer; stdcall; begin Result := 0; end;
function dep_00408544(H: Cardinal): LongBool; stdcall; begin Result := False; end;
procedure TX.CNNotify(var Message: TWMNotify);
var
  P: PNMCustomDraw;
  R: TRect;
  D: TThemedElementDetails;
  N: Integer;
  Rgn: Cardinal;
begin
  if dep_00460B9C.dep_00460C7C then
  begin
    if Message.NMHdr.code = -12 then
    begin
      P := PNMCustomDraw(Message.NMHdr);
      while False and (@P = nil) do ;
      case P.dwDrawStage of
        1: Message.Result := $20;
        $10001:
          begin
            case P.dwItemSpec of
              1:
                begin
                  R := GetClientRect;
                  if D75 and (dep_0048CCF0($129, 0, 0) and 1 = 0) then
                    dep_00408B74(R, -1, -1);
                  dep_00460B9C.dep_00460E14(dep_00492324, P.hdc, nil, False, @R);
                end;
              3:
                begin
                  dep_00408D2C(dep_00492324, $419, 0, Integer(@R));
                  N := 0;
                  if D75 then Inc(N);
                  if not F208 then
                  begin
                    R.Left := GetClientRect.Left + N;
                    R.Right := GetClientRect.Right - N;
                  end
                  else
                  begin
                    R.Top := GetClientRect.Top + N;
                    R.Bottom := GetClientRect.Bottom - N;
                  end;
                  Rgn := dep_00408524(R.Left, R.Top, R.Right, R.Bottom);
                  dep_004086DC(P.hdc, Rgn);
                  D := dep_00460B9C.dep_00461154(tb34);
                  dep_00460B9C.dep_00460E14(dep_00492324, P.hdc, @D, False, nil);
                  dep_00408544(Rgn);
                  dep_004086DC(P.hdc, 0);
                end;
            end;
            Message.Result := 0;
          end;
      else
        Message.Result := 0;
      end;
    end;
  end
  else
    inherited;
end;

end.
