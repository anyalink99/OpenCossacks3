"""Pinned retained scalar/geometry ABIs; native implementations receive no source credit."""
from address_link import image_bytes,sha,load_pe
PINS={8693720: {'chunks': [{'start': 8693720, 'end': 8693807}, {'start': 8693839, 'end': 8693941}, {'start': 8693973, 'end': 8694064}], 'sha256': '048f1c1bcda22a064e5f79a76f8b1ce73bc27459332523799d1ff20345bee579'}, 5307296: {'chunks': [{'start': 5307296, 'end': 5307314}], 'sha256': 'f120c3464a9de564f3f9dc27c0b14492adf36148712927b84b6679be4fe8b751'}, 4877104: {'chunks': [{'start': 4877104, 'end': 4877180}], 'sha256': '75c5e64bdeaa0137a0653356026ed9a62ff35e1f97488b96f0962bb2bca6e6f4'}, 4858180: {'chunks': [{'start': 4858180, 'end': 4858204}], 'sha256': '8d64257d15a82eca1a172b498f1710ffe1d078baadbee57047cf34ef1218d490'}, 4864272: {'chunks': [{'start': 4864272, 'end': 4864301}], 'sha256': 'd898358c89d80b36a34a24ab56336a6710af826dcdf4032cdb61f936c19bf4cc'}, 4877584: {'chunks': [{'start': 4877584, 'end': 4877591}], 'sha256': 'd75f22c5bb9ad811fa22258b3a1bcafabeb842425f732ea9b8a28ff184ce73ab'}, 4877592: {'chunks': [{'start': 4877592, 'end': 4877599}], 'sha256': 'd87e372c313ffb0b543ca052f6352aca512ad822b4ffde677fbd66c53ae97227'}}
def check(n,index):
 rows=[]
 for va,pin in PINS.items():
  assert index['ranges'][str(va)]['chunks']==pin['chunks']
  raw=b''.join(image_bytes(n,q['start'],q['end']-q['start'])for q in pin['chunks']);assert sha(raw)==pin['sha256']
  rows.append({'native_va':va,'native_chunks':pin['chunks'],'indexed_bytes':len(raw),'native_sha256':sha(raw),'source_credit':False})
 return {'complete_owned_native_spans':rows,'contracts':[
 'QueryCell: context EAX, X EDX, Y ECX, Boolean AL. The original context/mode predicate remains native; CPU boolean grids are explicit models, not game geometry.',
 'Within: signed Value EAX, Low EDX, High ECX, Boolean AL. Inverted integer bounds return false.',
 'FloatWithin: three Single stack arguments, Boolean AL, ret12; finite endpoints are inclusive and their order is normalized. NaN/nonfinite behavior is outside the CPU fixtures.',
 'MakeVector: hidden12-byte result pointer EAX and three Single stack arguments; ret12, assigns offsets0/4/8.',
 'VectorDistance: const12-byte vector pointers EAX/EDX, x87 result; original native subtraction/square/sqrt remains installed. CPU fixtures use finite values and test zero versus positive distance only.',
 'MinInt/MaxIntValue: signed integer operands EAX/EDX and result EAX.'],
 'ownership':'No native RTTI/VMT, geometry predicate or allocation is substituted. The12-byte vector is an unmanaged complete value; the16-byte raw marker array is a borrowed view of the already accepted original allocation descriptor.'}
def negative_checks(n,index):
 checks=[]
 for label,at in [('predicate_entry',0x84a7d8),('float_bound_entry',0x4a6b30),('vector_result_store',0x4a214a),('integer_return_abi',0x50fbb1)]:
  data=bytearray(n.__data__);off=n.get_offset_from_rva(at-n.OPTIONAL_HEADER.ImageBase);data[off]^=1;bad=load_pe(bytes(data))
  try:check(bad,index)
  except(AssertionError,ValueError):checks.append({'case':label,'rejected':True})
  else:raise AssertionError('Accepted changed native service '+label)
 return checks
