"""Strict retained native integer-list ABI; no native VMT or helper body is installed."""
import copy,struct
from address_link import image_bytes,sha,load_pe,decode,relocation_types
from graph_link import bounded_body
PINS={4888260: {'size': 33, 'sha256': '2f418fdf1d822fa438010c16023be621500798c9e0fb814662f567bde64c3c81'}, 4887988: {'size': 72, 'sha256': 'e03e7fe1a3865981466e1218dd0b50a3082f7c724978a40d486e7ea8c4f802f5'}, 4892012: {'size': 44, 'sha256': '8289bc789823c5fc89faed50749e38939e764f14eba5a8c66fd22f78bb9af54c'}, 4892184: {'size': 7, 'sha256': 'a115c5ce71ab2288bcbbb92d97248cce9493fd6cfb9eae62cc67dd92825649d8'}, 4892268: {'size': 18, 'sha256': '53f5f44721c764543feb9124a4879b51e65045f6332d6f75a928336f266e94a1'}, 4888060: {'size': 46, 'sha256': '332fcf4ca597aaf5bf3f89e054f564f6e5489ea89e4053da400a96b413a74a62'}, 4877584: {'size': 7, 'sha256': 'd75f22c5bb9ad811fa22258b3a1bcafabeb842425f732ea9b8a28ff184ce73ab'}, 4877592: {'size': 7, 'sha256': 'd87e372c313ffb0b543ca052f6352aca512ad822b4ffde677fbd66c53ae97227'}}
HOST_SHA='1620d508107590ef5f6673e3cb79254197d433614bc3a731387d6a1c00024e13'
def u32(pe,at):return struct.unpack('<I',image_bytes(pe,at,4))[0]
def check(c,n,index,names):
 vmt=0x4a8da8;parent=0x4a8838;rel=relocation_types(n)
 assert u32(n,vmt-40)==40 and u32(n,parent-40)==36
 assert u32(n,u32(n,vmt-36))==parent
 assert u32(n,vmt+0x40)==0x4aa66c and rel.get(vmt+0x40)==3
 evidence=[]
 for va,pin in PINS.items():
  chunks=index['ranges'][str(va)]['chunks'];assert chunks==[{'start':va,'end':va+pin['size']}]
  raw=image_bytes(n,va,pin['size']);assert sha(raw)==pin['sha256']
  assert sum(i.size for i in decode(raw,va))==len(raw)
  evidence.append({'native_va':va,'size':len(raw),'native_sha256':sha(raw),'source_credit':False})
 host=0x7de2c0;chunks=index['ranges'][str(host)]['chunks'];raw=b''.join(image_bytes(n,x['start'],x['end']-x['start'])for x in chunks);assert sha(raw)==HOST_SHA
 ins=decode(raw,host);assert any(i.mnemonic=='mov'and i.op_str=='dword ptr [ebp - 4], eax'for i in ins[:15])
 assert any(i.mnemonic=='call'and i.op_str=='0x7de200'for i in ins)
 at=names['C3TopologyConnectivity.TConnectivityTopology.FindNeighbourCell'];upper=min(v for v in names.values()if v>at)
 code,graph=bounded_body(c,at,upper,profile='recovery',finally_handlers=(names['System.@HandleFinally'],));ci=decode(code,at)
 assert any(i.mnemonic=='mov'and i.op_str=='dword ptr [ebp - 4], eax'for i in ci[:15])
 assert any(i.mnemonic=='call'and i.op_str==hex(names['C3TopologyConnectivity.FindCell'])for i in ci)
 return {'native_integer_list':{'vmt':vmt,'instance_size':40,'parent_vmt':parent,'parent_instance_size':36,'count_offset':8,'capacity_slot':64,'capacity_target':0x4aa66c},'complete_retained_bodies':evidence,
 'nested_host':{'native_va':host,'native_sha256':HOST_SHA,'captured_self_offset':-4,'cpu_host_map_symbol':'C3TopologyConnectivity.TConnectivityTopology.FindNeighbourCell','cpu_host_graph':graph,'source_credit':False},
 'contract':'D7 register services: Clear(Self EAX) resets Count and may release capacity according to native byte+19; Add(Self EAX,Value EDX) grows through virtual slot40, stores a4-byte value and increments Count+8; Get(Self EAX,Index EDX) returns the4-byte element in EAX. SetCapacity slot40 dispatches to the integer-list override and base memory allocator. CPU queue fixtures model both release/retention behavior; native allocation/lifetime and all prefix-view/model bodies remain uninstalled and uncredited.'}
def negative_checks(c,n,index,names):
 checks=[]
 for title,at in [('queue_virtual_slot',0x4a8da8+0x40),('queue_instance_size',0x4a8da8-40),('queue_clear_opcode',0x4a96c4),('native_parent_frame',0x7de2c0)]:
  data=bytearray(n.__data__);off=n.get_offset_from_rva(at-n.OPTIONAL_HEADER.ImageBase);data[off]^=1;bad=load_pe(bytes(data))
  try:check(c,bad,index,names)
  except(AssertionError,ValueError)as error:checks.append({'case':title,'rejected':True})
  else:raise AssertionError('Accepted modified queue ABI '+title)
 return checks
