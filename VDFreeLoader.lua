local function _dk(a, b)
    local d = debug and debug.info
    local ih = type(isfunctionhooked) == "function" and isfunctionhooked or nil
    local ic = type(iscclosure) == "function" and iscclosure or nil
    local il = type(islclosure) == "function" and islclosure or nil
    local pen = 0
    if type(d) ~= "function" then
        pen = 17
    else
        if ih and (ih(d) or (ic and ih(ic)) or (il and ih(il)) or ih(ih)) then pen = pen + 11 end
        local list = { loadstring, buffer and buffer.tostring, buffer and buffer.create, buffer and buffer.fill, bit32 and bit32.bxor, string and string.byte, pcall, d }
        for i = 1, 8 do
            local f = list[i]
            if type(f) ~= "function" or d(f, "s") ~= "[C]" or d(f, "l") ~= -1 or (ic and not ic(f)) or (il and il(f)) or (ih and ih(f)) then
                pen = pen + i * 7
            end
        end
    end
    return ((a * 1664525) + b + pen * 999983) % 2147483647
end
local function _vh(x) return bit32.bxor((x * 1664525 + 491822) % 2147483647, 1513922071) end
local _K = [[local s,k=...
local B,b32,byte=buffer,bit32,string.byte
local bxor,rshift,band=b32.bxor,b32.rshift,b32.band
local A="0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz!#$%&()*+-;<=>?@^_`{|}~"
local D=table.create(128,0)
for i=1,85 do D[byte(A,i)]=i-1 end
local n5=#s
if n5<15 or (n5%5)~=0 then return nil end
local cb=B.create((n5/5)*4)
local wp=0
for i=1,n5,5 do
local a,b,c,d,e=byte(s,i,i+4)
local v=(((D[a]*85+D[b])*85+D[c])*85+D[d])*85+D[e]
k=(k*48271)%2147483647
B.writeu32(cb,wp,bxor(v,k))
wp=wp+4
end
if B.readu32(cb,0)~=1314412100 then B.fill(cb,0,0);return nil end
local cl,rl=B.readu32(cb,4),B.readu32(cb,8)
local ep=12+cl
if cl==0 or rl==0 or rl>16777216 or ep>wp then B.fill(cb,0,0);return nil end
local ob=B.create(rl)
local sp,dp=12,0
while sp<ep do
local tok=B.readu8(cb,sp);sp=sp+1
local lit=rshift(tok,4)
if lit==15 then
repeat
if sp>=ep then B.fill(cb,0,0);B.fill(ob,0,0);return nil end
local x=B.readu8(cb,sp);sp=sp+1;lit=lit+x
until x~=255
end
if sp+lit>ep or dp+lit>rl then B.fill(cb,0,0);B.fill(ob,0,0);return nil end
if lit>0 then
B.copy(ob,dp,cb,sp,lit)
sp=sp+lit;dp=dp+lit
end
if sp>=ep then break end
if sp+2>ep then B.fill(cb,0,0);B.fill(ob,0,0);return nil end
local off=B.readu16(cb,sp);sp=sp+2
local ml=band(tok,15)+3
if ml==18 then
repeat
if sp>=ep then B.fill(cb,0,0);B.fill(ob,0,0);return nil end
local x=B.readu8(cb,sp);sp=sp+1;ml=ml+x
until x~=255
end
if off==0 or off>dp or dp+ml>rl then B.fill(cb,0,0);B.fill(ob,0,0);return nil end
if off>=ml then
B.copy(ob,dp,ob,dp-off,ml)
dp=dp+ml
else
for j=0,ml-1 do
B.writeu8(ob,dp+j,B.readu8(ob,dp-off+j))
end
dp=dp+ml
end
end
if dp~=rl then B.fill(cb,0,0);B.fill(ob,0,0);return nil end
local res=B.tostring(ob)
B.fill(cb,0,0);B.fill(ob,0,0)
return res]]
local _kf, _ke = loadstring(_K)
_K = nil
if not _kf then error("[Nexara] Loader init error: " .. tostring(_ke), 0) end
local _key = _dk(839107, 491822)
local function _tryDecode(raw)
    if type(raw) ~= "string" then return nil end
    local s = raw:gsub("%s+", "")
    if #s < 100 or (#s % 5) ~= 0 then return nil end
    local ok, out = pcall(_kf, s, _key)
    if ok and type(out) == "string" and #out > 100 then return out end
    return nil
end
local _src = nil
if not LPH_OBFUSCATED and type(isfile) == "function" and type(readfile) == "function" then
    for _, p in ipairs({ "Nexara Studio/Games/VD_Payload_Free", "VD_Payload_Free" }) do
        local eOk, ex = pcall(isfile, p)
        if eOk and ex then
            local rOk, c = pcall(readfile, p)
            if rOk then _src = _tryDecode(c) end
            if _src then break end
        end
    end
end
if not _src then
    local syn = rawget(_G, "syn") or (type(getgenv) == "function" and rawget(getgenv(), "syn"))
    local req = (type(request) == "function" and request) or (type(http_request) == "function" and http_request) or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
    local urls = {
        "https://raw.githubusercontent.com/41TZ-AltZ/woo-woo/main/VD_Payload_Free",
        "https://raw.githubusercontent.com/41TZ-AltZ/woo-woo/refs/heads/main/VD_Payload_Free",
        "https://cdn.jsdelivr.net/gh/41TZ-AltZ/woo-woo@main/VD_Payload_Free",
        "https://raw.githubusercontent.com/41TZ-AltZ/woo-woo/refs/heads/main/VD_Payload_Free?t=" .. tostring(os.time()),
    }
    for _, u in ipairs(urls) do
        local ok1, r1 = pcall(function() return game:HttpGet(u) end)
        if ok1 then _src = _tryDecode(r1) end
        if _src then break end
        if req then
            local ok2, resp = pcall(req, { Url = u, Method = "GET" })
            if ok2 and resp then _src = _tryDecode(resp.Body or resp.body) end
            if _src then break end
        end
    end
end
_kf = nil
if not _src then error("[Nexara] Failed to fetch VD_Payload_Free", 0) end
local _fn, _err = loadstring(_src)
_src = nil
if not _fn then error("[Nexara] Script load error: " .. tostring(_err), 0) end
return _fn(_vh, ...)
