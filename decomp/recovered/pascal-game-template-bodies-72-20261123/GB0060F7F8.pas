unit GB0060F7F8;
interface
type
TStrm = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buffer; Count: Integer): Integer; virtual;
end;
TCanvas = class(TObject)
  procedure dep_00432BE8(X, Y: Integer; C: Integer);
end;
TD00437030 = class(TObject)
  constructor dep_00437030;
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
  procedure SetHeight(V: Integer); virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure SetWidth(V: Integer); virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure SaveToFile(const S: AnsiString); virtual;
  function dep_00437600: TCanvas;
end; TD00437030C = class of TD00437030;
TItem = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
  F24: Integer;
  F28: Integer;
end;
TW1C = class(TObject)
  function dep_00730D6C(I: Integer): TItem;
end;
TA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TW1C;
end;
TW48 = class(TObject)
  function dep_00731360(I: Integer): TA;
end;
TW1A8 = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TW48;
end;
TW4C = class(TObject)
  Pad0: array[0..$1A8-5] of Byte;
  F1A8: TW1A8;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TW4C;
end;
var dep_0043087C: TD00437030C;
function dep_00705944: TG;
function dep_004C3618(const S: AnsiString): Boolean;
function dep_004C32FC(const S: AnsiString; Mode: Word; X: Integer): TStrm;
procedure sub_0060F7F8(const Src, Dst: AnsiString); stdcall;
implementation
procedure TStrm.V0; begin end;
procedure TStrm.V1; begin end;
procedure TStrm.V2; begin end;
function TStrm.Read(var Buffer; Count: Integer): Integer; begin Result := 0; end;
procedure TCanvas.dep_00432BE8(X, Y: Integer; C: Integer); begin end;
constructor TD00437030.dep_00437030; begin end;
procedure TD00437030.V0; begin end;
procedure TD00437030.V1; begin end;
procedure TD00437030.V2; begin end;
procedure TD00437030.V3; begin end;
procedure TD00437030.V4; begin end;
procedure TD00437030.V5; begin end;
procedure TD00437030.V6; begin end;
procedure TD00437030.V7; begin end;
procedure TD00437030.V8; begin end;
procedure TD00437030.V9; begin end;
procedure TD00437030.V10; begin end;
procedure TD00437030.V11; begin end;
procedure TD00437030.V12; begin end;
procedure TD00437030.V14; begin end;
procedure TD00437030.V15; begin end;
procedure TD00437030.V17; begin end;
procedure TD00437030.V18; begin end;
procedure TD00437030.V19; begin end;
procedure TD00437030.SetHeight(V: Integer); begin end;
procedure TD00437030.SetWidth(V: Integer); begin end;
procedure TD00437030.SaveToFile(const S: AnsiString); begin end;
function TD00437030.dep_00437600: TCanvas; begin Result := nil; end;
function TW1C.dep_00730D6C(I: Integer): TItem; begin Result := nil; end;
function TW48.dep_00731360(I: Integer): TA; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function dep_004C32FC(const S: AnsiString; Mode: Word; X: Integer): TStrm; begin Result := nil; end;
procedure sub_0060F7F8(const Src, Dst: AnsiString); stdcall;
var X, Y, W, H, I, J: Integer; Bmp: TD00437030; St: TStrm; A: TA; C: TItem;
begin
  if dep_004C3618(Src) then begin
    St := dep_004C32FC(Src, $20, 0);
    Bmp := dep_0043087C.dep_00437030;
    St.Read(W, 4);
    St.Read(H, 4);
    Bmp.SetWidth(W);
    Bmp.SetHeight(H);
    for I := 0 to W - 1 do
      for J := 0 to H - 1 do begin
        St.Read(X, 4);
        St.Read(Y, 4);
        if (X > -1) and (Y > -1) then begin
          A := dep_00705944.F4C.F1A8.F48.dep_00731360(X);
          if A <> nil then begin
            C := A.F1C.dep_00730D6C(Y);
            if C <> nil then
              Bmp.dep_00437600.dep_00432BE8(I, J, C.F20 + C.F24 shl 8 + C.F28 shl 16)
            else
              Bmp.dep_00437600.dep_00432BE8(I, J, 0);
          end else
            Bmp.dep_00437600.dep_00432BE8(I, J, 0);
        end else
          Bmp.dep_00437600.dep_00432BE8(I, J, 0);
      end;
    Bmp.SaveToFile(Dst);
    Bmp.Destroy;
    St.Free;
  end;
end;
end.
