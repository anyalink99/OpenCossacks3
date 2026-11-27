unit GB00552748;
interface
type
TItem = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: Integer;
  procedure dep_004C06C0;
end;
TList4 = class(TObject)
  function dep_0089DF30(I: Integer): TItem;
end;
TV = class(TObject)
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
end;
T60 = class(TObject)
  function dep_004FB73C(I: Integer): TV;
end;
TE = class(TObject)
  Pad0: array[4..$5F] of Byte;
  F60: T60;
end;
TC004F6368 = class(TE) end;
TL10 = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: Integer;
  Pad1: array[$10..$1F] of Byte;
  F20: Integer;
  function dep_004FB2F0(I: Integer): TE;
end;
TLC = class(TObject)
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
  procedure V36(S: TObject); virtual;
end;
TX = class(TObject)
  procedure Outer;
end;
procedure dep_004AFD84(A, B: Integer); stdcall;
procedure dep_004AFCDC; stdcall;
implementation
procedure TItem.dep_004C06C0; begin end;
function TList4.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure TV.V0; begin end; procedure TV.V1; begin end; procedure TV.V2; begin end; procedure TV.V3; begin end;
procedure TV.V4; begin end; procedure TV.V5; begin end; procedure TV.V6; begin end; procedure TV.V7; begin end;
procedure TV.V8; begin end; procedure TV.V9; begin end; procedure TV.V10; begin end; procedure TV.V11; begin end;
procedure TV.V12; begin end; procedure TV.V13; begin end; procedure TV.V14; begin end; procedure TV.V15; begin end;
procedure TV.V16; begin end; procedure TV.V17; begin end; procedure TV.V18; begin end; procedure TV.V19; begin end;
procedure TV.V20; begin end;
function T60.dep_004FB73C(I: Integer): TV; begin Result := nil; end;
function TL10.dep_004FB2F0(I: Integer): TE; begin Result := nil; end;
procedure TLC.V0; begin end; procedure TLC.V1; begin end; procedure TLC.V2; begin end; procedure TLC.V3; begin end;
procedure TLC.V4; begin end; procedure TLC.V5; begin end; procedure TLC.V6; begin end; procedure TLC.V7; begin end;
procedure TLC.V8; begin end; procedure TLC.V9; begin end; procedure TLC.V10; begin end; procedure TLC.V11; begin end;
procedure TLC.V12; begin end; procedure TLC.V13; begin end; procedure TLC.V14; begin end; procedure TLC.V15; begin end;
procedure TLC.V16; begin end; procedure TLC.V17; begin end; procedure TLC.V18; begin end; procedure TLC.V19; begin end;
procedure TLC.V20; begin end; procedure TLC.V21; begin end; procedure TLC.V22; begin end; procedure TLC.V23; begin end;
procedure TLC.V24; begin end; procedure TLC.V25; begin end; procedure TLC.V26; begin end; procedure TLC.V27; begin end;
procedure TLC.V28; begin end; procedure TLC.V29; begin end; procedure TLC.V30; begin end; procedure TLC.V31; begin end;
procedure TLC.V32; begin end; procedure TLC.V33; begin end; procedure TLC.V34; begin end; procedure TLC.V35; begin end;
procedure TLC.V36(S: TObject); begin end;
procedure dep_004AFD84(A, B: Integer); stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure TX.Outer;
var L4: TList4; L8: Integer; LC: TLC; L10: TL10;
  procedure sub_00552748(S: TObject);
  var I: Integer;
  begin
    if L4.dep_0089DF30(L8).F8 = 0 then begin
      L4.dep_0089DF30(L8).dep_004C06C0;
      if L4.dep_0089DF30(L8).F8 = 0 then Exit;
    end;
    begin
      dep_004AFD84(L4.dep_0089DF30(L8).F8, $1300);
      try
        LC.V36(TObject(Integer(S) * 1));
        if L10.F20 = 0 then
          for I := 0 to L10.FC - 1 do
            if L10.dep_004FB2F0(I) is TC004F6368 then begin
              L10.dep_004FB2F0(I).F60.dep_004FB73C(L8).V20;
              L10.dep_004FB2F0(I).F60.dep_004FB73C(L8).V18;
            end;
      finally
        dep_004AFCDC;
      end;
    end;
  end;
begin
  L4 := nil; L8 := 0; LC := nil; L10 := nil;
  sub_00552748(nil);
end;
end.
