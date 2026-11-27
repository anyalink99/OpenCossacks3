unit GB004FB3F0;
interface
type
TL = class(TObject)
  constructor dep_004A9B84;
  procedure dep_004A9D4C(S: TL);
  procedure dep_004A95B4(B: Boolean);
end;
TLC = class of TL;
TE = class(TObject)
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
  function V23(A, B: TL): TL; virtual;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_004FB2F0(I: Integer): TE;
  function sub_004FB3F0(A, B: TL): TL;
end;
var dep_004A89AC: TLC;
implementation
constructor TL.dep_004A9B84; begin end;
procedure TL.dep_004A9D4C(S: TL); begin end;
procedure TL.dep_004A95B4(B: Boolean); begin end;
procedure TE.V0; begin end;
procedure TE.V1; begin end;
procedure TE.V2; begin end;
procedure TE.V3; begin end;
procedure TE.V4; begin end;
procedure TE.V5; begin end;
procedure TE.V6; begin end;
procedure TE.V7; begin end;
procedure TE.V8; begin end;
procedure TE.V9; begin end;
procedure TE.V10; begin end;
procedure TE.V11; begin end;
procedure TE.V12; begin end;
procedure TE.V13; begin end;
procedure TE.V14; begin end;
procedure TE.V15; begin end;
procedure TE.V16; begin end;
procedure TE.V17; begin end;
procedure TE.V18; begin end;
procedure TE.V19; begin end;
procedure TE.V20; begin end;
procedure TE.V21; begin end;
procedure TE.V22; begin end;
function TE.V23(A, B: TL): TL; begin Result := nil; end;
function TX.dep_004FB2F0(I: Integer): TE; begin Result := nil; end;
function TX.sub_004FB3F0(A, B: TL): TL;
var I: Integer; T, LA, LB: TL;
begin
  Result := dep_004A89AC.dep_004A9B84;
  if A <> nil then LA := dep_004A89AC.dep_004A9B84 else LA := nil;
  if B <> nil then LB := dep_004A89AC.dep_004A9B84 else LB := nil;
  try
    for I := 0 to FC - 1 do begin
      T := dep_004FB2F0(I).V23(LA, LB);
      try
        Result.dep_004A9D4C(T);
        if A <> nil then begin
          A.dep_004A9D4C(LA);
          LA.dep_004A95B4(False);
        end;
        if B <> nil then begin
          B.dep_004A9D4C(LB);
          LB.dep_004A95B4(False);
        end;
      finally
        T.Free;
      end;
    end;
  finally
    LA.Free;
    LB.Free;
  end;
end;
end.
