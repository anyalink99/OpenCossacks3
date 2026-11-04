"""Borrowed RGBA prefix and actual native/stock bitmap class/slot ABI evidence."""
import importlib.util,json,struct,sys
from pathlib import Path
from address_link import image_bytes,sha,relocation_types
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
spec=importlib.util.spec_from_file_location('_bitmap45_vmt',EXP.parent/'save-replay-18/metadata_contract.py');vmt=importlib.util.module_from_spec(spec);spec.loader.exec_module(vmt)
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
def metadata(c,n,names):
 cv,=vmt.vmts(c,'TBitmapExchange');base,=vmt.vmts(c,'TBitmapCpu');nv,=vmt.vmts(n,'TOSWBitmap32');bc,=vmt.vmts(c,'TBitmap');bn,=vmt.vmts(n,'TBitmap');gc,=vmt.vmts(c,'TGraphic');gn,=vmt.vmts(n,'TGraphic')
 assert nv==0x4c1ff8 and bn==0x4308c8 and gn==0x4304c8
 assert u32(c,cv-40)==u32(c,base-40)==20 and u32(n,nv-40)==24 and u32(c,u32(c,cv-36))==base
 assert u32(c,bc-40)==u32(n,bn-40)==60 and u32(c,gc-40)==u32(n,gn-40)==40
 assert u32(c,u32(c,bc-36))==gc and u32(n,u32(n,bn-36))==gn
 slot=names['C3BitmapExchange.BitmapClassRef'];assert slot==bc-76 and u32(c,slot)==bc and u32(n,0x43087c)==bn and relocation_types(c).get(slot)==relocation_types(n).get(0x43087c)==3
 assert vmt.managed(c,cv,20)==vmt.managed(n,nv,24)==[]
 return {'source_prefix_size':20,'native_full_size':24,'native_vmt':nv,'native_extra_offset20':'unmodeled and untouched; source/native objects are not interchangeable owning allocations','source_VMT_installed':False,'fields':{'RGBA_buffer':[4,4],'width':[8,4],'height':[12,4],'data_size':[16,4]},'real_D7_TBitmap_size':60,'native_TBitmap_vmt':bn,'real_TGraphic_size':40,'bitmap_class_reference_native_slot':0x43087c,'bitmap_class_reference_compiled_slot':slot,'virtual_slots':{'get_height':0x20,'get_width':0x2c,'set_height':0x34,'set_width':0x40},'pixel_format_32_enum':7,'pixel_format_enum_width':1,'pixel_width':4,'scanline_index_width':4}
def runtime_spans(c,n,names,entries,rows,bindings):
 sys.path.insert(0,str(EXP.parent/'save-replay-01'));from runtime_identity import normalized
 used={x['compiled_target']for row in rows for x in row['patches']};pairs=[]
 for name,at in sorted(names.items()):
  if at in used and name in ['System.@ReallocMem','Graphics.TBitmap.Create','Graphics.TBitmap.SetPixelFormat']:pairs.append((name,at,bindings[at]))
 bc,=vmt.vmts(c,'TBitmap');bn,=vmt.vmts(n,'TBitmap')
 for label,offset in [('get_height',0x20),('get_width',0x2c),('set_height',0x34),('set_width',0x40)]:pairs.append(('TBitmap.virtual_'+label,u32(c,bc+offset),u32(n,bn+offset)))
 scan_at,=[v for k,v in names.items()if k.lower()=='graphics.tbitmap.getscanline'];scan_native=0x891625+struct.unpack('<i',image_bytes(n,0x891621,4))[0];pairs.append(('Graphics.TBitmap.GetScanLine',scan_at,scan_native))
 result=[]
 for name,at,va in pairs:
  upper=min(q['address']for q in entries if q['segment']==1 and q['address']>at);code=image_bytes(c,at,upper-at);raw=image_bytes(n,va,len(code));assert normalized(c,code,at)==normalized(n,raw,va),name
  result.append({'symbol':name,'compiled_va':at,'native_va':va,'size':len(code),'compiled_sha256':sha(code),'native_sha256':sha(raw),'source_credit':False})
 assert len(result)==7
 # Named cross-platform scanline helper remains a native binding; the local hook is a fixture model.
 raw=image_bytes(n,0x891620,6);assert raw==bytes.fromhex('e84b61baffc3')
 return result+[{'symbol':'C3BitmapExchange.BitmapScanline','native_va':0x891620,'size':6,'native_sha256':sha(raw),'source_credit':False,'scope':'Retained wrapper; actual TBitmap scanline fixture model is not installed'}]
