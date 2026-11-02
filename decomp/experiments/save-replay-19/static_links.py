"""Captured-prefix contract for a proved helper inside a retained native parent."""
import capstone
from address_link import image_bytes,sha
from graph_link import bounded_body

def verify(c,n,names,entries):
 rows=[]
 for pe,parent,child,upper in [(c,names['C3TopologyRestore.TTopology.Classify'],names['C3TopologyRestore.TryAdjacent'],min(x['address']for x in entries if x['segment']==1 and x['address']>names['C3TopologyRestore.TTopology.Classify'])),(n,0x7dcdf0,0x7dcd68,0x7dd194)]:
  raw,g=bounded_body(pe,parent,upper,profile='recovery');md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);ins=list(md.disasm(raw,parent));assert b'\x89\x45\xfc'in raw[:32]
  calls=[i for i,q in enumerate(ins)if q.mnemonic=='call' and q.op_str==hex(child)];assert len(calls)==8
  for i in calls:
   assert ins[i+1].mnemonic=='pop' and ins[i+1].op_str=='ecx'
   j=max(k for k in range(max(0,i-8),i)if ins[k].mnemonic=='push');assert ins[j].op_str=='ebp'
   assert not any(q.mnemonic.startswith('j')or q.mnemonic in ['call','push','pop']for q in ins[j+1:i])
  for seq in ['33c08945f8','ff45f8','c745f4ffffffff','c745f0ffffffff']:
   assert bytes.fromhex(seq)in raw,('captured local initialization/increment',seq)
  helper,hg=bounded_body(pe,child,child+135,profile='recovery');assert len(helper)==135
  rows.append({'parent_va':parent,'parent_size':len(raw),'parent_sha256':sha(raw),'helper_va':child,'helper_size':135,'helper_sha256':sha(helper),'static_link_calls':8,'captured_self':-4,'distance':-8,'selected_zone':-12,'selected_path':-16})
 return {'compiled':rows[0],'native':rows[1],'contract':'Each caller pushes its EBP and releases the static link after the helper call; captured Self and three integer slots have the original offsets and initialization/increment. The parent body remains native and receives zero source credit.'}
