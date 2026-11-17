program WidthsCpu;
{$APPTYPE CONSOLE}
uses Tx64Widths, Tx64State;
var Checks: Integer;
procedure Check(OK: Boolean; Code: Integer);
begin
 Inc(Checks);
 if not OK then begin WriteLn('FAIL ', Code); Halt(Code); end;
end;
procedure WidthCases;
const
 Values: array[0..17] of Integer =
  (-2147483647-1,-65536,-32769,-32768,-129,-128,-1,0,1,127,128,255,256,32767,32768,65535,65536,2147483647);
 SignedWidths: array[0..17] of Byte = (3,3,3,2,2,1,1,0,1,1,2,2,2,2,3,3,3,3);
 UnsignedWidths: array[0..17] of Byte = (2,2,2,2,2,2,2,0,1,1,1,1,2,2,2,2,3,3);
 Bytes: array[0..7] of Integer = (0,1,2,4,8,10,16,0);
var I, N, Wanted: Integer; V: TScalar32;
begin
 for I:=Low(Values) to High(Values) do begin
  V.Value:=Values[I];
  Check(ScalarWidth(V,True)=SignedWidths[I],10);
  Check(ScalarWidth(V,False)=UnsignedWidths[I],11);
  Check(V.Value=Values[I],12);
 end;
 for I:=-256 to 255 do begin
  N:=I and $7F;
  if N<=7 then Wanted:=Bytes[N] else Wanted:=0;
  Check(WidthBytes(I)=Wanted,13);
  if (I>=0)and(I<=3) then Wanted:=I else Wanted:=0;
  Check(ClampScale(I)=Wanted,14);
 end;
end;
procedure ClearCases;
var
 M: packed record Before: Byte; Value: TModRM; After: Byte; end;
 S: packed record Before: Byte; Value: TSIB; After: Byte; end;
 V: packed record Before: Byte; Value: TScalar32; After: Byte; end;
begin
 FillChar(M,SizeOf(M),$A5); ClearModRM(M.Value);
 Check((M.Value.Mode=0)and(M.Value.Reg=0)and(M.Value.RM=0),20);
 Check((M.Before=$A5)and(M.After=$A5),21);
 FillChar(S,SizeOf(S),$A5); ClearSIB(S.Value);
 Check((S.Value.Scale=0)and(S.Value.Index=0)and(S.Value.Base=0),22);
 Check((S.Before=$A5)and(S.After=$A5),23);
 FillChar(V,SizeOf(V),$A5); ClearScalar(V.Value);
 Check(V.Value.Value=0,24);
 Check((V.Before=$A5)and(V.After=$A5),25);
end;
begin
 Checks:=0; WidthCases; ClearCases;
 WriteLn('PASS ',Checks);
end.
