"""Owned Win32 CPU fixture; real public Pascal, explicit uninstalled services."""
import json,subprocess,copy
from pathlib import Path
EXP=Path(__file__).resolve().parent;UNIT='pascal-script-values'
def declaration(h):
 first=1 if h.get('method')else 0;name='T'+h['name']+'.Invoke'if first else h['name']
 return('function 'if h['result']else'procedure ')+name+'('+ ';'.join(('const 'if t=='AnsiString'else'')+'A%d:%s'%(i,t)for i,t in enumerate(h['args'])if i>=first)+')'+(':'+h['result']if h['result']else'')+';'+('stdcall;'if h.get('cc')=='stdcall'else'')
RUNTIME='''unit ValueFixture;
interface
uses SysUtils;
type PPtr=^Pointer;PInt=^Integer;
 TItem=packed record Reserved:array[0..11]of Byte;Name:AnsiString end;
var Root,World,Lighting,Collection,NativeObject:array[0..1023]of Byte;
 Items:array[0..2]of TItem;EnumLabels:array[0..2]of AnsiString;Checks,Lookups,Notifications:Integer;
 MissingOwner,RaiseBoundary:Boolean;CallerText:AnsiString;
procedure Check(Value:Boolean);
procedure Reset;
procedure Observe(const Value:AnsiString);
function References(const Value:AnsiString):Integer;
implementation
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('Value fixture check '+IntToStr(Checks));end;
function References(const Value:AnsiString):Integer;
begin if Pointer(Value)=nil then Result:=0 else Result:=PInt(Cardinal(Pointer(Value))-8)^;end;
procedure Observe(const Value:AnsiString);
begin Inc(Notifications);Check(Value=CallerText);Check(References(CallerText)>=2);
 if RaiseBoundary then raise Exception.Create('Owned boundary exception');end;
procedure Reset;
var I:Integer;
begin FillChar(Root,SizeOf(Root),0);FillChar(World,SizeOf(World),0);FillChar(Lighting,SizeOf(Lighting),0);FillChar(Collection,SizeOf(Collection),0);FillChar(NativeObject,SizeOf(NativeObject),0);
 PPtr(Cardinal(@Root)+$4C)^:=@World;PPtr(Cardinal(@World)+$50)^:=@Lighting;PPtr(Cardinal(@Lighting)+$188)^:=@Collection;
 for I:=0 to 2 do begin Items[I].Name:='light-'+IntToStr(I);UniqueString(Items[I].Name);EnumLabels[I]:='enum-'+IntToStr(I);UniqueString(EnumLabels[I]);end;
 CallerText:='owned-'+IntToStr(17);UniqueString(CallerText);MissingOwner:=False;RaiseBoundary:=False;Lookups:=0;Notifications:=0;end;
end.
'''
def models(directory,spec):
 path=directory/'ValueNative.pas';source=path.read_text();head=source.split('\nimplementation\n')[0]+'\nimplementation\nuses ValueFixture,SysUtils;\n';impl=''
 for h in spec['helpers']:
  va=h['va'];a0='Pointer(Self)'if h.get('method')else'A0';body="raise Exception.Create('Unmodeled retained service');"
  if va==0x705944:body='Result:=@Root;'
  elif va==0x425ddc and h['result']=='Integer':body='Check('+a0+'=@Collection);Result:=3;'
  elif va==0x7e9e34 and h['result']=='Pointer':body='Check('+a0+'=@Collection);Check((A1>=0)and(A1<3));Inc(Lookups);Result:=@Items[A1];'
  elif va in[0x705e08,0x705d38]and h['result']=='Pointer':body='Check('+a0+'=@Root);if MissingOwner then Result:=nil else Result:=@NativeObject;'
  elif va==0x705d48 and h['result']in['Boolean','Byte']:
   body='Check('+a0+'=@Root);Result:='+('not MissingOwner;'if h['result']=='Boolean'else'Ord(not MissingOwner);')
  elif va in[0x59ea68,0x7ca2fc]and h['result']is None and h['args']==['Pointer','AnsiString']:body='Check('+a0+'=@NativeObject);Observe(A1);'
  impl+=declaration(h)+'begin '+body+'end;\n'
 path.write_text(head+impl+'end.\n');(directory/'ValueFixture.pas').write_text(RUNTIME)
def program(api,spec,edited):
 by={q['name']:q for q in api};required=['GetLightPatternID','SetLensFlareFileName','GameObjectMySwitchToState'];assert all(k in by for k in required)
 calls={k:by[k]['map_symbol']for k in required};units=sorted({q['unit']for q in api})
 body='program ValuesChecks;\n{$APPTYPE CONSOLE}\nuses SysUtils,ValueViews,ValueNative,ValueFixture,'+','.join(units)+';\nvar I,J:Integer;Caught:Boolean;\n'
 # Delphi may keep hidden string-result temporaries until their caller exits.
 # Give each read a real caller scope before asserting that the item has one owner.
 body+='procedure CheckLight(Index:Integer;const Expected:AnsiString);var Value:AnsiString;begin Value:='+calls['GetLightPatternID']+'(Index);Check(Value=Expected);end;\nbegin\n'
 body=body.replace('\nbegin\n','\nprocedure CheckNativeNames(Index:Integer);var Value:AnsiString;begin Value:=NativeValueServices.PlayerControlModeName(Byte(Index));Check(Value=EnumLabels[Index]);Value:=NativeValueServices.AnimationModeName(Cardinal(Index)or $100);Check(Value=EnumLabels[Index]);end;\nbegin\n')
 body+='Check(SizeOf(TVector3)=12);Check(SizeOf(TVector4)=16);Check(SizeOf(TGameObjectHandle)=4);Reset;\n'
 widths={'Boolean':1,'Byte':1,'Word':2,'SmallInt':2,'Integer':4,'Cardinal':4,'Single':4,'Double':8,'Pointer':4,'AnsiString':4}
 layouts=0
 for v in spec['views']:
  body+='Check(SizeOf(T%s)=%d);Check(Cardinal(@%s(@NativeObject)^.Value)-Cardinal(@NativeObject)=%d);Check(SizeOf(%s(@NativeObject)^.Value)=%d);\n'%(v['name'][1:],v['offset']+widths[v['type']],v['name'],v['offset'],v['name'],widths[v['type']]);layouts+=3
 for q in api:
  for cl in q.get('borrowed_classes',[]):
   for f in cl['fields']:
    assert f['width']==widths[f['type']];body+='Check(Cardinal(@%s(@NativeObject).Field%X)-Cardinal(@NativeObject)=%d);Check(SizeOf(%s(@NativeObject).Field%X)=%d);\n'%(cl['name'],f['offset'],f['offset'],cl['name'],f['offset'],f['width']);layouts+=2
  for f in q.get('typed_root',{}).get('fields',[]):
   body+='Check(Cardinal(@%s(@NativeObject)^.At%X)-Cardinal(@NativeObject)=%d);Check(SizeOf(%s(@NativeObject)^.At%X)=%d);\n'%(q['typed_root']['name'],f['offset'],f['offset'],q['typed_root']['name'],f['offset'],f['width']);layouts+=2
 body+='NativeValueServices.NativeSlot_008FBCBC:=@EnumLabels;NativeValueServices.NativeSlot_008FBC48:=@EnumLabels;\nfor J:=0 to 7 do begin\nfor I:=0 to 2 do CheckNativeNames(I);\n'
 for i in range(-1,4):
  good=0<=i<3 and not(edited and i==0)
  body+='CheckLight(%d,%s);\n'%(i,"'light-%d'"%i if good else"''")
 body+='Check(Lookups=%d*(J+1));\n'%(2 if edited else 3)
 body+="PPtr(Cardinal(@Root)+$4C)^:=nil;CheckLight(1,'');PPtr(Cardinal(@Root)+$4C)^:=@World;\n"
 for name in required[1:]:
  call=calls[name]+'(CallerText);'
  body+='Check(References(CallerText)=1);'+call+'Check(References(CallerText)=1);\n'
  body+='MissingOwner:=True;I:=Notifications;'+call+'Check(Notifications=I);Check(References(CallerText)=1);MissingOwner:=False;\n'
  body+="RaiseBoundary:=True;Caught:=False;try "+call+"except on E:Exception do begin Caught:=E.Message='Owned boundary exception';end;end;Check(Caught);Check(References(CallerText)=1);RaiseBoundary:=False;\n"
 body+='for I:=0 to 2 do begin Check(References(Items[I].Name)=1);Check(References(EnumLabels[I])=1);end;\nend;\n'
 body+="WriteLn('{\"checks\":',Checks,',\"layout_checks\":%d,\"lookups\":',Lookups,',\"notifications\":',Notifications,'}');\nend.\n"%layouts
 return body,required+['PlayerControlModeName','AnimationModeName']
def run(out,cfg,compile_carrier,spec,api,edited=False):
 directory=out/UNIT;models(directory,spec);source,exercised=program(api,spec,edited);(directory/'ValuesChecks.dpr').write_text(source)
 settings=copy.deepcopy(cfg);settings.update(entry_point='ValuesChecks.dpr',output_image='ValuesChecks.exe');compile_carrier(out,settings)
 result=subprocess.run([str(directory/'build/ValuesChecks.exe')],cwd=directory,capture_output=True,text=True,timeout=30);assert result.returncode==0,(result.stdout,result.stderr);counts=json.loads(result.stdout)
 return dict(**counts,exercised_APIs=exercised,managed_cleanup_paths=['normal','missing owner','native callback exception'],edited=edited,scope='Owned Win32 fixture; actual production getters and managed-string handlers, all declared field offsets/widths. Explicit uninstalled callback models; no game entry, VM, natural frame, renderer or native owning-object lifecycle.'),settings
