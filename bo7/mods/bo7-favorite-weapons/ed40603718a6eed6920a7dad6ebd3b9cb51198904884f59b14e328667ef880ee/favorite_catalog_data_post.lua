-- Offline Warzone's player data and common data each expose a 128-byte
-- reserved array. Use the second array only when the first one fills up.
local H=rawget(_G,"xhash")
if type(H)~="function" then return end
local Store={}
local blockSize=128
local blank=string.rep(string.char(0),blockSize)
local magic,extension="FC1","FC+"
local firstSize=blockSize-8
local maxSize=firstSize+blockSize-#extension

-- Stable storage indices. Only append new references. Unknown references
-- are stored literally, so a new weapon never changes the meaning of a save.
local refs,indices={},{}
local names=[[
iw9_ar_acharlie300 iw9_ar_akilo iw9_ar_akilo105 iw9_ar_akilo74 iw9_ar_augolf iw9_ar_falpha iw9_ar_fecho
iw9_ar_golf3 iw9_ar_helima iw9_ar_kilo53 iw9_ar_malima iw9_ar_mcbravo iw9_ar_mcharlie iw9_ar_mike16
iw9_ar_mike4 iw9_ar_ralpha iw9_ar_scharlie iw9_ar_schotel iw9_br_msecho iw9_br_ngsierra iw9_br_soscar14
iw9_dm_crossbow iw9_dm_la700 iw9_dm_mike14 iw9_dm_mike24 iw9_dm_pgolf1 iw9_dm_sa700 iw9_dm_sbeta
iw9_dm_scromeo iw9_dm_stango25 iw9_dm_xmike2010 iw9_la_gromeo iw9_la_juliet iw9_la_kgolf iw9_la_mike32
iw9_la_mike32biolab iw9_la_rpapa7 iw9_lm_ahotel iw9_lm_dblmg iw9_lm_foxtrot iw9_lm_kilo21 iw9_lm_mkilo3
iw9_lm_ngolf7 iw9_lm_rkilo iw9_lm_slima iw9_me_buzzsaw iw9_me_diveknife iw9_me_fists iw9_me_kamas
iw9_me_knife iw9_me_pickaxe iw9_me_riotshield iw9_me_rusherknife iw9_me_superfists iw9_me_sword01
iw9_me_tonfa iw9_pi_decho iw9_pi_dechoauto iw9_pi_golf17 iw9_pi_golf18 iw9_pi_mike2011 iw9_pi_papa220
iw9_pi_stimpistol iw9_pi_swhiskey iw9_pi_tango9 iw9_sh_charlie725 iw9_sh_mbravo iw9_sh_mike1014
iw9_sh_mviktor iw9_sh_tsierra12 iw9_sh_vecho iw9_sm_acharlie45 iw9_sm_acharlie9 iw9_sm_alpha57 iw9_sm_apapa
iw9_sm_aviktor iw9_sm_beta iw9_sm_mpapa5 iw9_sm_mpapa7 iw9_sm_mpapax iw9_sm_papa90 iw9_sm_sdelta
iw9_sm_victor iw9_sn_alpha50 iw9_sn_india iw9_sn_limax iw9_sn_mromeo iw9_sn_walpha jup_cp01_sh_aromeo410
jup_cp01_sm_coscar635 jup_cp01_sm_pcharlie9 jup_cp05_lm_halpha jup_cp06_ar_falpha jup_cp08_br_xmike5
jup_cp15_lm_mkilo3 jup_cp24_pi_glima21 jup_jp01_ar_golf36 jup_jp01_dm_slima8 jup_jp01_lm_mgolf36
jup_jp02_ar_bromeo805 jup_jp02_br_bromeo2 jup_jp02_dm_bromeop jup_jp02_sm_scharlie3 jup_jp03_ar_aromeo160
jup_jp03_br_aromeo200 jup_jp03_sm_pmike jup_jp04_sm_lwhiskey jup_jp04_sm_umike jup_jp05_ar_foxtrot2000
jup_jp06_lm_pkilop jup_jp07_pi_uzulum jup_jp07_sm_uzulu jup_jp07_sm_uzulup jup_jp08_ar_qbravo97
jup_jp08_lm_qbravo95lsw jup_jp09_sh_oromeo12 jup_jp10_sn_cdelta50 jup_jp12_pi_mike93 jup_jp13_dm_svictork
jup_jp13_sn_svictor jup_jp14_pi_rsierra12 jup_jp16_sh_recho870 jup_jp17_sn_hsierra jup_jp19_ar_acharlie
jup_jp19_br_acharlie450 jup_jp19_dm_acharlied jup_jp20_lm_evictor jup_jp22_la_dromeo jup_jp23_me_kalpha
jup_jp23_me_knife jup_jp23_me_pdango jup_jp23_me_shotel jup_jp23_me_spear jup_jp23_me_swhiskey
jup_jp25_ar_talpha95 jup_jp25_sm_talpham jup_jp26_la_cluster jup_jp26_la_cluster32 jup_jp26_la_mike32
jup_jp28_lm_rpapa20 jup_jp31_dm_compound jup_jp32_pi_mpapa9 jup_jp34_ar_balpha27 jup_jp35_sn_moscar
jup_jp36_ar_anov94 jup_jp36_sn_boscar jup_jp37_dm_kappa98 jup_jp38_sh_spapa12 jup_jp40_br_hcharlie36
jup_jp41_sm_kpappa50 jup_jp44_ar_stango44 jup_la_plasmagun jup_me_glassshiv jup_me_shovel jup_pi_goldengun
jup_pi_raygun sat_ar_albatross sat_ar_condor sat_ar_eagle sat_ar_egret sat_ar_egretexotic sat_ar_emu
sat_ar_falcon sat_ar_finch sat_ar_finchexotic sat_ar_hawk sat_ar_hawkexotic sat_ar_heron sat_ar_kite
sat_ar_kiteexotic sat_ar_kiwi sat_ar_macaw sat_ar_vulture sat_ar_wren sat_ar_ztrondg2 sat_dm_kara
sat_dm_oman sat_dm_omanexotic sat_dm_samar sat_dm_scotia sat_dm_scotiaexotic sat_dm_solomon
sat_dm_solomonexotic sat_la_fang sat_la_polis sat_la_polisexotic sat_la_ztroncrossbow sat_la_ztronpable3
sat_la_ztronwarmachine sat_lm_deathmachine sat_lm_hades sat_lm_hildr sat_lm_typhon sat_lm_typhonexotic
sat_lm_zeus sat_lm_zeusexotic sat_lm_ztrondeathmachine sat_lm_ztronjetgun sat_lm_ztronlmg
sat_me_ballisticknife sat_me_castor sat_me_knife sat_me_maru sat_me_nashira sat_me_nashiraexotic
sat_me_saiph sat_me_shockbaton sat_me_wasat sat_me_zombiefists sat_pi_alcor sat_pi_alcorexotic sat_pi_atlas
sat_pi_handcannon sat_pi_orion sat_pi_orionexotic sat_pi_timir sat_pi_ztronraygun sat_sh_akita sat_sh_corso
sat_sh_corsoexotic sat_sh_husky sat_sh_huskyexotic sat_sh_shepherd sat_sh_shepherdexotic sat_sh_ztronshotgun
sat_sl_atria sat_sl_carina sat_sl_crossbow sat_sl_nembus sat_sl_sargas sat_sm_bear sat_sm_bearexotic
sat_sm_bengal sat_sm_civet sat_sm_cobra sat_sm_cobraexotic sat_sm_gecko sat_sm_hyena sat_sm_komodo
sat_sm_komodoexotic sat_sm_mammoth sat_sm_marmot sat_sm_orca sat_sm_otter sat_sm_puma sat_sm_serval
sat_sm_zebra sat_sm_zebraexotic sat_sn_aden sat_sn_adenexotic sat_sn_baltic sat_sn_caspian sat_sn_coral
sat_sn_drake sat_sn_drakeexotic t10_ar_p01_coslo723 t10_ar_p02_aking74 t10_ar_p04_clove t10_ar_p05_fable
t10_ar_p05_rmary2 t10_ar_p06_asvalor t10_ar_p22_able18 t10_ar_p23_love85 t10_ar_p34_tbaker t10_ar_p45_kent
t10_ar_p47_gilroy t10_ar_p49_fresno t10_ar_p54_aspen t10_ar_p56_milan t10_dm_p01_sroger25 t10_dm_p02_aeasy
t10_dm_p03_sgeorge550 t10_dm_p05_falove t10_dm_p09_svalor t10_dm_p50_erie t10_la_p17_pable3
t10_la_p18_stisaac t10_lm_p01_aroger10 t10_lm_p02_puncle21 t10_lm_p07_ksugar58 t10_lm_p33_uxray
t10_lm_p53_mesa t10_me_p15_knife t10_me_p16_bat t10_me_p30_cleaver t10_me_p31_drill t10_me_p36_skateboard
t10_me_p37_katanas t10_me_p38_sais t10_me_p39_nunchaku t10_me_p40_bostaff t10_me_p48_keene
t10_me_p51_pickaxe t10_me_p55_bgloves t10_me_p59_csaw t10_pi_p12_paris30 t10_pi_p13_usugar9 t10_pi_p14_mable
t10_pi_p14_stiger t10_pi_p42_pyork t10_sh_p10_moslo500 t10_sh_p11_olove t10_sh_p25_uncle12
t10_sh_p27_jhavana t10_sl_p29_goslo t10_sl_p35_blauncher t10_sl_p44_napa t10_sl_p58_wand t10_sm_p02_geasy9
t10_sm_p03_safox t10_sm_p04_chuck9 t10_sm_p06_sroger3 t10_sm_p12_roger31 t10_sm_p21_pparis90 t10_sm_p28_saug
t10_sm_p41_perth t10_sm_p43_schuck t10_sm_p52_lisbon t10_sm_p57_mpug40 t10_sn_p08_ultiger t10_sn_p09_droger
t10_sn_p24_love96 t10_sn_p26_mary82 t10_sn_p46_hugo
]]
for ref in names:gmatch("%S+") do
    refs[#refs+1]=ref
    indices[ref]=#refs
end

-- Unsigned variable-length integers keep small indices and counts to one byte.
local function encodeInteger(n)
    local bytes={}
    repeat
        local digit=n%128
        n=math.floor(n/128)
        bytes[#bytes+1]=string.char(digit+(n>0 and 128 or 0))
    until n==0
    return table.concat(bytes)
end
local function sized(text)
    return encodeInteger(#text)..text
end
local function build(key)
    local ref,kind,value=key:match("^([%w_]+)/([bvlm])(%d+)$")
    local index,n=indices[ref],tonumber(value)
    if not index or not n or n>4294967295 then return "\0\0"..sized(key) end
    local code,extra=0,""
    if kind=="m" and n<63 then code=n+1
    elseif kind=="v" and n<62 then code=n+64
    elseif kind=="l" then code=126; extra=encodeInteger(n)
    elseif kind~="b" or n~=0 then code=127; extra=kind..encodeInteger(n) end
    local word=index*128+code
    return string.char(word%256,math.floor(word/256))..extra
end
local function pack(p)
    local parts={encodeInteger(p.version),encodeInteger(p.active)}
    for _,cat in ipairs(p.catalogs) do
        local items={}
        for key in pairs(cat.items) do items[#items+1]=build(key) end
        table.sort(items)
        parts[#parts+1]=sized(cat.name)..string.char(cat.games or 15)..encodeInteger(#items)..table.concat(items)
    end
    return table.concat(parts)
end
local function unpackProfile(data)
    local cursor=1
    local function byte()
        local n=assert(data:byte(cursor))
        cursor=cursor+1
        return n
    end
    local function integer()
        local n=0
        for shift=0,28,7 do
            local digit=byte()
            n=n+digit%128*2^shift
            if digit<128 then return n end
        end
        error("Invalid catalog number")
    end
    local function text()
        local length=integer()
        local s=data:sub(cursor,cursor+length-1)
        assert(length>0 and #s==length and not s:find("[%c]"))
        cursor=cursor+length
        return s
    end
    local function item()
        local low=byte()
        local word=low+256*byte()
        if word==0 then return assert(text():match("^[%w_]+/[bvlm]%d+$")) end
        local ref=assert(refs[math.floor(word/128)])
        local code=word%128
        if code==0 then return ref.."/b0" end
        if code<64 then return ref.."/m"..(code-1) end
        if code<126 then return ref.."/v"..(code-64) end
        if code==126 then return ref.."/l"..integer() end
        local kind=assert(string.char(byte()):match("[bvlm]"))
        return ref.."/"..kind..integer()
    end
    local p={version=integer(),active=integer(),catalogs={}}
    while cursor<=#data do
        local cat={name=text(),games=byte(),items={}}
        assert(cat.games<=15)
        for i=1,integer() do cat.items[item()]=true end
        p.catalogs[#p.catalogs+1]=cat
    end
    assert(p.version>0 and p.catalogs[p.active])
    return p
end
local function checksum(data)
    local a,b=1,0
    for i=1,#data do
        a=(a+data:byte(i))%65521
        b=(b+a)%65521
    end
    return string.char(a%256,math.floor(a/256),b%256,math.floor(b/256))
end
local function pad(s)
    return s..blank:sub(#s+1)
end
local function block(root)
    local array=assert(root.reserved or root[H("reserved")])
    local bytes={}
    for i=0,blockSize-1 do bytes[i+1]=string.char(assert(tonumber(array[i]:get()))) end
    return {array=array,data=table.concat(bytes)}
end
local function common(c)
    return block(PlayerData[H("io")](c,CoD.StatsGroup.Common))
end
function Store.available()
    return PLAYER_DATA and type(PLAYER_DATA[H("io")])=="function"
end
local function inWarzone()
    return Engine[H("infrontend")]() and CONDITIONS[H("isbr")]()
end
local function read(c)
    if not inWarzone() then return nil,"waiting" end
    local first=block(PLAYER_DATA[H("io")](c,0))
    local snapshot={first=first}
    local raw=first.data
    if raw==blank then return snapshot end
    if raw:sub(1,3)~=magic then return nil,"occupied" end
    local size=raw:byte(4)
    if size<1 or size>maxSize then return nil,"corrupt" end
    local data=raw:sub(9)
    if size>firstSize then
        snapshot.second=common(c)
        local more=snapshot.second.data
        if more:sub(1,3)~=extension then return nil,"corrupt" end
        data=data..more:sub(4)
    end
    data=data:sub(1,size)
    if checksum(data)~=raw:sub(5,8) then return nil,"corrupt" end
    local ok,p=pcall(unpackProfile,data)
    if not ok then return nil,"corrupt" end
    snapshot.profile=p
    return snapshot
end
function Store.load(c)
    local snapshot,reason=read(c)
    if not snapshot then return nil,reason end
    return snapshot.profile or {version=0,active=0,catalogs={}}
end
local function apply(target,value,changes)
    for i=1,blockSize do
        local old,new=target.data:byte(i),value:byte(i)
        if old~=new then
            local node=target.array[i-1]
            changes[#changes+1]={node=node,old=old}
            node:set(new)
            assert(tonumber(node:get())==new)
        end
    end
end
function Store.save(c,p,expected)
    local data=pack(p)
    if #data>maxSize then return false,"full" end
    local snapshot,reason=read(c)
    if not snapshot then return false,reason end
    local last=snapshot.profile
    if last and pack(last)==data then return true end
    if (last and last.version or 0)~=expected then return false,"conflict" end
    local second=snapshot.second
    if #data>firstSize then
        second=second or common(c)
        if second.data~=blank and second.data:sub(1,3)~=extension then return false,"occupied" end
    end
    local first=pad(magic..string.char(#data)..checksum(data)..data:sub(1,firstSize))
    local changes={}
    local ok=pcall(function()
        if second then
            apply(second,#data>firstSize and pad(extension..data:sub(firstSize+1)) or blank,changes)
        end
        apply(snapshot.first,first,changes)
        local restored=assert(Store.load(c))
        assert(pack(restored)==data)
    end)
    if not ok then
        for i=#changes,1,-1 do
            local change=changes[i]
            pcall(function() change.node:set(change.old) end)
        end
        return false,"failed"
    end
    return true
end
function Store.flush(c)
    if not inWarzone() then return false end
    -- Same startup guard as Warzone Offline+ and Warzone Progression.
    local stats=rawget(_G,"LA30_STATS")
    local elapsed=tonumber(rawget(_G,"LA30_UP_S")) or 0
    if elapsed<40 and not Store.warmed and not (stats and stats.up40) then
        local ready=LUI.DataSourceInGlobalModel.new("la30.stats.up40"):GetValue(c)
        if ready~="1" then return false end
    end
    return Engine[H("exec")]("uploadstats",c)~=false
end
rawset(_G,"SaturnFavoriteProfile",Store)
