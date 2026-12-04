unit XVideoPlayer;
{$G+}
interface
uses GCDirectShow9;
type
IGB = interface(IUnknown)
  procedure s3; stdcall;
  procedure s4; stdcall;
  procedure s5; stdcall;
  procedure s6; stdcall;
  procedure s7; stdcall;
  procedure s8; stdcall;
  procedure s9; stdcall;
  procedure s10; stdcall;
  procedure s11; stdcall;
  procedure s12; stdcall;
  function RenderFile(F, P: PWideChar): HResult; stdcall;
end;
IVW = interface(IUnknown)
  procedure w3; stdcall;
  procedure w4; stdcall;
  procedure w5; stdcall;
  procedure w6; stdcall;
  procedure w7; stdcall;
  procedure w8; stdcall;
  function put_WindowStyle(S: Integer): HResult; stdcall;
  procedure w10; stdcall;
  procedure w11; stdcall;
  procedure w12; stdcall;
  procedure w13; stdcall;
  procedure w14; stdcall;
  procedure w15; stdcall;
  procedure w16; stdcall;
  procedure w17; stdcall;
  procedure w18; stdcall;
  procedure w19; stdcall;
  procedure w20; stdcall;
  procedure w21; stdcall;
  procedure w22; stdcall;
  procedure w23; stdcall;
  procedure w24; stdcall;
  procedure w25; stdcall;
  procedure w26; stdcall;
  procedure w27; stdcall;
  procedure w28; stdcall;
  function put_Owner(O: Integer): HResult; stdcall;
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
  F48: WideString;
  F4C: IGB;
  F50: IUnknown;
  F54: IUnknown;
  F58: IUnknown;
  F5C: IVW;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v14; virtual;
  procedure v15; virtual;
  procedure v16; virtual;
  procedure v17; virtual;
  procedure v18; virtual;
  procedure v19; virtual;
  procedure v20; virtual;
  procedure V21; virtual;
  procedure dep_008D20BC;
  procedure dep_008D20D0;
  function sub_008D1F24(S: WideString): Boolean;
end;
procedure dep_008D1F1C;
function dep_00421B78(P: Pointer): HResult; stdcall;
procedure dep_00421B80; stdcall;
function dep_00421B88(const C: TGUID; O: IUnknown; X: Integer; const I: TGUID; out V): HResult; stdcall;
implementation
procedure TX.v0; begin end;
procedure TX.v1; begin end;
procedure TX.v2; begin end;
procedure TX.v3; begin end;
procedure TX.v4; begin end;
procedure TX.v5; begin end;
procedure TX.v6; begin end;
procedure TX.v7; begin end;
procedure TX.v8; begin end;
procedure TX.v9; begin end;
procedure TX.v10; begin end;
procedure TX.v11; begin end;
procedure TX.v12; begin end;
procedure TX.v13; begin end;
procedure TX.v14; begin end;
procedure TX.v15; begin end;
procedure TX.v16; begin end;
procedure TX.v17; begin end;
procedure TX.v18; begin end;
procedure TX.v19; begin end;
procedure TX.v20; begin end;
procedure TX.V21; begin end;
procedure TX.dep_008D20BC; begin end;
procedure TX.dep_008D20D0; begin end;
procedure dep_008D1F1C; begin end;
function dep_00421B78(P: Pointer): HResult; begin Result := 0; end;
procedure dep_00421B80; begin end;
function dep_00421B88(const C: TGUID; O: IUnknown; X: Integer; const I: TGUID; out V): HResult; begin Result := 0; end;
function TX.sub_008D1F24(S: WideString): Boolean;
begin
  Result := False;
  dep_008D20BC;
  F48 := S;
  if F48 = '' then Exit;
  V21;
  if dep_00421B78(nil) <> 1 then
  begin
    dep_008D1F1C;
    Exit;
  end;
  if dep_00421B88(CLSID_FilterGraph, nil, 1, IID_IGraphBuilder, F4C) <> 0 then
  begin
    dep_008D1F1C;
    Exit;
  end;
  if F4C <> nil then
  begin
    if F4C.QueryInterface(IID_IMediaControl, F50) <> 0 then
    begin
      dep_008D1F1C;
      Exit;
    end;
    if F4C.QueryInterface(IID_IVideoWindow, F5C) <> 0 then
    begin
      dep_008D1F1C;
      Exit;
    end;
    if F4C.QueryInterface(IID_IMediaPosition, F54) <> 0 then
    begin
      dep_008D1F1C;
      Exit;
    end;
    if F4C.QueryInterface(IID_IBasicVideo, F58) <> 0 then
    begin
      dep_008D1F1C;
      Exit;
    end;
    if F4C.RenderFile(PWideChar(F48), nil) <> 0 then
    begin
      dep_008D1F1C;
      Exit;
    end;
    if F5C <> nil then
    begin
      F5C.put_Owner(F44);
      F5C.put_WindowStyle($44000000);
      dep_008D20D0;
      Result := True;
    end;
  end;
  dep_00421B80;
end;
end.
