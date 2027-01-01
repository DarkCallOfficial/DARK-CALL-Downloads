// DARK CALL, Carte du dernier kill 0.1.4 pour IW8 1.64.5.
// Partie Battle Royale locale ou privée. Le mod lit les données du jeu et ne change ni les règles ni la caméra.
//
// Noms écrits par numéro, car ils changent selon la version de gsc-tool :
//   _id_117C4 = qui a mis le joueur à terre    _id_117D1 = de quelle façon
//   _id_117DB = avec quelle arme               _id_117C9 = à quel moment
main()
{
    if (istrue(level.darkcall_lastkill_started))
        return;

    level.darkcall_lastkill_started = 1;
    // Ranked remet ce réglage à 0 dès la fin du pré-match, il faut donc le lire avant.
    level thread darkcall_lastkill_match(getdvarint("dcr_ranked_mode", 0));
}

darkcall_lastkill_match(ranked_mode)
{
    level waittill("br_prematchEnded");

    if (ranked_mode != 0 || getdvarint("dcr_ranked_mode", 0) != 0 || isdefined(level.dcr_ledger))
        return;
    if (istrue(scripts\mp\utility\game::matchmakinggame()) || !darkcall_lastkill_supported())
        return;
    if (!isdefined(level.onplayerkilled))
        return;

    setdvarifuninitialized("darkcall_lastkill", 1);
    level.darkcall_lastkill_deaths = [];
    level.darkcall_lastkill_cinematic = 0;

    // Le jeu garde sa propre fonction. Le mod note l’élimination, puis la rappelle.
    level.darkcall_lastkill_previous = level.onplayerkilled;
    level.onplayerkilled = ::darkcall_lastkill_on_killed;

    foreach (player in level.players)
    {
        if (isdefined(player))
            player thread darkcall_lastkill_watch_downs();
    }
    level thread darkcall_lastkill_watch_connections();
    level thread darkcall_lastkill_watch_cinematic();

    level waittill("game_ended", winner);

    // Le launcher peut choisir Ranked pendant le pré-match. Ces deux tableaux existent seulement en Ranked.
    if (isdefined(level.dcr_ledger) || isdefined(level.darkcall_scores) || getdvarint("darkcall_lastkill", 1) == 0)
        return;

    death = darkcall_lastkill_pick(winner);
    if (!isdefined(death))
        return;

    captions = darkcall_lastkill_captions(death, darkcall_lastkill_winner_names(winner));

    // Premier passage avant la cinématique de victoire, retiré dès qu’elle commence. La carte
    // laisse aussi la place à la kill cam finale : le jeu y écrit déjà le tireur, la victime et l’arme.
    darkcall_lastkill_show(captions);
    shown_at = gettime();
    while (!level.darkcall_lastkill_cinematic && !istrue(level.showingfinalkillcam) && gettime() - shown_at < 8000)
        wait 0.05;
    darkcall_lastkill_hide();

    // Second passage sur l’écran de fin, en même temps que Bilan de partie. Le jeu met
    // level.intermission à 1 une fois la cinématique finie. Rien n’attend ce fil.
    limit = gettime() + 120000;
    while (!istrue(level.intermission) && gettime() < limit)
        wait 0.25;
    if (!level.darkcall_lastkill_cinematic || !istrue(level.intermission))
        return;

    darkcall_lastkill_show(captions);
    wait 8;
    darkcall_lastkill_hide();
}

darkcall_lastkill_supported()
{
    if (!isdefined(level.gametype) || level.gametype != "br")
        return 0;

    // Modes gagnés par la dernière équipe en vie. Pillage et ses variantes se gagnent à l’argent.
    variant = getdvar("scr_br_gametype", "");
    return variant == "" || variant == "none" || variant == "mini" || variant == "rebirth" || variant == "rebirth_reverse";
}

darkcall_lastkill_watch_connections()
{
    level endon("game_ended");
    for (;;)
    {
        level waittill("connected", player);
        if (isdefined(player))
            player thread darkcall_lastkill_watch_downs();
    }
}

darkcall_lastkill_watch_cinematic()
{
    level waittill("br_ending_start");
    level.darkcall_lastkill_cinematic = 1;
}

darkcall_lastkill_watch_downs()
{
    self endon("disconnect");
    level endon("game_ended");

    if (istrue(self.darkcall_lastkill_watched))
        return;
    self.darkcall_lastkill_watched = 1;

    for (;;)
    {
        // Le tireur peut bouger avant la mort du joueur à terre, la distance se mesure ici.
        self waittill("last_stand_start");
        self.darkcall_lastkill_down_at = gettime();
        self.darkcall_lastkill_down_metres = undefined;
        if (isdefined(self._id_117C4))
            self.darkcall_lastkill_down_metres = darkcall_lastkill_metres(self._id_117C4, self);
    }
}

darkcall_lastkill_on_killed(inflictor, attacker, damage, mod, weapon, direction, hitloc, offset, duration, life)
{
    self thread darkcall_lastkill_record(attacker, mod, weapon);
    self [[ level.darkcall_lastkill_previous ]](inflictor, attacker, damage, mod, weapon, direction, hitloc, offset, duration, life);
}

darkcall_lastkill_record(attacker, mod, weapon)
{
    if (!isdefined(self) || !isplayer(self))
        return;

    // Le jeu déclare la partie finie avant de prévenir de la toute dernière mort, dans la même image.
    now = gettime();
    if (istrue(level.gameended) && (!isdefined(level.gameendtime) || now > level.gameendtime))
        return;

    death = spawnstruct();
    death.victim = self.name;
    death.team = self.team;
    death.player = self;
    death.died_at = now;
    death.acted_at = now;

    credited = darkcall_lastkill_enemy(attacker, self);
    hit_at = now;
    if (credited)
        hit_at = darkcall_lastkill_last_hit(attacker, self, now);

    // Un joueur à terre qui saigne ou dont l’équipe tombe n’a pas été touché à l’instant.
    // Le kill revient alors à celui qui l’a mis à terre, au moment où il l’a fait.
    direct = credited && (now - hit_at <= 100 || (isdefined(mod) && mod == "MOD_EXECUTION"));
    if (!direct && darkcall_lastkill_enemy(self._id_117C4, self))
    {
        attacker = self._id_117C4;
        mod = self._id_117D1;
        weapon = self._id_117DB;
        credited = 1;
        if (isdefined(self._id_117C9))
            death.acted_at = self._id_117C9;
        else if (isdefined(self.darkcall_lastkill_down_at))
            death.acted_at = self.darkcall_lastkill_down_at;

        if (isdefined(self.darkcall_lastkill_down_at) && self.darkcall_lastkill_down_at == death.acted_at)
            death.metres = self.darkcall_lastkill_down_metres;
        else if (now - death.acted_at <= 100)
            death.metres = darkcall_lastkill_metres(attacker, self);
    }
    else if (direct)
        death.metres = darkcall_lastkill_metres(attacker, self);
    else if (credited)
        death.acted_at = hit_at;

    if (credited)
    {
        death.killer = attacker.name;
        death.weapon = darkcall_lastkill_weapon(weapon, mod);
        death.headshot = isdefined(mod) && mod == "MOD_HEAD_SHOT";
        if (isdefined(mod) && mod == "MOD_CRUSH")
            death.metres = undefined;
    }

    darkcall_lastkill_store(death);
}

darkcall_lastkill_store(death)
{
    // Les 24 dernières morts suffisent, même si une équipe entière tombe d’un coup.
    kept = [];
    first = 0;
    if (level.darkcall_lastkill_deaths.size >= 24)
        first = 1;
    for (index = first; index < level.darkcall_lastkill_deaths.size; index++)
        kept[kept.size] = level.darkcall_lastkill_deaths[index];
    kept[kept.size] = death;
    level.darkcall_lastkill_deaths = kept;
}

darkcall_lastkill_enemy(attacker, victim)
{
    if (!isdefined(attacker) || !isplayer(attacker) || attacker == victim)
        return 0;
    if (level.teambased && isdefined(attacker.team) && isdefined(victim.team) && attacker.team == victim.team)
        return 0;
    return 1;
}

darkcall_lastkill_last_hit(attacker, victim, now)
{
    if (!isdefined(victim.attackerdata) || !isdefined(attacker.guid))
        return now;
    data = victim.attackerdata[attacker.guid];
    if (!isdefined(data) || !isdefined(data.lasttimedamaged))
        return now;
    return data.lasttimedamaged;
}

darkcall_lastkill_metres(attacker, victim)
{
    // Même conversion que le jeu pour ses tirs à longue distance.
    return int(distance(attacker.origin, victim.origin) / 39.37 + 0.5);
}

darkcall_lastkill_pick(winner)
{
    if (!isdefined(winner))
        return undefined;
    if (isstring(winner) && (winner == "tie" || winner == "none"))
        return undefined;

    last = undefined;
    foreach (death in level.darkcall_lastkill_deaths)
    {
        if (!darkcall_lastkill_is_winner(death, winner))
            last = death;
    }
    if (!isdefined(last))
        return undefined;

    // Quand une équipe tombe d’un coup, garder l’action la plus récente parmi ces morts.
    best = undefined;
    foreach (death in level.darkcall_lastkill_deaths)
    {
        if (darkcall_lastkill_is_winner(death, winner) || last.died_at - death.died_at > 250)
            continue;
        if (!isdefined(best) || death.acted_at > best.acted_at
            || (death.acted_at == best.acted_at && !isdefined(best.killer)))
            best = death;
    }
    return best;
}

darkcall_lastkill_is_winner(death, winner)
{
    if (isstring(winner))
        return isdefined(death.team) && death.team == winner;
    return isdefined(death.player) && death.player == winner;
}

darkcall_lastkill_winner_names(winner)
{
    if (!isstring(winner))
        return winner.name;

    names = "";
    count = 0;
    foreach (player in scripts\mp\utility\teams::getteamdata(winner, "players"))
    {
        if (!isdefined(player) || !isdefined(player.name))
            continue;
        count++;
        if (count == 1)
            names = player.name;
        else if (count == 2)
            names = names + ", " + player.name;
    }
    if (count > 2)
        names = names + " +" + (count - 2);
    return names;
}

// Les accents s’affichent bien en jeu, vu le 31 décembre avec les textes du mod Défis.
darkcall_lastkill_captions(death, winners)
{
    who = death.victim + " tombe sans tireur";
    how = "Gaz, chute ou abandon";
    if (isdefined(death.killer))
    {
        who = death.killer + " contre " + death.victim;
        how = death.weapon;
        if (isdefined(death.metres))
            how = how + "  |  " + death.metres + " m";
        if (istrue(death.headshot))
            how = how + "  |  Headshot";
    }

    win = "";
    if (winners != "")
        win = "Victoire : " + winners;
    return ["DERNIER KILL", who, how, win];
}

darkcall_lastkill_show(captions)
{
    foreach (player in level.players)
    {
        if (isdefined(player) && isplayer(player) && !isbot(player))
            player darkcall_lastkill_show_player(captions);
    }
}

darkcall_lastkill_show_player(captions)
{
    heights = [96, 112, 134, 152];
    scales = [1.05, 1.5, 1.15, 1.0];
    colors = [(0.55, 0.8, 1), (1, 1, 1), (0.86, 0.92, 1), (1, 0.84, 0.45)];

    self.darkcall_lastkill_rows = [];

    // Fond sombre pour lire la carte sur un ciel clair. Sa largeur suit le texte le plus long.
    width = 170;
    for (index = 0; index < captions.size; index++)
        width = max(width, captions[index].size * scales[index] * 5.2);
    panel = darkcall_lastkill_hud(90, 10);
    if (!isdefined(panel))
        return;
    panel.x = -24;
    panel.color = (0.03, 0.02, 0.06);
    panel setshader("white", int(min(width, 340)) + 16, 80);
    panel fadeovertime(0.3);
    panel.alpha = 0.55;
    self.darkcall_lastkill_rows[0] = panel;

    for (index = 0; index < captions.size; index++)
    {
        row = darkcall_lastkill_hud(heights[index], 11);
        if (!isdefined(row))
            return;
        row.font = "default";
        row.fontscale = scales[index];
        row.color = colors[index];
        row settext(captions[index]);
        row fadeovertime(0.3);
        row.alpha = 1;
        self.darkcall_lastkill_rows[index + 1] = row;
    }
}

darkcall_lastkill_hud(y, sort)
{
    element = newclienthudelem(self);
    if (!isdefined(element))
        return undefined;

    element.horzalign = "right";
    element.vertalign = "top";
    element.alignx = "right";
    element.aligny = "top";
    element.x = -32;
    element.y = y;
    element.sort = sort;
    element.archived = 0;
    element.alpha = 0;
    return element;
}

darkcall_lastkill_hide()
{
    foreach (player in level.players)
    {
        if (!isdefined(player) || !isdefined(player.darkcall_lastkill_rows))
            continue;
        foreach (row in player.darkcall_lastkill_rows)
        {
            if (isdefined(row))
                row destroy();
        }
        player.darkcall_lastkill_rows = undefined;
    }
}

darkcall_lastkill_weapon(weapon, mod)
{
    if (isdefined(mod))
    {
        if (mod == "MOD_EXECUTION")
            return "Exécution";
        if (mod == "MOD_CRUSH")
            return "Collision";
    }
    if (!isdefined(weapon))
        return "Arme inconnue";

    code = weapon;
    if (!isstring(weapon))
        code = weapon.basename;
    if (!isdefined(code) || code == "none")
        return "Arme inconnue";

    root = scripts\mp\utility\weapon::getweaponrootname(code);
    name = darkcall_lastkill_weapon_name(root);
    if (isdefined(name))
        return name;

    // Les munitions spéciales ont leur propre code. Il faut les lire avant les grenades du même nom.
    if (issubstr(code, "_xmike109"))
        return "Rytec AMR";
    if (issubstr(code, "_aalpha12"))
        return "JAK-12";
    if (issubstr(code, "_bolt"))
        return "Crossbow";
    if (issubstr(code, "dragonsbreath"))
        return "Fusil à pompe";
    if (issubstr(code, "throwingknife"))
        return "Couteau de lancer";
    if (issubstr(code, "molotov"))
        return "Molotov";
    if (issubstr(code, "thermite"))
        return "Thermite";
    if (issubstr(code, "semtex"))
        return "Semtex";
    if (issubstr(code, "claymore"))
        return "Claymore";
    if (issubstr(code, "c4_mp"))
        return "C4";
    if (issubstr(code, "at_mine"))
        return "Mine";
    if (issubstr(code, "frag_"))
        return "Grenade";
    if (scripts\mp\utility\weapon::iskillstreakweapon(code))
        return "Killstreak";
    if (scripts\mp\utility\weapon::isvehicleweapon(code))
        return "Véhicule";
    return darkcall_lastkill_weapon_family(root);
}

darkcall_lastkill_weapon_family(root)
{
    parts = strtok(root, "_");
    if (parts.size < 2)
        return "Arme inconnue";

    switch (parts[1])
    {
        case "ar":
            return "Fusil d'assaut";
        case "sm":
            return "Mitraillette";
        case "lm":
        case "mg":
            return "Mitrailleuse";
        case "sh":
            return "Fusil à pompe";
        case "sn":
            return "Sniper";
        case "mr":
        case "dm":
            return "Fusil tactique";
        case "pi":
            return "Pistolet";
        case "la":
            return "Lanceur";
        case "me":
            return "Arme blanche";
    }
    return "Arme inconnue";
}

// Noms affichés par Warzone. Une arme absente de la liste affiche sa famille.
darkcall_lastkill_weapon_name(root)
{
    switch (root)
    {
        case "iw8_pi_golf21":
            return "X16";
        case "iw8_pi_papa320":
            return "M19";
        case "iw8_pi_decho":
            return ".50 GS";
        case "iw8_pi_mike1911":
        case "iw8_pi_t9semiauto":
        case "s4_pi_mike1911":
            return "1911";
        case "iw8_pi_cpapa":
            return ".357 Magnum";
        case "iw8_pi_mike9":
            return "Renetti";
        case "iw8_pi_mike":
            return "Sykov";
        case "iw8_sm_mpapa5":
        case "iw8_sm_t9standard":
            return "MP5";
        case "iw8_sm_beta":
            return "PP19 Bizon";
        case "iw8_sm_augolf":
        case "iw8_sm_t9powerburst":
            return "AUG";
        case "iw8_sm_papa90":
            return "P90";
        case "iw8_sm_mpapa7":
            return "MP7";
        case "iw8_sm_uzulu":
            return "Uzi";
        case "iw8_sm_charlie9":
            return "CX-9";
        case "iw8_sm_smgolf45":
            return "Striker 45";
        case "iw8_sm_victor":
            return "Fennec";
        case "iw8_sm_secho":
            return "ISO";
        case "iw8_me_riotshield":
            return "Riot Shield";
        case "iw8_knife":
        case "iw8_knifestab":
        case "iw8_me_t9loadout":
            return "Couteau";
        case "iw8_me_akimboblades":
            return "Dual Kodachis";
        case "iw8_me_akimboblunt":
            return "Kali Sticks";
        case "iw8_fists":
            return "Poings";
        case "iw8_ar_mike4":
            return "M4A1";
        case "iw8_ar_akilo47":
        case "iw8_ar_t9damage":
            return "AK-47";
        case "iw8_ar_asierra12":
            return "Oden";
        case "iw8_ar_falpha":
            return "FR 5.56";
        case "iw8_ar_mcharlie":
            return "M13";
        case "iw8_ar_kilo433":
            return "Kilo 141";
        case "iw8_ar_falima":
            return "FAL";
        case "iw8_ar_scharlie":
            return "FN SCAR 17";
        case "iw8_ar_tango21":
            return "RAM-7";
        case "iw8_ar_sierra552":
            return "Grau 5.56";
        case "iw8_ar_galima":
            return "CR-56 AMAX";
        case "iw8_ar_anovember94":
            return "AN-94";
        case "iw8_ar_valpha":
            return "AS VAL";
        case "iw8_la_rpapa7":
        case "iw8_la_t9freefire":
            return "RPG-7";
        case "iw8_la_gromeo":
            return "PILA";
        case "iw8_la_juliet":
            return "JOKR";
        case "iw8_la_kgolf":
            return "Strela-P";
        case "iw8_la_mike32":
            return "MGL-32";
        case "iw8_sn_mike14":
            return "EBR-14";
        case "iw8_sn_kilo98":
        case "s4_mr_kalpha98":
            return "Kar98k";
        case "iw8_sn_sbeta":
            return "MK2 Carbine";
        case "iw8_sn_crossbow":
        case "iw8_sn_t9crossbow":
            return "Crossbow";
        case "iw8_sn_sksierra":
            return "SKS";
        case "iw8_sn_romeo700":
            return "SP-R 208";
        case "iw8_sn_alpha50":
            return "AX-50";
        case "iw8_sn_delta":
            return "Dragunov";
        case "iw8_sn_hdromeo":
            return "HDR";
        case "iw8_sn_xmike109":
            return "Rytec AMR";
        case "iw8_sh_dpapa12":
            return "R9-0";
        case "iw8_sh_oscar12":
            return "Origin 12";
        case "iw8_sh_charlie725":
            return "725";
        case "iw8_sh_romeo870":
            return "Model 680";
        case "iw8_sh_mike26":
            return "VLK Rogue";
        case "iw8_sh_aalpha12":
            return "JAK-12";
        case "iw8_lm_kilo121":
            return "M91";
        case "iw8_lm_pkilo":
            return "PKM";
        case "iw8_lm_lima86":
            return "SA87";
        case "iw8_lm_mgolf34":
            return "MG34";
        case "iw8_lm_mgolf36":
            return "Holger-26";
        case "iw8_lm_mkilo3":
            return "Bruen Mk9";
        case "iw8_lm_sierrax":
            return "FiNN LMG";
        case "iw8_lm_dblmg":
            return "Minigun";
        case "iw8_lm_slima":
            return "RAAL MG";
        case "iw8_sn_t9quickscope":
            return "Pelington 703";
        case "iw8_sn_t9standard":
            return "LW3 Tundra";
        case "iw8_sn_t9powersemi":
            return "M82";
        case "iw8_sn_t9damagesemi":
            return "Type 63";
        case "iw8_sn_t9precisionsemi":
            return "DMR 14";
        case "iw8_sn_t9cannon":
            return "ZRG 20mm";
        case "iw8_sn_t9accurate":
            return "Swiss K31";
        case "iw8_sn_t9explosivebow":
            return "Explosive Tip Crossbow";
        case "iw8_pi_t9burst":
            return "Diamatti";
        case "iw8_pi_t9revolver":
            return "Magnum";
        case "iw8_pi_t9fullauto":
            return "AMP63";
        case "iw8_sm_t9handling":
            return "Milano 821";
        case "iw8_sm_t9heavy":
            return "AK-74u";
        case "iw8_sm_t9fastfire":
            return "MAC-10";
        case "iw8_sm_t9burst":
            return "KSP 45";
        case "iw8_sm_t9capacity":
            return "Bullfrog";
        case "iw8_sm_t9accurate":
            return "LC10";
        case "iw8_sm_t9spray":
        case "s4_sm_ppapa41":
            return "PPSh-41";
        case "iw8_sm_t9nailgun":
            return "Nailgun";
        case "iw8_ar_t9standard":
            return "XM4";
        case "iw8_ar_t9accurate":
            return "Krig 6";
        case "iw8_ar_t9mobility":
            return "QBZ-83";
        case "iw8_ar_t9longburst":
            return "M16";
        case "iw8_ar_t9fasthandling":
            return "Groza";
        case "iw8_ar_t9fastfire":
            return "FFAR";
        case "iw8_ar_t9slowhandling":
            return "Fara 83";
        case "iw8_ar_t9slowfire":
            return "C58";
        case "iw8_ar_t9soviet":
            return "Vargo-S";
        case "iw8_sh_t9pump":
            return "Hauer 77";
        case "iw8_sh_t9semiauto":
            return "Gallo SA12";
        case "iw8_sh_t9fullauto":
            return "Streetsweeper";
        case "iw8_lm_t9accurate":
            return "Stoner 63";
        case "iw8_lm_t9slowfire":
            return "M60";
        case "iw8_lm_t9light":
            return "RPD";
        case "iw8_lm_t9fastfire":
            return "Ameli";
        case "iw8_la_t9standard":
            return "Cigma 2";
        case "iw8_la_t9launcher":
            return "M79";
        case "iw8_me_t9sledgehammer":
        case "s4_me_sledgehammer":
            return "Sledgehammer";
        case "iw8_me_t9wakizashi":
            return "Wakizashi";
        case "iw8_me_t9machete":
            return "Machete";
        case "iw8_me_t9etool":
            return "Shovel";
        case "iw8_me_t9ballisticknife":
            return "Ballistic Knife";
        case "iw8_me_t9bat":
            return "Baseball Bat";
        case "s4_mr_moscar":
            return "3-Line Rifle";
        case "s4_mr_aromeo99":
            return "Type 99";
        case "s4_mr_ptango41":
            return "Gorenko Anti-Tank Rifle";
        case "s4_pi_malpha96":
            return "Machine Pistol";
        case "s4_pi_ttango33":
            return "RATT";
        case "s4_pi_wecho":
            return "Top Break";
        case "s4_pi_luniform08":
            return "Klauser";
        case "s4_sm_thotel":
            return "M1928";
        case "s4_sm_stango5":
            return "Sten";
        case "s4_sm_mpapa40":
            return "MP-40";
        case "s4_sm_owhiskey":
            return "Owen Gun";
        case "s4_sm_tyankee100":
            return "Type 100";
        case "s4_sm_wecho43":
            return "Welgun";
        case "s4_sm_fromeo57":
            return "Marco 5";
        case "s4_sm_guniform45":
            return "H4 Blixen";
        case "s4_sm_aromeo43":
            return "Armaguerra 43";
        case "s4_sm_salpha26":
            return "RA 225";
        case "s4_ar_stango44":
            return "STG44";
        case "s4_ar_bromeopg":
            return "ITRA Burst";
        case "s4_ar_balpha":
            return "BAR";
        case "s4_ar_chotel41":
            return "NZ-41";
        case "s4_ar_voscar":
            return "Volkssturmgewehr";
        case "s4_ar_asierra44":
            return "AS44";
        case "s4_ar_fecho":
            return "Automaton";
        case "s4_ar_hyankee44":
            return "Cooper Carbine";
        case "s4_ar_kgolf40":
            return "KG M40";
        case "s4_ar_promeo45":
            return "Nikita AVT";
        case "s4_ar_emike1":
            return "EX1";
        case "s4_sh_becho":
            return "Einhorn Revolving";
        case "s4_sh_bromeo5":
            return "Gracey Auto";
        case "s4_sh_mike97":
            return "Combat Shotgun";
        case "s4_sh_lindia98":
            return "Double Barrel";
        case "s4_mg_mgolf42":
            return "MG42";
        case "s4_mg_dpapa27":
            return "DP27";
        case "s4_mg_bromeo37":
            return "Bren";
        case "s4_mg_tyankee11":
            return "Type 11";
        case "s4_mg_malpha7":
            return "Whitley";
        case "s4_mg_aalpha52":
            return "UGM-8";
        case "s4_la_m1bravo":
            return "M1 Bazooka";
        case "s4_la_palpha":
            return "Panzerschreck";
        case "s4_la_palpha42":
            return "Panzerfaust";
        case "s4_la_mkilo1":
            return "Mk11 Launcher";
        case "s4_me_rindigo":
            return "Combat Shield";
        case "s4_me_knife":
            return "FS Fighting Knife";
        case "s4_me_leiomano":
            return "Sawtooth";
        case "s4_me_katana":
            return "Katana";
        case "s4_me_axe":
            return "Skal Crusher";
        case "s4_mr_m1golf":
            return "M1 Garand";
        case "s4_mr_svictor40":
            return "SVT-40";
        case "s4_mr_gecho43":
            return "G-43";
        case "s4_mr_malpha1916":
            return "M1916";
        case "s4_me_icepick":
            return "Ice Axe";
    }
    return undefined;
}
