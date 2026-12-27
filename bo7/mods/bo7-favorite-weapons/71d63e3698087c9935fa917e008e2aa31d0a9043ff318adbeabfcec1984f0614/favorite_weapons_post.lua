-- Named collections of weapon builds in the Saturn frontend.
local H = rawget(_G, "xhash")
if type(H) ~= "function" or rawget(_G, "SaturnFavoriteWeapons") then return end

local function key(hex) return H("0x" .. hex) end
local K = {
    properties = key("4171ce3b7cadb207"), ref = H("item_ref"), index = H("weapon_build_index"),
    variant = H("variant_id"), loot = H("loot_id"), buildIndex = H("weaponBuildIndex"),
    title = key("2d21d7cd66bd5a5d"), model = key("7d94f321ba72ff5b"),
    equip = key("66655dca2c3e8a12"), edit = key("14e294a5489d19db"),
    focused = key("4746a9546b25d82a"), selected = key("36effc2c9791f105"),
    refresh = key("5c4e450cf474366d"),
    noIndex = key("db28ba07801df64a"), enumerate = key("9b247a3c17be01f8"),
    base = key("b8c2e89615b45e4b"), receiver = key("7253c7b45c9410a9"),
    popup = H("saturnfavoriteweapons"), picker = H("saturnfavoritecatalogs"),
}
local S = { profiles = {}, lastSlot = {}, writes = {}, storageStatus = {}, cards = setmetatable({}, {__mode="kv"}) }
local function log(s)
    if DebugPrint then DebugPrint("[Favorite Weapons] " .. tostring(s)) end
end
local function safe(fn)
    return function(...)
        local ok, value = pcall(fn, ...)
        if not ok then log(value) end
        return ok and value
    end
end
local function warn(c, message)
    LUI.FlowManager.RequestPopupMenu(nil, H("popupyesno"), true, c, false, {
        title="FAVORITE WEAPONS", message=message, yesLabel="OK", noLabel="BACK",
        yesAction=function() end, noAction=function() end
    })
end
local function profileId(c)
    local disk=rawget(_G,"SaturnFavoriteDisk")
    local ok,value=pcall(Engine[H("getlocalclientxuidstring")],c)
    local id=tostring(ok and value or ""):lower()
    if c==0 and disk and type(disk.owner)=="string" then return disk.owner,id end
    if id:match("^%d+$") or id:match("^0x%x+$") then
        if #id <= 24 and id:gsub("^0x",""):find("[1-9a-f]") then return id end
    end
    -- Offline profiles may be usable before the client publishes its XUID.
    if rawget(_G,"SaturnFavoriteProfile") then return "local"..c end
end
local function encode(s)
    return (s:gsub(".", function(ch) return string.format("%02x", ch:byte()) end))
end
local function decode(s)
    if not s or #s%2 ~= 0 or s:find("[^0-9a-f]") then return nil end
    return (s:gsub("..",function(ch) return string.char(tonumber(ch,16)) end))
end
local function serialize(p)
    local lines = { "FW1 "..p.version.." "..p.active }
    for i, cat in ipairs(p.catalogs) do
        lines[#lines+1] = "C "..encode(cat.name)
        lines[#lines+1] = "G "..(cat.games or 15)
        local keys = {}
        for id in pairs(cat.items) do keys[#keys+1] = id end
        table.sort(keys)
        for _, id in ipairs(keys) do lines[#lines+1] = "B "..id end
    end
    lines[#lines+1] = "END "..p.version
    return table.concat(lines,"\n")
end
local function parse(blob)
    if type(blob) ~= "string" then return end
    local ver, active, body, last = blob:match("^FW1 (%d+) (%d+)\n(.*)END (%d+)$")
    if not ver or ver ~= last then return end
    local p = {version=tonumber(ver),active=tonumber(active),catalogs={}}
    local cat
    for line in body:gmatch("([^\n]+)\n") do
        local name = line:match("^C (%x+)$")
        if name then
            name = decode(name)
            if not name or name == "" or name:find("[%c]") then return end
            cat = {name=name,items={},games=15}
            p.catalogs[#p.catalogs+1] = cat
        elseif line:match("^G %d+$") then
            local mask=tonumber(line:sub(3))
            if not cat or mask>15 then return end
            cat.games=mask
        else
            local id = line:match("^B ([%w_]+/[bvlm]%d+)$")
            if not cat or not id then return end
            cat.items[id] = true
        end
    end
    if p.catalogs[p.active] or (#p.catalogs==0 and p.active==0) then return p end
end
local function filePath(id, slot)
    return "saturn/IO/favorite_weapons_"..id.."_"..slot..".txt"
end
local function readFile(path)
    if not io or not io.open then return end
    local f=io.open(path,"r")
    if f then
        local data=f:read("*a")
        f:close()
        if data then return (data:gsub("\r\n","\n")) end
    end
end
-- LUI may be rebuilt when entering the Warzone frontend. The engine's global
-- models keep the newest snapshot available across menus, including during a disk write.
local function menuModel(id,field)
    return LUI.DataSourceInGlobalModel.new("saturn.favoriteCatalogs."..id.."."..field)
end
local function rememberMenu(c,id,p,data)
    local slot=p.version%2
    local hex=encode(data)
    local count=math.ceil(#hex/192)
    if count>256 then return end
    for i=1,count do menuModel(id,slot.."_"..i):SetValue(c,hex:sub((i-1)*192+1,i*192)) end
    menuModel(id,"head"):SetValue(c,p.version.."_"..count)
end
local function recallMenu(c,id)
    local marker=menuModel(id,"head"):GetValue(c)
    local rev,count=tostring(marker):match("^(%d+)_(%d+)$")
    rev,count=tonumber(rev),tonumber(count)
    if not rev or not count or count>256 then return end
    local chunks={}
    for i=1,count do chunks[i]=menuModel(id,(rev%2).."_"..i):GetValue(c) or "" end
    local p=parse(decode(table.concat(chunks)))
    if p and p.version==rev then return p end
end
-- Some frontend VMs only expose archived console variables. Store hex chunks there
-- with the commit marker written last, retaining the previous complete generation.
local function archiveKey(id,slot) return "sat_fav_"..id.."_"..slot end
local function dvar(name)
    local hashDvar=xhashdvar or (CLUA and CLUA.PushXHashDvar)
    if Dvar and hashDvar then
        local get=Dvar.GetDvarString or Dvar[H("getdvarstring")]
        if get then
            local ok,value=pcall(get,hashDvar(name))
            if ok and type(value)=="string" and value~="" then return value end
        end
    end
    local get=Engine[H("getdvarstring")]
    if get then
        local ok,value=pcall(get,name)
        if ok then return value end
    end
end
-- Profile writes are synchronous. The engine commits them on uploadstats,
-- which has to wait for the front end to finish its initial load.
local saves={}
local messages={
    waiting="Waiting for the Warzone profile...",
    failed="Profile write failed. Retrying...",
    conflict="Profile changed. Reloading catalogs...",
    occupied="Catalog storage is in use. Changes are in this session only.",
    corrupt="Catalog data could not be verified. Original save preserved.",
    full="Catalog storage is full. Remove a favorite or shorten a catalog name."
}
-- Changes made while the frontend was offline are replayed by catalog name.
-- In particular, opening an empty menu early cannot replace a saved collection.
local function reconcile(disk,base,live)
    local byName={}
    for i,cat in ipairs(disk.catalogs) do byName[cat.name:lower()]=i end
    for i,cat in ipairs(live.catalogs) do
        local old=base.catalogs[i]
        local index=(old and byName[old.name:lower()]) or byName[cat.name:lower()]
        if not index then index=#disk.catalogs+1; disk.catalogs[index]={name=cat.name,games=cat.games,items={}} end
        local dest=disk.catalogs[index]
        if not old or old.name~=cat.name then dest.name=cat.name end
        if not old or old.games~=cat.games then dest.games=cat.games end
        for id in pairs(cat.items) do if not old or not old.items[id] then dest.items[id]=true end end
        if old then for id in pairs(old.items) do if not cat.items[id] then dest.items[id]=nil end end end
        byName[dest.name:lower()]=index
        if i==live.active then disk.active=index end
    end
    disk.version=math.max(disk.version,live.version)+1
    return disk
end
local function saveToProfile(id,p)
    local state=saves[id]
    local ok,written,reason=pcall(state.store.save,state.c,p,state.version)
    if not ok then log(written); return false,"failed" end
    if not written then return false,reason end
    state.base=nil
    state.version,state.dirty,state.pending=p.version,false,true
    return true
end
local function flushProfile(id)
    local state=saves[id]
    local ok,sent=pcall(state.store.flush,state.c)
    if ok and sent then
        state.pending=false
        pcall(function() menuModel(id,"pending"):SetValue(state.c,"") end)
        S.storageStatus[id]="Catalog saved to profile."
    else
        -- Keep the commit request across an early menu rebuild or a match.
        if state.marked~=state.version then
            pcall(function() menuModel(id,"pending"):SetValue(state.c,tostring(state.version)) end)
            state.marked=state.version
        end
        S.storageStatus[id]="Saving catalog..."
    end
end
local function syncProfile(id)
    local state=saves[id]
    local p=S.profiles[id]
    if not state.version then
        local ok,disk,reason=pcall(state.store.load,state.c)
        if not ok or not disk then
            S.storageStatus[id]=messages[reason] or messages.waiting
            state.retry=5
            return
        end
        state.version=disk.version
        local _,pending=pcall(function() return menuModel(id,"pending"):GetValue(state.c) end)
        state.pending=state.version>0 and pending==tostring(state.version)
        if state.base and disk.version>state.base.version then
            p=reconcile(disk,state.base,p)
        elseif disk.version>=p.version then
            p=disk
        end
        state.base=nil
        state.dirty=p.version>state.version
        S.profiles[id]=p
        S.storageStatus[id]=nil
        if p.version>0 then pcall(rememberMenu,state.c,id,p,serialize(p)) end
        if S.view and S.view.profileId==id then S.view.reload=true; S.refreshProfile=id end
    end
    if state.dirty then
        local ok,reason=saveToProfile(id,p)
        if not ok then
            if reason=="conflict" then state.version=nil end
            S.storageStatus[id]=messages[reason] or messages.failed
            state.retry=5
            return
        end
    end
    if state.pending then flushProfile(id) end
end
local function pumpProfiles()
    for id,state in pairs(saves) do
        if state.retry>0 then state.retry=state.retry-1
        elseif (not state.version or state.dirty or state.pending) and profileId(state.c)==id then
            syncProfile(id)
        end
    end
end
local function archiveRead(id,slot)
    local keyName = archiveKey(id,slot)
    local version,count = tostring(dvar(keyName) or ""):match("^(%d+)_(%d+)$")
    count=tonumber(count)
    if not count or count<1 or count>4096 then return end
    local chunks={}
    for i=1,count do chunks[i]=dvar(keyName.."_"..i) or "" end
    local record=parse(decode(table.concat(chunks)))
    if record and record.version==tonumber(version) then return record end
end
local function queueArchived(c,name,value,retry)
    -- seta may register the variable on the next engine frame.
    if retry and Dvar then
        local hashDvar=xhashdvar or (CLUA and CLUA.PushXHashDvar)
        local set=Dvar.SetDvarString or Dvar[H("setdvarstring")]
        if hashDvar and set then pcall(function() set(hashDvar(name),value) end) end
    end
    local exec=(not retry and Engine[H("execnow")]) or Engine[H("exec")]
    if not exec then return false end
    local ok=pcall(exec,"seta "..name.." "..value,c)
    if not ok and exec~=Engine[H("exec")] then
        ok=pcall(Engine[H("exec")],"seta "..name.." "..value,c)
    end
    return ok
end
local function queueWrite(c,id,p,data,slot)
    local hex=encode(data)
    local chunkSize=192
    local count=math.ceil(#hex/chunkSize)
    if count>4096 then return end
    local base=archiveKey(id,slot)
    local job={base=base,c=c,p=p,chunks={},nextChunk=1,slot=slot,wait=0}
    for i=1,count do job.chunks[i]=hex:sub((i-1)*chunkSize+1,i*chunkSize) end
    job.marker=p.version.."_"..count
    S.writes[id]=job
end

local function checkWrites()
    for id,job in pairs(S.writes) do
        local complete,failed=false,false
        local count=#job.chunks
        -- Bound console traffic per frame even for a large collection.
        for _=1,8 do
            local i=job.nextChunk
            local name=i<=count and job.base.."_"..i or job.base
            local value=i<=count and job.chunks[i] or job.marker
            if not job.submitted then
                if not queueArchived(job.c,name,value) then failed=true; break end
                job.submitted=true
            end
            if dvar(name)~=value then
                job.wait=job.wait+1
                if job.wait==4 then queueArchived(job.c,name,value,true) end
                if job.wait>=12 then failed=true end
                break
            end
            if i>count then
                local ok,p=pcall(archiveRead,id,job.slot)
                complete=ok and p and serialize(p)==serialize(job.p)
                failed=not complete
                break
            end
            job.nextChunk,job.wait,job.submitted=i+1,0,false
        end
        if complete or failed then
            if complete then S.lastSlot[id]=job.slot end
            S.writes[id]=nil
            S.storageStatus[id]=failed and "Catalog changes are available for this session only." or nil
        end
    end
end
local function profile(c)
    local id,legacyId=profileId(c)
    if not id then return end
    if not S.profiles[id] then
        local newest={version=0,active=0,catalogs={}}
        for slot=0,1 do
            local ok,p=pcall(function() return parse(readFile(filePath(id,slot))) end)
            if ok and p and p.version>newest.version then newest=p; S.lastSlot[id]=slot end
            ok,p=pcall(archiveRead,id,slot)
            if ok and p and p.version>newest.version then newest=p; S.lastSlot[id]=slot end
        end
        local disk=rawget(_G,"SaturnFavoriteDisk")
        local saved=disk and disk.records and parse(decode(disk.records[id] or disk.records[legacyId]))
        if saved and saved.version>newest.version then newest=saved end
        local ok,live=pcall(recallMenu,c,id)
        if ok and live and live.version>newest.version then newest=live end
        S.profiles[id]=newest
    end
    local store=rawget(_G,"SaturnFavoriteProfile")
    if not saves[id] and store and store.available() then
        saves[id]={c=c,store=store,retry=0}
        S.writes[id]=nil
        syncProfile(id)
    end
    return S.profiles[id],id
end
local function change(c,fn)
    local old,id=profile(c)
    if not old then warn(c,"Open your local profile before saving a catalog."); return end
    local p=parse(serialize(old))
    fn(p)
    p.version=old.version+1
    local state=saves[id]
    if state then
        if state.version then
            local ok,reason=saveToProfile(id,p)
            if not ok then
                if reason=="full" or reason=="occupied" or reason=="corrupt" then
                    warn(c,messages[reason])
                    return
                end
                if reason=="conflict" then state.version=nil end
                S.storageStatus[id]=messages[reason] or messages.failed
                state.dirty=true
            end
        else
            state.dirty=true
        end
        if state.dirty and not state.base then state.base=old end
        S.profiles[id]=p
        pcall(rememberMenu,c,id,p,serialize(p))
        if state.pending and not state.dirty then flushProfile(id) end
        return true
    end
    -- Reuse the uncommitted slot if edits arrive while a previous save is pending.
    local prior=S.writes[id]
    local data,slot=serialize(p),prior and prior.slot or (1-(S.lastSlot[id] or 0))
    pcall(rememberMenu,c,id,p,data)
    local ok,saved=pcall(function()
        if not io or not io.open then return false end
        local f=io.open(filePath(id,slot),"w")
        if not f then return false end
        f:write(data)
        f:close()
        return readFile(filePath(id,slot))==data
    end)
    S.writes[id]=nil
    if ok and saved then
        S.storageStatus[id]=nil
        S.lastSlot[id]=slot
    else
        queueWrite(c,id,p,data,slot)
        S.storageStatus[id]=S.writes[id] and "Saving catalog changes…" or "Catalog changes are available for this session only."
        checkWrites()
    end
    S.profiles[id]=p
    return true
end
local function buildId(ref,index,variant,loot)
    if type(ref)~="string" or not ref:match("^[%w_]+$") then return end
    index,variant,loot=tonumber(index),tonumber(variant),tonumber(loot)
    local kind,n="b",0
    if index and index>=0 and index~=tonumber(WeaponBuildUtils[K.noIndex]) then kind,n="m",index
    elseif variant and variant>(WEAPON.baseVariant or 0) then
        if loot and loot>0 and loot~=LOOT.emptyID then kind,n="l",loot else kind,n="v",variant end
    end
    return ref.."/"..kind..string.format("%.0f",n)
end
local function fromRow(ds,c)
    if not ds or not ds[K.ref] then return end
    return buildId(ds[K.ref]:GetValue(c),ds[K.index]:GetValue(c),ds[K.variant]:GetValue(c),
        ds[K.properties][K.loot]:GetValue(c))
end
local function buildSources()
    return _DataSources[H("customization")][H("loadouts")][H("weapon_builds")]
end
local function weaponSources()
    return _DataSources[key("08a94a07b5502cf8")][H("weapons")][key("f5e2f4190ce482de")]
end
local function focusedRef()
    return weaponSources()[key("8c58f68f1b37dd22")][K.selected]
end
local function readBuilds(c,ref)
    -- The same three sources and variant precedence as WeaponBaseEdit.
    local byWeapon={[ref]=true}
    local custom=WEAPON[K.enumerate](c,{byWeapons=byWeapon,forceCustom=true})
    local prints=WEAPON[K.enumerate](c,{byWeapons=byWeapon,excludeBaseWeapons=true,forceLoot=true})
    local base=WEAPON[K.base](ref)
    local items,seen={},{}
    local function add(w)
        local id=buildId(ref,w[K.buildIndex],w.variantID,w.lootID)
        if id then items[id]=w end
    end
    for _,w in ipairs(custom) do
        add(w)
        seen[w[K.receiver] and WEAPON.baseVariant or w.variantID or WEAPON.baseVariant]=true
    end
    if base and not seen[base.variantID or WEAPON.baseVariant] then add(base) end
    for _,w in ipairs(prints) do if not seen[w.variantID or WEAPON.baseVariant] then add(w) end end
    return items,base
end
local games={"BO7","BO6","MW3","MW2"}
local function includesGame(cat,index)
    return math.floor((cat.games or 15)/2^(index-1))%2==1
end
local gamePrefix={sat=1,t10=2,jup=3,iw9=4}
local categories={"ASSAULT RIFLES","SMGS","SHOTGUNS","LMGS","MARKSMAN RIFLES","SNIPER RIFLES",
    "BATTLE RIFLES","PISTOLS","LAUNCHERS","MELEE","SPECIALS"}
local families={ar=1,sm=2,smg=2,sh=3,sg=3,lm=4,lmg=4,dm=5,mr=5,sn=6,sr=6,br=7,
    pi=8,ps=8,la=9,me=10,sp=11}
local classNames={{"assault","rifle"},{"smg","submachine"},{"shotgun"},{"lmg","machinegun"},
    {"marksman","dmr","tactical"},{"sniper"},{"battlerifle","battle_rifle"},{"pistol","handgun"},
    {"launcher"},{"melee"},{"special"}}
local function family(ref,w)
    local cls=w and w.weaponClass
    for i,names in ipairs(classNames) do
        for _,name in ipairs(names) do
            if cls==H(name) or cls==name or cls=="weapon_"..name then return i end
        end
    end
    for token in ref:gmatch("[^_]+") do if families[token] then return families[token] end end
    return #categories
end
local function display(v)
    if v==nil then return end
    if type(v)=="string" and v~="" and not v:find("/") and not v:match("^#") then return v end
    local ok,t=pcall(Engine[key("aed84c33ec5f01ea")],v)
    if ok and type(t)=="string" and t~="" then return t end
end
local function collect(c,cat)
    local guns,refs={},{}
    for id in pairs(cat and cat.items or {}) do refs[id:match("^([^/]+)")]=true end
    for ref in pairs(refs) do
        local game=gamePrefix[ref:match("^(%w-)_")]
        if game and includesGame(cat,game) then
            local live,base=readBuilds(c,ref)
            local builds={}
            for id,wt in pairs(live) do
                if cat.items[id] then builds[#builds+1]={id=id,wt=wt} end
            end
            if #builds>0 then
                table.sort(builds,function(a,b) return a.id<b.id end)
                local name=display(WEAPON[key("f3b8f7f480f0a1ae")](ref,base and base.lootID)) or
                    display(base and (base.header or base.weaponName)) or
                    display(builds[1].wt.baseName) or ref
                guns[#guns+1]={ref=ref,name=name,game=game,category=family(ref,base),builds=builds}
            end
        end
    end
    table.sort(guns,function(a,b)
        if a.game~=b.game then return a.game<b.game end
        if a.name~=b.name then return a.name<b.name end
        return a.ref<b.ref
    end)
    return guns
end

local function rect(el,l,r,t,b)
    el:SetAnchorsAndPosition(0,1,0,1,l,r,t,b)
    return el
end
local function native(name,c,args)
    args=args or {}
    args.controllerIndex=c
    return MenuBuilder.BuildRegisteredType(H(name),args)
end
local function label(parent,text,l,r,t,b,size,center)
    local el=LUI.UIStyledText.new()
    rect(el,l,r,t,b)
    if FONT_HANDLE and FONT_HANDLE.PrimaryBold then el:SetFont(FONT_HANDLE.PrimaryBold)
    elseif FONTS and FONTS.PrimaryBold then el:SetFont(FONTS.GetFont(FONTS.PrimaryBold.File)) end
    el:SetFontSize(size*(_PT or 1))
    el:SetAlignment(center and LUI.Alignment.Center or LUI.Alignment.Left)
    el:SetWordWrap(false)
    el:setText(text,0)
    parent:addElement(el)
    return el
end
local function slab(parent,color,alpha)
    local el=LUI.UIImage.new()
    el:SetAnchorsAndPosition(0,0,0,0,0,0,0,0)
    el:SetRGB(color,0)
    el:SetAlpha(alpha,0)
    parent:addElement(el)
    return el
end
local cyan=0x36B8EF
local function chevron(parent,direction)
    local icon=LUI.UIElement.new()
    if direction=="down" then icon:SetAnchorsAndPosition(1,0,0.5,0.5,-29,-15,-7,7)
    else icon:SetAnchorsAndPosition(0.5,0.5,0.5,0.5,-7,7,-7,7) end
    parent:addElement(icon)
    for i=1,2 do
        local stroke=slab(icon,0xC7D5DF,1)
        local x=direction=="down" and (i==1 and 1 or 7) or 3
        local y=direction=="down" and 7 or (i==1 and 4 or 10)
        stroke:SetAnchorsAndPosition(0,1,0,1,x,x+8,y-1,y+1)
        local tilt=i==1 and -40 or 40
        stroke:SetZRotation(direction=="left" and -tilt or tilt,0)
    end
end
local function button(parent,text,l,r,t,b,action,selected,style)
    local c=parent._controllerIndex or (S.view and S.view.c) or 0
    local btn,caption
    if style=="tab" then
        btn=LUI.UIButton.new()
        caption=label(btn,text,4,r-l-4,3,b-t-4,16,true)
        local line=slab(btn,cyan,1)
        line:SetAnchorsAndPosition(0,0,1,0,10,-10,-3,0)
        local function highlight(focused)
            line:SetAlpha((focused or selected) and 1 or 0,0)
            caption:SetRGB((focused or selected) and 0xFFFFFF or 0xA2BFCE,0)
        end
        highlight(false)
        btn:addEventHandler(H("gain_focus"),function() highlight(true) end)
        btn:addEventHandler(H("lose_focus"),function() highlight(false) end)
    else
        btn=native("genericbutton",c)
        local arrow=text=="‹" or text=="›"
        btn:SetText(arrow and "" or text)
        caption=btn:GetTextElement()
        caption:SetAlignment(style=="star" and LUI.Alignment.Center or LUI.Alignment.Left)
        if style=="star" then caption:SetAnchorsAndPosition(0,0,0,0,0,0,0,0)
        elseif style=="entry" then caption:SetLeft(8,0)
        elseif style=="action" then
            caption:SetAnchorsAndPosition(0,0,0,0,5,-5,0,0)
            caption:SetAlignment(LUI.Alignment.Center)
        end
        if arrow then chevron(btn,text=="‹" and "left" or "right") end
        if selected then
            local stripe=slab(btn,cyan,1)
            stripe:SetAnchorsAndPosition(0,1,0,0,0,2,0,0)
        end
    end
    rect(btn,l,r,t,b)
    btn:registerEventHandler(H("button_action"),safe(function()
        action()
        return true
    end))
    parent:addElement(btn)
    return btn,caption
end
local function later(fn)
    if Frame and Frame.Next and Frame.Next.Queue then Frame.Next:Queue(safe(fn)); return end
    local timer=LUI.UIElement.new()
    S.timer:addElement(timer)
    timer:Wait(1).onComplete=function() timer:close(); safe(fn)() end
end
local function mounted(menu,name)
    return menu and (menu.id==H(name) or (type(menu.id)=="string" and menu.id:lower()==name))
end
local function openPopup(id,c)
    return LUI.FlowManager.RequestPopupMenu(nil,id,true,c,false,{})
end
local function closePopup(id)
    LUI.FlowManager.RequestLeaveMenuByName(id,true)
end
local redraw
local function updateStars()
    for card,star in pairs(S.cards) do
        local ds=card:GetDataSource()
        local id=fromRow(ds,star.c)
        local p=profile(star.c)
        local cat=p and p.catalogs[p.active]
        local on=id and cat and cat.items[id]
        star.btn:SetVisible(id~=nil)
        star.caption:setText(on and "★" or "☆",0)
        star.caption:SetRGB(on and 0xFFD143 or 0xDBE8F0,0)
    end
end
local function catalogDone(pending)
    if S.pending~=pending then return end
    S.pending=nil
    closePopup(K.picker)
    later(function()
        updateStars()
        if S.view then S.view.reload=true; redraw(S.view) end
    end)
end
local function selectCatalog(pending,i)
    if not change(pending.c,function(p)
        p.active=i
        if pending.item then p.catalogs[i].items[pending.item]=true end
    end) then return end
    catalogDone(pending)
end
local function nameCatalog(pending,index)
    local current=index and profile(pending.c).catalogs[index]
    ACTIONS[key("b4e5d29c9bbb4947")](nil,pending.c,{
        title=current and "RENAME CATALOG" or "NEW CATALOG",defaultValue=current and current.name or "",
        confirmButtonText=current and "SAVE" or "CREATE",
        maxInputStringLength=32,allowEmpty=false,noDefaultTextOnCreate=not current,
        textEditCompleteFunc=safe(function(_,e)
            if S.pending~=pending or not e or e.cancelled then return end
            local name=(e.text or ""):match("^%s*(.-)%s*$")
            if name=="" or #name>128 or name:find("[%c]") then
                warn(pending.c,"Enter a catalog name."); return
            end
            local p=profile(pending.c)
            for i,cat in ipairs(p.catalogs) do
                if i~=index and cat.name:lower()==name:lower() then
                    warn(pending.c,"A catalog already has that name."); return
                end
            end
            if change(pending.c,function(nextProfile)
                if index then nextProfile.catalogs[index].name=name; return end
                local cat={name=name,items={},games=15}
                if pending.item then cat.items[pending.item]=true end
                local n=#nextProfile.catalogs+1
                nextProfile.catalogs[n],nextProfile.active=cat,n
            end) then catalogDone(pending) end
        end)
    })
end
local function choose(c,item)
    if S.pending then return end
    if not profile(c) then warn(c,"Open your local profile to use catalogs."); return end
    local host=LUI.FlowManager.GetVisibleMenu()
    local request={c=c,item=item,host=host,alpha=host and host:GetAlpha()}
    S.pending=request
    local ok,result=pcall(openPopup,K.picker,c)
    if not ok or result==false then
        S.pending=nil
        if host then host:SetAlpha(request.alpha or 1,0) end
        warn(c,"The catalog menu could not be opened.")
    end
end
local function pickerMenu()
    local request=S.pending
    local c=request.c
    local menu=LUI.UIMenu.new()
    menu.id=K.picker
    local kinds=PopupsUtils.GenericButtonListFlyInWidgetTypes
    local rows={}
    local function row(id,title,fn)
        rows[#rows+1]={id=id,label=title,buttonType=kinds.TextButton or 1,action=safe(fn)}
    end
    row("createcatalog","CREATE CATALOG",function() nameCatalog(request) end)
    local p=profile(c)
    if not request.item and p.catalogs[p.active] then
        row("renamecatalog","RENAME CATALOG",function() nameCatalog(request,p.active) end)
    end
    for i,cat in ipairs(p.catalogs) do
        local index=i
        row("catalog"..i,cat.name,function() selectCatalog(request,index) end)
    end
    row("back","BACK",function() closePopup(K.picker) end)
    local list=native("genericbuttonlistflyin",c,{
        title=request.item and "SAVE TO CATALOG" or "CHANGE CATALOG",buttons=rows
    })
    rect(list,40,564,54,935)
    menu:addElement(list)
    menu:AddGamepadEventCallback(H("button_secondary"),function() closePopup(K.picker); return true end)
    menu:addEventHandler(H("menu_close"),function()
        if request.host and not request.host.isMenuClosed then
            request.host:SetAlpha(request.alpha or 1,0)
        end
        if S.pending==request then S.pending=nil end
    end)
    if request.host then request.host:SetAlpha(0,0) end
    return menu
end
local function toggleCard(card,c)
    local id=fromRow(card:GetDataSource(),c)
    if not id then return end
    local p=profile(c)
    local cat=p and p.catalogs[p.active]
    if cat and cat.items[id] then
        if change(c,function(nextProfile) nextProfile.catalogs[nextProfile.active].items[id]=nil end) then updateStars() end
    else choose(c,id) end
end
local function addStar(card,c)
    if S.cards[card] or not card.GetDataSource then return end
    local btn,caption=button(card,"☆",0,36,0,34,function() toggleCard(card,c) end,false,"star")
    btn:SetAnchorsAndPosition(1,0,1,0,-44,-12,-60,-28)
    btn:setPriority(50)
    card.favoriteBuildStar={btn=btn,caption=caption,c=c}
    S.cards[card]=card.favoriteBuildStar
end

-- Ask the native armory to bind this weapon's current builds. The list contains
-- the live locked/unlocked commands, loadout slot, attachment model and loot data.
local function bindWeapon(c,ref)
    local focus=focusedRef()
    focus:SetValue(c,ref)
    local sources=buildSources()
    WeaponBuildUtils[K.refresh](c,sources)
    local list=sources[key("2579d558749aabef")]
    local n=list[H("count")]:GetValue(c) or 0
    local rows={}
    for i=1,n do
        local ds=list[i]
        local id=fromRow(ds,c)
        if id then rows[id]=ds end
    end
    return rows
end
local function preview(v,entry,ds)
    if not ds then return end
    v.selected=entry.id
    local c=v.c
    buildSources()[K.focused]:SetValue(c,ds)
    WEAPON[H("setweaponmodelfromname")](v.menu,c,ds[K.model],weaponSources()[key("87907aa43a0e6932")])
    FrontEndScene[key("ddd4d5a857e0239e")](c,ds[key("663c4f45a3a4081c")][key("c04237df362da469")])
    local details=GUNSMITH[key("90deee97cf1c8aa5")](c,entry.wt,{
        isSetup=false,currentWeapon=v.host._currentSelectedWeaponData
    })
    local info=details and details.statsDetails
    v.stats:SetVisible(info~=nil)
    if info then
        v.stats:Setup(c,info.ammoData,info.fireTypeData)
        local bars=v.stats.WeaponAttributes or v.stats[H("weaponattributes")]
        if info.weaponAttributes then bars:Setup(info.weaponAttributes,true,false) end
    end
end
local function nativeAction(v,commandKey)
    local id=v.selected
    if not id or not v.rows[id] then return end
    local c,ref=v.c,v.ref
    local function command(row)
        local cmd=row and row[commandKey]:GetValue(c)
        if cmd and cmd~=LUI.Commands.EmptyCommand and cmd:PreExecute(c) then return cmd end
    end
    if not command(v.rows[id]) then warn(c,"This action is unavailable for this build."); return end
    v.onReturn=function()
        if LUI.FlowManager.GetVisibleMenu()~=v.host then return end
        local row=bindWeapon(c,ref)[id]
        if row then buildSources()[K.focused]:SetValue(c,row) end
        local cmd=command(row)
        if cmd then cmd:Execute(c) else warn(c,"This build is no longer available.") end
    end
    closePopup(K.popup)
end

local function resetList(v)
    v.ref,v.bound,v.selected=nil,nil,nil
    v.weaponPage,v.buildPage=1,1
end
local function pageButtons(parent,l,r,y,page,pages,selectPage)
    if pages<=1 then return end
    if page>1 then button(parent,"‹",l,l+38,y,y+32,function() selectPage(page-1) end) end
    label(parent,page.." / "..pages,l+40,r-40,y,y+32,15,true)
    if page<pages then button(parent,"›",r-38,r,y,y+32,function() selectPage(page+1) end) end
end
local function tabs(v,body)
    -- Keep all weapon families available, including those with no favorites.
    local first=math.floor((v.category-1)/5)*5+1
    local x=530
    if first>1 then button(body,"‹",474,516,38,76,function()
        v.category=first-1; resetList(v); redraw(v)
    end) end
    for i=first,math.min(first+4,#categories) do
        local index=i
        local width=math.max(94,#categories[i]*10+20)
        button(body,categories[i],x,x+width,38,76,function()
            v.category=index; resetList(v); redraw(v)
        end,i==v.category,"tab")
        x=x+width+5
    end
    if first+4<#categories then button(body,"›",x,x+42,38,76,function()
        v.category=first+5; resetList(v); redraw(v)
    end) end
end
local function selectGun(v,gun)
    if v.ref~=gun.ref then v.buildPage,v.selected=1,nil end
    v.ref=gun.ref
    redraw(v)
end
local function weaponList(v,body,guns)
    local chosen,first,filtered=nil,nil,{}
    for _,g in ipairs(guns) do
        if g.category==v.category then
            filtered[#filtered+1]=g
            first=first or g
            if g.ref==v.ref then chosen=g end
        end
    end
    chosen=chosen or first
    if not chosen then return end
    v.ref=chosen.ref
    local size=7
    local pages=math.ceil(#filtered/size)
    v.weaponPage=math.min(v.weaponPage,pages)
    local y,game=230,nil
    for i=(v.weaponPage-1)*size+1,math.min(v.weaponPage*size,#filtered) do
        local gun=filtered[i]
        if game~=gun.game then
            game=gun.game
            local header=label(body,games[game].." WEAPONS",90,426,y,y+27,16,false)
            header:SetRGB(cyan,0)
            y=y+30
        end
        button(body,gun.name,90,426,y,y+46,function() selectGun(v,gun) end,gun==chosen)
        y=y+51
    end
    pageButtons(body,90,426,y+4,v.weaponPage,pages,function(n)
        v.weaponPage=n; selectGun(v,filtered[(n-1)*size+1])
    end)
    return chosen
end
local function buildList(v,body,gun)
    if v.bound~=gun.ref then
        v.rows=bindWeapon(v.c,gun.ref)
        v.bound=gun.ref
    end
    local entries,chosen={},nil
    for _,entry in ipairs(gun.builds) do
        if v.rows[entry.id] then
            entries[#entries+1]=entry
            if entry.id==v.selected then chosen=entry end
        end
    end
    if #entries==0 then return end
    local size=4
    local pages=math.ceil(#entries/size)
    v.buildPage=math.min(v.buildPage,pages)
    local first=(v.buildPage-1)*size+1
    chosen=chosen or entries[first]
    local y=158
    for i=first,math.min(first+size-1,#entries) do
        local entry=entries[i]
        local ds=v.rows[entry.id]
        -- Render with the armory's card, including the actual thumbnail and
        -- attachment pips. A separate hit target selects it before Equip/Edit.
        local card=native("weaponbuildbutton",v.c,{equipmentMenu=true})
        rect(card,458,735,y,y+105)
        body:addElement(card)
        card:SetDataSource(ds,v.c)
        card:SetFocusable(false)
        card:SetHandleMouse(false)
        local hit=rect(LUI.UIButton.new(),458,735,y,y+105)
        hit:setPriority(20)
        body:addElement(hit)
        local stripe=slab(hit,cyan,1)
        stripe:SetAnchorsAndPosition(0,1,0,0,0,3,0,0)
        stripe:SetVisible(entry==chosen)
        local function focus()
            if v.stripe then v.stripe:SetVisible(false) end
            v.stripe=stripe
            stripe:SetVisible(true)
            preview(v,entry,ds)
        end
        hit:addEventHandler(H("gain_focus"),safe(focus))
        hit:registerEventHandler(H("button_action"),safe(function() focus(); return true end))
        if entry==chosen then v.stripe=stripe end
        y=y+112
    end
    pageButtons(body,458,735,y,v.buildPage,pages,function(n)
        v.buildPage=n; v.selected=entries[(n-1)*size+1].id; redraw(v)
    end)
    local actionsY=y+(pages>1 and 42 or 6)
    button(body,"EQUIP",458,578,actionsY,actionsY+36,function() nativeAction(v,K.equip) end,false,"action")
    button(body,"GUNSMITH",584,735,actionsY,actionsY+36,function() nativeAction(v,K.edit) end,false,"action")
    button(body,"REMOVE FAVORITE",458,735,actionsY+43,actionsY+77,function()
        if change(v.c,function(p) p.catalogs[p.active].items[v.selected]=nil end) then
            v.reload=true; redraw(v)
        end
    end)
    return chosen
end
local function hidePreview(v)
    v.stats:SetVisible(false)
    v.selected=nil
    -- Hide the armory model only while this catalog/category has no selection.
    WEAPON[key("75dddae04253cce1")](v.c,false)
end
redraw=function(v)
    if not v.menu or S.view~=v then return end
    if v.body then v.body:closeTree() end
    v.stripe=nil
    local p=profile(v.c)
    local cat=p and p.catalogs[p.active]
    local body=LUI.UIElement.new()
    body:SetAnchorsAndPosition(0,0,0,0,0,0,0,0)
    v.menu:addElement(body)
    v.body=body
    if v.reload then
        v.guns=collect(v.c,cat)
        if v.active~=p.active then
            resetList(v)
            v.category=v.guns[1] and v.guns[1].category or 1
        end
        v.bound,v.active,v.reload=nil,p.active,false
    end
    local catalogButton,catalogCaption=button(body,cat and cat.name or "CREATE CATALOG",90,426,91,130,function() choose(v.c) end)
    if cat then
        catalogCaption:SetRight(-37,0)
        chevron(catalogButton,"down")
        label(body,"GAME FILTERS",90,426,139,164,15,false)
        for i,game in ipairs(games) do
            local index=i
            local checked=includesGame(cat,i)
            local x=90+(i-1)*85
            local item,caption=button(body,game,x,x+81,169,204,function()
                if change(v.c,function(p)
                    local active=p.catalogs[p.active]
                    local bit=2^(index-1)
                    active.games=(active.games or 15)+(includesGame(active,index) and -bit or bit)
                end) then resetList(v); v.reload=true; redraw(v) end
            end)
            caption:SetAnchorsAndPosition(0,0,0,0,24,-4,0,0)
            caption:SetFontSize(16*(_PT or 1))
            local border=slab(item,checked and cyan or 0x8D9AA2,1)
            border:SetAnchorsAndPosition(0,1,0.5,0.5,6,18,-6,6)
            local fill=slab(border,0x121820,1)
            fill:SetAnchorsAndPosition(0,0,0,0,1,-1,1,-1)
            if checked then
                local mark=slab(fill,cyan,1)
                mark:SetAnchorsAndPosition(0,0,0,0,2,-2,2,-2)
            end
        end
    end
    tabs(v,body)
    local gun=weaponList(v,body,v.guns)
    local entry=gun and buildList(v,body,gun)
    if entry then
        WEAPON[key("75dddae04253cce1")](v.c,true)
        preview(v,entry,v.rows[entry.id])
    else
        hidePreview(v)
        local empty=cat and (cat.games==0 and "Select a game to show favorite builds." or "No favorite builds match these filters.") or "Create a catalog to save favorite builds."
        label(body,empty,90,725,cat and 230 or 170,cat and 270 or 210,18,false)
    end
    v.storageLabel=label(body,S.storageStatus[v.profileId] or "",90,740,920,954,16,false)
    button(body,"‹   BACK TO ARMORY",90,378,967,1008,function() closePopup(K.popup) end)
end
local function returnToArmory(v)
    if not v.host or v.host.isMenuClosed then return end
    v.host:SetAlpha(v.alpha,0)
    WEAPON[key("75dddae04253cce1")](v.c,true)
    if v.onReturn then later(v.onReturn); return end
    local c=v.c
    focusedRef():SetValue(c,v.oldRef)
    WeaponBuildUtils[K.refresh](c,buildSources())
    if v.oldRow then buildSources()[K.focused]:SetValue(c,v.oldRow) end
    if v.oldModel then
        WEAPON[H("setweaponmodelfromname")](v.host,c,v.oldModel,weaponSources()[key("87907aa43a0e6932")])
    end
end
local function favoriteMenu()
    local v=S.view
    local menu=LUI.UIMenu.new()
    menu.id=K.popup
    v.menu=menu
    local title=native("menutitle",v.c)
    rect(title,0,1920,0,80)
    menu:addElement(title)
    title:SetTitle("FAVORITE WEAPONS")
    if title.BackButtonArrow then
        title.BackButtonArrow:closeTree()
        title.BackButtonArrow=nil
    end
    local stats=native("weaponstatswithdetails",v.c)
    stats:SetAnchorsAndPosition(1,0,1,0,-554,-145,-219,-95)
    menu:addElement(stats)
    v.stats=stats
    menu:AddGamepadEventCallback(H("button_secondary"),function() closePopup(K.popup); return true end)
    menu:addEventHandler(H("menu_close"),safe(function()
        if S.view==v then S.view=nil; returnToArmory(v) end
    end))
    redraw(v)
    v.host:SetAlpha(0,0)
    return menu
end
local function openFavorites(host,c)
    if S.view then return end
    local p,id=profile(c)
    if not p then warn(c,"Open your local profile to use catalogs."); return end
    local row=buildSources()[K.focused]:GetValue(c)
    local v={c=c,profileId=id,host=host,alpha=host:GetAlpha() or 1,oldRef=focusedRef():GetValue(c),oldRow=row,
        oldModel=row and row[K.model],reload=true,category=1,weaponPage=1,buildPage=1}
    S.view=v
    local ok,res=pcall(openPopup,K.popup,c)
    if not ok or res==false then
        S.view=nil
        returnToArmory(v)
        log(res)
        warn(c,"The favorite weapons menu could not be opened.")
    end
end
local function ensureEntry(menu,c)
    if menu.favoriteBuildCatalogButton then return end
    local btn=button(menu,"☆   FAVORITE WEAPONS",90,426,76,111,function() openFavorites(menu,c) end,false,"entry")
    btn:setPriority(45)
    menu.favoriteBuildCatalogButton=btn
end
local function inspectCards(el,c)
    if not el or S.cards[el] then return end
    if mounted(el,"weaponbuildbutton") or (el[H("favoritedicon")] and el[H("weaponicon")]) then
        addStar(el,c)
        return
    end
    local child=el:getFirstChild()
    while child do
        inspectCards(child,c)
        child=child:getNextSibling()
    end
end
local function scan()
    pumpProfiles()
    if S.refreshProfile then
        if S.view and S.view.profileId==S.refreshProfile then
            S.view.reload=true; redraw(S.view)
        end
        S.refreshProfile=nil
    end
    if next(S.writes) then
        checkWrites()
    end
    if S.view and S.view.storageLabel then
        local msg=S.storageStatus[S.view.profileId] or ""
        if msg~=S.view.lastStorageMessage then
            S.view.storageLabel:setText(msg,0); S.view.lastStorageMessage=msg
        end
    end
    local menu=LUI.FlowManager.GetVisibleMenu()
    if not menu or S.view then return end
    if mounted(menu,"weaponbaseselect") then
        local c=menu._controllerIndex or 0
        ensureEntry(menu,c)
        inspectCards(menu[H("weaponbaseedit")] or menu,c)
        updateStars()
    end
end
local function start()
    if S.timer then return true end
    if not (MenuBuilder and LUI and LUI.FlowManager and LUI.UIElement) then return end
    local root=LUI.GetRoot and LUI.GetRoot() or Engine[H("getluiroot")]()
    if not root then return end
    MenuBuilder.registerType(K.popup,favoriteMenu)
    MenuBuilder.registerType(K.picker,pickerMenu)
    local prior=MenuBuilder.BuildRegisteredType
    MenuBuilder.BuildRegisteredType=function(id,args,...)
        local result=prior(id,args,...)
        if result and not S.view then
            if id==H("weaponbuildbutton") then safe(addStar)(result,(args and args.controllerIndex) or 0)
            elseif id==H("weaponbaseselect") then safe(ensureEntry)(result,result._controllerIndex or 0) end
        end
        return result
    end
    local timer=LUI.UIElement.new()
    root:addElement(timer)
    S.timer=timer
    local function tick()
        local ok,err=pcall(scan)
        if not ok and S.error~=tostring(err) then S.error=tostring(err); log(err) end
        timer:Wait(350).onComplete=tick
    end
    timer:Wait(1).onComplete=tick
    local warmup=LUI.UIElement.new()
    root:addElement(warmup)
    warmup:Wait(40500).onComplete=function()
        local store=rawget(_G,"SaturnFavoriteProfile")
        if store then store.warmed=true end
        warmup:closeTree()
    end
    return true
end
local function bootstrap()
    local ok,started=pcall(start)
    if ok and started then return end
    if not ok then log(started) end
    if Frame and Frame.Next and Frame.Next.Queue then Frame.Next:Queue(bootstrap); return end
    if MenuBuilder and type(MenuBuilder.BuildRegisteredType)=="function" and not S.waitingForRoot then
        S.waitingForRoot=true
        local prior=MenuBuilder.BuildRegisteredType
        local function waitForRoot(...)
            local result=prior(...)
            if not S.timer then pcall(start) end
            return result
        end
        MenuBuilder.BuildRegisteredType=waitForRoot
    end
end
rawset(_G,"SaturnFavoriteWeapons",S)
bootstrap()
