library RTLProbe120;
uses Grids,Mask,ScktComp,WinSock;
var Refs:array[0..13]of TClass;
procedure Keep;
begin Refs[0]:=TStringGrid;Refs[1]:=TDrawGrid;Refs[2]:=TInplaceEditList;Refs[3]:=TInplaceEdit;Refs[4]:=TMaskEdit;Refs[5]:=TClientSocket;Refs[6]:=TServerSocket;Refs[7]:=TServerClientThread;Refs[8]:=TServerAcceptThread;Refs[9]:=TWinSocketStream;Refs[10]:=TClientWinSocket;Refs[11]:=TServerWinSocket;Refs[12]:=TServerClientWinSocket;Refs[13]:=TCustomWinSocket;end;
exports Keep;

function KeepNetwork(S: TCustomWinSocket; V: TServerWinSocket; A: TAbstractSocket; var B: Integer): string;
var R: TSockAddrIn;
begin
  Result := S.LocalAddress; R := S.RemoteAddr;
  B := S.SendBuf(B, 4) + V.ActiveConnections + R.sin_port;
  A.Close;
end;
exports KeepNetwork;
begin end.
