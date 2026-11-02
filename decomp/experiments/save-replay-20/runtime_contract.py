"""Retained native mask allocator: complete indexed ABI evidence, not stock identity."""
from address_link import image_bytes,sha,decode

def allocator(n,index):
 va=0x402e7c;chunks=index['ranges'][str(va)]['chunks'];assert chunks==[{'start':va,'end':va+45}]
 raw=image_bytes(n,va,45);ins=decode(raw,va);assert sum(i.size for i in ins)==45
 assert raw==bytes.fromhex('53518bd885db7e1a8bc3ff1544208f00890424833c2400750eb001e8c8010000eb0533c08904248b04245a5bc3')
 return {'symbol':'C3TopologyStorage.AllocateMasks','native_va':va,'native_size':45,'native_sha256':sha(raw),'native_chunks':chunks,'abi':'D7 register: signed byte count EAX; result pointer EAX; preserves EBX/ESI/EDI, no stack arguments. Positive sizes dispatch through the pinned native memory manager; nonpositive sizes return nil; allocation failure calls runtime error 1.','contract':'Named retained native facade, not a compiled stock identity. The CPU model uses its own Delphi allocator and is never installed or credited.','source_credit':False}
