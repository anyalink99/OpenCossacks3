unit GB007333AC;
interface
type
TS = set of 0..7;
TE = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: TObject;
  Pad1: array[0..$B8-$B4-1] of Byte;
  FB8: Single;
  Pad2: array[0..$C0-$BC-1] of Byte;
  FC0: Single;
  FC4: Single;
  Pad3: array[0..$188-$C8-1] of Byte;
  F188: Integer;
  Pad4: array[0..$190-$18C-1] of Byte;
  F190: TS;
end;
TArr = array[0..1000] of Pointer;
PArr = ^TArr;
TLst = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
end;
TH = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: TLst;
end;
TG = class(TObject)
  function dep_00710238: TH;
end;
TW = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure dep_005B4620(const Buf; Count: Integer);
  procedure dep_005B4594(const Buf; Count: Integer; P: Integer);
  procedure dep_005B4788(A: Integer);
  procedure dep_005B4774(A: Integer);
  procedure dep_005B46E0(A, B, C: Single);
  procedure dep_005B468C(A: Single);
end;
TV007333AC = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TG;
  Pad1: array[0..$F1-$74-1] of Byte;
  FF1: Byte;
  Pad2: array[0..$F4-$F2-1] of Byte;
  FF4: TW;
  Pad3: array[0..$12C-$F8-1] of Byte;
  F12C: Integer;
  F130: Boolean;
  Pad4: array[0..$13C-$131-1] of Byte;
  F13C: Integer;
  F140: Single;
  F144: Single;
  procedure dep_00734134(W: TW; O: TObject);
  procedure sub_007333AC;
end;
implementation
function TG.dep_00710238: TH; begin Result := nil; end;
procedure TW.dep_005B4620(const Buf; Count: Integer); begin end;
procedure TW.dep_005B4594(const Buf; Count: Integer; P: Integer); begin end;
procedure TW.dep_005B4788(A: Integer); begin end;
procedure TW.dep_005B4774(A: Integer); begin end;
procedure TW.dep_005B46E0(A, B, C: Single); begin end;
procedure TW.dep_005B468C(A: Single); begin end;
procedure TV007333AC.dep_00734134(W: TW; O: TObject); begin end;
procedure TV007333AC.sub_007333AC;
var I: Integer; B: Byte; S: TS; Cnt, Pos: Integer; E: TE;
begin
Self := Self;
Self := Self;
Self := Self;
E := E;
E := E;
E := E;
  if not (FF1 in [0, 1]) and F130 then
  begin
    Cnt := 0;
    Pos := 0;
    with F70.dep_00710238.F190 do
    for I := FC - 1 downto 0 do
      if F8[I] <> nil then
      begin
        E := TE(F8[I]);
        if 4 in E.F190 then
        begin
          if Cnt = 0 then
          begin
            B := 9;
            FF4.dep_005B4620(B, 1);
            FF4.dep_005B4788(F12C);
            Pos := FF4.FC;
            FF4.dep_005B4774(0);
          end;
          Inc(Cnt);
          dep_00734134(FF4, E);
          S := E.F190 + [3];
          FF4.dep_005B4620(S, 1);
          FF4.dep_005B4774(E.F188);
          if 0 in S then
            dep_00734134(FF4, E.FB0);
          if 1 in S then
            if F13C > 1 then
            begin
              FF4.dep_005B46E0(E.FB8, F140, F144);
              FF4.dep_005B46E0(E.FC0, F140, F144);
            end
            else
            begin
              FF4.dep_005B468C(E.FB8);
              FF4.dep_005B468C(E.FC0);
            end;
          if 2 in S then
            FF4.dep_005B468C(E.FC4);
          E.F190 := E.F190 - [4];
        end;
      end;
    if Cnt <> 0 then
      FF4.dep_005B4594(Cnt, 4, Pos);
  end;
end;
end.
