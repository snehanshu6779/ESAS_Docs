"""Builds the sanitised source zips for the handover pack.
Run from the pack folder:  python -I tools/make_source_archives.py D:\\Github
Needs Python 3.8+ and git on PATH. Archives git-tracked files, drops data/binaries/keys,
and replaces secret values with CHANGE_ME. Spot-check the output before releasing it."""
import os,re,sys,subprocess,zipfile,hashlib
if len(sys.argv)!=2: sys.exit(__doc__)
M=sys.argv[1]; pack=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
repos={'ClassAI':('01_Source','WEB'),'ClassAI_Parent':('01_Source/Mobile','PARENT'),
       'ClassAI_Teacher':('01_Source/Mobile','TEACHER'),'ClassAI_Offline_Payment_App':('01_Source/Mobile','PAYMENT')}
skip=re.compile(r'(^|/)(node_modules|vendor|\.git|\.claude)/|^public/uploads/|^public/assets/receipts/|^writable/(?!(.*/)?(index\.html|\.htaccess)$)|\.(sql|gz|zip|apk|aab|jks|keystore|p12|pem|p8|key|bak)$|_bk|back_\d|postman_collection|google-services\.json|GoogleService-Info|index\.android\.bundle$|^public/assets/.*\.pdf$',re.I)
NAME=r"(?:password|passwd|pwd|smtppass|secret|salt|api_?key[a-z_]*|masterkey|merchant_?key|jwt_secret|secret_?key|encryption_?key|storepass\w*|keypassword)"
pats=[re.compile(r"(?i)(\$[\w>-]*"+NAME+r"\w*\s*=\s*)(['\"])([^'\"$\n]{4,})\2"),
      re.compile(r"(?i)(['\"]\w*"+NAME+r"['\"]\s*(?:=>|:)\s*)(['\"])([^'\"$\n]{4,})\2"),
      re.compile(r"(?i)(define\(\s*['\"]\w*(?:KEY|SECRET|ENTITY)\w*['\"]\s*,\s*)(['\"])([^'\"\n]+)\2")]
vault=re.compile(rb"(decrypt\(\s*)(['\"])[^'\"]{8,}\2")
def files(r): return subprocess.check_output(['git','-C',os.path.join(M,r),'ls-files','-z']).decode().split('\0')[:-1]
def text(p):
    try: return open(p,'rb').read().decode('utf-8')
    except Exception: return None
secrets=set()
for r in repos:
    for f in files(r):
        if re.search(r'(^|/)(node_modules|vendor)/|\.min\.|public/assets|lock',f): continue
        s=text(os.path.join(M,r,f))
        if s is None or len(s)>600000: continue
        for p in pats:
            for m in p.finditer(s):
                v=m.group(3)
                if len(v)>=6 and ' ' not in v and not v.startswith(('{','<','[')): secrets.add(v)
        if f.endswith('gradle.properties'):
            secrets.update(re.findall(r'(?m)^\w*(?:PASSWORD|ALIAS)\w*\s*=\s*(\S+)',s))
        if f.startswith('app/Config/') and re.search('SecureDatabase|PayU|EncryptionKey',f):
            secrets.update(v for v in re.findall(r"(?:hostname|username|password|database|key|salt|masterKey)\s*=\s*'([^']{4,})'",s) if v!='localhost')
secrets={v for v in secrets if (len(v)>=8 or re.search(r'\d|[^\w]',v)) and not re.fullmatch(r'[a-z_]+|[A-Za-z]+Password|(?i:password_?\w*)|android\w*',v)}
for r,(folder,tag) in repos.items():
    os.makedirs(os.path.join(pack,folder),exist_ok=True)
    out=os.path.join(pack,folder,f'CLASSAI_v1.0_{tag}_source_sanitised.zip'); n=red=0
    with zipfile.ZipFile(out,'w',zipfile.ZIP_DEFLATED) as z:
        for f in files(r):
            p=os.path.join(M,r,f)
            if skip.search(f) or not os.path.isfile(p) or os.path.islink(p): continue
            b=open(p,'rb').read()
            if b'\0' not in b[:4000]:
                for v in sorted(secrets,key=len,reverse=True):
                    red+=b.count(v.encode()); b=b.replace(v.encode(),b'CHANGE_ME')
                b,k=vault.subn(rb"\1\2CHANGE_ME\2",b); red+=k
            z.writestr(f,b); n+=1
    h=hashlib.sha256(open(out,'rb').read()).hexdigest()
    open(out+'.sha256','w').write(f'{h}  {os.path.basename(out)}\n')
    print(os.path.basename(out),'files',n,'redactions',red,'sha256',h)
