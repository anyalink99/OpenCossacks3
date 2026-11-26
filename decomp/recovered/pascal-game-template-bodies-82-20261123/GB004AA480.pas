unit GB004AA480;
interface
type
TPt = record X, Y: Single; end;
TPArr = array[0..0] of TPt;
PPArr = ^TPArr;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  Pad0: array[0..$24-$14-1] of Byte;
  F24: PPArr;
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
  procedure SetCapacity(N: Integer); virtual;
  function sub_004AA480(A, B: Single): Integer;
end;
implementation
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.SetCapacity(N: Integer); begin end;
function TX.sub_004AA480(A, B: Single): Integer;
begin
  Result := F8;
  if Result = FC then SetCapacity(FC + F10);
  with F24^[Result] do begin
    X := A;
    Y := B;
  end;
  Inc(F8);
end;
end.
