"""Owned, authenticated content cache. Missing/corrupt entries are misses."""
import contextlib,hashlib,hmac,json,os,secrets,threading,time,uuid,re
from pathlib import Path
ENC=lambda x:json.dumps(x,sort_keys=True,separators=(',',':'),ensure_ascii=True).encode()
SHA=lambda x:hashlib.sha256(x).hexdigest()
MAX_ARTIFACT=128*1024*1024
class Store:
 def __init__(self,root):
  self.root=Path(root).resolve();self.root.mkdir(parents=True,exist_ok=True)
  marker=self.root/'owner.json';expected={'schema':1,'purpose':'cossacks-validation-cache54'}
  if marker.exists():
   if json.loads(marker.read_bytes())!=expected:raise ValueError('Foreign cache directory')
  elif any(self.root.iterdir()):raise ValueError('Unmarked nonempty cache directory')
  else:marker.write_bytes(ENC(expected))
  secret=self.root/'secret.bin'
  try:
   fd=os.open(secret,os.O_WRONLY|os.O_CREAT|os.O_EXCL,0o600)
  except FileExistsError:pass
  else:
   with os.fdopen(fd,'wb')as f:f.write(secrets.token_bytes(32))
  self.secret=secret.read_bytes()
  if len(self.secret)!=32:raise ValueError('Invalid cache authentication key')
  self.events=[];self.mutex=threading.RLock()
 def event(self,kind,mode,seconds,key,reason=None):
  row=dict(kind=kind,mode=mode,seconds=seconds,key=key)
  if reason:row['reason']=reason
  with self.mutex:self.events.append(row)
 def key(self,kind,inputs):return SHA(ENC(dict(schema=1,kind=kind,inputs=inputs)))
 @contextlib.contextmanager
 def lock(self,kind,key):
  folder=self.root/'entries'/kind;folder.mkdir(parents=True,exist_ok=True);path=folder/(key+'.lock');begin=time.monotonic()
  while True:
   try:fd=os.open(path,os.O_WRONLY|os.O_CREAT|os.O_EXCL,0o600);break
   except FileExistsError:
    if time.monotonic()-begin>30:raise TimeoutError('Cache entry remains locked; use fresh/reference mode')
    time.sleep(.1)
  try:
   os.close(fd);yield folder/key
  finally:path.unlink()
 def read(self,folder,kind,key,inputs):
  try:
   if folder.is_symlink():raise ValueError('Symlink cache entry')
   envelope=json.loads((folder/'receipt.json').read_bytes());payload=envelope['payload']
   if not hmac.compare_digest(envelope['mac'],hmac.new(self.secret,ENC(payload),'sha256').hexdigest()):raise ValueError('Authentication')
   if payload['schema']!=1 or payload['kind']!=kind or payload['key']!=key or payload['inputs']!=inputs:raise ValueError('Input fingerprint')
   files={}
   for name,meta in payload['artifacts'].items():
    if Path(name).name!=name or name in ['.','..','receipt.json']:raise ValueError('Unsafe artifact name')
    path=folder/name
    if path.is_symlink()or path.stat().st_size!=meta['size']or not 0<=meta['size']<=MAX_ARTIFACT:raise ValueError('Artifact size')
    data=path.read_bytes()
    if SHA(data)!=meta['sha256']:raise ValueError('Artifact digest')
    files[name]=data
   return payload['result'],files
  except(FileNotFoundError,ValueError,KeyError,TypeError,OSError,json.JSONDecodeError):return None
 def get(self,kind,inputs,producer):
  if not re.fullmatch('[a-z0-9_-]+',kind):raise ValueError('Unsafe cache kind')
  begin=time.perf_counter();key=self.key(kind,inputs)
  with self.lock(kind,key)as folder:
   if not folder.resolve().is_relative_to(self.root)or folder.is_symlink():raise ValueError('Unsafe cache folder')
   hit=self.read(folder,kind,key,inputs)
   if hit is not None:self.event(kind,'hit',time.perf_counter()-begin,key);return *hit,True
   result,files=producer()
   if not isinstance(result,dict)or result.get('exit_code',0)!=0:raise ValueError('Only successful results may be cached')
   payload=dict(schema=1,kind=kind,key=key,inputs=inputs,result=result,artifacts={})
   folder.mkdir(parents=True,exist_ok=True)
   for name,data in files.items():
    if Path(name).name!=name or name in ['.','..','receipt.json']or not isinstance(data,bytes)or len(data)>MAX_ARTIFACT:raise ValueError('Invalid produced artifact')
    payload['artifacts'][name]=dict(size=len(data),sha256=SHA(data));self.atomic(folder/name,data)
   envelope=dict(payload=payload,mac=hmac.new(self.secret,ENC(payload),'sha256').hexdigest());self.atomic(folder/'receipt.json',ENC(envelope))
   self.event(kind,'miss',time.perf_counter()-begin,key);return result,files,False
 def atomic(self,path,data):
  temp=path.with_name(path.name+'.tmp-'+uuid.uuid4().hex)
  try:temp.write_bytes(data);os.replace(temp,path)
  finally:
   if temp.exists():temp.unlink()
 def summary(self):
  result={}
  for q in self.events:
   key=q['kind']+':'+q['mode'];r=result.setdefault(key,dict(count=0,seconds=0));r['count']+=1;r['seconds']+=q['seconds']
  return result
