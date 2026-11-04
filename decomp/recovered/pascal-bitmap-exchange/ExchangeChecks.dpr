program ExchangeChecks;
{$APPTYPE CONSOLE}
uses Windows,Classes,Graphics,SysUtils,C3BitmapCpu,C3BitmapExchange;
type TCanary=class(TBitmapExchange)public Tail:Cardinal;end;
const ExpectedAlphaOffset=3;
var Checks:Integer;Calls,FailAt:Integer;Captured:TBitmap;
procedure Check(Value:Boolean);begin if not Value then raise Exception.Create('Exchange check '+IntToStr(Checks));Inc(Checks);end;
function Pattern(X,Y,Channel:Integer):Byte;
begin Result:=(X*37+Y*61+Channel*53+17)and 255;end;
function Observe(Bitmap:TBitmap;Index:Integer):Pointer;
begin Captured:=Bitmap;Inc(Calls);if( FailAt>0)and(Calls=FailAt)then raise Exception.Create('Owned scanline fault');Result:=Bitmap.ScanLine[Index];end;
procedure OneCase(W,H:Integer;Provide:Boolean);
var S:TBitmapExchange;D,Provided,Loaded:TBitmap;M:TMemoryStream;X,Y,K,N:Integer;P:PByteArray;Before:array[0..3]of Byte;
begin S:=TCanary.Create;TCanary(S).Tail:=$DEADBEEF;D:=nil;Provided:=nil;Loaded:=nil;M:=TMemoryStream.Create;try
 Check(TBitmapExchange.InstanceSize=20);Check(Integer(@S.FData)-Integer(S)=4);Check(Integer(@S.FWidth)-Integer(S)=8);Check(Integer(@S.FHeight)-Integer(S)=12);
 S.FWidth:=W;S.FHeight:=H;N:=W*H*4;S.FDataSize:=N;if N>0 then GetMem(S.FData,N);
 for Y:=0 to H-1 do for X:=0 to W-1 do for K:=0 to 3 do PByteArray(S.FData)^[(Y*W+X)*4+K]:=Pattern(X,Y,K);
 if Provide then begin Provided:=TBitmap.Create;Provided.PixelFormat:=pf24bit;Provided.Width:=2;Provided.Height:=3;end;
 Calls:=0;FailAt:=0;Captured:=nil;ScanlineHook:=Observe;D:=S.Export32(Provided);Check(D<>nil);if Provide then Check(D=Provided);
 Check(D.PixelFormat=pf32bit);Check(D.Width=W);Check(D.Height=H);Check(Calls=H);
 for Y:=0 to H-1 do begin P:=D.ScanLine[Y];for X:=0 to W-1 do begin
  Check(P^[X*4]=Pattern(X,H-1-Y,2));Check(P^[X*4+1]=Pattern(X,H-1-Y,1));Check(P^[X*4+2]=Pattern(X,H-1-Y,0));Check(P^[X*4+3]=Pattern(X,H-1-Y,ExpectedAlphaOffset));
 end;end;
 for Y:=0 to H-1 do for X:=0 to W-1 do for K:=0 to 3 do Check(PByteArray(S.FData)^[(Y*W+X)*4+K]=Pattern(X,Y,K));Check(TCanary(S).Tail=$DEADBEEF);
 if(W>0)and(H>0)then begin D.SaveToStream(M);Check(M.Size>54);M.Position:=0;Loaded:=TBitmap.Create;Loaded.LoadFromStream(M);Check(Loaded.Width=W);Check(Loaded.Height=H);Check(Loaded.PixelFormat in[pf24bit,pf32bit]);
  for Y:=0 to H-1 do begin P:=Loaded.ScanLine[Y];for X:=0 to W-1 do begin if Loaded.PixelFormat=pf32bit then K:=X*4 else K:=X*3;
   Check(P^[K]=Pattern(X,H-1-Y,2));Check(P^[K+1]=Pattern(X,H-1-Y,1));Check(P^[K+2]=Pattern(X,H-1-Y,0));end;end;
 end;
 finally ScanlineHook:=nil;Loaded.Free;M.Free;if D<>Provided then D.Free;Provided.Free;if S.FData<>nil then FreeMem(S.FData);S.FData:=nil;S.Free;end;
end;
procedure Faults;
var S:TBitmapExchange;D,Returned:TBitmap;I,P:Integer;Raised:Boolean;
begin S:=TBitmapExchange.Create;S.FWidth:=4;S.FHeight:=3;S.FDataSize:=48;GetMem(S.FData,48);FillChar(S.FData^,48,$47);
 try for P:=0 to 1 do for I:=1 to 3 do begin D:=nil;Returned:=nil;Captured:=nil;if P=1 then D:=TBitmap.Create;
  Calls:=0;FailAt:=I;ScanlineHook:=Observe;Raised:=False;
  try try Returned:=S.Export32(D);except on E:Exception do begin Check(E.Message='Owned scanline fault');Raised:=True;end;end;
   Check(Raised);Check(Calls=I);Check(Returned=nil);Check(Captured<>nil);Check(S.FDataSize=48);if D<>nil then begin Check(Captured=D);Check(D.PixelFormat=pf32bit);end;
  finally ScanlineHook:=nil;if D=nil then Captured.Free else D.Free;end;
 end;
 finally FreeMem(S.FData);S.FData:=nil;S.Free;end;
end;
var W,H:Integer;
begin for W:=1 to 9 do for H:=1 to 5 do begin OneCase(W,H,False);OneCase(W,H,True);end;OneCase(0,0,False);OneCase(0,0,True);Faults;WriteLn('checks ',Checks);end.
