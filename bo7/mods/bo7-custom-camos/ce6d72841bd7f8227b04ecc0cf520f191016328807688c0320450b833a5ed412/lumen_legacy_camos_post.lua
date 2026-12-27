local hash = rawget(_G, "xhash")
if type(hash) ~= "function" then return end
local assetHash=rawget(_G,"xhashasset")
if type(assetHash)~="function" then
    local clua=rawget(_G,"CLUA")
    assetHash=type(clua)=="table" and clua.PushXHashAsset
end
local prior = rawget(_G, "LumenLegacyCamos")
if prior and prior.version == 28 then return end
if type(prior)=="table" then prior.enabled=false end
local state = {version=28, enabled=true, installed=false, groups={}, pagesByBundle={}, pagesByRef={}, buildingNative=false,
    cache={}, missing={}, pendingPages={}, catalogCount=0, bo6Count=0, bo7PapCount=0, bo7EndgameCount=0, mw2Count=0, mw3Count=0}
rawset(_G, "LumenLegacyCamos", state)
state.assetHashAPI="CLUA.PushXHashAsset / xhashasset"
local function report(message)
    message=tostring(message)
    if state.lastMessage==message then return end
    state.lastMessage=message
    local printer=rawget(_G,"DebugPrint") or rawget(_G,"print")
    if type(printer)=="function" then pcall(printer,"[LumenLegacyCamos] "..message) end
end
local function frontend()
    if not state.enabled then return false end
    local engine=rawget(_G,"Engine")
    local fn=engine and engine[hash("InFrontend")]
    if type(fn)~="function" then return false end
    local ok,value=pcall(fn)
    return ok and value==true
end
local function localized(text)
    local engine=rawget(_G,"Engine")
    local fn=engine and engine[hash("MarkLocalized")]
    if type(fn)=="function" then
        local ok,value=pcall(fn,text)
        if ok and value~=nil then return value end
    end
    return text
end
local pages = {
        {name="^1Pack-a-Punch",title="sat",rows={
        {116505,"sat_camo_pap_firefly_01","0x666dcff326f87585"},
        {116514,"sat_camo_pap_firefly_02","0x666dccf326f8706c"},
        {116535,"sat_camo_pap_firefly_03","0x666dcdf326f8721f"},
        {116579,"sat_camo_pap_global_04","0x3ba27bce65641c78"},
        {116503,"sat_camo_pap_hornet_01","0x63658651b844d166"},
        {116534,"sat_camo_pap_hornet_02","0x63658551b844cfb3"},
        {116532,"sat_camo_pap_hornet_03","0x63658451b844ce00"},
        {116508,"sat_camo_pap_locust_01","0x2ff8dccb17f950f4"},
        {116516,"sat_camo_pap_locust_02","0x2ff8dfcb17f9560d"},
        {116522,"sat_camo_pap_locust_03","0x2ff8decb17f9545a"},
        {116518,"sat_camo_pap_mantis_01","0x658f8be1b1837b9e"},
        {116524,"sat_camo_pap_mantis_02","0x658f8ae1b18379eb"},
        {116533,"sat_camo_pap_mantis_03","0x658f89e1b1837838"},
        {116520,"sat_camo_pap_ruby_01","0x1436baf189aec3be"},
        {116515,"sat_camo_pap_ruby_02","0x1436b9f189aec20b"},
        {116511,"sat_camo_pap_ruby_03","0x1436b8f189aec058"},
        {116517,"sat_camo_pap_scorpion_01","0x5f8922a137ea8fc9"},
        {116521,"sat_camo_pap_scorpion_02","0x5f891fa137ea8ab0"},
        {116502,"sat_camo_pap_scorpion_03","0x5f8920a137ea8c63"},
        {116504,"sat_camo_relic_firefly_01","0x32bd53d9dd77b5df"},
        {116528,"sat_camo_relic_firefly_02","0x32bd54d9dd77b792"},
        {116513,"sat_camo_relic_firefly_03","0x32bd55d9dd77b945"},
        {116531,"sat_camo_relic_hornet_01","0x77d5bed45b6866bc"},
        {116527,"sat_camo_relic_hornet_02","0x77d5c1d45b686bd5"},
        {116523,"sat_camo_relic_hornet_03","0x77d5c0d45b686a22"},
        {116506,"sat_camo_relic_locust_01","0x11ab51c716cc3efa"},
        {116512,"sat_camo_relic_locust_02","0x11ab50c716cc3d47"},
        {116510,"sat_camo_relic_locust_03","0x11ab4fc716cc3b94"},
        {116501,"sat_camo_relic_mantis_01","0x3acc1dd85fed9240"},
        {116526,"sat_camo_relic_mantis_02","0x3acc20d85fed9759"},
        {116500,"sat_camo_relic_mantis_03","0x3acc1fd85fed95a6"},
        {116509,"sat_camo_relic_ruby_01","0x2e187d8791bec878"},
        {116529,"sat_camo_relic_ruby_02","0x2e18808791becd91"},
        {116525,"sat_camo_relic_ruby_03","0x2e187f8791becbde"},
    }},
    {name="^1Endgame",title="sat",rows={
        {109725,"sat_camo_exotic_01","0x7647aa701b920e9a"},
        {109731,"sat_camo_exotic_02","0x7647a9701b920ce7"},
        {109723,"sat_camo_exotic_03","0x7647a8701b920b34"},
        {109729,"sat_camo_exotic_04","0x7647a7701b920981"},
        {109730,"sat_camo_exotic_05","0x7647a6701b9207ce"},
        {109726,"sat_camo_exotic_06","0x7647a5701b92061b"},
        {109727,"sat_camo_exotic_07","0x7647a4701b920468"},
        {109728,"sat_camo_exotic_08","0x7647a3701b9202b5"},
        {109722,"sat_camo_exotic_09","0x7647a2701b920102"}, -- placeholder
        {109724,"sat_camo_exotic_10","0x764425701b8ef6c4"}, -- placeholder
    }},
    {name="Liquid",title="cer",rows={
        {63032,"cer_camo_alfa_01","0x436645e9118599ee"},
        {70654,"cer_camo_alfa_01_wz","0x66c0b305b5469c12"},
        {70655,"cer_camo_alfa_01_zm","0x66d1c205b55528c2"},
        {70656,"cer_camo_alfa_02","0x436644e91185983b"},
        {70657,"cer_camo_alfa_02_wz","0x396cacff52c1abe1"},
        {70658,"cer_camo_alfa_02_zm","0x395ba1ff52b325fd"},
        {70659,"cer_camo_alfa_03","0x436643e911859688"},
        {70660,"cer_camo_alfa_03_wz","0x630072f7b752c174"},
        {70661,"cer_camo_alfa_03_zm","0x632c7df7b7780f10"},
        {70662,"cer_camo_alfa_04","0x43664ae91185a26d"},
        {70663,"cer_camo_alfa_04_wz","0x169ead2f6cfd470b"},
        {70664,"cer_camo_alfa_04_zm","0x16c39e2f6d1c49cb"},
        {70665,"cer_camo_alfa_05","0x436649e91185a0ba"},
        {70666,"cer_camo_alfa_05_wz","0x6cb0ab290d5b86a6"},
        {70667,"cer_camo_alfa_05_zm","0x6ca6c2290d535936"},
        {70668,"cer_camo_alfa_06","0x436648e911859f07"},
        {70669,"cer_camo_alfa_06_wz","0x167a7521721a3275"},
        {70670,"cer_camo_alfa_06_zm","0x164e822171f50da1"},
        {70671,"cer_camo_alfa_07","0x436647e911859d54"},
        {70672,"cer_camo_alfa_07_wz","0x3f3e6b162739be98"},
        {70673,"cer_camo_alfa_07_zm","0x3f4f7e1627485214"},
        {70674,"cer_camo_alfa_08","0x43663ee911858e09"},
        {70675,"cer_camo_alfa_08_wz","0x332274cdff9c0faf"},
        {70676,"cer_camo_alfa_08_zm","0x332d5dcdffa5f01f"},
        {90144,"cer_camo_alfa_09","0x43663de911858c56"},
        {90168,"cer_camo_alfa_09_wz","0x5c5372c2b5187b4a"},
        {90192,"cer_camo_alfa_09_zm","0x5c2e61c2b4f9422a"},
        {90145,"cer_camo_alfa_10","0x4362c0e911828218"},
        {90169,"cer_camo_alfa_10_wz","0x2302d2dada021e44"},
        {90193,"cer_camo_alfa_10_zm","0x232ebddada273580"},
        {90146,"cer_camo_alfa_11","0x4362c1e9118283cb"},
        {90170,"cer_camo_alfa_11_wz","0x4d5dcce13a00a2f1"},
        {90194,"cer_camo_alfa_11_zm","0x4d4ce1e139f2536d"},
        {90147,"cer_camo_alfa_12","0x4362c2e91182857e"},
        {90171,"cer_camo_alfa_12_wz","0x26c312e8d7f5f8e2"},
        {90195,"cer_camo_alfa_12_zm","0x26d401e8d8044f32"},
        {90148,"cer_camo_alfa_13","0x4362c3e911828731"},
        {90172,"cer_camo_alfa_13_wz","0x7a9914f41ff33627"},
        {90196,"cer_camo_alfa_13_zm","0x7a6d1df41fce0a87"},
        {90149,"cer_camo_alfa_14","0x4362c4e9118288e4"},
        {90173,"cer_camo_alfa_14_wz","0x27ed0afa82780b28"},
        {90197,"cer_camo_alfa_14_zm","0x27fdfdfa82866844"},
        {90150,"cer_camo_alfa_15","0x4362c5e911828a97"},
        {90174,"cer_camo_alfa_15_wz","0x5316d50491e66645"},
        {90198,"cer_camo_alfa_15_zm","0x52eac20491c10b11"},
    }},
    {name="Military MP",title="cer",rows={
        {72073,"cer_camo_base_01_mp","0x01876b467319d26b"},
        {72076,"cer_camo_base_02_mp","0x555cb12ab94c77b4"},
        {72079,"cer_camo_base_03_mp","0x004f6734c88b6e65"},
        {72082,"cer_camo_base_04_mp","0x52165d1cbbbfd756"},
        {72085,"cer_camo_base_05_mp","0x284cb324570161e7"},
        {72088,"cer_camo_base_06_mp","0x791d990c49639130"},
        {72091,"cer_camo_base_07_mp","0x7a966f1170a5c641"},
        {72094,"cer_camo_base_08_mp","0x388ba57e2ba78102"},
        {72097,"cer_camo_base_09_mp","0x637e5b883ae677b3"},
    }},
    {name="Military WZ",title="cer",rows={
        {72074,"cer_camo_base_01_wz","0x01d16546735800b3"},
        {72077,"cer_camo_base_02_wz","0x55b4a32ab996d5c0"},
        {72080,"cer_camo_base_03_wz","0x00716d34c8a85efd"},
        {72083,"cer_camo_base_04_wz","0x51f46b1cbba308ba"},
        {72086,"cer_camo_base_05_wz","0x27f3ad2456b52edf"},
        {72089,"cer_camo_base_06_wz","0x7976ab0c49afd89c"},
        {72092,"cer_camo_base_07_wz","0x7ab8651170c29ba9"},
        {72095,"cer_camo_base_08_wz","0x38d5a37e2be5b616"},
        {72098,"cer_camo_base_09_wz","0x639365883af8e4bb"},
    }},
    {name="Military ZM",title="cer",rows={
        {72075,"cer_camo_base_01_zm","0x01c076467349aa63"},
        {72078,"cer_camo_base_02_zm","0x558f962ab977a36c"},
        {72081,"cer_camo_base_03_zm","0x007c5a34c8b24639"},
        {72084,"cer_camo_base_04_zm","0x51ce7a1cbb8252fa"},
        {72087,"cer_camo_base_05_zm","0x27fdb62456bd92af"},
        {72090,"cer_camo_base_06_zm","0x796bb60c49a5e3c8"},
        {72093,"cer_camo_base_07_zm","0x7add7a1170e1db95"},
        {72096,"cer_camo_base_08_zm","0x38cb9a7e2bdd5246"},
        {72099,"cer_camo_base_09_zm","0x63b876883b181ddb"},
    }},
    {name="Gradient",title="cer",rows={
        {63033,"cer_camo_bravo_01","0x760555779e652dca"},
        {70678,"cer_camo_bravo_01_wz","0x7a959f11a6b95e36"},
        {70679,"cer_camo_bravo_01_zm","0x7a8a9611a6af4766"},
        {70680,"cer_camo_bravo_02","0x760554779e652c17"},
        {70681,"cer_camo_bravo_02_wz","0x4d0aa90b440546c5"},
        {70682,"cer_camo_bravo_02_zm","0x4cde960b43dfeb91"},
        {70683,"cer_camo_bravo_03","0x760553779e652a64"},
        {70684,"cer_camo_bravo_03_wz","0x21e0df013496eba8"},
        {70685,"cer_camo_bravo_03_zm","0x21f1d20134a548c4"},
        {70686,"cer_camo_bravo_04","0x760552779e6528b1"},
        {70687,"cer_camo_bravo_04_wz","0x748ce8fad21216a7"},
        {70688,"cer_camo_bravo_04_zm","0x7460f1fad1eceb07"},
        {70689,"cer_camo_bravo_05","0x760551779e6526fe"},
        {70690,"cer_camo_bravo_05_wz","0x20b6e6ef8a14d962"},
        {70691,"cer_camo_bravo_05_zm","0x20c7d5ef8a232fb2"},
        {70692,"cer_camo_bravo_06","0x760550779e65254b"},
        {70693,"cer_camo_bravo_06_wz","0x4751a0e7ec1f8371"},
        {70694,"cer_camo_bravo_06_zm","0x4740b5e7ec1133ed"},
        {70695,"cer_camo_bravo_07","0x76054f779e652398"},
        {70696,"cer_camo_bravo_07_wz","0x1cf6a6e18c20fec4"},
        {70697,"cer_camo_bravo_07_zm","0x1d2291e18c461600"},
        {70698,"cer_camo_bravo_08","0x76054e779e6521e5"},
        {70699,"cer_camo_bravo_08_wz","0x7239e0d77d0f7c53"},
        {70700,"cer_camo_bravo_08_zm","0x7228f1d77d012603"},
        {90152,"cer_camo_bravo_09","0x76054d779e652032"},
        {90176,"cer_camo_bravo_09_wz","0x4478ded11a2dc10e"},
        {90200,"cer_camo_bravo_09_zm","0x44a4f5d11a53230e"},
        {90153,"cer_camo_bravo_10","0x760250779e62ef74"},
        {90177,"cer_camo_bravo_10_wz","0x5f39430f722490f8"},
        {90201,"cer_camo_bravo_10_zm","0x5f4a560f72332474"},
        {90154,"cer_camo_bravo_11","0x760251779e62f127"},
        {90178,"cer_camo_bravo_11_wz","0x330f4d1aba21dbd5"},
        {90202,"cer_camo_bravo_11_zm","0x32e35a1ab9fcb701"},
        {90155,"cer_camo_bravo_12","0x760252779e62f2da"},
        {90179,"cer_camo_bravo_12_wz","0x3488031fe163da86"},
        {90203,"cer_camo_bravo_12_zm","0x347d1a1fe159fa16"},
        {90156,"cer_camo_bravo_13","0x760253779e62f48d"},
        {90180,"cer_camo_bravo_13_wz","0x0b57052b2be76eeb"},
        {90204,"cer_camo_bravo_13_zm","0x0b7bf62b2c0671ab"},
    }},
    {name="Glitch",title="cer",rows={
        {63034,"cer_camo_charlie_01","0x370d27f9ab5b7c58"},
        {70701,"cer_camo_charlie_01_wz","0x58871a47408cb684"},
        {70702,"cer_camo_charlie_01_zm","0x58b3054740b1cdc0"},
        {70703,"cer_camo_charlie_02","0x370d2af9ab5b8171"},
        {70704,"cer_camo_charlie_02_wz","0x33835c608960f767"},
        {70705,"cer_camo_charlie_02_zm","0x33566560893a18c7"},
        {70706,"cer_camo_charlie_03","0x370d29f9ab5b7fbe"},
        {70707,"cer_camo_charlie_03_wz","0x05c25a5a267f3c22"},
        {70708,"cer_camo_charlie_03_zm","0x05d3495a268d9272"},
        {70709,"cer_camo_charlie_04","0x370d2cf9ab5b84d7"},
        {70710,"cer_camo_charlie_04_wz","0x0c011c70fb542785"},
        {70711,"cer_camo_charlie_04_zm","0x0bd50970fb2ecc51"},
        {70712,"cer_camo_charlie_05","0x370d2bf9ab5b8324"},
        {70713,"cer_camo_charlie_05_wz","0x0a52526bd3e47768"},
        {70714,"cer_camo_charlie_05_zm","0x0a63456bd3f2d484"},
        {70715,"cer_camo_charlie_06","0x370d2ef9ab5b883d"},
        {70716,"cer_camo_charlie_06_wz","0x39065483e119101b"},
        {70717,"cer_camo_charlie_06_zm","0x392b6583e138493b"},
        {70718,"cer_camo_charlie_07","0x370d2df9ab5b868a"},
        {70719,"cer_camo_charlie_07_wz","0x5fa0127c43220df6"},
        {70720,"cer_camo_charlie_07_zm","0x5f96097c4319aa26"},
        {70721,"cer_camo_charlie_08","0x370d20f9ab5b7073"},
        {70722,"cer_camo_charlie_08_wz","0x502b540d16e2c709"},
        {70723,"cer_camo_charlie_08_zm","0x5050690d170206f5"},
        {90160,"cer_camo_charlie_09","0x370d1ff9ab5b6ec0"},
        {90184,"cer_camo_charlie_09_wz","0x7a2b1a057bcefb7c"},
        {90208,"cer_camo_charlie_09_zm","0x7a2125057bc6b9a8"},
        {90161,"cer_camo_charlie_10","0x370a22f9ab593e02"},
        {90185,"cer_camo_charlie_10_wz","0x3e307648bb96d95e"},
        {90209,"cer_camo_charlie_10_zm","0x3e5c6d48bbbc04fe"},
        {90162,"cer_camo_charlie_11","0x370a23f9ab593fb5"},
        {90186,"cer_camo_charlie_11_wz","0x149cb8505705d163"},
        {90210,"cer_camo_charlie_11_zm","0x148ba95056f744b3"},
        {90163,"cer_camo_charlie_12","0x370a20f9ab593a9c"},
        {90187,"cer_camo_charlie_12_wz","0x39d776370e60d2f0"},
        {90211,"cer_camo_charlie_12_zm","0x39b189370e4023fc"},
        {90164,"cer_camo_charlie_13","0x370a21f9ab593c4f"},
        {90188,"cer_camo_charlie_13_wz","0x672b803d70e5c9ed"},
        {90212,"cer_camo_charlie_13_zm","0x67358d3d70ee3489"},
        {90165,"cer_camo_charlie_14","0x370a1ef9ab593736"},
        {90189,"cer_camo_charlie_14_wz","0x6159be269c6db06a"},
        {90213,"cer_camo_charlie_14_zm","0x6133ad269c4cc44a"},
        {90166,"cer_camo_charlie_15","0x370a1ff9ab5938e9"},
        {90190,"cer_camo_charlie_15_wz","0x0eadc02cfef299cf"},
        {90214,"cer_camo_charlie_15_zm","0x0eb7a92cfefac73f"},
    }},
    {name="Mastery MP",title="cer",rows={
        {72158,"cer_camo_comp_01_mp","0x4647cebc4074390d"},
        {72161,"cer_camo_comp_02_mp","0x1987bcc787f17d62"},
        {72164,"cer_camo_comp_03_mp","0x7323f2cf2615fa93"},
        {72167,"cer_camo_comp_04_mp","0x1297c092857f2438"},
    }},
    {name="Mastery WZ",title="cer",rows={
        {72159,"cer_camo_comp_01_wz","0x4633c4bc40637f05"},
        {72162,"cer_camo_comp_02_wz","0x19d2bac788316576"},
        {72165,"cer_camo_comp_03_wz","0x7338fccf2628679b"},
        {72168,"cer_camo_comp_04_wz","0x12b9c292859c0e04"},
    }},
    {name="Mastery ZM",title="cer",rows={
        {72160,"cer_camo_comp_01_zm","0x4607b1bc403e23d1"},
        {72163,"cer_camo_comp_02_zm","0x19c8b1c7882901a6"},
        {72166,"cer_camo_comp_03_zm","0x735e0dcf2647a0bb"},
        {72169,"cer_camo_comp_04_zm","0x12e5ad9285c12540"},
    }},
    {name="Colorblock",title="cer",rows={
        {63035,"cer_camo_delta_01","0x002732caab7e12f4"},
        {70724,"cer_camo_delta_01_wz","0x3d1e979528fe4778"},
        {70725,"cer_camo_delta_01_zm","0x3d2faa95290cdaf4"},
        {70726,"cer_camo_delta_02","0x002735caab7e180d"},
        {70727,"cer_camo_delta_02_wz","0x693c59b0e2c1256b"},
        {70728,"cer_camo_delta_02_zm","0x69614ab0e2e0282b"},
        {70729,"cer_camo_delta_03","0x002734caab7e165a"},
        {70730,"cer_camo_delta_03_wz","0x126d57a5983d9106"},
        {70731,"cer_camo_delta_03_zm","0x12626ea59833b096"},
        {70732,"cer_camo_delta_04","0x00272fcaab7e0ddb"},
        {70733,"cer_camo_delta_04_wz","0x628f597be086df41"},
        {70734,"cer_camo_delta_04_zm","0x627e4e7be078595d"},
        {70735,"cer_camo_delta_05","0x00272ecaab7e0c28"},
        {70736,"cer_camo_delta_05_wz","0x60e09f76b9174a54"},
        {70737,"cer_camo_delta_05_zm","0x610caa76b93c97f0"},
        {70738,"cer_camo_delta_06","0x002731caab7e1141"},
        {70739,"cer_camo_delta_06_wz","0x63b9618d8b090cb7"},
        {70740,"cer_camo_delta_06_zm","0x638d4a8d8ae3aab7"},
        {70741,"cer_camo_delta_07","0x002730caab7e0f8e"},
        {70742,"cer_camo_delta_07_wz","0x395e5f872b0a7a72"},
        {70743,"cer_camo_delta_07_zm","0x396f6e872b190722"},
        {70744,"cer_camo_delta_08","0x00272bcaab7e070f"},
        {70745,"cer_camo_delta_08_wz","0x061a615d70709fad"},
        {70746,"cer_camo_delta_08_zm","0x06246e5d70790a49"},
        {90254,"cer_camo_delta_09","0x00272acaab7e055c"},
        {90278,"cer_camo_delta_09_wz","0x32b1575228d026b0"},
        {90302,"cer_camo_delta_09_zm","0x328c6a5228b12abc"},
        {90255,"cer_camo_delta_10","0x0023adcaab7afb1e"},
        {90279,"cer_camo_delta_10_wz","0x75fabf6a4ad6ae42"},
        {90303,"cer_camo_delta_10_zm","0x760bae6a4ae50492"},
        {90256,"cer_camo_delta_11","0x0023aecaab7afcd1"},
        {90280,"cer_camo_delta_11_wz","0x23bbc170adb86987"},
        {90304,"cer_camo_delta_11_zm","0x238fca70ad933de7"},
    }},
    {name="Flora",title="cer",rows={
        {63036,"cer_camo_echo_01","0x421f3ee363d780c9"},
        {70747,"cer_camo_echo_01_wz","0x14cb9e6ae103a56f"},
        {70748,"cer_camo_echo_01_zm","0x14d5876ae10bd2df"},
        {70749,"cer_camo_echo_02","0x421f3be363d77bb0"},
        {70750,"cer_camo_echo_02_wz","0x125fdc540f6eb4ec"},
        {70751,"cer_camo_echo_02_zm","0x1255c7540f663cb8"},
        {70752,"cer_camo_echo_03","0x421f3ce363d77d63"},
        {70753,"cer_camo_echo_03_wz","0x3c4dd65a6f1067b9"},
        {70754,"cer_camo_echo_03_zm","0x3c72cb5a6f2f7145"},
        {70755,"cer_camo_echo_04","0x421f41e363d785e2"},
        {70756,"cer_camo_echo_04_wz","0x6f90d48429a88f7e"},
        {70757,"cer_camo_echo_04_zm","0x6fbdcb8429cf6e1e"},
        {70758,"cer_camo_echo_05","0x421f42e363d78795"},
        {70759,"cer_camo_echo_05_wz","0x1abb968e39189003"},
        {70760,"cer_camo_echo_05_zm","0x1aaa878e390a0353"},
        {70761,"cer_camo_echo_06","0x421f3fe363d7827c"},
        {70762,"cer_camo_echo_06_wz","0x6b37d4727c728910"},
        {70763,"cer_camo_echo_06_zm","0x6b12e7727c538d1c"},
        {70764,"cer_camo_echo_07","0x421f40e363d7842f"},
        {70765,"cer_camo_echo_07_wz","0x4206de7dc6f62b0d"},
        {70766,"cer_camo_echo_07_zm","0x4210eb7dc6fe95a9"},
        {70767,"cer_camo_echo_08","0x421f45e363d78cae"},
        {70768,"cer_camo_echo_08_wz","0x754adca7819005d2"},
        {70769,"cer_camo_echo_08_zm","0x755beba7819e9282"},
        {90262,"cer_camo_echo_09","0x421f46e363d78e61"},
        {90286,"cer_camo_echo_09_wz","0x1fa4deade18ce517"},
        {90310,"cer_camo_echo_09_zm","0x1f78c7ade1678317"},
        {90263,"cer_camo_echo_10","0x4222c3e363da989f"},
        {90287,"cer_camo_echo_10_wz","0x59583e996bb7de7d"},
        {90311,"cer_camo_echo_10_zm","0x59632b996bc1c5b9"},
        {90264,"cer_camo_echo_11","0x4222c2e363da96ec"},
        {90288,"cer_camo_echo_11_wz","0x2e9b748f5ca65540"},
        {90312,"cer_camo_echo_11_zm","0x2e76678f5c8722ec"},
        {90265,"cer_camo_echo_12","0x4222c5e363da9c05"},
        {90289,"cer_camo_echo_12_wz","0x5ab836ab16678033"},
        {90313,"cer_camo_echo_12_zm","0x5aa747ab165929e3"},
        {90266,"cer_camo_echo_13","0x4222c4e363da9a52"},
        {90290,"cer_camo_echo_13_wz","0x06e3349fce6bf5ee"},
        {90314,"cer_camo_echo_13_zm","0x070f4b9fce9157ee"},
    }},
    {name="Toon",title="cer",rows={
        {63037,"cer_camo_foxtrot_01","0x3cbda1e7a7eb6506"},
        {71778,"cer_camo_foxtrot_01_wz","0x39a3f456904b78ba"},
        {71779,"cer_camo_foxtrot_01_zm","0x397e0356902ac2fa"},
        {71780,"cer_camo_foxtrot_02","0x3cbda0e7a7eb6353"},
        {71781,"cer_camo_foxtrot_02_wz","0x6267ee4b456b0ba9"},
        {71782,"cer_camo_foxtrot_02_zm","0x628d034b458a4b95"},
        {71783,"cer_camo_foxtrot_03","0x3cbd9fe7a7eb61a0"},
        {71784,"cer_camo_foxtrot_03_wz","0x612634461e58489c"},
        {71785,"cer_camo_foxtrot_03_zm","0x611b3f461e4e53c8"},
        {71786,"cer_camo_foxtrot_04","0x3cbda6e7a7eb6d85"},
        {71787,"cer_camo_foxtrot_04_wz","0x6980ee80480070b3"},
        {71788,"cer_camo_foxtrot_04_zm","0x696fff8047f21a63"},
        {71789,"cer_camo_foxtrot_05","0x3cbda5e7a7eb6bd2"},
        {71790,"cer_camo_foxtrot_05_wz","0x15abec750004e66e"},
        {71791,"cer_camo_foxtrot_05_zm","0x15d80375002a486e"},
        {71792,"cer_camo_foxtrot_06","0x3cbda4e7a7eb6a1f"},
        {71793,"cer_camo_foxtrot_06_wz","0x6820f66e9d50cefd"},
        {71794,"cer_camo_foxtrot_06_zm","0x682be36e9d5ab639"},
        {71795,"cer_camo_foxtrot_07","0x3cbda3e7a7eb686c"},
        {71796,"cer_camo_foxtrot_07_wz","0x3d642c648e3f45c0"},
        {71797,"cer_camo_foxtrot_07_zm","0x3d3f1f648e20136c"},
        {71798,"cer_camo_foxtrot_08","0x3cbdaae7a7eb7451"},
        {71799,"cer_camo_foxtrot_08_wz","0x45bff69eb7e93c07"},
        {71800,"cer_camo_foxtrot_08_zm","0x4593ff9eb7c41067"},
        {90270,"cer_camo_foxtrot_09","0x3cbda9e7a7eb729e"},
        {90294,"cer_camo_foxtrot_09_wz","0x17fef498550780c2"},
        {90318,"cer_camo_foxtrot_09_zm","0x180fe3985515d712"},
        {90271,"cer_camo_foxtrot_10","0x3cba1ce7a7e84d30"},
        {90295,"cer_camo_foxtrot_10_wz","0x212894294107a56c"},
        {90319,"cer_camo_foxtrot_10_zm","0x211e7f2940ff2d38"},
    }},
    {name="Landscape",title="cer",rows={
        {63038,"cer_camo_golf_01","0x3b66bb4ef7237d8e"},
        {71834,"cer_camo_golf_01_wz","0x00a800f217aef472"},
        {71835,"cer_camo_golf_01_zm","0x00b90ff217bd8122"},
        {71836,"cer_camo_golf_02","0x3b66ba4ef7237bdb"},
        {71837,"cer_camo_golf_02_wz","0x29d8fae6cd2b5941"},
        {71856,"cer_camo_golf_02_zm","0x29c7efe6cd1cd35d"},
        {71838,"cer_camo_golf_03","0x3b66b94ef7237a28"},
        {71839,"cer_camo_golf_03_wz","0x282a40e1a5bbc454"},
        {71840,"cer_camo_golf_03_zm","0x28564be1a5e111f0"},
        {71841,"cer_camo_golf_04","0x3b66c04ef723860d"},
        {71842,"cer_camo_golf_04_wz","0x3085fb1bcf659f6b"},
        {71843,"cer_camo_golf_04_zm","0x30aaec1bcf84a22b"},
        {71844,"cer_camo_golf_05","0x3b66bf4ef723845a"},
        {71845,"cer_camo_golf_05_wz","0x59b6f91084e20b06"},
        {71846,"cer_camo_golf_05_zm","0x59ac101084d82a96"},
        {71847,"cer_camo_golf_06","0x3b66be4ef72382a7"},
        {71848,"cer_camo_golf_06_wz","0x583e430b5da00c55"},
        {71849,"cer_camo_golf_06_zm","0x5812500b5d7ae781"},
        {71850,"cer_camo_golf_07","0x3b66bd4ef72380f4"},
        {71851,"cer_camo_golf_07_wz","0x0468390015a2c178"},
        {71852,"cer_camo_golf_07_zm","0x04794c0015b154f4"},
        {71853,"cer_camo_golf_08","0x3b66b44ef72371a9"},
        {71854,"cer_camo_golf_08_wz","0x784c42b7ee05128f"},
        {71855,"cer_camo_golf_08_zm","0x78562bb7ee0d3fff"},
        {90413,"cer_camo_golf_09","0x3b66b34ef7236ff6"},
        {90437,"cer_camo_golf_09_wz","0x217d40aca3817e2a"},
        {90461,"cer_camo_golf_09_zm","0x21582faca362450a"},
        {90414,"cer_camo_golf_10","0x3b63364ef72065b8"},
        {90438,"cer_camo_golf_10_wz","0x682ca0c4c86b2124"},
        {90462,"cer_camo_golf_10_zm","0x68588bc4c8903860"},
        {90415,"cer_camo_golf_11","0x3b63374ef720676b"},
        {90439,"cer_camo_golf_11_wz","0x12879acb2869a5d1"},
        {90463,"cer_camo_golf_11_zm","0x1276afcb285b564d"},
        {90416,"cer_camo_golf_12","0x3b63384ef720691e"},
        {90440,"cer_camo_golf_12_wz","0x3d4460d5377b2842"},
        {90464,"cer_camo_golf_12_zm","0x3d554fd537897e92"},
    }},
    {name="Fauna",title="cer",rows={
        {63039,"cer_camo_hotel_01","0x07586cafb56f3f38"},
        {71973,"cer_camo_hotel_01_wz","0x7d3164c2656369a4"},
        {71974,"cer_camo_hotel_01_zm","0x7d5d4fc2658880e0"},
        {71975,"cer_camo_hotel_02","0x07586fafb56f4451"},
        {71976,"cer_camo_hotel_02_wz","0x000a26d937552c07"},
        {71977,"cer_camo_hotel_02_zm","0x7fde2fd937300067"},
        {71978,"cer_camo_hotel_03","0x07586eafb56f429e"},
        {71979,"cer_camo_hotel_03_wz","0x524924d2d47370c2"},
        {71980,"cer_camo_hotel_03_zm","0x525a13d2d481c712"},
        {71981,"cer_camo_hotel_04","0x075871afb56f47b7"},
        {71982,"cer_camo_hotel_04_wz","0x2d4566ec1d47b1a5"},
        {71983,"cer_camo_hotel_04_zm","0x2d1953ec1d225671"},
        {71984,"cer_camo_hotel_05","0x075870afb56f4604"},
        {71985,"cer_camo_hotel_05_wz","0x56d91ce481d8ac08"},
        {71986,"cer_camo_hotel_05_zm","0x56ea0fe481e70924"},
        {71987,"cer_camo_hotel_06","0x075873afb56f4b1d"},
        {71988,"cer_camo_hotel_06_wz","0x058d1efc8f0d44bb"},
        {71989,"cer_camo_hotel_06_zm","0x05b22ffc8f2c7ddb"},
        {71990,"cer_camo_hotel_07","0x075872afb56f496a"},
        {71991,"cer_camo_hotel_07_wz","0x5acf5cf27ffa1616"},
        {71992,"cer_camo_hotel_07_zm","0x5ac553f27ff1b246"},
        {71993,"cer_camo_hotel_08","0x075865afb56f3353"},
        {71994,"cer_camo_hotel_08_wz","0x1cb21e85c4d6fba9"},
        {71995,"cer_camo_hotel_08_zm","0x1cd73385c4f63b95"},
        {90421,"cer_camo_hotel_09","0x075864afb56f31a0"},
        {90445,"cer_camo_hotel_09_wz","0x1b7064809dc4389c"},
        {90469,"cer_camo_hotel_09_zm","0x1b656f809dba43c8"},
        {90422,"cer_camo_hotel_10","0x0754e7afb56c2762"},
        {90446,"cer_camo_hotel_10_wz","0x38a3bc93daad6ffe"},
        {90470,"cer_camo_hotel_10_zm","0x38d0b393dad44e9e"},
    }},
    {name="Promotional",title="cer",rows={
        {81434,"cer_camo_incentive_01","0x74c58b2a59cd3445"},
        {99388,"cer_camo_incentive_02","0x74c5882a59cd2f2c"},
        {101184,"cer_camo_incentive_sat","0x5ac4c2f7ccf03456"},
    }},
    {name="Split",title="cer",rows={
        {63040,"cer_camo_india_01","0x6a2c8d48b64f9fc3"},
        {71996,"cer_camo_india_01_wz","0x401ebccc3e348fd9"},
        {71997,"cer_camo_india_01_zm","0x4043b1cc3e539965"},
        {71998,"cer_camo_india_02","0x6a2c8e48b64fa176"},
        {71999,"cer_camo_india_02_wz","0x168b02d3d9a38eaa"},
        {72000,"cer_camo_india_02_zm","0x1665f1d3d984558a"},
        {72001,"cer_camo_india_03","0x6a2c8f48b64fa329"},
        {72002,"cer_camo_india_03_wz","0x6d5a04df2427230f"},
        {72003,"cer_camo_india_03_zm","0x6d63eddf242f507f"},
        {72004,"cer_camo_india_04","0x6a2c9048b64fa4dc"},
        {72005,"cer_camo_india_04_wz","0x6f08bae44b96b130"},
        {72006,"cer_camo_india_04_zm","0x6ee3cde44b77b53c"},
        {72007,"cer_camo_india_05","0x6a2c9148b64fa68f"},
        {72008,"cer_camo_india_05_wz","0x4271c4ef93372a2d"},
        {72009,"cer_camo_india_05_zm","0x427bd1ef933f94c9"},
        {72010,"cer_camo_india_06","0x6a2c9248b64fa842"},
        {72011,"cer_camo_india_06_wz","0x6ffcbaf5f5eb419e"},
        {72012,"cer_camo_india_06_zm","0x7028b1f5f6106d3e"},
        {72013,"cer_camo_india_07","0x6a2c9348b64fa9f5"},
        {72014,"cer_camo_india_07_wz","0x4668fcfd915a39a3"},
        {72015,"cer_camo_india_07_zm","0x4657edfd914bacf3"},
        {72016,"cer_camo_india_08","0x6a2c9448b64faba8"},
        {72017,"cer_camo_india_08_wz","0x1d380308dbddd4d4"},
        {72018,"cer_camo_india_08_zm","0x1d640e08dc032270"},
        {90429,"cer_camo_india_09","0x6a2c9548b64fad5b"},
        {90453,"cer_camo_india_09_wz","0x1ee6bd0e034d69c1"},
        {90477,"cer_camo_india_09_zm","0x1ed5b20e033ee3dd"},
        {90430,"cer_camo_india_10","0x6a2f9248b651de19"},
        {90454,"cer_camo_india_10_wz","0x03ef60cfab2764ff"},
        {90478,"cer_camo_india_10_zm","0x03fa69cfab317bcf"},
        {90431,"cer_camo_india_11","0x6a2f9148b651dc66"},
        {90455,"cer_camo_india_11_wz","0x59329ec59c15e95a"},
        {90479,"cer_camo_india_11_zm","0x590dadc59bf6e69a"},
        {90432,"cer_camo_india_12","0x6a2f9048b651dab3"},
        {90456,"cer_camo_india_12_wz","0x2ed798bf3c175049"},
        {90480,"cer_camo_india_12_zm","0x2efdadbf3c384335"},
    }},
    {name="Americana",title="cer",rows={
        {63041,"cer_camo_juliett_01","0x0872f7ff9de0c925"},
        {72019,"cer_camo_juliett_01_wz","0x4f0a455f31e69b93"},
        {72020,"cer_camo_juliett_01_zm","0x4ef9565f31d84543"},
        {72021,"cer_camo_juliett_02","0x0872f4ff9de0c40c"},
        {72022,"cer_camo_juliett_02_wz","0x77ab0345ec24c620"},
        {72023,"cer_camo_juliett_02_zm","0x7784f645ec03e0cc"},
        {72024,"cer_camo_juliett_03","0x0872f5ff9de0c5bf"},
        {72025,"cer_camo_juliett_03_wz","0x4daa4d4d8736f9dd"},
        {72026,"cer_camo_juliett_03_zm","0x4db43a4d873f2e19"},
        {72027,"cer_camo_juliett_04","0x0872f2ff9de0c0a6"},
        {72028,"cer_camo_juliett_04_wz","0x1f2d4b357a31a39a"},
        {72029,"cer_camo_juliett_04_zm","0x1f075a357a10edda"},
        {72030,"cer_camo_juliett_05","0x0872f3ff9de0c259"},
        {72031,"cer_camo_juliett_05_wz","0x206f0d3aa144743f"},
        {72032,"cer_camo_juliett_05_zm","0x2079163aa14cd80f"},
        {72033,"cer_camo_juliett_06","0x0872f0ff9de0bd40"},
        {72034,"cer_camo_juliett_06_wz","0x71f10b22943d6afc"},
        {72035,"cer_camo_juliett_06_zm","0x71e7162294352928"},
        {72036,"cer_camo_juliett_07","0x0872f1ff9de0bef3"},
        {72037,"cer_camo_juliett_07_wz","0x47f1452a2f513689"},
        {72038,"cer_camo_juliett_07_zm","0x48165a2a2f707675"},
    }},
    {name="Divination",title="cer",rows={
        {63042,"cer_camo_kilo_01","0x15f78313be3173d1"},
        {72042,"cer_camo_kilo_01_wz","0x5142cb5298abe687"},
        {72043,"cer_camo_kilo_01_zm","0x5116d4529886bae7"},
        {72044,"cer_camo_kilo_02","0x15f78013be316eb8"},
        {72045,"cer_camo_kilo_02_wz","0x4e6a093bc6ba2424"},
        {72046,"cer_camo_kilo_02_zm","0x4e95f43bc6df3b60"},
        {72047,"cer_camo_kilo_03","0x15f78113be31706b"},
        {72048,"cer_camo_kilo_03_wz","0x78c5034226b8a8d1"},
        {72049,"cer_camo_kilo_03_zm","0x78b4184226aa594d"},
        {72050,"cer_camo_kilo_04","0x15f78613be3178ea"},
        {72051,"cer_camo_kilo_04_wz","0x2c08016be150d096"},
        {72052,"cer_camo_kilo_04_zm","0x2bfdf86be1486cc6"},
        {72053,"cer_camo_kilo_05","0x15f78713be317a9d"},
        {72054,"cer_camo_kilo_05_wz","0x56c5c375f063ff3b"},
        {72055,"cer_camo_kilo_05_zm","0x56ead475f083385b"},
        {72056,"cer_camo_kilo_06","0x15f78413be317584"},
        {72057,"cer_camo_kilo_06_wz","0x2811c15de32f6688"},
        {72058,"cer_camo_kilo_06_zm","0x2822b45de33dc3a4"},
        {72059,"cer_camo_kilo_07","0x15f78513be317737"},
        {72060,"cer_camo_kilo_07_wz","0x7e7e0b657e9e6c25"},
        {72061,"cer_camo_kilo_07_zm","0x7e51f8657e7910f1"},
    }},
    {name="Mil-Pop",title="cer",rows={
        {63043,"cer_camo_lima_01","0x1e541ab86ef06b75"},
        {90784,"cer_camo_lima_01_wz","0x445be9e1ff387a23"},
        {90800,"cer_camo_lima_01_zm","0x444adae1ff29ed73"},
        {90769,"cer_camo_lima_02","0x1e5417b86ef0665c"},
        {90785,"cer_camo_lima_02_wz","0x6cfba7c8b974f1b0"},
        {90801,"cer_camo_lima_02_zm","0x6cd6bac8b955f5bc"},
        {90770,"cer_camo_lima_03","0x1e5418b86ef0680f"},
        {90786,"cer_camo_lima_03_wz","0x4064b1d401156aad"},
        {90802,"cer_camo_lima_03_zm","0x406ebed4011dd549"},
        {90771,"cer_camo_lima_04","0x1e5415b86ef062f6"},
        {90787,"cer_camo_lima_04_wz","0x147defb84781cf2a"},
        {90803,"cer_camo_lima_04_zm","0x1458deb84762960a"},
        {90772,"cer_camo_lima_05","0x1e5416b86ef064a9"},
        {90788,"cer_camo_lima_05_wz","0x6b4cf1c39205638f"},
        {90804,"cer_camo_lima_05_zm","0x6b56dac3920d90ff"},
        {90773,"cer_camo_lima_06","0x1e5413b86ef05f90"},
        {90789,"cer_camo_lima_06_wz","0x10bdafaa498df48c"},
        {90805,"cer_camo_lima_06_zm","0x10b39aaa49857c58"},
        {90774,"cer_camo_lima_07","0x1e5414b86ef06143"},
        {90790,"cer_camo_lima_07_wz","0x3e11a9b0ac12d059"},
        {90806,"cer_camo_lima_07_zm","0x3e369eb0ac31d9e5"},
        {90775,"cer_camo_lima_08","0x1e5421b86ef0775a"},
        {90791,"cer_camo_lima_08_wz","0x4cb7a81c28e25c06"},
        {90807,"cer_camo_lima_08_zm","0x4cacbf1c28d87b96"},
        {90776,"cer_camo_lima_09","0x1e5422b86ef0790d"},
        {90792,"cer_camo_lima_09_wz","0x2386aa277365f06b"},
        {90808,"cer_camo_lima_09_zm","0x23ab9b277384f32b"},
    }},
    {name="Solids",title="cer",rows={
        {63044,"cer_camo_mike_01","0x3dc21a4b17ff5838"},
        {90831,"cer_camo_mike_01_wz","0x01cbb7c2c3721ca4"},
        {90847,"cer_camo_mike_01_zm","0x01f7a2c2c39733e0"},
        {90816,"cer_camo_mike_02","0x3dc21d4b17ff5d51"},
        {90832,"cer_camo_mike_02_wz","0x04a479d99563df07"},
        {90848,"cer_camo_mike_02_zm","0x047882d9953eb367"},
        {90817,"cer_camo_mike_03","0x3dc21c4b17ff5b9e"},
        {90833,"cer_camo_mike_03_wz","0x56e377d3328223c2"},
        {90849,"cer_camo_mike_03_zm","0x56f466d332907a12"},
        {90818,"cer_camo_mike_04","0x3dc21f4b17ff60b7"},
        {90834,"cer_camo_mike_04_wz","0x31dfb9ec7b5664a5"},
        {90850,"cer_camo_mike_04_zm","0x31b3a6ec7b310971"},
    }},
    {name="Pack-a-Punch",title="cer",rows={
        {58117,"cer_camo_pap_garnet_01","0x59847c8ccee9026b"},
        {58118,"cer_camo_pap_garnet_02","0x59847d8ccee9041e"},
        {58119,"cer_camo_pap_garnet_03","0x59847e8ccee905d1"},
    }},
    {name="Ranked Play",title="cer",rows={
        {90125,"cer_camo_ranked_mp_s1_01","0x5ee83e0c9506fff8"},
        {90127,"cer_camo_ranked_mp_s2_01","0x5dacf6076df96a4f"},
        {90128,"cer_camo_ranked_mp_s2_02","0x5dacf7076df96c02"},
        {90129,"cer_camo_ranked_mp_s2_03","0x5dacf8076df96db5"},
        {90130,"cer_camo_ranked_mp_s2_04","0x5dacf1076df961d0"},
        {90131,"cer_camo_ranked_mp_s2_05","0x5dacf2076df96383"},
        {90132,"cer_camo_ranked_mp_s2_06","0x5dacf3076df96536"},
        {101785,"cer_camo_ranked_mp_s5_01","0x0f52063127327834"},
        {101787,"cer_camo_ranked_mp_s5_02","0x0f52093127327d4d"},
        {101782,"cer_camo_ranked_mp_s5_03","0x0f52083127327b9a"},
        {101783,"cer_camo_ranked_mp_s5_04","0x0f5203312732731b"},
        {101784,"cer_camo_ranked_mp_s5_05","0x0f52023127327168"},
        {101786,"cer_camo_ranked_mp_s5_06","0x0f52053127327681"},
        {119434,"cer_camo_ranked_mp_s6_01","0x381cfe25dc58266b"},
        {119430,"cer_camo_ranked_mp_s6_02","0x381cff25dc58281e"},
        {119435,"cer_camo_ranked_mp_s6_03","0x381d0025dc5829d1"},
        {119432,"cer_camo_ranked_mp_s6_04","0x381d0125dc582b84"},
        {119433,"cer_camo_ranked_mp_s6_05","0x381d0225dc582d37"},
        {119431,"cer_camo_ranked_mp_s6_06","0x381d0325dc582eea"},
        {90126,"cer_camo_ranked_wz_s1_01","0x0055e1021ebae520"},
        {90135,"cer_camo_ranked_wz_s2_03","0x544efafbbd510c9d"},
        {90136,"cer_camo_ranked_wz_s2_04","0x544ef3fbbd5100b8"},
        {90137,"cer_camo_ranked_wz_s2_05","0x544ef4fbbd51026b"},
        {90138,"cer_camo_ranked_wz_s2_06","0x544ef5fbbd51041e"},
        {90139,"cer_camo_ranked_wz_s2_07","0x544ef6fbbd5105d1"},
        {90140,"cer_camo_ranked_wz_s2_08","0x544eeffbbd50f9ec"},
        {93392,"cer_camo_ranked_wz_s2_09","0x544ef0fbbd50fb9f"},
        {96347,"cer_camo_ranked_wz_s3_01","0x7ca32cf420d282c2"},
        {97618,"cer_camo_ranked_wz_s4_01","0x31faf52bd7f3f9d1"},
        {99729,"cer_camo_ranked_wz_s5_01","0x0440e92575184c3c"},
        {99728,"cer_camo_ranked_wz_s6_01","0x2ebee11a2baf8ef3"},
    }},
    {name="Events",title="cer",rows={
        {85052,"cer_camo_special_cdlbre","0x51239fd7313c8c6c"},
        {85051,"cer_camo_special_cdlclo","0x469780d72aba71d3"},
        {85043,"cer_camo_special_cdlfal","0x71d56ad743332390"},
        {85054,"cer_camo_special_cdlfaz","0x71d560d743331292"},
        {85050,"cer_camo_special_cdlgur","0x6a5031d73f437145"},
        {85048,"cer_camo_special_cdlher","0x040fb2d74dc7da58"},
        {85042,"cer_camo_special_cdllau","0x27814dd76214b1c5"},
        {85045,"cer_camo_special_cdlopt","0x2f1e85d76618f43e"},
        {85053,"cer_camo_special_cdlrav","0x449830d6e113e4ba"},
        {85047,"cer_camo_special_cdlrok","0x449115d6e10d982b"},
        {85046,"cer_camo_special_cdlsur","0x3cf805d6dd0d8281"},
        {85049,"cer_camo_special_cdlthi","0x56ac8dd6eb87eff4"},
        {85044,"cer_camo_special_cdlult","0x4ecf47d6e74db1bc"},
        {99702,"cer_camo_special_ev420","0x7fc7ce2bfd239767"},
        {99701,"cer_camo_special_ev420blk","0x45198e04bee7bec6"},
        {120024,"cer_camo_special_evbacklog","0x382c7d7dec76ef76"},
        {120026,"cer_camo_special_evbacklogblk","0x7630bdc8fe7bfe21"},
        {120023,"cer_camo_special_evghost","0x61474898573c8d36"},
        {120027,"cer_camo_special_evghostblk","0x1c174d2930b0ede1"},
        {120025,"cer_camo_special_evgummy","0x2321a3c21952b854"},
        {107613,"cer_camo_special_evs45","0x17f3da2aa018b693"},
        {107612,"cer_camo_special_evs45blk","0x27be0a7a4eb4bd82"},
        {116364,"cer_camo_special_evs55jab","0x0ce1d19dd1ff3cb7"},
    }},
    {name="Classic",title="iw9",rows={
        {12105,"camo_l_01","0x500a32026d4fcebf"},
        {12136,"camo_l_02","0x500a33026d4fd072"},
        {12064,"camo_l_03","0x500a34026d4fd225"},
        {12218,"camo_l_04","0x500a2d026d4fc640"},
        {12216,"camo_l_05","0x500a2e026d4fc7f3"},
        {12027,"camo_l_06","0x500a2f026d4fc9a6"},
    }},
    {name="Completionist",title="iw9",rows={
        {12244,"camo_comp_01","0x754dbb9805d44544"},
        {12256,"camo_comp_02","0x754dbe9805d44a5d"},
        {12247,"camo_comp_03","0x754dbd9805d448aa"},
        {12237,"camo_comp_04","0x754db89805d4402b"},
    }},
    {name="Digital",title="iw9",rows={
        {12110,"camo_c_01","0x213431ea5ffe530c"},
        {12163,"camo_c_02","0x213434ea5ffe5825"},
        {12219,"camo_c_03","0x213433ea5ffe5672"},
        {12089,"camo_c_04","0x21342eea5ffe4df3"},
        {12143,"camo_c_05","0x21342dea5ffe4c40"},
        {12052,"camo_c_06","0x213430ea5ffe5159"},
        {12058,"camo_c_07","0x21342fea5ffe4fa6"},
        {12112,"camo_c_08","0x21343aea5ffe6257"},
        {12173,"camo_c_09","0x213439ea5ffe60a4"},
        {12077,"camo_c_10","0x21312cea5ffc14b6"},
        {12114,"camo_c_11","0x21312dea5ffc1669"},
        {12028,"camo_c_12","0x21312aea5ffc1150"},
        {12106,"camo_c_13","0x21312bea5ffc1303"},
        {12021,"camo_c_14","0x213130ea5ffc1b82"},
        {12150,"camo_c_15","0x213131ea5ffc1d35"},
        {12029,"camo_f_01","0x7341f5cea4addde5"},
        {12215,"camo_j_13","0x2d4d34328799e082"},
        {12063,"camo_l_07","0x500a30026d4fcb59"},
        {12187,"camo_l_08","0x500a39026d4fdaa4"},
        {12186,"camo_l_09","0x500a3a026d4fdc57"},
        {12072,"camo_l_10","0x500db7026d52e695"},
        {12103,"camo_l_11","0x500db6026d52e4e2"},
        {12099,"camo_l_12","0x500db5026d52e32f"},
        {12070,"camo_l_13","0x500db4026d52e17c"},
        {12074,"camo_l_14","0x500db3026d52dfc9"},
        {12083,"camo_l_15","0x500db2026d52de16"},
        {12217,"camo_n_12","0x5129ad1417c8b819"},
        {29339,"camo_p_13","0x0b2cab5b89e09d90"},
        {29366,"camo_q_12","0x5ebc7a51795cd0ce"},
        {29374,"camo_s_05","0x37302d61eb479650"},
        {30182,"camo_t_03","0x058ac338320def7d"},
        {30214,"camo_v_05","0x32b8f14b17f5cc29"},
    }},
    {name="Dragon",title="iw9",rows={
        {12224,"camo_d_01","0x6f8f41c0a6c57b87"},
        {12148,"camo_d_02","0x6f8f42c0a6c57d3a"},
        {12196,"camo_d_03","0x6f8f43c0a6c57eed"},
        {12049,"camo_d_04","0x6f8f3cc0a6c57308"},
        {12170,"camo_d_05","0x6f8f3dc0a6c574bb"},
        {12166,"camo_d_06","0x6f8f3ec0a6c5766e"},
        {12179,"camo_d_07","0x6f8f3fc0a6c57821"},
        {12085,"camo_d_08","0x6f8f38c0a6c56c3c"},
        {12101,"camo_d_09","0x6f8f39c0a6c56def"},
        {12017,"camo_d_10","0x6f92c6c0a6c8935d"},
        {12174,"camo_d_11","0x6f92c5c0a6c891aa"},
        {12116,"camo_d_12","0x6f92c4c0a6c88ff7"},
        {12132,"camo_d_13","0x6f92c3c0a6c88e44"},
        {12118,"camo_d_14","0x6f92c2c0a6c88c91"},
        {12075,"camo_d_15","0x6f92c1c0a6c88ade"},
        {12054,"camo_f_02","0x7341f2cea4add8cc"},
        {12091,"camo_f_08","0x7341fccea4ade9ca"},
        {12185,"camo_m_05","0x233401f85c75507e"},
        {29341,"camo_p_15","0x0b2cb15b89e0a7c2"},
        {29365,"camo_q_11","0x5ebc7951795ccf1b"},
    }},
    {name="Events",title="iw9",rows={
        {24144,"camo_event_01_ar","0x2070182706ba96c7"},
        {27971,"camo_event_02_ar","0x21a4d62c2dc2d644"},
        {33289,"camo_event_03_ar","0x7873d03778465d11"},
        {37484,"camo_event_04_ar","0x4f400e3f140795ce"},
        {12198,"camo_n_09","0x51263e1417c5c5a5"},
        {12051,"camo_n_14","0x5129af1417c8bb7f"},
        {12161,"camo_n_15","0x5129ae1417c8b9cc"},
        {26111,"camo_p_08","0x0b29305b89dd96b8"},
        {29356,"camo_q_02","0x5ebf7c51795f0a0b"},
        {29357,"camo_q_03","0x5ebf7b51795f0858"},
        {29359,"camo_q_05","0x5ebf8151795f128a"},
        {29361,"camo_q_07","0x5ebf7f51795f0f24"},
        {29362,"camo_q_08","0x5ebf7651795effd9"},
        {29363,"camo_q_09","0x5ebf7551795efe26"},
        {29347,"camo_r_08","0x0cb1b46d34af7866"},
        {29348,"camo_r_09","0x0cb1b56d34af7a19"},
        {29353,"camo_r_14","0x0cb53e6d34b298bb"},
        {29382,"camo_s_13","0x372cab61eb448393"},
        {29383,"camo_s_14","0x372cb061eb448c12"},
        {29384,"camo_s_15","0x372cb161eb448dc5"},
        {30208,"camo_u_14","0x044bec330afd3100"},
        {30226,"camo_w_02","0x5b0cac437b767819"},
    }},
    {name="Foliage",title="iw9",rows={
        {12168,"camo_f_13","0x73457bcea4b0f76e"},
        {12034,"camo_f_14","0x73457ecea4b0fc87"},
        {12206,"camo_m_04","0x233402f85c755231"},
        {12197,"camo_m_07","0x2333fff85c754d18"},
        {12207,"camo_n_01","0x5126461417c5d33d"},
        {12117,"camo_n_02","0x5126431417c5ce24"},
        {12071,"camo_n_03","0x5126441417c5cfd7"},
        {12164,"camo_n_04","0x5126411417c5cabe"},
        {12080,"camo_n_05","0x5126421417c5cc71"},
        {12059,"camo_n_06","0x51263f1417c5c758"},
        {12130,"camo_n_07","0x5126401417c5c90b"},
        {30180,"camo_t_01","0x058ac138320dec17"},
        {30184,"camo_t_05","0x058abd38320de54b"},
        {30212,"camo_v_03","0x32b8f34b17f5cf8f"},
    }},
    {name="Fun",title="iw9",rows={
        {12093,"camo_f_03","0x7341f3cea4adda7f"},
        {12152,"camo_f_05","0x7341f1cea4add719"},
        {12030,"camo_f_06","0x7341eecea4add200"},
        {12081,"camo_f_07","0x7341efcea4add3b3"},
        {12144,"camo_f_10","0x73457acea4b0f5bb"},
        {12188,"camo_j_07","0x2d49b0328796ca5f"},
        {12095,"camo_j_09","0x2d49b6328796d491"},
        {12039,"camo_j_10","0x2d4d33328799decf"},
        {12142,"camo_j_11","0x2d4d32328799dd1c"},
        {12222,"camo_j_12","0x2d4d35328799e235"},
        {12057,"camo_j_14","0x2d4d2f328799d803"},
        {12038,"camo_m_06","0x233400f85c754ecb"},
        {12020,"camo_m_09","0x2333fdf85c7549b2"},
        {12149,"camo_m_10","0x233100f85c7318f4"},
        {12140,"camo_m_11","0x233101f85c731aa7"},
        {12175,"camo_m_15","0x2330fdf85c7313db"},
        {12025,"camo_n_11","0x5129aa1417c8b300"},
        {12233,"camo_o_11","0x7ba13608ce5ad285"},
        {12240,"camo_o_12","0x7ba13308ce5acd6c"},
        {26107,"camo_p_04","0x0b292c5b89dd8fec"},
        {26109,"camo_p_06","0x0b292e5b89dd9352"},
        {26110,"camo_p_07","0x0b292f5b89dd9505"},
        {29335,"camo_p_09","0x0b29315b89dd986b"},
        {29338,"camo_p_12","0x0b2cac5b89e09f43"},
        {29340,"camo_p_14","0x0b2cb25b89e0a975"},
        {29355,"camo_q_01","0x5ebf7d51795f0bbe"},
        {29370,"camo_s_01","0x37303161eb479d1c"},
        {29371,"camo_s_02","0x37303461eb47a235"},
        {29372,"camo_s_03","0x37303361eb47a082"},
        {29379,"camo_s_10","0x372cac61eb448546"},
        {29380,"camo_s_11","0x372cad61eb4486f9"},
        {30183,"camo_t_04","0x058abc38320de398"},
        {30186,"camo_t_07","0x058abf38320de8b1"},
        {30191,"camo_t_12","0x058e443832110087"},
        {30193,"camo_t_14","0x058e42383210fd21"},
        {30195,"camo_u_01","0x044f75330b004fa2"},
        {30211,"camo_v_02","0x32b8f24b17f5cddc"},
        {30213,"camo_v_04","0x32b8f04b17f5ca76"},
        {30216,"camo_v_07","0x32b8ef4b17f5c8c3"},
        {30217,"camo_v_08","0x32b8fc4b17f5deda"},
    }},
    {name="Geometric",title="iw9",rows={
        {12053,"camo_e_01","0x18c735b55c47f4d2"},
        {12139,"camo_e_02","0x18c734b55c47f31f"},
        {12157,"camo_e_03","0x18c733b55c47f16c"},
        {12220,"camo_e_04","0x18c732b55c47efb9"},
        {12036,"camo_e_05","0x18c731b55c47ee06"},
        {12090,"camo_e_06","0x18c730b55c47ec53"},
        {12042,"camo_e_07","0x18c72fb55c47eaa0"},
        {12066,"camo_e_08","0x18c73eb55c48041d"},
        {12192,"camo_e_09","0x18c73db55c48026a"},
        {12172,"camo_e_10","0x18c3b0b55c44dcfc"},
        {12022,"camo_e_11","0x18c3b1b55c44deaf"},
        {12208,"camo_e_12","0x18c3b2b55c44e062"},
        {12097,"camo_e_13","0x18c3b3b55c44e215"},
        {12131,"camo_e_14","0x18c3acb55c44d630"},
        {12126,"camo_e_15","0x18c3adb55c44d7e3"},
        {12094,"camo_f_04","0x7341f0cea4add566"},
        {12100,"camo_n_13","0x5129ac1417c8b666"},
        {26105,"camo_p_02","0x0b292a5b89dd8c86"},
        {29369,"camo_q_15","0x5ebc7d51795cd5e7"},
        {29376,"camo_s_07","0x37302f61eb4799b6"},
        {30185,"camo_t_06","0x058abe38320de6fe"},
        {30190,"camo_t_11","0x058e45383211023a"},
        {30215,"camo_v_06","0x32b8ee4b17f5c710"},
    }},
    {name="Cliffside",title="iw9",rows={
        {12239,"camo_o_01","0x7ba4ba08ce5de8a8"},
        {12243,"camo_o_02","0x7ba4bd08ce5dedc1"},
        {12238,"camo_o_03","0x7ba4bc08ce5dec0e"},
        {12258,"camo_o_04","0x7ba4bf08ce5df127"},
        {12236,"camo_o_05","0x7ba4be08ce5def74"},
        {12254,"camo_o_06","0x7ba4c108ce5df48d"},
        {12227,"camo_o_07","0x7ba4c008ce5df2da"},
        {12228,"camo_o_08","0x7ba4b308ce5ddcc3"},
        {12248,"camo_o_09","0x7ba4b208ce5ddb10"},
        {12252,"camo_o_10","0x7ba13508ce5ad0d2"},
        {12245,"camo_o_15","0x7ba13208ce5acbb9"},
    }},
    {name="Ranked",title="iw9",rows={
        {19764,"camo_r_01","0x0cb1bd6d34af87b1"},
        {26112,"camo_r_02","0x0cb1ba6d34af8298"},
        {29342,"camo_r_03","0x0cb1bb6d34af844b"},
        {29343,"camo_r_04","0x0cb1c06d34af8cca"},
        {29344,"camo_r_05","0x0cb1c16d34af8e7d"},
        {29345,"camo_r_06","0x0cb1be6d34af8964"},
        {29346,"camo_r_07","0x0cb1bf6d34af8b17"},
        {29349,"camo_r_10","0x0cb5426d34b29f87"},
        {29350,"camo_r_11","0x0cb5416d34b29dd4"},
        {30196,"camo_u_02","0x044f74330b004def"},
        {30197,"camo_u_03","0x044f73330b004c3c"},
        {30198,"camo_u_04","0x044f72330b004a89"},
        {30199,"camo_u_05","0x044f71330b0048d6"},
        {30200,"camo_u_06","0x044f70330b004723"},
        {30201,"camo_u_07","0x044f6f330b004570"},
        {30202,"camo_u_08","0x044f7e330b005eed"},
        {30203,"camo_u_09","0x044f7d330b005d3a"},
        {30204,"camo_u_10","0x044bf0330afd37cc"},
        {30205,"camo_u_11","0x044bf1330afd397f"},
        {30206,"camo_u_12","0x044bf2330afd3b32"},
        {30207,"camo_u_13","0x044bf3330afd3ce5"},
    }},
    {name="Reptile",title="iw9",rows={
        {12201,"camo_h_13","0x54dc7c2215b14858"},
        {12146,"camo_i_01","0x28d26e1bb444f606"},
        {12193,"camo_i_02","0x28d26d1bb444f453"},
        {12177,"camo_i_03","0x28d26c1bb444f2a0"},
        {12202,"camo_i_04","0x28d2731bb444fe85"},
        {12102,"camo_i_05","0x28d2721bb444fcd2"},
        {12121,"camo_i_06","0x28d2711bb444fb1f"},
        {12210,"camo_i_07","0x28d2701bb444f96c"},
        {12037,"camo_i_08","0x28d2771bb4450551"},
        {12169,"camo_i_09","0x28d2761bb445039e"},
        {12137,"camo_i_10","0x28cee91bb441de30"},
        {12023,"camo_i_11","0x28ceea1bb441dfe3"},
        {12204,"camo_i_12","0x28ceeb1bb441e196"},
        {12151,"camo_i_13","0x28ceec1bb441e349"},
        {12189,"camo_j_15","0x2d4d2e328799d650"},
        {12176,"camo_m_01","0x233405f85c75574a"},
        {12153,"camo_m_13","0x233103f85c731e0d"},
    }},
    {name="Skulls",title="iw9",rows={
        {12079,"camo_f_15","0x73457dcea4b0fad4"},
        {12183,"camo_j_01","0x2d49ae328796c6f9"},
        {12061,"camo_j_02","0x2d49ab328796c1e0"},
        {12086,"camo_j_03","0x2d49ac328796c393"},
        {12141,"camo_j_04","0x2d49b1328796cc12"},
        {26106,"camo_p_03","0x0b292b5b89dd8e39"},
        {30187,"camo_t_08","0x058ab838320ddccc"},
    }},
    {name="Solid Colors",title="iw9",rows={
        {12125,"camo_j_05","0x2d49b2328796cdc5"},
        {12078,"camo_k_01","0x7ffc422c25174824"},
        {12171,"camo_k_02","0x7ffc452c25174d3d"},
        {12138,"camo_k_03","0x7ffc442c25174b8a"},
        {12159,"camo_k_04","0x7ffc3f2c2517430b"},
        {12045,"camo_k_05","0x7ffc3e2c25174158"},
        {12122,"camo_k_06","0x7ffc412c25174671"},
        {12134,"camo_k_07","0x7ffc402c251744be"},
        {12113,"camo_k_08","0x7ffc3b2c25173c3f"},
        {12062,"camo_k_09","0x7ffc3a2c25173a8c"},
        {12076,"camo_k_10","0x7ff93d2c251509ce"},
        {12088,"camo_k_11","0x7ff93e2c25150b81"},
        {12073,"camo_k_12","0x7ff93b2c25150668"},
        {12147,"camo_k_13","0x7ff93c2c2515081b"},
        {12050,"camo_k_14","0x7ff9412c2515109a"},
        {12160,"camo_k_15","0x7ff9422c2515124d"},
    }},
    {name="Special",title="iw9",rows={
        {12234,"camo_cdl_01","0x06c606eb59d0dce4"},
        {12241,"camo_cdl_02","0x06c609eb59d0e1fd"},
        {12251,"camo_cdl_03","0x06c608eb59d0e04a"},
        {12253,"camo_cdl_04","0x06c603eb59d0d7cb"},
        {12231,"camo_cdl_05","0x06c602eb59d0d618"},
        {12255,"camo_cdl_06","0x06c605eb59d0db31"},
        {12246,"camo_cdl_07","0x06c604eb59d0d97e"},
        {12230,"camo_cdl_08","0x06c5ffeb59d0d0ff"},
        {12235,"camo_cdl_09","0x06c5feeb59d0cf4c"},
        {12242,"camo_cdl_10","0x06c301eb59ce9e8e"},
        {12250,"camo_cdl_11","0x06c302eb59cea041"},
        {12257,"camo_cdl_12","0x06c2ffeb59ce9b28"},
        {12232,"camo_cdl_13","0x06c300eb59ce9cdb"},
        {29360,"camo_q_06","0x5ebf8051795f10d7"},
    }},
    {name="Spray Paint",title="iw9",rows={
        {12212,"camo_a_01","0x1e653dd8b416f06e"},
        {12120,"camo_a_02","0x1e653cd8b416eebb"},
        {12199,"camo_a_03","0x1e653bd8b416ed08"},
        {12087,"camo_a_04","0x1e6542d8b416f8ed"},
        {12128,"camo_a_05","0x1e6541d8b416f73a"},
        {12205,"camo_a_06","0x1e6540d8b416f587"},
        {12096,"camo_a_07","0x1e653fd8b416f3d4"},
        {12190,"camo_a_08","0x1e6536d8b416e489"},
        {12082,"camo_a_09","0x1e6535d8b416e2d6"},
        {12043,"camo_a_10","0x1e61b8d8b413d898"},
        {12200,"camo_a_11","0x1e61b9d8b413da4b"},
        {12033,"camo_a_12","0x1e61bad8b413dbfe"},
        {12133,"camo_a_13","0x1e61bbd8b413ddb1"},
        {12092,"camo_a_14","0x1e61bcd8b413df64"},
        {12213,"camo_a_15","0x1e61bdd8b413e117"},
        {12069,"camo_f_12","0x73457ccea4b0f921"},
        {12155,"camo_i_14","0x28ceed1bb441e4fc"},
        {12044,"camo_j_08","0x2d49b5328796d2de"},
        {12031,"camo_m_14","0x2330fcf85c731228"},
        {12249,"camo_o_14","0x7ba13108ce5aca06"},
        {26104,"camo_p_01","0x0b29295b89dd8ad3"},
        {26108,"camo_p_05","0x0b292d5b89dd919f"},
        {29336,"camo_p_10","0x0b2cae5b89e0a2a9"},
        {29364,"camo_q_10","0x5ebc7851795ccd68"},
        {29368,"camo_q_14","0x5ebc7c51795cd434"},
        {30181,"camo_t_02","0x058ac238320dedca"},
        {30188,"camo_t_09","0x058ab938320dde7f"},
        {30192,"camo_t_13","0x058e43383210fed4"},
        {30210,"camo_v_01","0x32b8f54b17f5d2f5"},
    }},
    {name="Stripes",title="iw9",rows={
        {12024,"camo_h_01","0x54d97a2215af0f1b"},
        {12225,"camo_h_02","0x54d97b2215af10ce"},
        {12221,"camo_h_03","0x54d97c2215af1281"},
        {12040,"camo_h_04","0x54d97d2215af1434"},
        {12167,"camo_h_05","0x54d97e2215af15e7"},
        {12048,"camo_h_06","0x54d97f2215af179a"},
        {12178,"camo_h_07","0x54d9802215af194d"},
        {12068,"camo_h_08","0x54d9712215aeffd0"},
        {12211,"camo_h_09","0x54d9722215af0183"},
        {12129,"camo_h_10","0x54dc7f2215b14d71"},
        {12019,"camo_h_11","0x54dc7e2215b14bbe"},
        {12226,"camo_h_12","0x54dc7d2215b14a0b"},
        {12127,"camo_h_14","0x54dc832215b1543d"},
        {12180,"camo_h_15","0x54dc822215b1528a"},
        {12165,"camo_i_15","0x28ceee1bb441e6af"},
        {12026,"camo_j_06","0x2d49af328796c8ac"},
        {12229,"camo_o_13","0x7ba13408ce5acf1f"},
        {29367,"camo_q_13","0x5ebc7b51795cd281"},
        {29351,"camo_r_12","0x0cb5446d34b2a2ed"},
        {29373,"camo_s_04","0x37302e61eb479803"},
    }},
    {name="Tiger",title="iw9",rows={
        {12107,"camo_g_01","0x45f4e9c8422f0230"},
        {12067,"camo_g_02","0x45f4ecc8422f0749"},
        {12108,"camo_g_03","0x45f4ebc8422f0596"},
        {12084,"camo_g_04","0x45f4eec8422f0aaf"},
        {12115,"camo_g_05","0x45f4edc8422f08fc"},
        {12181,"camo_g_06","0x45f4f0c8422f0e15"},
        {12195,"camo_g_07","0x45f4efc8422f0c62"},
        {12182,"camo_g_08","0x45f4f2c8422f117b"},
        {12123,"camo_g_09","0x45f4f1c8422f0fc8"},
        {12156,"camo_g_10","0x45f184c8422c20ba"},
        {12119,"camo_g_11","0x45f185c8422c226d"},
        {12104,"camo_g_12","0x45f182c8422c1d54"},
        {12041,"camo_g_13","0x45f183c8422c1f07"},
        {12209,"camo_g_14","0x45f180c8422c19ee"},
        {12098,"camo_g_15","0x45f181c8422c1ba1"},
        {12124,"camo_m_03","0x233403f85c7553e4"},
        {12018,"camo_n_10","0x5129ab1417c8b4b3"},
        {29337,"camo_p_11","0x0b2cad5b89e0a0f6"},
        {30194,"camo_t_15","0x058e41383210fb6e"},
    }},
    {name="Woodland",title="iw9",rows={
        {12184,"camo_b_01","0x7799fdf1fb6816e1"},
        {12111,"camo_b_02","0x7799faf1fb6811c8"},
        {12109,"camo_b_03","0x7799fbf1fb68137b"},
        {12060,"camo_b_04","0x779a00f1fb681bfa"},
        {12065,"camo_b_05","0x779a01f1fb681dad"},
        {12191,"camo_b_06","0x7799fef1fb681894"},
        {12035,"camo_b_07","0x7799fff1fb681a47"},
        {12223,"camo_b_08","0x7799f4f1fb680796"},
        {12154,"camo_b_09","0x7799f5f1fb680949"},
        {12158,"camo_b_10","0x779d82f1fb6b2eb7"},
        {12055,"camo_b_11","0x779d81f1fb6b2d04"},
        {12203,"camo_b_12","0x779d84f1fb6b321d"},
        {12135,"camo_b_13","0x779d83f1fb6b306a"},
        {12214,"camo_b_14","0x779d7ef1fb6b27eb"},
        {12046,"camo_b_15","0x779d7df1fb6b2638"},
        {12032,"camo_f_09","0x7341fdcea4adeb7d"},
        {12047,"camo_f_11","0x734579cea4b0f408"},
        {12056,"camo_m_02","0x233404f85c755597"},
        {12194,"camo_m_08","0x2333fef85c754b65"},
        {12145,"camo_m_12","0x233102f85c731c5a"},
        {29375,"camo_s_06","0x37303061eb479b69"},
        {29377,"camo_s_08","0x37303a61eb47ac67"},
        {29378,"camo_s_09","0x37303961eb47aab4"},
        {30189,"camo_t_10","0x058e4638321103ed"},
        {30209,"camo_u_15","0x044bed330afd32b3"},
    }},
    {name="Poison Frogs",title="jup",rows={
        {32117,"jup_camo_02a","0x2ce727662ea9cd9e"},
        {32118,"jup_camo_02b","0x2ce726662ea9cbeb"},
        {32122,"jup_camo_02c","0x2ce725662ea9ca38"},
        {32121,"jup_camo_02d","0x2ce72c662ea9d61d"},
        {32120,"jup_camo_02e","0x2ce72b662ea9d46a"},
        {32119,"jup_camo_02f","0x2ce72a662ea9d2b7"},
        {39274,"jup_camo_ob_02a","0x30c3c6ee82d5313a"},
        {39275,"jup_camo_ob_02b","0x30c3c5ee82d52f87"},
        {39276,"jup_camo_ob_02c","0x30c3c4ee82d52dd4"},
        {39277,"jup_camo_ob_02d","0x30c3c3ee82d52c21"},
        {39278,"jup_camo_ob_02e","0x30c3c2ee82d52a6e"},
        {39279,"jup_camo_ob_02f","0x30c3c1ee82d528bb"},
    }},
    {name="Under the Microscope",title="jup",rows={
        {32133,"jup_camo_14a","0x259812662ae7e7ef"},
        {32134,"jup_camo_14b","0x259813662ae7e9a2"},
        {32135,"jup_camo_14c","0x259814662ae7eb55"},
        {32136,"jup_camo_14d","0x25980d662ae7df70"},
        {32137,"jup_camo_14e","0x25980e662ae7e123"},
        {32138,"jup_camo_14f","0x25980f662ae7e2d6"},
        {32139,"jup_camo_14g","0x259810662ae7e489"},
        {32140,"jup_camo_14h","0x259819662ae7f3d4"},
        {32141,"jup_camo_14i","0x25981a662ae7f587"},
        {32142,"jup_camo_14j","0x25981b662ae7f73a"},
        {32143,"jup_camo_14k","0x25981c662ae7f8ed"},
        {32144,"jup_camo_14l","0x259815662ae7ed08"},
        {68810,"jup_camo_n5907_10","0x381959e2470496f6"},
        {68818,"jup_camo_n5909_10","0x63942df52b7a4634"},
        {39394,"jup_camo_ob_14a","0x295981ee7efc3243"},
        {39395,"jup_camo_ob_14b","0x295982ee7efc33f6"},
        {39396,"jup_camo_ob_14c","0x295983ee7efc35a9"},
        {39397,"jup_camo_ob_14d","0x295984ee7efc375c"},
        {39398,"jup_camo_ob_14e","0x295985ee7efc390f"},
        {39399,"jup_camo_ob_14f","0x295986ee7efc3ac2"},
        {39400,"jup_camo_ob_14g","0x295987ee7efc3c75"},
        {39401,"jup_camo_ob_14h","0x295988ee7efc3e28"},
        {39402,"jup_camo_ob_14i","0x295989ee7efc3fdb"},
        {39403,"jup_camo_ob_14j","0x29598aee7efc418e"},
        {39404,"jup_camo_ob_14k","0x29598bee7efc4341"},
        {39405,"jup_camo_ob_14l","0x29598cee7efc44f4"},
    }},
    {name="Blur",title="jup",rows={
        {34329,"jup_camo_22a","0x3eb4756638e1bcb8"},
        {34330,"jup_camo_22b","0x3eb4786638e1c1d1"},
        {34331,"jup_camo_22c","0x3eb4776638e1c01e"},
        {34332,"jup_camo_22d","0x3eb47a6638e1c537"},
        {34333,"jup_camo_22e","0x3eb4796638e1c384"},
        {34334,"jup_camo_22f","0x3eb47c6638e1c89d"},
        {34335,"jup_camo_22g","0x3eb47b6638e1c6ea"},
        {34336,"jup_camo_22h","0x3eb46e6638e1b0d3"},
        {39723,"jup_camo_ob_22a","0x42fe14ee8d69f234"},
        {39724,"jup_camo_ob_22b","0x42fe17ee8d69f74d"},
        {39725,"jup_camo_ob_22c","0x42fe16ee8d69f59a"},
        {39726,"jup_camo_ob_22d","0x42fe11ee8d69ed1b"},
        {39727,"jup_camo_ob_22e","0x42fe10ee8d69eb68"},
        {39728,"jup_camo_ob_22f","0x42fe13ee8d69f081"},
        {39729,"jup_camo_ob_22g","0x42fe12ee8d69eece"},
        {39730,"jup_camo_ob_22h","0x42fe0dee8d69e64f"},
    }},
    {name="Bold",title="jup",rows={
        {33362,"jup_camo_23a","0x3eb0916638de0375"},
        {33365,"jup_camo_23d","0x3eb08c6638ddfaf6"},
        {33366,"jup_camo_23e","0x3eb08d6638ddfca9"},
        {33367,"jup_camo_23f","0x3eb08a6638ddf790"},
        {68807,"jup_camo_n5907_13","0x381958e247049543"},
        {68815,"jup_camo_n5909_13","0x639430f52b7a4b4d"},
        {39475,"jup_camo_ob_23a","0x42f9f0ee8d65cc31"},
        {39478,"jup_camo_ob_23d","0x42f9f3ee8d65d14a"},
        {39479,"jup_camo_ob_23e","0x42f9f4ee8d65d2fd"},
        {39480,"jup_camo_ob_23f","0x42f9f1ee8d65cde4"},
    }},
    {name="Two Tone Brushstrokes",title="jup",rows={
        {32981,"jup_camo_18a","0x256f0a662ac4d543"},
        {32982,"jup_camo_18b","0x256f0b662ac4d6f6"},
        {32983,"jup_camo_18c","0x256f0c662ac4d8a9"},
        {32984,"jup_camo_18d","0x256f0d662ac4da5c"},
        {32985,"jup_camo_18e","0x256f0e662ac4dc0f"},
        {56464,"jup_camo_n3908_11","0x060b5de48f0443e0"},
        {56728,"jup_camo_n3910_11","0x0b11056ca2bd381f"},
        {39438,"jup_camo_ob_18a","0x298289ee7f1f44ef"},
        {39439,"jup_camo_ob_18b","0x29828aee7f1f46a2"},
        {39440,"jup_camo_ob_18c","0x29828bee7f1f4855"},
        {39441,"jup_camo_ob_18d","0x298284ee7f1f3c70"},
        {39442,"jup_camo_ob_18e","0x298285ee7f1f3e23"},
    }},
    {name="Butterfly",title="jup",rows={
        {32152,"jup_camo_24a","0x3eba816638e63cca"},
        {32153,"jup_camo_24b","0x3eba806638e63b17"},
        {32154,"jup_camo_24c","0x3eba7f6638e63964"},
        {32155,"jup_camo_24d","0x3eba7e6638e637b1"},
        {32156,"jup_camo_24e","0x3eba7d6638e635fe"},
        {32157,"jup_camo_24f","0x3eba7c6638e6344b"},
        {53824,"jup_camo_24h","0x3eba7a6638e630e5"},
        {51914,"jup_camo_24j","0x3eba786638e62d7f"},
        {39481,"jup_camo_ob_24a","0x42e8f0ee8d5758fe"},
        {39482,"jup_camo_ob_24b","0x42e8efee8d57574b"},
        {39483,"jup_camo_ob_24c","0x42e8eeee8d575598"},
        {39484,"jup_camo_ob_24d","0x42e8f5ee8d57617d"},
        {39485,"jup_camo_ob_24e","0x42e8f4ee8d575fca"},
        {39486,"jup_camo_ob_24f","0x42e8f3ee8d575e17"},
        {45882,"jup_camo_ob_24h","0x42e8e9ee8d574d19"},
        {52302,"jup_camo_ob_24i","0x42e8e8ee8d574b66"},
    }},
    {name="Classic",title="jup",rows={
        {54834,"jup_camo_n2940_1","0x192a54cfd36c45b4"},
        {82094,"jup_camo_n6920_1","0x45b845d3caa96082"},
        {43933,"jup_camo_ob_iw9_1l","0x7518cd8c97194a10"},
        {43956,"jup_camo_ob_iw9_2l","0x7522cf8c9721a1fb"},
        {43979,"jup_camo_ob_iw9_3l","0x751fb18c971f392a"},
        {44002,"jup_camo_ob_iw9_4l","0x750eb38c9710c95d"},
        {44025,"jup_camo_ob_iw9_5l","0x750bcd8c970ebfb4"},
        {44048,"jup_camo_ob_iw9_6l","0x7515af8c9716e13f"},
    }},
    {name="Completionist",title="jup",rows={
        {36833,"jup_camo_comp_01","0x3850ea86aa8499a8"},
        {36834,"jup_camo_comp_02","0x3850ed86aa849ec1"},
        {36835,"jup_camo_comp_03","0x3850ec86aa849d0e"},
        {32513,"jup_camo_comp_04","0x3850ef86aa84a227"},
    }},
    {name="Completionist ZM",title="jup",rows={
        {45992,"jup_camo_ob_comp_01","0x0b2c4956fe2c75cc"},
        {45993,"jup_camo_ob_comp_02","0x0b2c4c56fe2c7ae5"},
        {45994,"jup_camo_ob_comp_03","0x0b2c4b56fe2c7932"},
        {39591,"jup_camo_ob_comp_04","0x0b2c4656fe2c70b3"},
        {45471,"jup_camo_ob_iw9_comp_01","0x10338d73e37ae354"},
        {45552,"jup_camo_ob_iw9_comp_02","0x10339073e37ae86d"},
        {45633,"jup_camo_ob_iw9_comp_03","0x10338f73e37ae6ba"},
        {45714,"jup_camo_ob_iw9_comp_04","0x10338a73e37ade3b"},
    }},
    {name="High Contrast",title="jup",rows={
        {32553,"jup_camo_16a","0x259f1e662aee1b01"},
        {32554,"jup_camo_16b","0x259f1b662aee15e8"},
        {32555,"jup_camo_16c","0x259f1c662aee179b"},
        {32556,"jup_camo_16d","0x259f21662aee201a"},
        {32557,"jup_camo_16e","0x259f22662aee21cd"},
        {32558,"jup_camo_16f","0x259f1f662aee1cb4"},
        {32575,"jup_camo_16g","0x259f20662aee1e67"},
        {32576,"jup_camo_16h","0x259f15662aee0bb6"},
        {32577,"jup_camo_16i","0x259f16662aee0d69"},
        {32578,"jup_camo_16j","0x259f13662aee0850"},
        {32579,"jup_camo_16k","0x259f14662aee0a03"},
        {32580,"jup_camo_16l","0x259f19662aee1282"},
        {32581,"jup_camo_16m","0x259f1a662aee1435"},
        {62624,"jup_camo_n4907_12","0x55e60995cc595abb"},
        {62616,"jup_camo_n4909_12","0x729c094259e77551"},
        {39419,"jup_camo_ob_16a","0x29608dee7f026555"},
        {39420,"jup_camo_ob_16b","0x29608aee7f02603c"},
        {39421,"jup_camo_ob_16c","0x29608bee7f0261ef"},
        {39422,"jup_camo_ob_16d","0x296088ee7f025cd6"},
        {39423,"jup_camo_ob_16e","0x296089ee7f025e89"},
        {39424,"jup_camo_ob_16f","0x296086ee7f025970"},
        {39425,"jup_camo_ob_16g","0x296087ee7f025b23"},
        {39426,"jup_camo_ob_16h","0x296094ee7f02713a"},
        {39427,"jup_camo_ob_16i","0x296095ee7f0272ed"},
        {39428,"jup_camo_ob_16j","0x296092ee7f026dd4"},
        {39429,"jup_camo_ob_16k","0x296093ee7f026f87"},
        {39430,"jup_camo_ob_16l","0x296090ee7f026a6e"},
        {39431,"jup_camo_ob_16m","0x296091ee7f026c21"},
    }},
    {name="Digital",title="jup",rows={
        {45907,"jup_camo_iw9_v_14","0x7e685a51a87aa7eb"},
        {43786,"jup_camo_ob_iw9_10c","0x133ba0e4c0a6bf05"},
        {43795,"jup_camo_ob_iw9_10l","0x133ba1e4c0a6c0b8"},
        {43809,"jup_camo_ob_iw9_11c","0x133ec0e4c0a92b3c"},
        {43818,"jup_camo_ob_iw9_11l","0x133ec7e4c0a93721"},
        {43832,"jup_camo_ob_iw9_12c","0x1341a8e4c0ab384b"},
        {43841,"jup_camo_ob_iw9_12l","0x1341a5e4c0ab3332"},
        {43843,"jup_camo_ob_iw9_12n","0x1341a3e4c0ab2fcc"},
        {43846,"jup_camo_ob_iw9_12q","0x1341bae4c0ab56e1"},
        {43855,"jup_camo_ob_iw9_13c","0x1345d0e4c0af651a"},
        {43862,"jup_camo_ob_iw9_13j","0x1345c9e4c0af5935"},
        {43864,"jup_camo_ob_iw9_13l","0x1345c3e4c0af4f03"},
        {43868,"jup_camo_ob_iw9_13p","0x1345bfe4c0af4837"},
        {43878,"jup_camo_ob_iw9_14c","0x132dc8e4c09ac5a1"},
        {43887,"jup_camo_ob_iw9_14l","0x132dc1e4c09ab9bc"},
        {43897,"jup_camo_ob_iw9_14v","0x132dbbe4c09aaf8a"},
        {43901,"jup_camo_ob_iw9_15c","0x1330a8e4c09cc518"},
        {43910,"jup_camo_ob_iw9_15l","0x1330a7e4c09cc365"},
        {43924,"jup_camo_ob_iw9_1c","0x7518dc8c9719638d"},
        {43927,"jup_camo_ob_iw9_1f","0x7518d78c97195b0e"},
        {43947,"jup_camo_ob_iw9_2c","0x7522cc8c97219ce2"},
        {43970,"jup_camo_ob_iw9_3c","0x751fa48c971f2313"},
        {43987,"jup_camo_ob_iw9_3t","0x751fb98c971f46c2"},
        {43993,"jup_camo_ob_iw9_4c","0x750ea48c9710afe0"},
        {44016,"jup_camo_ob_iw9_5c","0x750bc48c970eb069"},
        {44032,"jup_camo_ob_iw9_5s","0x750bb48c970e9539"},
        {44035,"jup_camo_ob_iw9_5v","0x750bb78c970e9a52"},
        {44039,"jup_camo_ob_iw9_6c","0x7515b48c9716e9be"},
        {44062,"jup_camo_ob_iw9_7c","0x7511cc8c971329af"},
        {44071,"jup_camo_ob_iw9_7l","0x7511d18c9713322e"},
        {44085,"jup_camo_ob_iw9_8c","0x7537ac8c9733c28c"},
        {44094,"jup_camo_ob_iw9_8l","0x7537b38c9733ce71"},
        {44108,"jup_camo_ob_iw9_9c","0x7533cc8c97301015"},
        {44117,"jup_camo_ob_iw9_9l","0x7533cd8c973011c8"},
    }},
    {name="Dragon",title="jup",rows={
        {62639,"jup_camo_n4908_11","0x47ded2384ad532dd"},
        {62634,"jup_camo_n4910_11","0x1796aab2ab1b941e"},
        {82102,"jup_camo_n6907_10","0x73a6aeb2e9b8f957"},
        {82106,"jup_camo_n6908_23","0x20f79fb94c3b9002"},
        {43787,"jup_camo_ob_iw9_10d","0x133b99e4c0a6b320"},
        {43810,"jup_camo_ob_iw9_11d","0x133ebfe4c0a92989"},
        {43823,"jup_camo_ob_iw9_11q","0x133eb2e4c0a91372"},
        {43833,"jup_camo_ob_iw9_12d","0x1341ade4c0ab40ca"},
        {43856,"jup_camo_ob_iw9_13d","0x1345cbe4c0af5c9b"},
        {43879,"jup_camo_ob_iw9_14d","0x132dc9e4c09ac754"},
        {43902,"jup_camo_ob_iw9_15d","0x1330afe4c09cd0fd"},
        {43914,"jup_camo_ob_iw9_15p","0x1330bbe4c09ce561"},
        {43925,"jup_camo_ob_iw9_1d","0x7518d58c971957a8"},
        {43948,"jup_camo_ob_iw9_2d","0x7522c78c97219463"},
        {43950,"jup_camo_ob_iw9_2f","0x7522c98c972197c9"},
        {43971,"jup_camo_ob_iw9_3d","0x751fa98c971f2b92"},
        {43994,"jup_camo_ob_iw9_4d","0x750eab8c9710bbc5"},
        {44017,"jup_camo_ob_iw9_5d","0x750bc58c970eb21c"},
        {44026,"jup_camo_ob_iw9_5m","0x750bce8c970ec167"},
        {44040,"jup_camo_ob_iw9_6d","0x7515b78c9716eed7"},
        {44063,"jup_camo_ob_iw9_7d","0x7511c98c97132496"},
        {44086,"jup_camo_ob_iw9_8d","0x7537ab8c9733c0d9"},
        {44088,"jup_camo_ob_iw9_8f","0x7537a98c9733bd73"},
        {44109,"jup_camo_ob_iw9_9d","0x7533c58c97300430"},
    }},
    {name="Wavelength",title="jup",rows={
        {32146,"jup_camo_17a","0x25a202662af02144"},
        {32147,"jup_camo_17b","0x25a205662af0265d"},
        {32148,"jup_camo_17c","0x25a204662af024aa"},
        {32149,"jup_camo_17d","0x25a1ff662af01c2b"},
        {32150,"jup_camo_17e","0x25a1fe662af01a78"},
        {32151,"jup_camo_17f","0x25a201662af01f91"},
        {51915,"jup_camo_17g","0x25a200662af01dde"},
        {62620,"jup_camo_n4907_25","0x55e98e95cc5c7291"},
        {62612,"jup_camo_n4909_25","0x7291fa4259df074f"},
        {68806,"jup_camo_n5907_23","0x3815f0e24701aeb4"},
        {68814,"jup_camo_n5909_23","0x639e20f52b8284a2"},
        {39432,"jup_camo_ob_17a","0x296371ee7f046b98"},
        {39433,"jup_camo_ob_17b","0x296374ee7f0470b1"},
        {39434,"jup_camo_ob_17c","0x296373ee7f046efe"},
        {39435,"jup_camo_ob_17d","0x296376ee7f047417"},
        {39436,"jup_camo_ob_17e","0x296375ee7f047264"},
        {39437,"jup_camo_ob_17f","0x296378ee7f04777d"},
        {53828,"jup_camo_ob_17g","0x296377ee7f0475ca"},
    }},
    {name="Retro",title="jup",rows={
        {32547,"jup_camo_11a","0x258e1e662adfa7ce"},
        {32548,"jup_camo_11b","0x258e1d662adfa61b"},
        {32549,"jup_camo_11c","0x258e1c662adfa468"},
        {32550,"jup_camo_11d","0x258e23662adfb04d"},
        {32551,"jup_camo_11e","0x258e22662adfae9a"},
        {32552,"jup_camo_11f","0x258e21662adface7"},
        {32569,"jup_camo_11g","0x258e20662adfab34"},
        {32570,"jup_camo_11h","0x258e17662adf9be9"},
        {32571,"jup_camo_11i","0x258e16662adf9a36"},
        {32572,"jup_camo_11j","0x258e15662adf9883"},
        {32573,"jup_camo_11k","0x258e14662adf96d0"},
        {32574,"jup_camo_11l","0x258e1b662adfa2b5"},
        {51912,"jup_camo_11m","0x258e1a662adfa102"},
        {51913,"jup_camo_11n","0x258e19662adf9f4f"},
        {82095,"jup_camo_n6907_26","0x739c9ab2e9b082d6"},
        {39361,"jup_camo_ob_11a","0x296a7dee7f0a9eaa"},
        {39362,"jup_camo_ob_11b","0x296a7cee7f0a9cf7"},
        {39363,"jup_camo_ob_11c","0x296a7bee7f0a9b44"},
        {39364,"jup_camo_ob_11d","0x296a7aee7f0a9991"},
        {39365,"jup_camo_ob_11e","0x296a79ee7f0a97de"},
        {39366,"jup_camo_ob_11f","0x296a78ee7f0a962b"},
        {39367,"jup_camo_ob_11g","0x296a77ee7f0a9478"},
        {39368,"jup_camo_ob_11h","0x296a76ee7f0a92c5"},
        {39369,"jup_camo_ob_11i","0x296a75ee7f0a9112"},
        {39370,"jup_camo_ob_11j","0x296a74ee7f0a8f5f"},
        {39371,"jup_camo_ob_11k","0x296a73ee7f0a8dac"},
        {39372,"jup_camo_ob_11l","0x296a72ee7f0a8bf9"},
        {52300,"jup_camo_ob_11m","0x296a71ee7f0a8a46"},
        {52301,"jup_camo_ob_11n","0x296a70ee7f0a8893"},
        {81721,"jup_camo_ob_n6908_13","0x27931b7684174e29"},
    }},
    {name="Events",title="jup",rows={
        {44180,"jup_camo_eventsa","0x7990545e9f19fa63"},
        {51924,"jup_camo_eventsaa","0x2a395ec85923d166"},
        {51925,"jup_camo_eventsab","0x2a395dc85923cfb3"},
        {51926,"jup_camo_eventsac","0x2a395cc85923ce00"},
        {51927,"jup_camo_eventsad","0x2a3963c85923d9e5"},
        {51928,"jup_camo_eventsae","0x2a3962c85923d832"},
        {45912,"jup_camo_eventsb","0x7990555e9f19fc16"},
        {46050,"jup_camo_eventse","0x7990585e9f1a012f"},
        {45913,"jup_camo_eventsf","0x7990595e9f1a02e2"},
        {46051,"jup_camo_eventsg","0x79905a5e9f1a0495"},
        {46052,"jup_camo_eventsh","0x79905b5e9f1a0648"},
        {46053,"jup_camo_eventsi","0x79905c5e9f1a07fb"},
        {46054,"jup_camo_eventsj","0x79905d5e9f1a09ae"},
        {46055,"jup_camo_eventsk","0x79905e5e9f1a0b61"},
        {46060,"jup_camo_eventsp","0x7990435e9f19dd80"},
        {48108,"jup_camo_eventsr","0x7990455e9f19e0e6"},
        {48109,"jup_camo_eventss","0x7990465e9f19e299"},
        {48110,"jup_camo_eventst","0x7990475e9f19e44c"},
        {48111,"jup_camo_eventsu","0x7990485e9f19e5ff"},
        {48112,"jup_camo_eventsv","0x7990495e9f19e7b2"},
        {48113,"jup_camo_eventsw","0x79904a5e9f19e965"},
        {48115,"jup_camo_eventsy","0x79904c5e9f19eccb"},
        {48116,"jup_camo_eventsz","0x79904d5e9f19ee7e"},
        {53912,"jup_camo_n2919_2","0x003c24f9f345478f"},
        {56474,"jup_camo_n3906_2","0x3b5f84ad6c9b9946"},
        {56475,"jup_camo_n3917_6","0x31c8efa49227e8a8"},
        {56443,"jup_camo_n3918_7","0x3ba409a498135c16"},
        {56444,"jup_camo_n3920_8","0x15c22cbf4a632ddc"},
        {56735,"jup_camo_n3921_8","0x0be685bf4476cad7"},
        {58017,"jup_camo_n3924_1","0x373cd1bf5d04b4fb"},
        {58303,"jup_camo_n3938_1","0x26578bb67ecfc89a"},
        {57664,"jup_camo_n4920_6","0x170d2349b31967ad"},
        {65342,"jup_camo_n4922_2","0x28376949bcc6e7df"},
        {57663,"jup_camo_n4923_6","0x32ec1c49c36b5008"},
        {65340,"jup_camo_n4924_1","0x766c0049a130ae34"},
        {57661,"jup_camo_n4927_1","0x0fbe6749af581939"},
        {57660,"jup_camo_n4927_2","0x0fbe6449af581420"},
        {57659,"jup_camo_n4927_3","0x0fbe6549af5815d3"},
        {57658,"jup_camo_n4927_4","0x0fbe6a49af581e52"},
        {57657,"jup_camo_n4927_5","0x0fbe6b49af582005"},
        {57656,"jup_camo_n4927_6","0x0fbe6849af581aec"},
        {57655,"jup_camo_n4927_7","0x0fbe6949af581c9f"},
        {65343,"jup_camo_n4935_1","0x20a3c9528d8d352e"},
        {65345,"jup_camo_n4942_1","0x305eee385fafa700"},
        {65344,"jup_camo_n4943_1","0x3b1427386654f2db"},
        {69212,"jup_camo_n4945_2","0x29e9d6385ca75ff8"},
        {69213,"jup_camo_n4945_3","0x29e9d7385ca761ab"},
        {69214,"jup_camo_n4945_4","0x29e9dc385ca76a2a"},
        {68831,"jup_camo_n5918_1","0x2e78873a70e99f42"},
        {79899,"jup_camo_n5920_10","0x5068985ab776c503"},
        {79900,"jup_camo_n5920_14","0x50689c5ab776cbcf"},
        {79901,"jup_camo_n5920_15","0x50689b5ab776ca1c"},
        {70840,"jup_camo_n5920_7","0x3e346331a49d6aa7"},
        {68830,"jup_camo_n5922_1","0x2d0a13319aefd977"},
        {68829,"jup_camo_n5924_1","0x5ed57d31b68614d5"},
        {68828,"jup_camo_n5926_1","0x4dab2f31acd8870b"},
        {68827,"jup_camo_n5930_10","0x5fdb0e25cb5d1854"},
        {68834,"jup_camo_n5930_11","0x5fdb0f25cb5d1a07"},
        {68833,"jup_camo_n5930_12","0x5fdb1025cb5d1bba"},
        {68832,"jup_camo_n5930_13","0x5fdb1125cb5d1d6d"},
        {70842,"jup_camo_n5931_1","0x116f9828b615a807"},
        {83048,"jup_camo_n6905_1","0x080e1ac1fdec8553"},
        {70096,"jup_camo_n6912_1","0x7ec779cacd413c6f"},
        {82117,"jup_camo_n6914_7","0x34d27dcaec73973b"},
        {82118,"jup_camo_n6915_1","0x2a1dcacae5cf2f12"},
        {82831,"jup_camo_n6916_10","0x33cebabe1da93429"},
        {82122,"jup_camo_n6916_12","0x33ceb8be1da930c3"},
        {82121,"jup_camo_n6916_13","0x33ceb7be1da92f10"},
        {82119,"jup_camo_n6916_7","0x22cf1bcae20df6b5"},
        {82833,"jup_camo_n6916_8","0x22cf1ccae20df868"},
        {82832,"jup_camo_n6916_9","0x22cf1dcae20dfa1b"},
        {82120,"jup_camo_n6917_1","0x18f37ccadc21a148"},
        {81723,"jup_camo_n6918_1","0x55741fcafe5d2881"},
        {81724,"jup_camo_n6918_2","0x55741ccafe5d2368"},
        {81725,"jup_camo_n6918_6","0x557420cafe5d2a34"},
        {83044,"jup_camo_n6922_1","0x33b477d3c0430878"},
        {83045,"jup_camo_n6922_2","0x33b47ad3c0430d91"},
        {83046,"jup_camo_n6922_3","0x33b479d3c0430bde"},
        {83047,"jup_camo_n6922_4","0x33b47cd3c04310f7"},
        {53555,"jup_camo_special_01a","0x67f9d6347edf12ed"},
        {52142,"jup_camo_specialj","0x4ac53204fbe118b2"},
        {52143,"jup_camo_specialk","0x4ac53304fbe11a65"},
        {52144,"jup_camo_speciall","0x4ac52c04fbe10e80"},
        {52148,"jup_camo_specialp","0x4ac54804fbe13e14"},
    }},
    {name="Foliage",title="jup",rows={
        {43858,"jup_camo_ob_iw9_13f","0x1345cde4c0af6001"},
        {43881,"jup_camo_ob_iw9_14f","0x132dcbe4c09acaba"},
        {43935,"jup_camo_ob_iw9_1n","0x7518cf8c97194d76"},
        {43941,"jup_camo_ob_iw9_1t","0x7518c58c97193c78"},
        {43958,"jup_camo_ob_iw9_2n","0x7522d18c9721a561"},
        {43981,"jup_camo_ob_iw9_3n","0x751faf8c971f35c4"},
        {43989,"jup_camo_ob_iw9_3v","0x751fb78c971f435c"},
        {44003,"jup_camo_ob_iw9_4m","0x750eb28c9710c7aa"},
        {44004,"jup_camo_ob_iw9_4n","0x750eb18c9710c5f7"},
        {44027,"jup_camo_ob_iw9_5n","0x750bcf8c970ec31a"},
        {44033,"jup_camo_ob_iw9_5t","0x750bb58c970e96ec"},
        {44050,"jup_camo_ob_iw9_6n","0x7515b18c9716e4a5"},
        {44072,"jup_camo_ob_iw9_7m","0x7511d28c971333e1"},
        {44073,"jup_camo_ob_iw9_7n","0x7511cf8c97132ec8"},
    }},
    {name="Stone Formations/Natural Colors",title="jup",rows={
        {32969,"jup_camo_15a","0x259af6662ae9ee32"},
        {39407,"jup_camo_ob_15a","0x295d65ee7effeb86"},
    }},
    {name="Fun",title="jup",rows={
        {45904,"jup_camo_iw9_v_11","0x7e685d51a87aad04"},
        {45905,"jup_camo_iw9_v_12","0x7e686051a87ab21d"},
        {45909,"jup_camo_iw9_w_01","0x27ff0d4a0d0dd30c"},
        {56469,"jup_camo_n3907_23","0x519a5fa929e61366"},
        {56463,"jup_camo_n3908_13","0x060b5fe48f044746"},
        {56730,"jup_camo_n3909_23","0x307f5fd945934310"},
        {58726,"jup_camo_n3910_13","0x0b11076ca2bd3b85"},
        {62637,"jup_camo_n4908_13","0x47ded0384ad52f77"},
        {62636,"jup_camo_n4908_23","0x47db48384ad21288"},
        {62632,"jup_camo_n4910_13","0x1796a8b2ab1b90b8"},
        {62631,"jup_camo_n4910_23","0x179a30b2ab1eada7"},
        {70844,"jup_camo_n5908_10","0x66f5e3fa545b68d5"},
        {82100,"jup_camo_n6907_12","0x73a6b0b2e9b8fcbd"},
        {43789,"jup_camo_ob_iw9_10f","0x133b9be4c0a6b686"},
        {43793,"jup_camo_ob_iw9_10j","0x133ba7e4c0a6caea"},
        {43796,"jup_camo_ob_iw9_10m","0x133ba2e4c0a6c26b"},
        {43802,"jup_camo_ob_iw9_10s","0x133bb0e4c0a6da35"},
        {43816,"jup_camo_ob_iw9_11j","0x133ec9e4c0a93a87"},
        {43819,"jup_camo_ob_iw9_11m","0x133ec6e4c0a9356e"},
        {43820,"jup_camo_ob_iw9_11n","0x133ec5e4c0a933bb"},
        {43821,"jup_camo_ob_iw9_11o","0x133ec4e4c0a93208"},
        {43825,"jup_camo_ob_iw9_11s","0x133eb0e4c0a9100c"},
        {43828,"jup_camo_ob_iw9_11v","0x133eade4c0a90af3"},
        {43839,"jup_camo_ob_iw9_12j","0x13419fe4c0ab2900"},
        {43844,"jup_camo_ob_iw9_12o","0x1341a4e4c0ab317f"},
        {43845,"jup_camo_ob_iw9_12p","0x1341b9e4c0ab552e"},
        {43849,"jup_camo_ob_iw9_12t","0x1341bde4c0ab5bfa"},
        {43851,"jup_camo_ob_iw9_12v","0x1341bbe4c0ab5894"},
        {43885,"jup_camo_ob_iw9_14j","0x132dbfe4c09ab656"},
        {43891,"jup_camo_ob_iw9_14p","0x132db5e4c09aa558"},
        {43895,"jup_camo_ob_iw9_14t","0x132db9e4c09aac24"},
        {43911,"jup_camo_ob_iw9_15m","0x1330a6e4c09cc1b2"},
        {43938,"jup_camo_ob_iw9_1q","0x7518ca8c971944f7"},
        {43940,"jup_camo_ob_iw9_1s","0x7518cc8c9719485d"},
        {43942,"jup_camo_ob_iw9_1u","0x7518c68c97193e2b"},
        {43944,"jup_camo_ob_iw9_1w","0x7518c88c97194191"},
        {43963,"jup_camo_ob_iw9_2s","0x7522bc8c972181b2"},
        {43966,"jup_camo_ob_iw9_2v","0x7522b98c97217c99"},
        {43973,"jup_camo_ob_iw9_3f","0x751fa78c971f282c"},
        {43986,"jup_camo_ob_iw9_3s","0x751fb48c971f3e43"},
        {44006,"jup_camo_ob_iw9_4p","0x750eb78c9710d029"},
        {44010,"jup_camo_ob_iw9_4t","0x750ebb8c9710d6f5"},
        {44012,"jup_camo_ob_iw9_4v","0x750eb98c9710d38f"},
        {44019,"jup_camo_ob_iw9_5f","0x750bc78c970eb582"},
        {44042,"jup_camo_ob_iw9_6f","0x7515b98c9716f23d"},
        {44049,"jup_camo_ob_iw9_6m","0x7515ae8c9716df8c"},
        {44052,"jup_camo_ob_iw9_6p","0x7515c38c9717033b"},
        {44065,"jup_camo_ob_iw9_7f","0x7511c78c97132130"},
        {44069,"jup_camo_ob_iw9_7j","0x7511d38c97133594"},
        {44075,"jup_camo_ob_iw9_7p","0x7511bd8c97131032"},
        {44079,"jup_camo_ob_iw9_7t","0x7511b98c97130966"},
        {44081,"jup_camo_ob_iw9_7v","0x7511b78c97130600"},
        {44104,"jup_camo_ob_iw9_8v","0x7537b98c9733d8a3"},
        {44115,"jup_camo_ob_iw9_9j","0x7533d38c97301bfa"},
        {44118,"jup_camo_ob_iw9_9m","0x7533ce8c9730137b"},
        {44121,"jup_camo_ob_iw9_9p","0x7533b98c972fefcc"},
        {70846,"jup_camo_ob_n5910_10","0x548447529c38152a"},
        {81722,"jup_camo_ob_n6908_12","0x27931a7684174c76"},
    }},
    {name="Geometric",title="jup",rows={
        {45903,"jup_camo_iw9_v_10","0x7e685e51a87aaeb7"},
        {45906,"jup_camo_iw9_v_13","0x7e685f51a87ab06a"},
        {62638,"jup_camo_n4908_12","0x47decf384ad52dc4"},
        {62633,"jup_camo_n4910_12","0x1796a9b2ab1b926b"},
        {43788,"jup_camo_ob_iw9_10e","0x133b9ae4c0a6b4d3"},
        {43805,"jup_camo_ob_iw9_10v","0x133babe4c0a6d1b6"},
        {43811,"jup_camo_ob_iw9_11e","0x133ebee4c0a927d6"},
        {43826,"jup_camo_ob_iw9_11t","0x133eafe4c0a90e59"},
        {43834,"jup_camo_ob_iw9_12e","0x1341aee4c0ab427d"},
        {43857,"jup_camo_ob_iw9_13e","0x1345cae4c0af5ae8"},
        {43866,"jup_camo_ob_iw9_13n","0x1345c5e4c0af5269"},
        {43874,"jup_camo_ob_iw9_13v","0x1345bde4c0af44d1"},
        {43880,"jup_camo_ob_iw9_14e","0x132dcae4c09ac907"},
        {43903,"jup_camo_ob_iw9_15e","0x1330aee4c09ccf4a"},
        {43915,"jup_camo_ob_iw9_15q","0x1330bae4c09ce3ae"},
        {43926,"jup_camo_ob_iw9_1e","0x7518d68c9719595b"},
        {43949,"jup_camo_ob_iw9_2e","0x7522c68c972192b0"},
        {43960,"jup_camo_ob_iw9_2p","0x7522bb8c97217fff"},
        {43972,"jup_camo_ob_iw9_3e","0x751faa8c971f2d45"},
        {43995,"jup_camo_ob_iw9_4e","0x750eaa8c9710ba12"},
        {43996,"jup_camo_ob_iw9_4f","0x750ea98c9710b85f"},
        {44018,"jup_camo_ob_iw9_5e","0x750bc68c970eb3cf"},
        {44041,"jup_camo_ob_iw9_6e","0x7515b68c9716ed24"},
        {44056,"jup_camo_ob_iw9_6t","0x7515c78c97170a07"},
        {44058,"jup_camo_ob_iw9_6v","0x7515c98c97170d6d"},
        {44064,"jup_camo_ob_iw9_7e","0x7511ca8c97132649"},
        {44078,"jup_camo_ob_iw9_7s","0x7511bc8c97130e7f"},
        {44087,"jup_camo_ob_iw9_8e","0x7537aa8c9733bf26"},
        {44110,"jup_camo_ob_iw9_9e","0x7533c68c973005e3"},
    }},
    {name="Glitch Milspec",title="jup",rows={
        {32524,"jup_camo_09a","0x2ccf1f662e952e25"},
        {32525,"jup_camo_09b","0x2ccf1c662e95290c"},
        {32526,"jup_camo_09c","0x2ccf1d662e952abf"},
        {32527,"jup_camo_09d","0x2ccf1a662e9525a6"},
        {32528,"jup_camo_09e","0x2ccf1b662e952759"},
        {32529,"jup_camo_09f","0x2ccf18662e952240"},
        {32530,"jup_camo_09g","0x2ccf19662e9523f3"},
        {32531,"jup_camo_09h","0x2ccf26662e953a0a"},
        {32532,"jup_camo_09i","0x2ccf27662e953bbd"},
        {56462,"jup_camo_n3908_12","0x060b60e48f0448f9"},
        {56727,"jup_camo_n3910_12","0x0b11066ca2bd39d2"},
        {70843,"jup_camo_n5908_20","0x66f969fa545e825e"},
        {82099,"jup_camo_n6907_13","0x73a6afb2e9b8fb0a"},
        {82103,"jup_camo_n6908_26","0x20f79cb94c3b8ae9"},
        {39338,"jup_camo_ob_09a","0x30e29eee82ef9dd1"},
        {39339,"jup_camo_ob_09b","0x30e29bee82ef98b8"},
        {39340,"jup_camo_ob_09c","0x30e29cee82ef9a6b"},
        {39341,"jup_camo_ob_09d","0x30e2a1ee82efa2ea"},
        {39342,"jup_camo_ob_09e","0x30e2a2ee82efa49d"},
        {39343,"jup_camo_ob_09f","0x30e29fee82ef9f84"},
        {39344,"jup_camo_ob_09g","0x30e2a0ee82efa137"},
        {39345,"jup_camo_ob_09h","0x30e295ee82ef8e86"},
        {39346,"jup_camo_ob_09i","0x30e296ee82ef9039"},
        {70845,"jup_camo_ob_n5910_20","0x5480c1529c34fba1"},
    }},
    {name="Glittery Flats",title="jup",rows={
        {32535,"jup_camo_10a","0x2589fa662adb81cb"},
        {32536,"jup_camo_10b","0x2589fb662adb837e"},
        {32537,"jup_camo_10c","0x2589fc662adb8531"},
        {32538,"jup_camo_10d","0x2589fd662adb86e4"},
        {32539,"jup_camo_10e","0x2589fe662adb8897"},
        {32540,"jup_camo_10f","0x2589ff662adb8a4a"},
        {32541,"jup_camo_10g","0x258a00662adb8bfd"},
        {32542,"jup_camo_10h","0x2589f1662adb7280"},
        {32543,"jup_camo_10i","0x2589f2662adb7433"},
        {32544,"jup_camo_10j","0x2589f3662adb75e6"},
        {32545,"jup_camo_10k","0x2589f4662adb7799"},
        {32546,"jup_camo_10l","0x2589f5662adb794c"},
        {39349,"jup_camo_ob_10a","0x296799ee7f089867"},
        {39350,"jup_camo_ob_10b","0x29679aee7f089a1a"},
        {39351,"jup_camo_ob_10c","0x29679bee7f089bcd"},
        {39352,"jup_camo_ob_10d","0x296794ee7f088fe8"},
        {39353,"jup_camo_ob_10e","0x296795ee7f08919b"},
        {39354,"jup_camo_ob_10f","0x296796ee7f08934e"},
        {39355,"jup_camo_ob_10g","0x296797ee7f089501"},
        {39356,"jup_camo_ob_10h","0x296790ee7f08891c"},
        {39357,"jup_camo_ob_10i","0x296791ee7f088acf"},
        {39358,"jup_camo_ob_10j","0x296792ee7f088c82"},
        {39359,"jup_camo_ob_10k","0x296793ee7f088e35"},
        {39360,"jup_camo_ob_10l","0x29678cee7f088250"},
    }},
    {name="Gradients",title="jup",rows={
        {33000,"jup_camo_21a","0x3ea9856638d7d063"},
        {39467,"jup_camo_ob_21a","0x42f3e4ee8d614c1f"},
    }},
    {name="Graphical",title="jup",rows={
        {33347,"jup_camo_03a","0x2ce343662ea6145b"},
        {33348,"jup_camo_03b","0x2ce344662ea6160e"},
        {33349,"jup_camo_03c","0x2ce345662ea617c1"},
        {33350,"jup_camo_03d","0x2ce346662ea61974"},
        {33351,"jup_camo_03e","0x2ce347662ea61b27"},
        {33352,"jup_camo_03f","0x2ce348662ea61cda"},
        {33353,"jup_camo_03g","0x2ce349662ea61e8d"},
        {33354,"jup_camo_03h","0x2ce33a662ea60510"},
        {53827,"jup_camo_03p","0x2ce332662ea5f778"},
        {56466,"jup_camo_n3907_25","0x519a61a929e616cc"},
        {57053,"jup_camo_n3907_36","0x5196f2a929e32458"},
        {56465,"jup_camo_n3908_10","0x060b5ee48f044593"},
        {57054,"jup_camo_n3909_36","0x307be2d9459038d2"},
        {57615,"jup_camo_n3909_38","0x307be4d945903c38"},
        {56729,"jup_camo_n3910_10","0x0b11046ca2bd366c"},
        {62626,"jup_camo_n4907_10","0x55e60b95cc595e21"},
        {62618,"jup_camo_n4909_10","0x729c074259e771eb"},
        {82097,"jup_camo_n6907_24","0x739c98b2e9b07f70"},
        {82107,"jup_camo_n6908_11","0x20ed2db94c3279c7"},
        {39280,"jup_camo_ob_03a","0x30c0a2ee82d2be37"},
        {39281,"jup_camo_ob_03b","0x30c0a3ee82d2bfea"},
        {39282,"jup_camo_ob_03c","0x30c0a4ee82d2c19d"},
        {39283,"jup_camo_ob_03d","0x30c09dee82d2b5b8"},
        {39284,"jup_camo_ob_03e","0x30c09eee82d2b76b"},
        {39285,"jup_camo_ob_03f","0x30c09fee82d2b91e"},
        {39286,"jup_camo_ob_03g","0x30c0a0ee82d2bad1"},
        {39287,"jup_camo_ob_03h","0x30c099ee82d2aeec"},
        {53831,"jup_camo_ob_03p","0x30c0b1ee82d2d7b4"},
    }},
    {name="Cute Critters",title="jup",rows={
        {53825,"jup_camo_26a","0x3ec18d6638ec6fdc"},
        {53826,"jup_camo_26b","0x3ec1906638ec74f5"},
        {56473,"jup_camo_n3907_10","0x51906ca929ddd4f8"},
        {56470,"jup_camo_n3907_13","0x51906fa929ddda11"},
        {56468,"jup_camo_n3907_24","0x519a62a929e6187f"},
        {56734,"jup_camo_n3909_10","0x308268d945958832"},
        {56731,"jup_camo_n3909_13","0x308267d94595867f"},
        {57616,"jup_camo_n3909_37","0x307be3d945903a85"},
        {62623,"jup_camo_n4907_13","0x55e60895cc595908"},
        {62640,"jup_camo_n4908_10","0x47ded1384ad5312a"},
        {62615,"jup_camo_n4909_13","0x729c084259e7739e"},
        {62635,"jup_camo_n4910_10","0x1796abb2ab1b95d1"},
        {68803,"jup_camo_n5907_26","0x3815ede24701a99b"},
        {68811,"jup_camo_n5909_26","0x639e1df52b827f89"},
        {82098,"jup_camo_n6907_23","0x739c9fb2e9b08b55"},
        {82108,"jup_camo_n6908_10","0x20ed2cb94c327814"},
        {53829,"jup_camo_ob_26a","0x42effcee8d5d8c10"},
        {53830,"jup_camo_ob_26b","0x42efffee8d5d9129"},
    }},
    {name="Skeletal",title="jup",rows={
        {32930,"jup_camo_06a","0x2cf43f662eb480c2"},
        {32931,"jup_camo_06b","0x2cf43e662eb47f0f"},
        {32932,"jup_camo_06c","0x2cf43d662eb47d5c"},
        {32933,"jup_camo_06d","0x2cf43c662eb47ba9"},
        {32934,"jup_camo_06e","0x2cf43b662eb479f6"},
        {32935,"jup_camo_06f","0x2cf43a662eb47843"},
        {32936,"jup_camo_06g","0x2cf439662eb47690"},
        {32937,"jup_camo_06h","0x2cf448662eb4900d"},
        {32938,"jup_camo_06i","0x2cf447662eb48e5a"},
        {32939,"jup_camo_06j","0x2cf446662eb48ca7"},
        {39310,"jup_camo_ob_06a","0x30b5aeee82c8cb16"},
        {39311,"jup_camo_ob_06b","0x30b5adee82c8c963"},
        {39312,"jup_camo_ob_06c","0x30b5acee82c8c7b0"},
        {39313,"jup_camo_ob_06d","0x30b5b3ee82c8d395"},
        {39314,"jup_camo_ob_06e","0x30b5b2ee82c8d1e2"},
        {39315,"jup_camo_ob_06f","0x30b5b1ee82c8d02f"},
        {39316,"jup_camo_ob_06g","0x30b5b0ee82c8ce7c"},
        {39317,"jup_camo_ob_06h","0x30b5b7ee82c8da61"},
        {39318,"jup_camo_ob_06i","0x30b5b6ee82c8d8ae"},
        {39319,"jup_camo_ob_06j","0x30b5b5ee82c8d6fb"},
    }},
    {name="Lines",title="jup",rows={
        {32940,"jup_camo_08a","0x2cd243662e97a128"},
        {68808,"jup_camo_n5907_12","0x381957e247049390"},
        {68816,"jup_camo_n5909_12","0x63942ff52b7a499a"},
        {82096,"jup_camo_n6907_25","0x739c99b2e9b08123"},
        {82104,"jup_camo_n6908_25","0x20f799b94c3b85d0"},
        {39330,"jup_camo_ob_08a","0x30e5c2ee82f210d4"},
    }},
    {name="Neapolitan",title="jup",rows={
        {32957,"jup_camo_13a","0x2594ea662ae56e20"},
        {32958,"jup_camo_13b","0x2594ed662ae57339"},
        {32959,"jup_camo_13c","0x2594ec662ae57186"},
        {32960,"jup_camo_13d","0x2594ef662ae5769f"},
        {32961,"jup_camo_13e","0x2594ee662ae574ec"},
        {32962,"jup_camo_13f","0x2594f1662ae57a05"},
        {32964,"jup_camo_13h","0x2594f3662ae57d6b"},
        {32965,"jup_camo_13i","0x2594f2662ae57bb8"},
        {32966,"jup_camo_13j","0x2594f5662ae580d1"},
        {32967,"jup_camo_13k","0x2594f4662ae57f1e"},
        {32968,"jup_camo_13l","0x2594f7662ae58437"},
        {51917,"jup_camo_13m","0x2594f6662ae58284"},
        {39382,"jup_camo_ob_13a","0x297189ee7f10d1bc"},
        {39383,"jup_camo_ob_13b","0x29718cee7f10d6d5"},
        {39384,"jup_camo_ob_13c","0x29718bee7f10d522"},
        {39385,"jup_camo_ob_13d","0x297186ee7f10cca3"},
        {39386,"jup_camo_ob_13e","0x297185ee7f10caf0"},
        {39387,"jup_camo_ob_13f","0x297188ee7f10d009"},
        {39389,"jup_camo_ob_13h","0x297192ee7f10e107"},
        {39390,"jup_camo_ob_13i","0x297191ee7f10df54"},
        {39391,"jup_camo_ob_13j","0x297194ee7f10e46d"},
        {39392,"jup_camo_ob_13k","0x297193ee7f10e2ba"},
        {39393,"jup_camo_ob_13l","0x29718eee7f10da3b"},
        {52297,"jup_camo_ob_13m","0x29718dee7f10d888"},
    }},
    {name="Cliffside",title="jup",rows={
        {56471,"jup_camo_n3907_12","0x51906ea929ddd85e"},
        {56732,"jup_camo_n3909_12","0x308266d9459584cc"},
        {43798,"jup_camo_ob_iw9_10o","0x133ba4e4c0a6c5d1"},
        {43936,"jup_camo_ob_iw9_1o","0x7518d08c97194f29"},
        {43959,"jup_camo_ob_iw9_2o","0x7522d08c9721a3ae"},
        {43982,"jup_camo_ob_iw9_3o","0x751fb08c971f3777"},
        {44005,"jup_camo_ob_iw9_4o","0x750eb08c9710c444"},
        {44028,"jup_camo_ob_iw9_5o","0x750bd08c970ec4cd"},
        {44051,"jup_camo_ob_iw9_6o","0x7515b08c9716e2f2"},
        {44074,"jup_camo_ob_iw9_7o","0x7511d08c9713307b"},
        {44097,"jup_camo_ob_iw9_8o","0x7537b08c9733c958"},
        {44120,"jup_camo_ob_iw9_9o","0x7533d08c973016e1"},
    }},
    {name="Weapon Prestige",title="jup",rows={
        {63797,"jup_camo_iw9_prest_01_acharlie300","0x68e8b81dfff29ad2"},
        {63876,"jup_camo_iw9_prest_02_acharlie300","0x3f03bb8fb9c045ff"},
        {68142,"jup_camo_iw9_prest_03_acharlie300","0x601abfcadbed93e4"},
        {68287,"jup_camo_iw9_prest_04_acharlie300","0x29d63cd2586c9d29"},
    }},
    {name="Psychedelics",title="jup",rows={
        {32993,"jup_camo_20d","0x3ead6e6638db9225"},
        {32995,"jup_camo_20f","0x3ead6c6638db8ebf"},
        {32996,"jup_camo_20g","0x3ead6b6638db8d0c"},
        {32997,"jup_camo_20h","0x3ead726638db98f1"},
        {56472,"jup_camo_n3907_11","0x51906da929ddd6ab"},
        {56467,"jup_camo_n3907_26","0x519a64a929e61be5"},
        {56733,"jup_camo_n3909_11","0x308269d9459589e5"},
        {57614,"jup_camo_n3909_39","0x307be5d945903deb"},
        {62621,"jup_camo_n4907_24","0x55e98d95cc5c70de"},
        {62619,"jup_camo_n4907_26","0x55e98b95cc5c6d78"},
        {62613,"jup_camo_n4909_24","0x7291f94259df059c"},
        {62611,"jup_camo_n4909_26","0x7291fb4259df0902"},
        {68805,"jup_camo_n5907_24","0x3815efe24701ad01"},
        {68804,"jup_camo_n5907_25","0x3815eee24701ab4e"},
        {68813,"jup_camo_n5909_24","0x639e1bf52b827c23"},
        {68812,"jup_camo_n5909_25","0x639e1af52b827a70"},
        {82101,"jup_camo_n6907_11","0x73a6adb2e9b8f7a4"},
        {82105,"jup_camo_n6908_24","0x20f79ab94c3b8783"},
        {39460,"jup_camo_ob_20d","0x42f705ee8d63ba09"},
        {39462,"jup_camo_ob_20f","0x42f703ee8d63b6a3"},
        {39463,"jup_camo_ob_20g","0x42f702ee8d63b4f0"},
        {39464,"jup_camo_ob_20h","0x42f711ee8d63ce6d"},
    }},
    {name="Ranked",title="jup",rows={
        {46056,"jup_camo_eventsl","0x79905f5e9f1a0d14"},
        {46057,"jup_camo_eventsm","0x7990605e9f1a0ec7"},
        {46058,"jup_camo_eventsn","0x7990615e9f1a107a"},
        {56736,"jup_camo_n3913_4","0x104dbda47f8571f2"},
        {56451,"jup_camo_n3914_19","0x6734058b128d7b23"},
        {56450,"jup_camo_n3914_20","0x673e7e8b12969d43"},
        {56449,"jup_camo_n3914_21","0x673e7d8b12969b90"},
        {56448,"jup_camo_n3914_22","0x673e808b1296a0a9"},
        {56447,"jup_camo_n3914_23","0x673e7f8b12969ef6"},
        {56446,"jup_camo_n3914_24","0x673e828b1296a40f"},
        {56452,"jup_camo_n3914_4","0x179cf4a483479167"},
        {62628,"jup_camo_n4917_4","0x47c3fc6209f7a8b5"},
        {62627,"jup_camo_n4918_10","0x37ff5b6d36920bf9"},
        {68824,"jup_camo_n5914_19","0x3add4b6c4b58ba1d"},
        {68823,"jup_camo_n5914_20","0x3ad9bc6c4b559149"},
        {68822,"jup_camo_n5914_21","0x3ad9bb6c4b558f96"},
        {68821,"jup_camo_n5914_22","0x3ad9ba6c4b558de3"},
        {68820,"jup_camo_n5914_23","0x3ad9b96c4b558c30"},
        {68819,"jup_camo_n5914_24","0x3ad9c06c4b559815"},
        {68825,"jup_camo_n5914_4","0x4f19a83a82d25555"},
        {68826,"jup_camo_n5915_4","0x59ce5f3a8976c44a"},
        {82109,"jup_camo_n6910_10","0x5b5e06adabc0a2cb"},
        {82115,"jup_camo_n6911_19","0x03ab49a60f3c1725"},
        {82114,"jup_camo_n6911_20","0x03a84aa60f39e301"},
        {82113,"jup_camo_n6911_21","0x03a849a60f39e14e"},
        {82112,"jup_camo_n6911_22","0x03a848a60f39df9b"},
        {82111,"jup_camo_n6911_23","0x03a847a60f39dde8"},
        {82110,"jup_camo_n6911_24","0x03a84ea60f39e9cd"},
        {82116,"jup_camo_n6911_4","0x097c33cad3e5b07d"},
        {52045,"jup_camo_rankedm","0x6fd43712ce74b3ed"},
        {52150,"jup_camo_rankedn","0x6fd43412ce74aed4"},
        {52151,"jup_camo_rankedo","0x6fd43512ce74b087"},
        {52152,"jup_camo_rankedp","0x6fd41a12ce7482a6"},
        {52153,"jup_camo_rankedq","0x6fd41b12ce748459"},
        {52154,"jup_camo_rankedr","0x6fd41812ce747f40"},
        {52155,"jup_camo_rankeds","0x6fd41912ce7480f3"},
        {52156,"jup_camo_rankedt","0x6fd41e12ce748972"},
        {52157,"jup_camo_rankedu","0x6fd41f12ce748b25"},
    }},
    {name="Reptile",title="jup",rows={
        {62625,"jup_camo_n4907_11","0x55e60a95cc595c6e"},
        {62617,"jup_camo_n4909_11","0x729c064259e77038"},
        {43792,"jup_camo_ob_iw9_10i","0x133ba6e4c0a6c937"},
        {43815,"jup_camo_ob_iw9_11i","0x133ecae4c0a93c3a"},
        {43838,"jup_camo_ob_iw9_12i","0x1341a2e4c0ab2e19"},
        {43860,"jup_camo_ob_iw9_13h","0x1345c7e4c0af55cf"},
        {43861,"jup_camo_ob_iw9_13i","0x1345c6e4c0af541c"},
        {43865,"jup_camo_ob_iw9_13m","0x1345c2e4c0af4d50"},
        {43908,"jup_camo_ob_iw9_15j","0x1330a1e4c09cb933"},
        {43930,"jup_camo_ob_iw9_1i","0x7518d28c9719528f"},
        {43934,"jup_camo_ob_iw9_1m","0x7518ce8c97194bc3"},
        {43953,"jup_camo_ob_iw9_2i","0x7522d28c9721a714"},
        {43976,"jup_camo_ob_iw9_3i","0x751fae8c971f3411"},
        {43999,"jup_camo_ob_iw9_4i","0x750eae8c9710c0de"},
        {44022,"jup_camo_ob_iw9_5i","0x750bca8c970eba9b"},
        {44045,"jup_camo_ob_iw9_6i","0x7515aa8c9716d8c0"},
        {44068,"jup_camo_ob_iw9_7i","0x7511d68c97133aad"},
        {44091,"jup_camo_ob_iw9_8i","0x7537b68c9733d38a"},
        {44114,"jup_camo_ob_iw9_9i","0x7533d28c97301a47"},
    }},
    {name="Skulls",title="jup",rows={
        {43904,"jup_camo_ob_iw9_15f","0x1330ade4c09ccd97"},
        {43931,"jup_camo_ob_iw9_1j","0x7518d38c97195442"},
        {43954,"jup_camo_ob_iw9_2j","0x7522d58c9721ac2d"},
        {43977,"jup_camo_ob_iw9_3j","0x751fab8c971f2ef8"},
        {43983,"jup_camo_ob_iw9_3p","0x751fb58c971f3ff6"},
        {44000,"jup_camo_ob_iw9_4j","0x750ead8c9710bf2b"},
        {44102,"jup_camo_ob_iw9_8t","0x7537bb8c9733dc09"},
    }},
    {name="Solid Colors",title="jup",rows={
        {43794,"jup_camo_ob_iw9_10k","0x133ba8e4c0a6cc9d"},
        {43817,"jup_camo_ob_iw9_11k","0x133ec8e4c0a938d4"},
        {43840,"jup_camo_ob_iw9_12k","0x1341a0e4c0ab2ab3"},
        {43863,"jup_camo_ob_iw9_13k","0x1345c8e4c0af5782"},
        {43886,"jup_camo_ob_iw9_14k","0x132dc0e4c09ab809"},
        {43909,"jup_camo_ob_iw9_15k","0x1330a0e4c09cb780"},
        {43932,"jup_camo_ob_iw9_1k","0x7518d48c971955f5"},
        {43955,"jup_camo_ob_iw9_2k","0x7522d48c9721aa7a"},
        {43978,"jup_camo_ob_iw9_3k","0x751fac8c971f30ab"},
        {44001,"jup_camo_ob_iw9_4k","0x750eac8c9710bd78"},
        {44023,"jup_camo_ob_iw9_5j","0x750bcb8c970ebc4e"},
        {44024,"jup_camo_ob_iw9_5k","0x750bcc8c970ebe01"},
        {44047,"jup_camo_ob_iw9_6k","0x7515ac8c9716dc26"},
        {44070,"jup_camo_ob_iw9_7k","0x7511d48c97133747"},
        {44093,"jup_camo_ob_iw9_8k","0x7537b48c9733d024"},
        {44116,"jup_camo_ob_iw9_9k","0x7533d48c97301dad"},
    }},
    {name="Special",title="jup",rows={
        {53641,"jup_camo_b2068","0x561ef97df45b1e0d"},
        {53955,"jup_camo_b2068_5","0x5e37468f2b1ea739"},
        {46048,"jup_camo_eventsc","0x7990565e9f19fdc9"},
        {46049,"jup_camo_eventsd","0x7990575e9f19ff7c"},
        {56439,"jup_camo_n3925_1","0x2fee18bf59436ba0"},
        {56438,"jup_camo_n3929_5","0x466440bf1d088cd8"},
        {56437,"jup_camo_n3930_4","0x60d530b657616539"},
        {57626,"jup_camo_n3936_1","0x2ba3c9b638e805f4"},
        {62079,"jup_camo_n3939_1","0x2ccca4b681d81155"},
        {62629,"jup_camo_n4914_4","0x4074dd620635b208"},
        {57646,"jup_camo_n4931_6","0x43d1e052a1a11283"},
        {57645,"jup_camo_n4931_7","0x43d1df52a1a110d0"},
        {57644,"jup_camo_n4931_8","0x43d1ee52a1a12a4d"},
        {57738,"jup_camo_n4931_9","0x43d1ed52a1a1289a"},
        {57632,"jup_camo_n4933_25","0x5bfede56f8e2152c"},
        {57631,"jup_camo_n4933_26","0x5bfee156f8e21a45"},
        {57630,"jup_camo_n4933_27","0x5bfee056f8e21892"},
        {62630,"jup_camo_n4934_1","0x2b58e25294324aa9"},
        {68835,"jup_camo_n5923_1","0x22555a31944b671c"},
        {68836,"jup_camo_n5927_2","0x4582f931a85e7889"},
        {68679,"jup_camo_n5928_1","0x76ff09317bbd7479"},
        {45883,"jup_camo_rankeda","0x6fd42b12ce749f89"},
        {45884,"jup_camo_rankedb","0x6fd42812ce749a70"},
        {45885,"jup_camo_rankedc","0x6fd42912ce749c23"},
        {45886,"jup_camo_rankedd","0x6fd42e12ce74a4a2"},
        {45887,"jup_camo_rankede","0x6fd42f12ce74a655"},
        {45888,"jup_camo_rankedf","0x6fd42c12ce74a13c"},
        {45889,"jup_camo_rankedg","0x6fd42d12ce74a2ef"},
        {45890,"jup_camo_rankedh","0x6fd43212ce74ab6e"},
        {45891,"jup_camo_rankedi","0x6fd43312ce74ad21"},
        {45892,"jup_camo_rankedj","0x6fd43012ce74a808"},
        {45893,"jup_camo_rankedk","0x6fd43112ce74a9bb"},
        {45894,"jup_camo_rankedl","0x6fd43612ce74b23a"},
        {44179,"jup_camo_speciala","0x4ac53904fbe12497"},
        {47672,"jup_camo_specialg","0x4ac53704fbe12131"},
        {50228,"jup_camo_specialh","0x4ac53004fbe1154c"},
        {51713,"jup_camo_speciali","0x4ac53104fbe116ff"},
        {52145,"jup_camo_specialm","0x4ac52d04fbe11033"},
        {52147,"jup_camo_specialo","0x4ac52f04fbe11399"},
        {52149,"jup_camo_specialq","0x4ac54904fbe13fc7"},
        {52291,"jup_camo_specialr","0x4ac54a04fbe1417a"},
        {52292,"jup_camo_specials","0x4ac54b04fbe1432d"},
        {52293,"jup_camo_specialt","0x4ac54404fbe13748"},
        {52295,"jup_camo_specialv","0x4ac54604fbe13aae"},
        {53551,"jup_camo_specialw","0x4ac54704fbe13c61"},
        {53552,"jup_camo_specialx","0x4ac54004fbe1307c"},
        {53553,"jup_camo_specialy","0x4ac54104fbe1322f"},
        {53554,"jup_camo_specialz","0x4ac54204fbe133e2"},
    }},
    {name="Spray Paint",title="jup",rows={
        {45902,"jup_camo_iw9_v_09","0x7e64d151a8778949"},
        {43784,"jup_camo_ob_iw9_10a","0x133b9ee4c0a6bb9f"},
        {43799,"jup_camo_ob_iw9_10p","0x133bade4c0a6d51c"},
        {43800,"jup_camo_ob_iw9_10q","0x133baee4c0a6d6cf"},
        {43807,"jup_camo_ob_iw9_11a","0x133ec2e4c0a92ea2"},
        {43830,"jup_camo_ob_iw9_12a","0x1341aae4c0ab3bb1"},
        {43835,"jup_camo_ob_iw9_12f","0x1341abe4c0ab3d64"},
        {43853,"jup_camo_ob_iw9_13a","0x1345cee4c0af61b4"},
        {43872,"jup_camo_ob_iw9_13t","0x1345bbe4c0af416b"},
        {43876,"jup_camo_ob_iw9_14a","0x132dc6e4c09ac23b"},
        {43884,"jup_camo_ob_iw9_14i","0x132dbee4c09ab4a3"},
        {43888,"jup_camo_ob_iw9_14m","0x132dc2e4c09abb6f"},
        {43890,"jup_camo_ob_iw9_14o","0x132dc4e4c09abed5"},
        {43892,"jup_camo_ob_iw9_14q","0x132db6e4c09aa70b"},
        {43899,"jup_camo_ob_iw9_15a","0x1330aae4c09cc87e"},
        {43922,"jup_camo_ob_iw9_1a","0x7518da8c97196027"},
        {43937,"jup_camo_ob_iw9_1p","0x7518c98c97194344"},
        {43943,"jup_camo_ob_iw9_1v","0x7518c78c97193fde"},
        {43945,"jup_camo_ob_iw9_2a","0x7522ca8c9721997c"},
        {43964,"jup_camo_ob_iw9_2t","0x7522b78c97217933"},
        {43968,"jup_camo_ob_iw9_3a","0x751fa68c971f2679"},
        {43991,"jup_camo_ob_iw9_4a","0x750ea68c9710b346"},
        {44014,"jup_camo_ob_iw9_5a","0x750bc28c970ead03"},
        {44029,"jup_camo_ob_iw9_5p","0x750bb18c970e9020"},
        {44037,"jup_camo_ob_iw9_6a","0x7515b28c9716e658"},
        {44060,"jup_camo_ob_iw9_7a","0x7511ce8c97132d15"},
        {44083,"jup_camo_ob_iw9_8a","0x7537ae8c9733c5f2"},
        {44092,"jup_camo_ob_iw9_8j","0x7537b58c9733d1d7"},
        {44106,"jup_camo_ob_iw9_9a","0x7533ca8c97300caf"},
        {44125,"jup_camo_ob_iw9_9t","0x7533b58c972fe900"},
        {44127,"jup_camo_ob_iw9_9v","0x7533b78c972fec66"},
    }},
    {name="Stripes",title="jup",rows={
        {43791,"jup_camo_ob_iw9_10h","0x133ba5e4c0a6c784"},
        {43814,"jup_camo_ob_iw9_11h","0x133ecbe4c0a93ded"},
        {43837,"jup_camo_ob_iw9_12h","0x1341a1e4c0ab2c66"},
        {43847,"jup_camo_ob_iw9_12r","0x1341b7e4c0ab51c8"},
        {43867,"jup_camo_ob_iw9_13o","0x1345c4e4c0af50b6"},
        {43869,"jup_camo_ob_iw9_13q","0x1345bee4c0af4684"},
        {43883,"jup_camo_ob_iw9_14h","0x132dbde4c09ab2f0"},
        {43906,"jup_camo_ob_iw9_15h","0x1330a3e4c09cbc99"},
        {43907,"jup_camo_ob_iw9_15i","0x1330a2e4c09cbae6"},
        {43929,"jup_camo_ob_iw9_1h","0x7518d18c971950dc"},
        {43952,"jup_camo_ob_iw9_2h","0x7522d38c9721a8c7"},
        {43975,"jup_camo_ob_iw9_3h","0x751fad8c971f325e"},
        {43998,"jup_camo_ob_iw9_4h","0x750eaf8c9710c291"},
        {44009,"jup_camo_ob_iw9_4s","0x750eb48c9710cb10"},
        {44021,"jup_camo_ob_iw9_5h","0x750bc98c970eb8e8"},
        {44044,"jup_camo_ob_iw9_6h","0x7515ab8c9716da73"},
        {44046,"jup_camo_ob_iw9_6j","0x7515ad8c9716ddd9"},
        {44067,"jup_camo_ob_iw9_7h","0x7511d58c971338fa"},
        {44090,"jup_camo_ob_iw9_8h","0x7537b78c9733d53d"},
        {44113,"jup_camo_ob_iw9_9h","0x7533d18c97301894"},
    }},
    {name="Tiger",title="jup",rows={
        {43790,"jup_camo_ob_iw9_10g","0x133b9ce4c0a6b839"},
        {43797,"jup_camo_ob_iw9_10n","0x133ba3e4c0a6c41e"},
        {43813,"jup_camo_ob_iw9_11g","0x133ebce4c0a92470"},
        {43822,"jup_camo_ob_iw9_11p","0x133eb3e4c0a91525"},
        {43836,"jup_camo_ob_iw9_12g","0x1341ace4c0ab3f17"},
        {43859,"jup_camo_ob_iw9_13g","0x1345cce4c0af5e4e"},
        {43882,"jup_camo_ob_iw9_14g","0x132dcce4c09acc6d"},
        {43905,"jup_camo_ob_iw9_15g","0x1330ace4c09ccbe4"},
        {43918,"jup_camo_ob_iw9_15t","0x1330bfe4c09cec2d"},
        {43928,"jup_camo_ob_iw9_1g","0x7518d88c97195cc1"},
        {43951,"jup_camo_ob_iw9_2g","0x7522c88c97219616"},
        {43974,"jup_camo_ob_iw9_3g","0x751fa88c971f29df"},
        {43980,"jup_camo_ob_iw9_3m","0x751fb28c971f3add"},
        {43997,"jup_camo_ob_iw9_4g","0x750ea88c9710b6ac"},
        {44020,"jup_camo_ob_iw9_5g","0x750bc88c970eb735"},
        {44043,"jup_camo_ob_iw9_6g","0x7515b88c9716f08a"},
        {44066,"jup_camo_ob_iw9_7g","0x7511c88c971322e3"},
        {44089,"jup_camo_ob_iw9_8g","0x7537a88c9733bbc0"},
        {44112,"jup_camo_ob_iw9_9g","0x7533c88c97300949"},
    }},
    {name="Topographic",title="jup",rows={
        {32517,"jup_camo_07a","0x2cf11b662eb20dbf"},
        {32518,"jup_camo_07b","0x2cf11c662eb20f72"},
        {32519,"jup_camo_07c","0x2cf11d662eb21125"},
        {32520,"jup_camo_07d","0x2cf116662eb20540"},
        {32521,"jup_camo_07e","0x2cf117662eb206f3"},
        {32522,"jup_camo_07f","0x2cf118662eb208a6"},
        {32523,"jup_camo_07g","0x2cf119662eb20a59"},
        {32566,"jup_camo_07h","0x2cf122662eb219a4"},
        {32567,"jup_camo_07i","0x2cf123662eb21b57"},
        {32568,"jup_camo_07j","0x2cf124662eb21d0a"},
        {68809,"jup_camo_n5907_11","0x38195ae2470498a9"},
        {68817,"jup_camo_n5909_11","0x63942ef52b7a47e7"},
        {39320,"jup_camo_ob_07a","0x30b28aee82c65813"},
        {39321,"jup_camo_ob_07b","0x30b28bee82c659c6"},
        {39322,"jup_camo_ob_07c","0x30b28cee82c65b79"},
        {39323,"jup_camo_ob_07d","0x30b28dee82c65d2c"},
        {39324,"jup_camo_ob_07e","0x30b28eee82c65edf"},
        {39325,"jup_camo_ob_07f","0x30b28fee82c66092"},
        {39326,"jup_camo_ob_07g","0x30b290ee82c66245"},
        {39327,"jup_camo_ob_07h","0x30b291ee82c663f8"},
        {39328,"jup_camo_ob_07i","0x30b292ee82c665ab"},
        {39329,"jup_camo_ob_07j","0x30b293ee82c6675e"},
    }},
    {name="Perfect Symmetry",title="jup",rows={
        {32559,"jup_camo_19a","0x2572ee662ac88e86"},
        {32560,"jup_camo_19b","0x2572ed662ac88cd3"},
        {32561,"jup_camo_19c","0x2572ec662ac88b20"},
        {32562,"jup_camo_19d","0x2572f3662ac89705"},
        {32563,"jup_camo_19e","0x2572f2662ac89552"},
        {32564,"jup_camo_19f","0x2572f1662ac8939f"},
        {32565,"jup_camo_19g","0x2572f0662ac891ec"},
        {32582,"jup_camo_19h","0x2572f7662ac89dd1"},
        {32583,"jup_camo_19i","0x2572f6662ac89c1e"},
        {32584,"jup_camo_19j","0x2572f5662ac89a6b"},
        {32585,"jup_camo_19k","0x2572f4662ac898b8"},
        {32586,"jup_camo_19l","0x2572fb662ac8a49d"},
        {45910,"jup_camo_19m","0x2572fa662ac8a2ea"},
        {39445,"jup_camo_ob_19a","0x29856dee7f214b32"},
        {39446,"jup_camo_ob_19b","0x29856cee7f21497f"},
        {39447,"jup_camo_ob_19c","0x29856bee7f2147cc"},
        {39448,"jup_camo_ob_19d","0x29856aee7f214619"},
        {39449,"jup_camo_ob_19e","0x298569ee7f214466"},
        {39450,"jup_camo_ob_19f","0x298568ee7f2142b3"},
        {39451,"jup_camo_ob_19g","0x298567ee7f214100"},
        {39452,"jup_camo_ob_19h","0x298576ee7f215a7d"},
        {39453,"jup_camo_ob_19i","0x298575ee7f2158ca"},
        {39454,"jup_camo_ob_19j","0x298574ee7f215717"},
        {39455,"jup_camo_ob_19k","0x298573ee7f215564"},
        {39456,"jup_camo_ob_19l","0x298572ee7f2153b1"},
        {45911,"jup_camo_ob_19m","0x298571ee7f2151fe"},
    }},
    {name="Puzzle",title="jup",rows={
        {32158,"jup_camo_25a","0x3eb79d6638e43687"},
        {32159,"jup_camo_25b","0x3eb79e6638e4383a"},
        {32160,"jup_camo_25c","0x3eb79f6638e439ed"},
        {62622,"jup_camo_n4907_23","0x55e99095cc5c75f7"},
        {62614,"jup_camo_n4909_23","0x7291f84259df03e9"},
        {39487,"jup_camo_ob_25a","0x42e60cee8d5552bb"},
        {39488,"jup_camo_ob_25b","0x42e60dee8d55546e"},
        {39489,"jup_camo_ob_25c","0x42e60eee8d555621"},
        {52304,"jup_camo_ob_25i","0x42e604ee8d554523"},
    }},
    {name="Woodland",title="jup",rows={
        {45908,"jup_camo_iw9_v_15","0x7e685951a87aa638"},
        {43785,"jup_camo_ob_iw9_10b","0x133b9fe4c0a6bd52"},
        {43803,"jup_camo_ob_iw9_10t","0x133ba9e4c0a6ce50"},
        {43808,"jup_camo_ob_iw9_11b","0x133ec1e4c0a92cef"},
        {43812,"jup_camo_ob_iw9_11f","0x133ebde4c0a92623"},
        {43831,"jup_camo_ob_iw9_12b","0x1341a7e4c0ab3698"},
        {43842,"jup_camo_ob_iw9_12m","0x1341a6e4c0ab34e5"},
        {43854,"jup_camo_ob_iw9_13b","0x1345d1e4c0af66cd"},
        {43877,"jup_camo_ob_iw9_14b","0x132dc7e4c09ac3ee"},
        {43900,"jup_camo_ob_iw9_15b","0x1330a9e4c09cc6cb"},
        {43919,"jup_camo_ob_iw9_15u","0x1330bee4c09cea7a"},
        {43920,"jup_camo_ob_iw9_15v","0x1330bde4c09ce8c7"},
        {43923,"jup_camo_ob_iw9_1b","0x7518db8c971961da"},
        {43946,"jup_camo_ob_iw9_2b","0x7522cd8c97219e95"},
        {43957,"jup_camo_ob_iw9_2m","0x7522ce8c9721a048"},
        {43969,"jup_camo_ob_iw9_3b","0x751fa38c971f2160"},
        {43992,"jup_camo_ob_iw9_4b","0x750ea58c9710b193"},
        {44015,"jup_camo_ob_iw9_5b","0x750bc38c970eaeb6"},
        {44038,"jup_camo_ob_iw9_6b","0x7515b58c9716eb71"},
        {44055,"jup_camo_ob_iw9_6s","0x7515c48c971704ee"},
        {44061,"jup_camo_ob_iw9_7b","0x7511cb8c971327fc"},
        {44084,"jup_camo_ob_iw9_8b","0x7537ad8c9733c43f"},
        {44095,"jup_camo_ob_iw9_8m","0x7537b28c9733ccbe"},
        {44101,"jup_camo_ob_iw9_8s","0x7537bc8c9733ddbc"},
        {44107,"jup_camo_ob_iw9_9b","0x7533cb8c97300e62"},
        {44111,"jup_camo_ob_iw9_9f","0x7533c78c97300796"},
        {44124,"jup_camo_ob_iw9_9s","0x7533bc8c972ff4e5"},
    }},
}
local REF=hash("ref")
local NAME=hash("name")
local LOOT_ID=hash("lootid")
local function registerPage(page,ref)
    local bundle={}
    bundle[REF]=ref
    bundle[NAME]=""
    page.bundle=bundle
    state.pagesByBundle[bundle]=page
    state.pagesByRef[ref]=page
    state.groups[#state.groups+1]=bundle
end
for index,page in ipairs(pages) do
    registerPage(page,"lumen_bo6_camos_"..index)
    state.catalogCount=state.catalogCount+#page.rows
    if page.name=="^1Endgame" then state.bo7EndgameCount=state.bo7EndgameCount+#page.rows
    elseif page.title=="sat" then state.bo7PapCount=state.bo7PapCount+#page.rows
    elseif page.title=="cer" then state.bo6Count=state.bo6Count+#page.rows
    elseif page.title=="iw9" then state.mw2Count=state.mw2Count+#page.rows
    elseif page.title=="jup" then state.mw3Count=state.mw3Count+#page.rows end
end

local function load(row)
    local cached=state.cache[row[1]]
    if cached then return cached end
    local engine=rawget(_G,"Engine")
    local loader=engine and engine[hash("0xf06093d047200548")]
    if type(loader)~="function" then error("script-bundle loader unavailable") end
    assert(type(assetHash)=="function","asset hash constructor is unavailable")
    local ok,bundle=pcall(loader,assetHash(row[3]))
    local readable,id=false,nil
    if ok and (type(bundle)=="table" or type(bundle)=="userdata") then
        readable,id=pcall(function() return bundle[LOOT_ID] end)
    end
    if readable and tonumber(id)==row[1] then
        state.cache[row[1]]=bundle
        state.missing[row[1]]=nil
        return bundle
    end
    state.missing[row[1]]=true
    local detail=not ok and ("lookup error: "..tostring(bundle))
        or not readable and ("unreadable bundle ("..type(bundle).."): "..tostring(id))
        or "returned loot ID "..tostring(id)
    state.lastError="Missing/mismatched camo bundle: "..row[2].." ("..row[1].."): "..detail
    if not state.firstLookupFailure then state.firstLookupFailure=state.lastError end
end
-- Both *_post files have run by the time the hub binds its tabs. Resolve the
-- selected rows only, keeping the same order for captions, previews and grid.
local animations={}
local gridPages={}
local nativeGrids={}
local folderMenus=setmetatable({},{__mode="v"})
local ITEM_REF=hash("0x3d5d69ba555e016d")
local function resolvedRows(source)
    local rows,seen={},{}
    for _,row in ipairs(source) do
        if not seen[row[1]] then
            local ok,item=pcall(load,row)
            if ok and item then
                rows[#rows+1]=row
                seen[row[1]]=true
            end
        end
    end
    return rows
end
-- A collection child is exactly one grid cell. Alternative bundle IDs are
-- ordered fallbacks for the model, never additional cells in this collection.
local function chooseRow(pack)
    for _,row in ipairs(pack.rows or {}) do
        local ok,item=pcall(load,row)
        if ok and item then return row end
    end
end
local function addCell(page,pack)
    -- The public folder format is resolved when the armory has built its
    -- inventory for this player and weapon, not during tab registration.
    if pack.native then
        page.selections=page.selections or {}
        if not pack.requiredRef then page.hasRegularCells=true end
        page.rows[#page.rows+1]=pack
        return
    end
    local row=chooseRow(pack)
    local i=#page.rows+1
    if not row and pack.poster then
        -- A preview has no inventory reference. The engine's empty slot keeps
        -- the item_ref empty and never goes through load() or the asset cache.
        local loot=rawget(_G,"LOOT")
        local empty=loot and loot.emptyID or 0
        page.rows[i]={preview={[LOOT_ID]=empty,[REF]=""}}
        page.cells[i]=pack
        pack.previewOnly=true
        page.previewCount=(page.previewCount or 0)+1
        return
    end
    if not row then
        report("No usable 3D reference for "..page.name.." / "..pack.name)
        return
    end
    page.rows[i]=row
    page.cells[i]=pack
    if #pack.rows>1 then
        page.alternates=page.alternates or {}
        page.alternates[i]=resolvedRows(pack.rows)
    end
    if page.byKey[row[1]] then page.duplicates=true end
    page.byKey[row[1]]=pack
    page.byKey[row[2]]=pack
    local loot=rawget(_G,"LOOT")
    if loot and type(loot[ITEM_REF])=="function" then
        local ok,value=pcall(loot[ITEM_REF],row[1])
        if ok and value then page.byKey[value]=pack end
    end
end
local function prepareCustom()
    if state.customPages then return true end
    local source=rawget(_G,"LumenCustomCamoData")
    if type(source)~="table" then source={} end
    local available={}
    local collections,defaults,seen={},{},{}
    for _,group in ipairs(source) do
        local rows=resolvedRows(group.rows)
        if #rows>0 then
            collections[#collections+1]={name=group.name,title="custom",rows=rows}
            for _,row in ipairs(rows) do
                if not seen[row[1]] then
                    defaults[#defaults+1]=row
                    seen[row[1]]=true
                end
            end
        end
    end
    -- A folder only uses explicitly selected 3D IDs. Legacy standalone packs
    -- retain their previous selection grid.
    local packs=rawget(_G,"LumenAnimatedCamos")
    local folders,ordered={},{}
    if type(packs)=="table" then
        for _,pack in ipairs(packs) do
            if type(pack.collection)=="string" and type(pack.name)=="string" then
                local page=folders[pack.collection]
                if not page then
                    page={name=pack.collection,title="custom",label=localized(pack.collection),rows={},cells={},byKey={}}
                    folders[pack.collection]=page
                    ordered[#ordered+1]=page
                end
                addCell(page,pack)
            elseif type(pack.name)=="string" and type(pack.frames)=="table" and #pack.frames>=2
                and type(pack.fps)=="number" and pack.fps>=2 and pack.fps<=15 then
                local label=localized(pack.name)
                animations[pack.name]=pack
                animations[label]=pack
                local rows=type(pack.rows)=="table" and resolvedRows(pack.rows) or defaults
                available[#available+1]={name=pack.name,title="custom",rows=rows,animation=pack,label=label}
            end
        end
    end
    for _,page in ipairs(ordered) do
        if #page.rows>0 then
            available[#available+1]=page
            for i=1,math.min(3,#page.cells) do
                if page.cells[i].previewOnly then
                    animations[page.name]=page
                    animations[page.label]=page
                    break
                end
            end
            -- Pure 3D collections must use the stock category images, grid
            -- cells, title and equip command, without any PNG overlay.
            if not page.previewCount then page.cells=nil;page.byKey=nil end
        end
    end
    for _,page in ipairs(collections) do available[#available+1]=page end
    if #available==0 then return false end
    for index,page in ipairs(available) do
        registerPage(page,"lumen_custom_camos_"..index)
        pages[#pages+1]=page
    end
    state.customPages=#available
    return true
end
local IS_UNLOCKED=hash("0x33568d3533d63f69")
local CAMO_REF=hash("0x7b17752546ff7b88")
local CAMO_ASSET=hash("0x0c4c41dfeed191df")
local CLASS=hash("WeaponClass")
local WEAPON_CLASS=hash("0x5bc2faa8af806c59")
local function rememberInventory(index,bundles,weaponRef)
    index.weaponRef=weaponRef or index.weaponRef
    for _,bundle in ipairs(bundles) do
        local id=tonumber(bundle[LOOT_ID])
        if id and id>0 and not index.items[id] then
            index.items[id]=bundle
            index.ids[#index.ids+1]=id
        end
    end
end
local function itemRefResolver()
    local camo=rawget(_G,"WEAPON_CAMO")
    local loot=rawget(_G,"LOOT")
    return (camo and camo[CAMO_REF]) or (loot and loot[ITEM_REF])
end
-- Follow the same ID -> item_ref -> model lookup used by the stock equip
-- command. A script bundle with a thumbnail alone isn't proof of a 3D entry.
local function armoryItem(index,id,requested)
    local loot=rawget(_G,"LOOT")
    local weapon=rawget(_G,"WEAPON")
    if not loot or id==loot.emptyID then return end
    local getRef=itemRefResolver()
    local ref=getRef and getRef(id)
    if not ref or ref=="" or (weapon and ref==weapon.CamoNoneValue) then return end
    local model
    if weapon and type(weapon[CAMO_ASSET])=="function" then
        model=weapon[CAMO_ASSET](ref)
        if not model or tonumber(model[LOOT_ID])~=id then return end
    end
    local bundle=index.items[id] or model or (requested and load(requested))
    if not bundle or tonumber(bundle[LOOT_ID])~=id then return end
    if not index.items[id] and weapon and index.weaponRef and weapon[WEAPON_CLASS] then
        local class=bundle[CLASS]
        if class and class~="NONE" and class~="" and class~=weapon[WEAPON_CLASS](index.weaponRef) then return end
    end
    local owned=loot[IS_UNLOCKED] and loot[IS_UNLOCKED](index.controller,id)
    return {id,ref,item=bundle,owned=owned,listed=index.items[id]~=nil}
end
local function getItem(index,id,requested)
    if index.checked[id]==nil then
        local ok,row=pcall(armoryItem,index,id,requested)
        index.checked[id]=ok and row or false
        if not ok then report("Camo lookup "..id.." failed: "..tostring(row)) end
    end
    return index.checked[id]
end
-- Optional two-way menu transport for the Dark Call material loader. No item,
-- ownership or equip action can be created from a file. The client must resolve
-- the model and include it in this controller's real weapon inventory.
local pantheon={ref="dc_custom_dark_call_pantheon",sessions={}}
function pantheon.send(c,action,owner)
    local s=pantheon.sessions[c]
    if not s then return end
    if action=="BLUR" then
        if s.action~="FOCUS" or (owner and s.owner~=owner) then return end
        action="READY"
        owner=nil
    end
    s.owner=owner
    if s.action==action then return end
    pcall(function()
        local f=io.open("saturn/IO/dc_pantheon_menu_"..c..".txt","w")
        if not f then return end
        local ok=pcall(function() f:write(s.ticket.." "..c.." "..action.."\n") end)
        f:close()
        if ok then s.action=action end
    end)
end
function pantheon.read(c)
    pantheon.sessions[c]=nil
    if not io or type(io.open)~="function" or type(c)~="number" or c<0 or c>3 or c%1~=0 then return end
    local f=io.open("saturn/IO/dc_pantheon_host.txt","r")
    if not f then return end
    local ok,data=pcall(function() return f:read(193) end)
    f:close()
    if not ok or type(data)~="string" or #data>192 then return end
    local token,number,ref=data:match("^DCP1 (%x+) ([1-9]%d*) ([a-z0-9_]+)\r?\n$")
    if ref~=pantheon.ref or #token~=32 or #number>10 or tonumber(number)>4294967295 then return end
    local id=tonumber(number)
    pantheon.sessions[c]={ticket="DCP1 "..token.." "..number.." "..ref,id=id}
    return id
end
function pantheon.sync(c,id,row)
    local s=pantheon.sessions[c]
    if not s then return end
    local ok=row and row.listed and row.owned and row[1]==id and row[2]==pantheon.ref
    pantheon.send(c,ok and "READY" or "HIDDEN")
end
function pantheon.focus(c,id,ref,button)
    local s=pantheon.sessions[c]
    if not s then return end
    if s.id==id and ref==pantheon.ref and s.action~="HIDDEN" then
        pantheon.send(c,"FOCUS",button)
    else
        pantheon.send(c,"BLUR")
    end
end
-- No renderer calls. Only record the status of this material, once per
-- state change while the user visits CUSTOM CAMOS. No player or weapon IDs.
function pantheon.check(index,row)
    if not io or type(io.open)~="function" then return end
    local id=index.customRefs and index.customRefs[pantheon.ref]
    local host=pantheon.sessions[index.controller]
    local status
    if #index.ids==0 then status="Inventaire de cette arme vide."
    elseif not index.customRefs then status="Recherche du modele 3D indisponible."
    elseif not index.refCount or index.refCount==0 then status="Aucune reference de camo lisible."
    elseif not id then status="Reference Pantheon absente des camos identifies pour cette arme."
    elseif host and id~=host.id then status="Le chargeur et le jeu indiquent deux objets differents."
    elseif not index.checked[id] or index.checked[id][2]~=pantheon.ref then
        status="Reference presente, modele 3D absent ou incompatible."
    elseif not index.checked[id].owned then status="Modele present, disponibilite non confirmee pour le joueur."
    elseif not row then status="Modele present, selection refusee."
    else status="Objet et modele reconnus. Rendu et equipement a verifier sur l'arme." end
    local summary=table.concat({
        "PANTHEON / CUSTOM CAMOS / v28",status,
        "References lues = "..(index.refCount or 0).." / "..#index.ids,
        "Annonce du chargeur = "..(host and "oui" or "non")
    },"\n")
    if pantheon.lastStatus==summary then return end
    -- Inspect only names of exposed material-related Lua functions. Their
    -- presence alone does not imply that a file format or import is supported.
    local names={}
    for _,scope in ipairs({"Engine","CLUA","LUI","WEAPON","WEAPON_CAMO","Material","Renderer","Saturn","Lumen"}) do
        local api=rawget(_G,scope)
        if type(api)=="table" then
            local seen={}
            local function record(name)
                if not seen[name] then names[#names+1]=scope.."."..name;seen[name]=true end
            end
            for _,name in ipairs({"RegisterCamo","RegisterWeaponCamo","LoadCustomCamo","CreateCamo",
                "LoadMaterial","CreateMaterial","RegisterMaterial","CreateDynamicMaterial",
                "SetCamoMaterial","SetWeaponMaterial","SetMaterialTexture","LoadTextureFromFile"}) do
                if type(rawget(api,name))=="function" or type(rawget(api,hash(name)))=="function" then record(name) end
            end
            for name,fn in pairs(api) do
                if type(name)=="string" and type(fn)=="function" and #name<=64 and name:match("^[%a_][%w_]+$") then
                    local lower=name:lower()
                    if lower:find("material") or lower:find("texture") or lower:find("camo") then record(name) end
                end
            end
        end
    end
    table.sort(names)
    local f=io.open("saturn/IO/dc_pantheon_armurerie.txt","w")
    if not f then return end
    local ok,result=pcall(function()
        return f:write(summary.."\nFonctions Lua reconnues (compatibilite non verifiee) = "..
            (#names>0 and table.concat(names,", ") or "aucune").."\n")
    end)
    f:close()
    if ok and result then pantheon.lastStatus=summary end
end
local function pickItem(pack,index,used)
    if pack.requiredRef then
        -- Accept only an independent material already listed for THIS weapon.
        -- Never look up a made-up ID or let AUTO fill an absent material.
        local weapon=rawget(_G,"WEAPON")
        if not weapon or type(weapon[CAMO_ASSET])~="function" then return end
        if not index.customRefs then
            index.customRefs={}
            index.refCount=0
            -- A category bundle's ref can be a display key or a hash. Only
            -- consult the item resolver for IDs supplied by this weapon.
            -- Rebuild on every category build, never reuse across weapons.
            local resolve=itemRefResolver()
            if type(resolve)=="function" then
                for _,id in ipairs(index.ids) do
                    local ok,name=pcall(resolve,id)
                    if ok and type(name)=="string" and name~="" then
                        index.refCount=index.refCount+1
                        if name:sub(1,10)=="dc_custom_" then index.customRefs[name]=id end
                    end
                end
            end
        end
        local id=index.customRefs[pack.requiredRef]
        if pack.requiredRef==pantheon.ref then
            local read,live=pcall(pantheon.read,index.controller)
            if read and live then
                -- A host may supply an opaque bundle key. Accept its ID only
                -- when the native resolver separately confirms the exact name.
                local current=index.items[live] and getItem(index,live)
                if id and id~=live then current=nil end
                pantheon.sync(index.controller,live,current)
                if current and current.listed and current.owned and current[2]==pack.requiredRef then return current end
                return
            end
        end
        local row=id and getItem(index,id)
        if row and row[2]==pack.requiredRef and row.listed and row.owned then return row end
        return
    end
    local locked,other
    for _,choice in ipairs(pack.rows or {}) do
        local row=getItem(index,choice[1],choice)
        if row then
            if row.owned then
                if not pack.auto or row.listed then return row end
                other=other or row
            else
                locked=locked or row
            end
        end
    end
    if pack.auto then
        -- AUTO only considers BO7 entries from this weapon's own menu.
        local bo7=rawget(_G,"LumenFolderBO7") or {}
        for _,id in ipairs(index.ids) do
            if bo7[id] and not used[id] then
                local row=getItem(index,id)
                if row and row.owned then return row end
            end
        end
        -- A large folder can have more drawings than distinct owned models.
        -- Reuse a compatible owned entry rather than dropping the extra tile.
        if not other then
            for _,id in ipairs(index.ids) do
                if bo7[id] and used[id] then
                    local row=getItem(index,id)
                    if row and row.owned then return row end
                end
            end
        end
    end
    return other or locked
end
local function selectFolder(page,index)
    local rows,used={},{}
    for _,pack in ipairs(page.rows) do
        local row=pickItem(pack,index,used)
        if pack.requiredRef==pantheon.ref then pcall(pantheon.check,index,row) end
        if row then
            rows[#rows+1]=row
            if pack.labelTile then
                rows.labels=rows.labels or {}
                rows.labels[#rows]=pack.name
            end
            used[row[1]]=true
            report(page.name.." / "..pack.name.." -> "..row[1]..(row.owned and "" or " (locked)"))
        else
            report(page.name.." / "..pack.name..": no compatible camo")
        end
    end
    page.selections[index.controller]=rows
end
local function rowsForController(page,controller)
    if page.selections then return page.selections[controller or 0] or {} end
    local loot=rawget(_G,"LOOT")
    if not page.alternates or not loot or type(loot[IS_UNLOCKED])~="function" then return page.rows end
    local result={}
    for i,row in ipairs(page.rows) do
        result[i]=row
        local candidates=page.alternates[i]
        if candidates then
            -- Only consider alternatives listed in this specific file.
            -- If none is owned, retain the first registered item and its lock.
            for _,candidate in ipairs(candidates) do
                local ok,owned=pcall(loot[IS_UNLOCKED],controller,candidate[1])
                if not ok then break end
                if owned then result[i]=candidate;break end
            end
        end
    end
    return result
end
local function bundlesFor(page,controller)
    local result={}
    state.firstLookupFailure=nil
    for _,row in ipairs(rowsForController(page,controller)) do
        local bundle=row.preview or row.item or load(row)
        if bundle then result[#result+1]=bundle end
    end
    state.lastListCategory=page.name
    state.lastResolvedCount=#result
    state.lastMissingCount=#page.rows-#result
    if state.lastMissingCount>0 then
        state.lastError=page.name..": "..#result.." / "..#page.rows.." camo bundles available"
    else
        state.lastError=nil
    end
    report(page.name..": resolved "..#result.." / "..#page.rows.." camo entries")
    if state.firstLookupFailure then report(state.firstLookupFailure) end
    return result
end

local CATEGORY_LIST=hash("0x2a8c635988bcbb7f")
local CAMO_LIST=hash("0xa5b4e3922e70bfe6")
local BUILD=hash("0x5edef36c87c43df4")
local RECORDS=hash("0x2931b7f8ff93f2af")
local COMMANDS=hash("0x3cc8bf892e4522d3")
local OPEN_CATEGORY=hash("0xfad04c07dcf2e30b")
local INIT_GRID=hash("0xd4d26503265fe8e0")
local BUILD_GRID=hash("0xcc8ead9ead6e2a32")
local GRID_ROWS=hash("0x5e80d963c7f29703")
local HEADER_OFFSET=hash("0x6c9c8cfe88a4825e")
local captions={
    {factory=hash("0x9ad69ae6768173"),select=hash("0x9a9d38f26b83d305"),kind="current"},
    {factory=hash("0xf8b947e7e269601"),select=hash("0xe3f525aa32807849"),kind="previous",pair=true},
    {factory=hash("0xf9724cdf16ec12f5"),select=hash("0x3b7ace65b86ba5d5"),kind="next",pair=true}
}
local function pageForBundle(bundle)
    local page=state.pagesByBundle[bundle]
    if not page and type(bundle)=="table" then
        page=state.pagesByRef[rawget(bundle,REF)]
    end
    return page
end

state.activeTitles={}
local function activeTitle(controller)
    return state.activeTitles[controller or 0] or "sat"
end
local function pageVisible(page,controller)
    if page.selections and not page.hasRegularCells and not page.selections[controller or 0] then return false end
    return page.title==activeTitle(controller) and
        (not page.selections or not page.selections[controller or 0] or #rowsForController(page,controller)>0)
end
-- Use the same ownership check, count localization and thumbnail limit as
-- the stock category builder. No writes to progression or equipped items.
local LOCALIZE=hash("0xaed84c33ec5f01ea")
local COUNT_TEXT=hash("0x4589b9d3130dd7a5")
local COMPACT=hash("0x65b2cac5b9de3065")
local function customTile(controller,page,category)
    local rows=rowsForController(page,controller)
    if page.animation and #page.rows==0 then
        local n=page.animation.layers
        return {ref=page.bundle[REF],name=page.label,bundle=page.bundle,
            isPremium=false,isLocked=false,totalCount=0,unlockedCount=0,camoData={count=0},
            countDescription=localized("2D PREVIEW / "..n..(n==1 and " LAYER" or " LAYERS"))}
    end
    local loot=rawget(_G,"LOOT")
    local conditions=rawget(_G,"CONDITIONS")
    local limit=5
    if conditions and type(conditions[COMPACT])=="function" then
        local ok,compact=pcall(conditions[COMPACT])
        if ok and compact then limit=3 end
    end
    local preview={}
    local unlocked=0
    local known=loot and type(loot[IS_UNLOCKED])=="function"
    for index,row in ipairs(rows) do
        if known and not row.preview then
            local ok,owned=pcall(loot[IS_UNLOCKED],controller,row[1])
            if not ok then known=false
            elseif owned then unlocked=unlocked+1 end
        end
        if index<=limit and not row.preview then
            local ref=row[2]
            if loot and type(loot[ITEM_REF])=="function" then
                local ok,value=pcall(loot[ITEM_REF],row[1])
                if ok and value then ref=value end
            end
            preview[#preview+1]={ref=ref,itemBundle=row.item or state.cache[row[1]],lootID=row[1]}
        end
    end
    preview.count=#preview
    local description
    if page.previewCount then
        local caption=page.previewCount..(page.previewCount==1 and " PREVIEW" or " PREVIEWS")
        if #page.rows>page.previewCount then caption=caption.."  /  "..(#page.rows-page.previewCount).." 3D" end
        description=localized(caption)
    elseif page.animation then
        description=localized("3D CAMOS  "..(known and (unlocked.."/") or "")..#page.rows)
    elseif known and type(Engine[LOCALIZE])=="function" then
        local ok,value=pcall(Engine[LOCALIZE],COUNT_TEXT,unlocked,#rows)
        if ok then description=value end
    end
    return {ref=page.bundle[REF],name=page.label or localized(page.name),bundle=page.bundle,
        command=category[COMMANDS][OPEN_CATEGORY],isPremium=false,isLocked=false,
        totalCount=#rows,unlockedCount=known and unlocked or 0,camoData=preview,
        countDescription=description or localized(tostring(#rows).." camos")}
end
local function installTabs()
    if state.tabsInstalled then return end
    local lui=rawget(_G,"LUI")
    local manager=lui and lui.TabManager
    if type(manager)~="table" or type(manager.SetTabs)~="function" then return end
    local nativeSetTabs=manager.SetTabs
    local universalID=hash("0x2ba1af37060d177b")
    manager.SetTabs=function(self,tabs,...)
        if not frontend() or type(tabs)~="table" then return nativeSetTabs(self,tabs,...) end
        local universal
        for _,tab in ipairs(tabs) do
            if tab.id==universalID then universal=tab;break end
        end
        if not universal or type(universal.focusFunction)~="function" then
            return nativeSetTabs(self,tabs,...)
        end
        if universal._lumenCamoTitle=="sat" then return nativeSetTabs(self,tabs,...) end
        local result={}
        local focusUniversal=universal.focusFunction
        local function focus(title,original)
            return function(owner,controller,...)
                if frontend() then
                    pantheon.send(controller or 0,"BLUR")
                    state.activeTitles[controller or 0]=title
                    state.pendingPages[controller or 0]=nil
                    gridPages[controller or 0]=nil
                    nativeGrids[controller or 0]=nil
                end
                return original(owner,controller,...)
            end
        end
        local function addTitle(label,title)
            local added={}
            for key,value in pairs(universal) do added[key]=value end
            added.id=hash("lumen_camos_tab_"..title)
            added.name=localized(label)
            added.disabled=false
            added.hasDefaultFocus=false
            added.focusFunction=focus(title,focusUniversal)
            result[#result+1]=added
        end
        local ok,ready=pcall(prepareCustom)
        if not ok then report("Custom Camos: "..tostring(ready))
        elseif ready then addTitle("CUSTOM CAMOS","custom") end
        for _,tab in ipairs(tabs) do
            local copy={}
            for key,value in pairs(tab) do copy[key]=value end
            if tab==universal then copy._lumenCamoTitle="sat";copy.name=localized("BO7") end
            if type(copy.focusFunction)=="function" then copy.focusFunction=focus("sat",copy.focusFunction) end
            result[#result+1]=copy
            if tab==universal then
                addTitle("BO6","cer")
                addTitle("MW2","iw9")
                addTitle("MW3","jup")
            end
        end
        return nativeSetTabs(self,result,...)
    end
    state.tabsInstalled=true
end

local CATEGORY_BUTTON=hash("camocategorybutton")
local PREMIUM_DATA=hash("0x31adc8e93100b78e")
local IS_PREMIUM=hash("is_premium")
local CATEGORY_TITLE=hash("category")
local PREMIUM_TITLE=hash("0x1c828eac77b06b7f")
local TILE_STATES=hash("0x6bd5d934d3cd91e5")
local SEQUENCES=hash("_sequences")
local DEFAULT_SEQUENCE=hash("DefaultSequence")
local PREMIUM_STATE=hash("Premium")
local function resetCategoryTile(button,controller)
    if not button or type(button.AddDataSourceSubscriber)~="function" then return end
    local states=button[TILE_STATES]
    if type(states)~="table" or type(button.UpdateAnimationState)~="function" then return end
    local function showState(element,premium)
        element[CATEGORY_TITLE]:SetVisible(not premium)
        element[CATEGORY_TITLE]:SetAlpha(premium and 0 or 1)
        element[PREMIUM_TITLE]:SetVisible(premium)
    end
    local function wrapSequence(element,premium)
        local sequences=element[SEQUENCES]
        local original=sequences and sequences[DEFAULT_SEQUENCE]
        if type(original)~="function" then return end
        sequences[DEFAULT_SEQUENCE]=function(target,...)
            original(target,...)
            showState(target,premium)
        end
    end
    local copied={}
    for key,value in pairs(states) do copied[key]=value end
    for _,key in ipairs({hash("DefaultState"),hash("Locked"),PREMIUM_STATE}) do
        local original=states[key]
        if type(original)=="function" then
            local premium=key==PREMIUM_STATE
            copied[key]=function(element,...)
                original(element,...)
                wrapSequence(element,premium)
            end
        end
    end
    button[TILE_STATES]=copied
    local data=button:GetDataSource()
    local premium=data and data[PREMIUM_DATA] and data[PREMIUM_DATA][IS_PREMIUM]
    wrapSequence(button,premium~=nil and premium:GetValue(controller)==true)
    button:AddDataSourceSubscriber(button,function(source)
        return source[PREMIUM_DATA][IS_PREMIUM]
    end,function(_,element)
        if not frontend() then return end
        element:UpdateAnimationState()
        local actions=rawget(_G,"ACTIONS")
        if actions and type(actions.AnimateSequence)=="function" then
            actions.AnimateSequence(element,DEFAULT_SEQUENCE)
        end
    end)
end

-- Bind to the same category label as CamoCategoryButton. Only a focused
-- swatch runs a clock. The native grid recycles its buttons while scrolling.
local TITLE_DATA=hash("0x4171ce3b7cadb207")
local TITLE_VALUE=hash("0x2d21d7cd66bd5a5d")
local PREVIEW_STACK=hash("0x339dec8ffe7f9492")
local IMAGE=hash("image")
-- The same renderer serves the three small collection previews, the square
-- CamoButton cells and legacy wide swatches. Only focused items run a timer.
local function scanlinePainter(layer,width,first)
    local size=#first==48*8*8 and 48 or 64
    local runs=size==48 and 8 or 18
    assert(#first==size*runs*8,"invalid camo image length")
    local parts,edges={},{}
    for x=0,size do edges[x]=x*width/size end
    for i=1,size*runs do
        local img=LUI.UIImage.new()
        layer:addElement(img)
        parts[i]=img
    end
    local lastLeft,lastRight={},{}
    return function(frame)
        local i=0
        for y=1,size do
            local left=0
            for j=1,runs do
                i=i+1
                local off=i*8
                local right=tonumber(frame:sub(off-7,off-6),16)
                local part=parts[i]
                if left~=lastLeft[i] or right~=lastRight[i] then
                    part:SetAnchorsAndPosition(0,1,0,1,edges[left],edges[right],edges[y-1],edges[y])
                    lastLeft[i],lastRight[i]=left,right
                end
                part:SetRGB(tonumber(frame:sub(off-5,off),16),0)
                left=right
            end
        end
    end
end
local function pixelPainter(layer,pack,width,poster)
    local first=poster or pack.frames[1]
    local cols,rows
    if pack.collection then
        cols=poster and 12 or 28
        rows=cols
    else
        cols=#first==48*16*6 and 48 or 24
        rows=cols/3
    end
    assert(#first==cols*rows*6,"malformed camo swatch")
    local pixels={}
    local function edge(i) return math.floor(i*width/cols+0.5) end
    for y=0,rows-1 do
        for x=0,cols-1 do
            local pixel=LUI.UIImage.new()
            pixel:SetAnchorsAndPosition(0,1,0,1,edge(x),edge(x+1),edge(y),edge(y+1))
            layer:addElement(pixel)
            pixels[#pixels+1]=pixel
        end
    end
    return function(frame)
        for i,pixel in ipairs(pixels) do
            pixel:SetRGB(tonumber(frame:sub(i*6-5,i*6),16),0)
        end
    end
end
local function drawPixels(layer,pack,width,focused,alive,full)
    local poster=not (focused or full) and (pack.idle or pack.poster)
    local first=poster or pack.frames[1]
    local paint=pack.idle and scanlinePainter(layer,width,first) or pixelPainter(layer,pack,width,poster)
    paint(first)
    if not focused or #pack.frames<2 then return end
    local current,delta,delay=1,1,math.floor(1000/pack.fps+0.5)
    local function tick()
        if not alive() then return end
        if pack.bounce and current==#pack.frames then delta=-1
        elseif current==1 then delta=1 end
        current=current+delta
        if current>#pack.frames then current=1 end
        paint(pack.frames[current])
        layer:Wait(delay).onComplete=tick
    end
    layer:Wait(delay).onComplete=tick
end
local function bindAnimation(button,controller)
    if not button or not button.AddDataSourceSubscriber or not button.addEventHandler
        or not LUI.UIImage or not LUI.UIElement or not next(animations) then return end
    local surface,pack,focused
    local function styleTile(animated)
        local title=button[CATEGORY_TITLE]
        local stack=button[PREVIEW_STACK]
        if title and type(title.SetAnchorsAndPosition)=="function" then
            title:SetAnchorsAndPosition(0,1,0,1,6,animated and 238 or 127,5,27)
        end
        if stack and type(stack.SetVisible)=="function" then stack:SetVisible(not animated) end
    end
    local function clear()
        local old=surface
        surface=nil
        if old then
            old:closeTree()
            styleTile(false)
        end
    end
    local function draw()
        clear()
        if not pack or not frontend() or activeTitle(controller)~="custom" then return end
        local layer=LUI.UIElement.new()
        surface=layer
        layer:SetAnchorsAndPosition(1,0,0,0,-146,-2,1,-1)
        button:addElement(layer)
        local function alive()
            if layer~=surface or not focused then return false end
            if not frontend() or activeTitle(controller)~="custom" then clear();return false end
            return true
        end
        if pack.cells then
            local count=math.min(3,#pack.cells)
            for i=1,count do
                local tile=LUI.UIElement.new()
                local left=144-(count-i+1)*48
                tile:SetAnchorsAndPosition(0,1,0,1,left,left+48,0,48)
                layer:addElement(tile)
                local child=pack.cells[i]
                if child.previewOnly then
                    drawPixels(tile,child,48,focused and i==1,alive)
                else
                    local icon=LUI.UIImage.new()
                    icon:SetAnchorsAndPosition(0,0,0,0,0,0,0,0)
                    icon:setImage(state.cache[rowsForController(pack,controller)[i][1]][IMAGE],0)
                    tile:addElement(icon)
                end
            end
        else
            drawPixels(layer,pack,144,focused,alive)
        end
        styleTile(true)
    end
    local function refresh()
        local ok,err=pcall(draw)
        if not ok then pcall(clear);report("Animated preview: "..tostring(err)) end
    end
    local function setTitle(value)
        local target=animations[value]
        if target~=pack then pack=target;refresh() end
    end
    local function field(source) return source[TITLE_DATA][TITLE_VALUE] end
    button:AddDataSourceSubscriber(button,field,setTitle)
    button:addEventHandler(hash("gain_focus"),function()
        if not focused then focused=true;if pack then refresh() end end
    end)
    button:addEventHandler(hash("lose_focus"),function()
        if focused then focused=false;if pack then refresh() end end
    end)
    local source=button:GetDataSource()
    if source and source[TITLE_DATA] then
        local title=field(source)
        if title and title.GetValue then setTitle(title:GetValue(controller)) end
    end
end

-- The stock special-camo grid gives CamoButton a data context per cell.
-- Match the same item_ref it uses for its auto ID. With a shared 3D camo,
-- distinguish the two drawings by the actual data context of the button.
local CAMO_BUTTON=hash("camobutton")
local CAMO_TITLE=hash("camotitle")
local GRID_REF=hash("item_ref")
local GRID_ID=hash("loot_id")
local function slotList()
    local ds=rawget(_G,"_DataSources")
    for _,part in ipairs({"0x08a94a07b5502cf8","weapons","0xf5e2f4190ce482de",
        "gunsmith","camo_select","specials_camo_select","camo_button_list"}) do
        ds=ds and ds[hash(part)]
    end
    return ds
end
-- Restore the normal focus observer on pointer entry as well as gamepad
-- focus. Buttons are recycled: always read the live slot, never a saved ID.
local SET_FOCUS=hash("0x640f71d502af06a3")
local FOCUSED_ITEM=hash("0x9acd63cbbe129eb7")
local UPDATE_PREVIEW=hash("0x6319d3e95ab4639c")
local SLOT_COMMAND=hash("command")
local function bindFolderFocus(button,controller,context)
    if not button or not button.addEventHandler then return end
    local owner=nativeGrids[controller]
    local function focus()
        if not owner or owner~=nativeGrids[controller] or not frontend() or activeTitle(controller)~="custom" then return end
        local loadout=rawget(_G,"LOADOUT")
        if not loadout or type(loadout[SET_FOCUS])~="function" then return end
        local list=slotList()
        if not list then return end
        local source=button.GetDataSource and button:GetDataSource() or context
        if not source then return end
        for i,row in ipairs(rowsForController(owner,controller)) do
            local slot=list[i]
            if slot and (slot==source or (slot[GRID_REF] and slot[GRID_REF]==source[GRID_REF])) then
                local ref=slot[GRID_REF] and slot[GRID_REF]:GetValue(controller)
                local info=slot[TITLE_DATA]
                local id=info and info[GRID_ID] and info[GRID_ID]:GetValue(controller)
                if ref~=row[2] or (id and tonumber(id)~=row[1]) then return end
                local ds=_DataSources[hash("0x08a94a07b5502cf8")][hash("weapons")][hash("0xf5e2f4190ce482de")]
                local focused=ds[FOCUSED_ITEM]
                if not focused or not focused.GetValue then return end
                if focused:GetValue(controller)~=slot then
                    loadout[SET_FOCUS](controller,i,slot)
                end
                if focused:GetValue(controller)~=slot then return end
                pantheon.focus(controller,row[1],ref,button)
                -- A reused cell can have the same focus index as the last
                -- collection. Refresh only when the model is still stale.
                local menu=folderMenus[controller]
                if menu and menu._weaponModel and menu._weaponTable and menu._weaponTable.camo~=ref
                    and type(WEAPON_CAMO[UPDATE_PREVIEW])=="function" then
                    WEAPON_CAMO[UPDATE_PREVIEW](menu,controller,focused)
                end
                -- Mirror CamoButton's own command subscriber. Never make a
                -- replacement command when the game has not supplied one.
                local cmd=slot[SLOT_COMMAND]
                if cmd and cmd.GetValue and button.SetCommand then
                    local action=cmd:GetValue(controller)
                    if action then
                        button:SetCommand(controller,{owner=button,hasScopedData=false,hasSelfDataSource=false},action,controller)
                    end
                end
                return
            end
        end
    end
    local function update()
        local ok,err=pcall(focus)
        if not ok then report("Custom camo focus: "..tostring(err)) end
    end
    button:addEventHandler(hash("gain_focus"),update)
    button:addEventHandler(hash("button_over"),update)
    if pantheon.sessions[controller] then
        local function blur() pantheon.send(controller,"BLUR",button) end
        button:addEventHandler(hash("lose_focus"),blur)
        button:addEventHandler(hash("mouseleave"),blur)
    end
end
local function cellFor(page,source,value)
    if not page then return end
    if (page.duplicates or page.previewCount) and source then
        local ds=slotList()
        if ds then
            for i,cell in ipairs(page.cells) do
                local slot=ds[i]
                if slot==source or (slot and source[GRID_REF] and slot[GRID_REF]==source[GRID_REF]) then return cell end
            end
        end
    end
    local cell=page.byKey[value] or page.byKey[tonumber(value)]
    if cell then return cell end
end
local function fromSlot(page,source,controller)
    if not page or not source then return end
    local ref=source[GRID_REF]
    return cellFor(page,source,ref and ref.GetValue and ref:GetValue(controller))
end
-- CamoSelect assigns this native title the focused cell's data source.
-- A PNG without an item must not inherit a game title or its challenges.
local function bindPreviewTitle(widget,controller)
    local nativeSet=widget.SetDataSource
    local label=widget[hash("title")]
    if not label or type(nativeSet)~="function" then return end
    widget.SetDataSource=function(self,source,...)
        local page=gridPages[controller]
        if page and page.previewCount then
            local item=fromSlot(page,source,controller)
            if (item and item.previewOnly) or (not item and page.previewCount==#page.cells) then
                label:SetVisible(true)
                label:setText(localized(item and item.name or page.name),0)
                return
            end
        end
        return nativeSet(self,source,...)
    end
end
local function guardPreviewActions(weaponCamo)
    local preview=UPDATE_PREVIEW
    local nativePreview=weaponCamo[preview]
    if type(nativePreview)=="function" then
        rawset(weaponCamo,preview,function(menu,controller,focused,...)
            local page=gridPages[controller]
            if page and page.previewCount and frontend() and activeTitle(controller)=="custom" then
                if page.previewCount==#page.cells then return end
                local source=focused and focused.GetValue and focused:GetValue(controller)
                local item=fromSlot(page,source,controller)
                if item and item.previewOnly then return end
            end
            return nativePreview(menu,controller,focused,...)
        end)
    end
    local commands=weaponCamo[COMMANDS]
    local equip=hash("0x2bdae31ce0fc7dff")
    local nativeEquip=type(commands)=="table" and commands[equip]
    if type(nativeEquip)=="function" then
        rawset(commands,equip,function(source,...)
            if source and LUI and LUI.Commands and LUI.Commands.EmptyCommand then
                for controller,page in pairs(gridPages) do
                    if page.previewCount and frontend() and activeTitle(controller)=="custom" then
                        local item=cellFor(page,source,nil)
                        if item and item.previewOnly then return LUI.Commands.EmptyCommand end
                    end
                end
            end
            return nativeEquip(source,...)
        end)
    end
end
local function cellName(layer,name)
    if not LUI.UIStyledText then return end
    local backing=LUI.UIImage.new()
    backing:SetAnchorsAndPosition(0,0,1,0,0,0,-28,0)
    backing:SetRGB(0x080e16,0)
    backing:SetAlpha(0.76,0)
    layer:addElement(backing)
    local label=LUI.UIStyledText.new()
    label:SetAnchorsAndPosition(0,0,1,0,2,-2,-28,0)
    if FONT_HANDLE then label:SetFont(FONT_HANDLE.PrimaryBold or FONT_HANDLE.PrimaryRegular) end
    label:SetFontSize(14*(_PT or 1))
    label:SetMinFontSize(10*(_PT or 1))
    label:SetWordWrap(true)
    label:SetAlignment(LUI.Alignment and LUI.Alignment.Center or 1)
    label:SetVerticalAlignment(1)
    label:setText(localized(name),0)
    layer:addElement(label)
end
-- Keep the native 3D thumbnail and title. Imported artwork has a personal
-- name in the folder, so show that name along the bottom of its own tile.
local function bindFolderLabel(button,controller,context)
    local page=nativeGrids[controller]
    local labels=rowsForController(page,controller).labels
    if not labels or not LUI.UIElement or not LUI.UIImage or not LUI.UIStyledText then return end
    local caption
    local function refresh()
        if caption then caption:closeTree();caption=nil end
        if nativeGrids[controller]~=page or activeTitle(controller)~="custom" then return end
        local source=button.GetDataSource and button:GetDataSource() or context
        local slots=slotList()
        if not source or not slots then return end
        for i,name in pairs(labels) do
            local slot=slots[i]
            if slot and (slot==source or (slot[GRID_REF] and slot[GRID_REF]==source[GRID_REF])) then
                caption=LUI.UIElement.new()
                caption:SetAnchorsAndPosition(0,0,0,0,3,-3,3,-3)
                button:addElement(caption)
                cellName(caption,name)
                return
            end
        end
    end
    if button.AddDataSourceSubscriber then
        button:AddDataSourceSubscriber(button,function(ds) return ds[GRID_REF] end,function() pcall(refresh) end)
    end
    refresh()
end
local function bindCell(button,controller,context)
    if not button or not button.AddDataSourceSubscriber or not button.addEventHandler
        or not LUI.UIImage or not LUI.UIElement then return end
    local surface,focused,selected,owner
    local function clear()
        local old=surface
        surface=nil
        if old then old:closeTree() end
    end
    local function draw()
        clear()
        if not selected or not selected.previewOnly or not frontend() or activeTitle(controller)~="custom"
            or owner~=gridPages[controller] then return end
        local layer=LUI.UIElement.new()
        surface=layer
        local size=selected.idle and 106 or 96
        layer:SetAnchorsAndPosition(0.5,0.5,0.5,0.5,-size/2,size/2,-size/2,size/2)
        -- Keep the game's padlock, equipped check and focus border on top.
        button:addElement(layer)
        if selected.poster then
            drawPixels(layer,selected,size,focused,function()
                if surface~=layer or not focused then return false end
                if not frontend() or activeTitle(controller)~="custom"
                    or owner~=gridPages[controller] then clear();return false end
                return true
            end,selected.idle and #owner.cells<=2)
        end
        local ok,err=pcall(cellName,layer,selected.name)
        if not ok then report("Custom camo label: "..tostring(err)) end
    end
    local function refresh()
        local ok,err=pcall(draw)
        if not ok then pcall(clear);report("Custom camo cell: "..tostring(err)) end
    end
    local function update(value)
        local page=gridPages[controller]
        local source=button:GetDataSource() or context
        local cell=cellFor(page,source,value)
        if not cell and context and context~=source then cell=cellFor(page,context,value) end
        if cell~=selected or page~=owner then
            selected,owner=cell,page
            refresh()
        end
    end
    local function field(ds) return ds[GRID_REF] or (ds[TITLE_DATA] and ds[TITLE_DATA][GRID_ID]) end
    button:AddDataSourceSubscriber(button,field,update)
    local function start()
        if not focused then focused=true;refresh() end
    end
    local function stop()
        if focused then focused=false;refresh() end
    end
    for _,event in ipairs({"gain_focus","button_over","button_over_disable","mouseenter"}) do
        button:addEventHandler(hash(event),start)
    end
    for _,event in ipairs({"lose_focus","button_up","mouseleave"}) do
        button:addEventHandler(hash(event),stop)
    end
    local source=button:GetDataSource() or context
    local ref=source and field(source)
    update(ref and ref.GetValue and ref:GetValue(controller) or nil)
end

local function install()
    if state.installed then return true end
    if type(assetHash)~="function" then
        state.lastError="xhashasset/CLUA.PushXHashAsset constructor is unavailable";return false
    end
    local category=rawget(_G,"WEAPON_CAMO_CATEGORY")
    local weaponCamo=rawget(_G,"WEAPON_CAMO")
    local navigator=rawget(_G,"MenuNavigator")
    if type(category)~="table" or type(category[CATEGORY_LIST])~="function"
        or type(category[CAMO_LIST])~="function" or type(category[BUILD])~="function"
        or type(category[COMMANDS])~="table"
        or type(category[COMMANDS][OPEN_CATEGORY])~="function" then
        state.lastError="camo category functions are not loaded yet"
        return false
    end
    if type(weaponCamo)~="table" or type(weaponCamo[INIT_GRID])~="function"
        or type(weaponCamo[BUILD_GRID])~="function" or type(navigator)~="table"
        or type(navigator.QueueURIXHash)~="function" then
        state.lastError="camo grid/navigation functions are not loaded yet";return false
    end
    if type(category[HEADER_OFFSET])~="function" then
        state.lastError="camo header-offset getter is not loaded yet";return false
    end
    for _,caption in ipairs(captions) do
        if type(category[caption.factory])~="function" or type(category[caption.select])~="function" then
            state.lastError="camo caption getters are not loaded yet";return false
        end
    end
    local nativeHeaderOffset=category[HEADER_OFFSET]
    rawset(category,HEADER_OFFSET,function(controller,...)
        if frontend() and activeTitle(controller)~="sat" then return 0 end
        return nativeHeaderOffset(controller,...)
    end)
    local nativeCategories=category[CATEGORY_LIST]
    local nativeCamos=category[CAMO_LIST]
    local nativeBuild=category[BUILD]
    local nativeInit=weaponCamo[INIT_GRID]
    local nativeGrid=weaponCamo[BUILD_GRID]
    local inventory
    guardPreviewActions(weaponCamo)
    rawset(weaponCamo,BUILD_GRID,function(controller,bundle,...)
        pantheon.send(controller or 0,"BLUR")
        local page=pageForBundle(bundle)
        gridPages[controller or 0]=page and page.cells and page or nil
        nativeGrids[controller or 0]=page and page.selections and page or nil
        return nativeGrid(controller,bundle,...)
    end)
    local nativeQueue=navigator.QueueURIXHash
    navigator.QueueURIXHash=function(uri,controller,callback,options,...)
        local bundle=type(options)=="table" and options.camoCategoryBundle
        if frontend() and bundle~=nil and controller~=nil then
            local page=pageForBundle(bundle)
            if page and page.animation and #page.rows==0 then
                state.pendingPages[controller]=nil
                return
            end
            local previous=state.pendingPages[controller]
            state.pendingPages[controller]=page
            if page then
                local ok,result=pcall(nativeQueue,uri,controller,callback,options,...)
                if not ok then state.pendingPages[controller]=previous;error(result) end
                return result
            end
        end
        return nativeQueue(uri,controller,callback,options,...)
    end
    rawset(weaponCamo,INIT_GRID,function(controller,options,...)
        gridPages[controller or 0]=nil
        nativeGrids[controller or 0]=nil
        local bundle=type(options)=="table" and options.camoCategoryBundle
        local page=pageForBundle(bundle)
        if frontend() and not page and bundle==nil then
            page=state.pendingPages[controller]
            state.pendingPages[controller]=nil
        end
        if frontend() and page then
            if page.selections and bundle then
                nativeInit(controller,options,...)
            end
            if nativeGrids[controller or 0]~=page then
                weaponCamo[BUILD_GRID](controller,page.bundle)
            end
            local rows=weaponCamo[GRID_ROWS]
            state.lastGridCount=type(rows)=="table" and #rows or nil
            state.lastGridCategory=page.name
            assert(state.lastGridCount~=nil,"camo row builder did not publish its rows")
            report(page.name..": grid contains "..state.lastGridCount.." rows")
            return
        end
        return nativeInit(controller,options,...)
    end)
    state.gridBindingInstalled=true
    rawset(category,CATEGORY_LIST,function(controller,...)
        local base=nativeCategories(controller,...)
        if not frontend() or state.buildingNative then return base end
        local result={}
        if activeTitle(controller)=="sat" then
            for _,bundle in ipairs(base or {}) do result[#result+1]=bundle end
        end
        for _,bundle in ipairs(state.groups) do
            if pageVisible(state.pagesByBundle[bundle],controller) then result[#result+1]=bundle end
        end
        return result
    end)
    rawset(category,CAMO_LIST,function(controller,bundle,...)
        local page=pageForBundle(bundle)
        if frontend() and page then
            return bundlesFor(page,controller)
        end
        if inventory and inventory.controller==controller then
            local list=nativeCamos(controller,bundle,...)
            if type(list)=="table" then rememberInventory(inventory,list,...) end
            return list
        end
        return nativeCamos(controller,bundle,...)
    end)
    for _,caption in ipairs(captions) do
        local spec=caption
        local nativeFactory=category[spec.factory]
        rawset(category,spec.factory,function(indexSource,...)
            local nativeGetter=nativeFactory(indexSource,...)
            return function(controller,...)
                if frontend() and not state.buildingNative and indexSource
                    and type(indexSource.GetValue)=="function" then
                    local index=indexSource:GetValue(controller)
                    local offset=category[HEADER_OFFSET](controller)
                    if type(index)=="number" and type(offset)=="number" then
                        local bundle
                        if spec.pair then
                            local _,selected=category[spec.select](controller,index-offset)
                            bundle=selected
                        else
                            bundle=category[spec.select](controller,index-offset)
                        end
                        local page=pageForBundle(bundle)
                        if page then
                            state.lastCaption=spec.kind..": "..page.name
                            return localized(page.name)
                        end
                    end
                end
                return nativeGetter(controller,...)
            end
        end)
    end
    state.captionGettersInstalled=true
    rawset(category,BUILD,function(controller,kind,options)
        gridPages[controller or 0]=nil
        nativeGrids[controller or 0]=nil
        local previous=inventory
        local index
        if frontend() and activeTitle(controller)=="custom" then
            index={controller=controller or 0,items={},ids={},checked={}}
        end
        inventory=index
        state.buildingNative=true
        local ok,result=pcall(nativeBuild,controller,kind,options)
        state.buildingNative=false
        inventory=previous
        if not ok then error(result) end
        if not frontend() then return result end
        if index then
            if #index.ids==0 then
                local ref=type(options)=="table" and options.weaponRefOverride or nil
                local success,list=pcall(nativeCamos,controller,nil,ref)
                if success and type(list)=="table" then rememberInventory(index,list,ref) end
            end
            for _,page in ipairs(pages) do
                if page.selections then selectFolder(page,index) end
            end
        end
        local records=category[RECORDS]
        if type(records)~="table" then
            state.lastError="camo category records unavailable"
            report(state.lastError)
            return result
        end
        if activeTitle(controller)~="sat" then
            for index=#records,1,-1 do records[index]=nil end
        end
        local seen={}
        for _,record in ipairs(records) do seen[record.ref or record]=true end
        for _,page in ipairs(pages) do
            local bundle=page.bundle
            if page.title=="custom" and pageVisible(page,controller) then
                records[#records+1]=customTile(controller,page,category)
            elseif pageVisible(page,controller) and not seen[bundle[REF]] then
                local preview={}
                for i=1,math.min(5,#page.rows) do
                    local row=page.rows[i]
                    local item=load(row)
                    if item then preview[#preview+1]={ref=row[2],itemBundle=item,lootID=row[1]} end
                end
                preview.count=#preview
                records[#records+1]={ref=bundle[REF],name=localized(page.name),bundle=bundle,
                    command=category[COMMANDS][OPEN_CATEGORY],isPremium=false,isLocked=false,
                    totalCount=#page.rows,unlockedCount=0,camoData=preview,
                    countDescription=localized(tostring(#page.rows).." camos"),_lumenBO6=true}
            end
        end
        state.lastCategoryCount=#pages
        return result
    end)
    state.installed=true
    state.lastError=nil
    report("v28 installed: "..state.catalogCount.." camo IDs in "..#pages.." categories; asset hashes enabled")
    return true
end
state.Install=install
install()
installTabs()
local builder=rawget(_G,"MenuBuilder")
if type(builder)=="table" and type(builder.BuildRegisteredType)=="function" then
    local original=builder.BuildRegisteredType
    local targets={}
    for _,name in ipairs({"camohub","camocategories","camocategoryselect","camocategoryselectinternal","camoselect","camoallunlockedselect"}) do
        targets[hash(name)]=true;targets[name]=true
    end
    builder.BuildRegisteredType=function(name,...)
        installTabs()
        if targets[name] and not install() then report(state.lastError) end
        if state.installed and frontend() and (name=="camoselect" or name==hash("camoselect")) then
            local args={...}
            local options=args[1]
            local controller=type(options)=="table" and options.controllerIndex
            local page=controller~=nil and state.pendingPages[controller]
            if page then
                state.pendingPages[controller]=nil
                local copied={}
                for key,value in pairs(options) do copied[key]=value end
                copied.camoCategoryBundle=page.bundle
                state.lastOpenCategory=page.name
                local menu=original(name,copied,select(2,...))
                if page.selections then folderMenus[controller]=menu end
                if (page.cells or page.selections) and menu and type(menu.addEventHandler)=="function" then
                    menu:addEventHandler(hash("menu_close"),function()
                        if folderMenus[controller]==menu then
                            pantheon.send(controller,"BLUR")
                            folderMenus[controller]=nil
                        end
                        if gridPages[controller]==page then gridPages[controller]=nil end
                        if nativeGrids[controller]==page then nativeGrids[controller]=nil end
                    end)
                end
                return menu
            end
        end
        if (name==CAMO_TITLE or name=="camotitle" or name=="CamoTitle") and frontend() then
            local options=select(1,...)
            local controller=type(options)=="table" and options.controllerIndex or 0
            local widget=original(name,...)
            local page=gridPages[controller]
            if page and page.previewCount then
                local ok,err=pcall(bindPreviewTitle,widget,controller)
                if not ok then report("Camo preview title: "..tostring(err)) end
            end
            return widget
        end
        if (name==CAMO_BUTTON or name=="camobutton" or name=="CamoButton") and frontend() then
            local options=select(1,...)
            local controller=type(options)=="table" and options.controllerIndex or 0
            local button=original(name,...)
            if nativeGrids[controller] and activeTitle(controller)=="custom" then
                local context=type(options)=="table" and options.dataContext
                local ok,err=pcall(bindFolderFocus,button,controller,context)
                if not ok then report("Custom camo focus binding: "..tostring(err)) end
                ok,err=pcall(bindFolderLabel,button,controller,context)
                if not ok then report("Custom camo label: "..tostring(err)) end
            end
            if gridPages[controller] and activeTitle(controller)=="custom" then
                local context=type(options)=="table" and options.dataContext
                local ok,err=pcall(bindCell,button,controller,context)
                if not ok then report("Custom camo binding: "..tostring(err)) end
            end
            return button
        end
        if frontend() and (name==CATEGORY_BUTTON or name=="camocategorybutton" or name=="CamoCategoryButton") then
            local button=original(name,...)
            local options=select(1,...)
            local controller=type(options)=="table" and options.controllerIndex or 0
            resetCategoryTile(button,controller)
            local ok,err=pcall(bindAnimation,button,controller)
            if not ok then report("Preview binding: "..tostring(err)) end
            return button
        end
        return original(name,...)
    end
end
