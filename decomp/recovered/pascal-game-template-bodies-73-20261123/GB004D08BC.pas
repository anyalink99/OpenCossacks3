unit GB004D08BC;
interface
type
TP = class(TObject)
  function dep_00890CCC: Pointer;
end;
TQ = class(TObject)
  function dep_004E9BEC: Pointer;
end;
TL = class(TObject)
  Pad0: array[4..$43] of Byte;
  F44: TP;
  Pad1: array[$48..$57] of Byte;
  F58: TL;
  Pad2: array[$5C..$9F] of Byte;
  FA0: Integer;
  FA4: TP;
  FA8, FAC, FB0, FB4, FB8: Single;
  FBC: Boolean;
  Pad3: array[$BD..$BF] of Byte;
  FC0, FC4, FC8: TQ;
  FCC: Byte;
  procedure dep_004C9F24;
  function dep_004CA154: Pointer;
end;
TLst = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TL;
end;
TV = class(TObject)
  Pad0: array[4..$43] of Byte;
  F44: TLst;
  procedure sub_004D08BC(MaxN: Integer);
end;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFB8C(Cap: Integer); stdcall;
procedure dep_004AFB6C(Cap: Integer); stdcall;
procedure dep_004AFD7C(M: Pointer); stdcall;
procedure dep_004AFD3C(Light, PName: Integer; Params: Pointer); stdcall;
procedure dep_004AFD34(Light, PName: Integer; Param: Single); stdcall;
implementation
function TP.dep_00890CCC: Pointer; begin Result := nil; end;
function TQ.dep_004E9BEC: Pointer; begin Result := nil; end;
procedure TL.dep_004C9F24; begin end;
function TL.dep_004CA154: Pointer; begin Result := nil; end;
function TLst.dep_0089DF30(I: Integer): TL; begin Result := nil; end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFB8C(Cap: Integer); stdcall; begin end;
procedure dep_004AFB6C(Cap: Integer); stdcall; begin end;
procedure dep_004AFD7C(M: Pointer); stdcall; begin end;
procedure dep_004AFD3C(Light, PName: Integer; Params: Pointer); stdcall; begin end;
procedure dep_004AFD34(Light, PName: Integer; Param: Single); stdcall; begin end;
procedure TV.sub_004D08BC(MaxN: Integer);
var N, I: Integer; L: TL;
begin
  N := F44.FC;
  if N > MaxN then N := MaxN;
  dep_004AFDCC;
  for I := 0 to N - 1 do begin
    L := F44.dep_0089DF30(I);
    if L <> nil then begin
      if L.FBC then begin
        dep_004AFB8C(L.FA0);
        dep_004AFDBC;
        dep_004AFDCC;
        L.dep_004C9F24;
        if L.FCC = 2 then begin
          dep_004AFD7C(L.dep_004CA154);
          dep_004AFD3C(L.FA0, $1203, L.FA4.dep_00890CCC);
        end else begin
          dep_004AFD7C(L.F58.dep_004CA154);
          dep_004AFD3C(L.FA0, $1203, L.F44.dep_00890CCC);
        end;
        dep_004AFD3C(L.FA0, $1200, L.FC0.dep_004E9BEC);
        dep_004AFD3C(L.FA0, $1201, L.FC4.dep_004E9BEC);
        dep_004AFD3C(L.FA0, $1202, L.FC8.dep_004E9BEC);
        if L.FCC = 0 then begin
          if L.FAC <> 180 then begin
            dep_004AFD3C(L.FA0, $1204, L.FA4.dep_00890CCC);
            dep_004AFD3C(L.FA0, $1205, @L.FA8);
          end;
          dep_004AFD3C(L.FA0, $1206, @L.FAC);
        end else dep_004AFD34(L.FA0, $1206, 180);
        dep_004AFD3C(L.FA0, $1207, @L.FB0);
        dep_004AFD3C(L.FA0, $1208, @L.FB4);
        dep_004AFD3C(L.FA0, $1209, @L.FB8);
      end else dep_004AFB6C(L.FA0);
    end else dep_004AFB6C($4000 + I);
  end;
  dep_004AFDBC;
  for I := N to MaxN - 1 do dep_004AFB6C($4000 + I);
end;
end.
