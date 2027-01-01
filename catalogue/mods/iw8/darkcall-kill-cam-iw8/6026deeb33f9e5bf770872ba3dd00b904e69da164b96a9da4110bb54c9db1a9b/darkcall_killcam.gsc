// DARK CALL, Kill cam finale 0.1.0 pour IW8 1.64.5.
// Le dernier kill est rejoué en 6 secondes juste avant la cinématique de victoire. Tout ce qui est
// affiché vient du jeu. Le mod ne marche ni en Ranked ni en partie publique.
//
// Noms écrits par numéro, car ils changent selon la version de gsc-tool :
//   _id_117CA = fiche du tir qui a mis un joueur à terre    _id_EF30  = attente avant la cinématique
//   _id_EF95  = fonction appelée avant la cinématique       _id_10D6D = ce spectateur voit l’écran Victoire
main()
{
    if (istrue(level.darkcall_killcam_started))
        return;

    level.darkcall_killcam_started = 1;
    // Ranked remet ce réglage à 0 dès la fin du pré-match, il faut donc le lire avant.
    level thread darkcall_killcam_match(getdvarint("dcr_ranked_mode", 0));
}

darkcall_killcam_match(ranked_mode)
{
    level waittill("br_prematchEnded");

    if (ranked_mode != 0 || getdvarint("dcr_ranked_mode", 0) != 0 || isdefined(level.dcr_ledger))
        return;
    if (istrue(scripts\mp\utility\game::matchmakinggame()) || !darkcall_killcam_supported())
        return;
    if (!isdefined(level.onplayerkilled))
        return;

    setdvarifuninitialized("darkcall_killcam", 1);
    level.darkcall_killcam_deaths = [];

    // Le jeu garde sa propre fonction. Le mod note l’élimination, puis la rappelle.
    level.darkcall_killcam_previous = level.onplayerkilled;
    level.onplayerkilled = ::darkcall_killcam_on_killed;

    level waittill("game_ended", winner);

    // Le launcher peut choisir Ranked pendant le pré-match. Ces deux tableaux existent seulement en Ranked.
    if (isdefined(level.dcr_ledger) || isdefined(level.darkcall_scores) || getdvarint("darkcall_killcam", 1) == 0)
        return;

    death = darkcall_killcam_pick(winner);
    if (!darkcall_killcam_ready(death))
        return;

    level.darkcall_killcam_death = death;
    level.darkcall_killcam_winner = winner;
    darkcall_killcam_prepare(death);

    // Le jeu appelle cette fonction, et l’attend, juste avant de lancer la cinématique.
    level.darkcall_killcam_before = level._id_EF95;
    level._id_EF95 = ::darkcall_killcam_play;
}

darkcall_killcam_supported()
{
    if (!isdefined(level.gametype) || level.gametype != "br")
        return 0;

    // Modes gagnés par la dernière équipe en vie. Pillage et ses variantes se gagnent à l’argent.
    variant = getdvar("scr_br_gametype", "");
    return variant == "" || variant == "none" || variant == "mini" || variant == "rebirth" || variant == "rebirth_reverse";
}

// ---- Pendant la partie : noter les dernières éliminations.

darkcall_killcam_on_killed(inflictor, attacker, damage, mod, weapon, direction, hitloc, offset, duration, life)
{
    self thread darkcall_killcam_record(inflictor, attacker, mod, weapon, offset);
    self [[ level.darkcall_killcam_previous ]](inflictor, attacker, damage, mod, weapon, direction, hitloc, offset, duration, life);
}

darkcall_killcam_record(inflictor, attacker, mod, weapon, offset)
{
    if (!isdefined(self) || !isplayer(self))
        return;

    // Le jeu déclare la partie finie avant de prévenir de la toute dernière mort, dans la même image.
    now = gettime();
    if (istrue(level.gameended) && (!isdefined(level.gameendtime) || now > level.gameendtime))
        return;

    death = spawnstruct();
    death.player = self;
    death.team = self.team;
    death.died_at = now;
    death.acted_at = now;

    if (darkcall_killcam_direct(attacker, self, mod, now))
        death.clip = darkcall_killcam_clip(inflictor, attacker, self, mod, weapon, offset);
    else if (isdefined(self._id_117CA))
    {
        // Un joueur déjà à terre qui saigne, ou dont l’équipe tombe : montrer le tir qui l’a mis à terre.
        down = self._id_117CA;
        if (isdefined(down.deathtime) && darkcall_killcam_enemy(down.attacker, self))
        {
            death.acted_at = down.deathtime;
            death.clip = darkcall_killcam_clip(down.inflictor, down.attacker, self, down.meansofdeath, down.objweapon, down.psoffsettime);
        }
    }

    // Les 24 dernières morts suffisent, même si une équipe entière tombe d’un coup.
    kept = [];
    first = 0;
    if (level.darkcall_killcam_deaths.size >= 24)
        first = 1;
    for (index = first; index < level.darkcall_killcam_deaths.size; index++)
        kept[kept.size] = level.darkcall_killcam_deaths[index];
    kept[kept.size] = death;
    level.darkcall_killcam_deaths = kept;
}

darkcall_killcam_enemy(attacker, victim)
{
    if (!isdefined(attacker) || !isplayer(attacker) || attacker == victim)
        return 0;
    if (level.teambased && isdefined(attacker.team) && isdefined(victim.team) && attacker.team == victim.team)
        return 0;
    return 1;
}

darkcall_killcam_direct(attacker, victim, mod, now)
{
    if (!darkcall_killcam_enemy(attacker, victim) || !isdefined(mod))
        return 0;
    if (mod == "MOD_EXECUTION")
        return 1;

    // Le gaz et la chute gardent parfois le nom du dernier tireur. Sans tir à l’instant, rien à montrer.
    if (!isdefined(victim.attackerdata) || !isdefined(attacker.guid))
        return 0;
    data = victim.attackerdata[attacker.guid];
    return isdefined(data) && isdefined(data.lasttimedamaged) && now - data.lasttimedamaged <= 100;
}

darkcall_killcam_clip(inflictor, attacker, victim, mod, weapon, offset)
{
    if (!isdefined(mod) || !isdefined(weapon) || isstring(weapon) || !isdefined(weapon.basename))
        return undefined;
    if (!isdefined(attacker.lastspawntime))
        return undefined;
    if (!isdefined(inflictor))
        inflictor = attacker;
    if (!isdefined(offset))
        offset = 0;

    // Même recette que le jeu pour ses propres kill cams : missile, grenade ou yeux du tireur.
    index = -1;
    birth = 0;
    camera = victim scripts\mp\killcam::getkillcamentity(attacker, inflictor, weapon, mod);
    if (isdefined(camera))
    {
        index = camera getentitynumber();
        if (isdefined(camera.birthtime))
            birth = camera.birthtime;
    }

    sticks = mod == "MOD_IMPACT" || mod == "MOD_HEAD_SHOT" || mod == "MOD_GRENADE";
    perks = [];
    if (isdefined(attacker.pers) && isdefined(attacker.pers["loadoutPerks"]))
        perks = attacker.pers["loadoutPerks"];

    clip = scripts\mp\killcam::makekillcamdata(inflictor, spawnstruct(), attacker getentitynumber(), index, birth, victim getentitynumber(), sticks, weapon, offset, 12, attacker, victim, mod, perks, 0, 1);
    clip.attackers = victim.attackers;
    clip.attackerdata = victim.attackerdata;
    return clip;
}

// ---- Fin de partie : choisir le kill et préparer les joueurs.

darkcall_killcam_pick(winner)
{
    if (!isdefined(winner))
        return undefined;
    if (isstring(winner) && (winner == "tie" || winner == "none"))
        return undefined;

    last = undefined;
    foreach (death in level.darkcall_killcam_deaths)
    {
        if (!darkcall_killcam_is_winner(death, winner))
            last = death;
    }
    if (!isdefined(last))
        return undefined;

    // Quand une équipe tombe d’un coup, garder l’action la plus récente parmi ces morts.
    best = undefined;
    foreach (death in level.darkcall_killcam_deaths)
    {
        if (darkcall_killcam_is_winner(death, winner) || last.died_at - death.died_at > 250)
            continue;
        if (!isdefined(best) || death.acted_at > best.acted_at
            || (death.acted_at == best.acted_at && !isdefined(best.clip)))
            best = death;
    }
    return best;
}

darkcall_killcam_is_winner(death, winner)
{
    if (isstring(winner))
        return isdefined(death.team) && death.team == winner;
    return isdefined(death.player) && death.player == winner;
}

darkcall_killcam_ready(death)
{
    if (!isdefined(death) || !isdefined(death.clip))
        return 0;
    if (istrue(level.nukedetonated) || istrue(level.nukeincoming))
        return 0;

    // Un joueur parti ne peut plus être montré. Au-delà de 12 secondes, le jeu n’a plus l’enregistrement.
    clip = death.clip;
    if (!isdefined(clip.attacker) || !isdefined(clip.victim) || !isdefined(clip.attacker.lastspawntime))
        return 0;
    return gettime() - death.acted_at <= 12000;
}

darkcall_killcam_viewer(player)
{
    if (!isdefined(player) || !isplayer(player) || isbot(player) || isai(player) || player ismlgspectator())
        return 0;
    // Ces joueurs ont une caméra ou une tenue spéciale que le retour en jeu ne sait pas redonner.
    return !isdefined(player.usingremote) && !istrue(player scripts\mp\utility\killstreak::isjuggernaut());
}

darkcall_killcam_prepare(death)
{
    // Moins d’attente entre le dernier tir et la kill cam. L’écran Victoire garde 3,5 secondes.
    if (isdefined(level._id_EF30) && level._id_EF30 > 2.5)
        level._id_EF30 = 2.5;

    eyes = death.clip.attacker geteye();
    foreach (player in level.players)
    {
        if (!darkcall_killcam_viewer(player))
            continue;
        // La kill cam habituelle du dernier mort ferait doublon avec celle-ci.
        if (!isalive(player))
            player.cancelkillcam = 1;
        if (isdefined(player.killcam))
            player notify("abort_killcam");
        player loadcustomizationplayerview(death.clip.attacker);
        player predictstreampos(eyes, 1);
    }
}

// ---- La kill cam. Le jeu attend la fin de cette fonction avant la cinématique.

darkcall_killcam_play(winner)
{
    if (isdefined(level.darkcall_killcam_before))
        level [[ level.darkcall_killcam_before ]](winner);

    // Dans un fil à part : si une erreur arrête la kill cam, la partie se termine quand même.
    level.darkcall_killcam_done = 0;
    level thread darkcall_killcam_run(winner);
    limit = gettime() + 18000;
    while (!level.darkcall_killcam_done && gettime() < limit)
        wait 0.05;
}

darkcall_killcam_run(winner)
{
    darkcall_killcam_show(winner);
    level.darkcall_killcam_done = 1;
}

darkcall_killcam_show(winner)
{
    death = level.darkcall_killcam_death;
    if (!darkcall_killcam_ready(death))
        return;

    viewers = [];
    foreach (player in level.players)
    {
        if (darkcall_killcam_viewer(player))
            viewers[viewers.size] = player;
    }
    if (viewers.size == 0)
        return;

    // Une grenade ou un missile a disparu depuis. Le numéro gardé suffit pour la caméra.
    if (!isdefined(death.clip.einflictor))
        death.clip.einflictor = death.clip.attacker;

    level.showingfinalkillcam = 1;
    level.maxkillcamdelay = 0;
    setglobalsoundcontext("atmosphere", "killcam", 0.1);
    foreach (player in viewers)
        player thread darkcall_killcam_watch(death);

    wait (1 + level.maxkillcamdelay);
    limit = gettime() + 10000;
    while (darkcall_killcam_watching(viewers) && gettime() < limit)
        wait 0.05;

    // Tout remettre en place, même si la kill cam a été coupée en plein ralenti.
    setslowmotion(1, 1, 0);
    scripts\mp\gamelogic::resetsoundtimescalefactor();
    level.doingkillcamslowmo = undefined;
    setglobalsoundcontext("atmosphere", "", 0.5);

    foreach (player in viewers)
    {
        if (isdefined(player) && isdefined(player.killcam))
            player notify("abort_killcam");
    }
    wait 0.1;
    foreach (player in viewers)
    {
        if (isdefined(player) && isdefined(player.killcam))
            player scripts\mp\killcam::killcamcleanup(1, undefined, 0);
    }

    // Les gagnants reviennent en premier, les autres les regardent ensuite.
    foreach (player in viewers)
    {
        if (isdefined(player) && istrue(player.darkcall_killcam_alive))
            player thread darkcall_killcam_return_alive(winner);
    }
    darkcall_killcam_wait_returned(viewers, 1);
    foreach (player in viewers)
    {
        if (isdefined(player) && !istrue(player.darkcall_killcam_alive))
            player thread darkcall_killcam_return_dead(winner);
    }
    darkcall_killcam_wait_returned(viewers, 0);

    level.showingfinalkillcam = 0;
    // Le jeu ne doit pas la rejouer si la cinématique est désactivée.
    level.skipfinalkillcam = 1;
}

darkcall_killcam_watching(viewers)
{
    foreach (player in viewers)
    {
        if (isdefined(player) && isdefined(player.killcam))
            return 1;
    }
    return 0;
}

darkcall_killcam_wait_returned(viewers, alive_only)
{
    limit = gettime() + 2000;
    while (gettime() < limit)
    {
        waiting = 0;
        foreach (player in viewers)
        {
            if (!isdefined(player) || istrue(player.darkcall_killcam_returned))
                continue;
            if (!alive_only || istrue(player.darkcall_killcam_alive))
                waiting = 1;
        }
        if (!waiting)
            return;
        wait 0.05;
    }
}

darkcall_killcam_watch(death)
{
    self endon("disconnect");
    clip = death.clip;

    self.darkcall_killcam_returned = 0;
    self.darkcall_killcam_alive = isalive(self) && isdefined(self.sessionstate) && self.sessionstate == "playing";
    if (self.darkcall_killcam_alive)
        darkcall_killcam_save();

    // Le suivi des coéquipiers reprendrait la caméra au milieu de la kill cam.
    self notify("forcePlayerSpectateTarget");
    self notify("playerMonitorSpectatorCycle");

    self scripts\mp\utility\player::restorebasevisionset(0);
    self.killcamentitylookat = clip.victim getentitynumber();
    self scripts\mp\damage::updatedeathdetails(clip.attackers, clip.attackerdata, clip.attacker);
    if (!scripts\mp\utility\weapon::iskillstreakweapon(clip.objweapon.basename))
        self scripts\mp\killcam::setkillcamnormalweaponomnvars(clip.objweapon, clip.smeansofdeath, clip.einflictor, clip.executionref);

    self setclientomnvar("ui_br_end_game_splash_type", 0);
    self setclientomnvar("post_game_state", 3);
    self setclientomnvar("ui_killcam_victim_or_attacker", 1);
    self playlocalsound("final_killcam_in");
    self setclienttriggeraudiozonepartial("killcam", "mix");

    self thread darkcall_killcam_fade_out();
    // Le dernier 0 évite la fin de partie du mode multijoueur, qui sauterait la cinématique.
    self scripts\mp\killcam::dokillcamfromstruct(clip, (gettime() - death.acted_at) / 1000, 0, 0);
}

darkcall_killcam_fade_out()
{
    self endon("disconnect");
    self endon("killcam_ended");

    limit = gettime() + 1000;
    while (!isdefined(self.killcam))
    {
        if (gettime() > limit)
            return;
        wait 0.05;
    }
    // Le noir cache le retour du joueur sur l’île.
    if (isdefined(self.killcamlength) && self.killcamlength > 1)
    {
        wait (self.killcamlength - 0.45);
        self scripts\mp\utility\game::setuipostgamefade(1);
    }
}

darkcall_killcam_save()
{
    origin = self.origin;
    // Un gagnant en l’air revient au sol, sous sa position.
    if (!self isonground())
        origin = playerphysicstrace(origin, origin - (0, 0, 20000));

    self.darkcall_killcam_origin = origin;
    self.darkcall_killcam_angles = self getplayerangles();
    self.darkcall_killcam_weapons = self getweaponslistprimaries();
    self.darkcall_killcam_weapon = self getcurrentprimaryweapon();
}

// ---- Retour en jeu, avant la cinématique.

darkcall_killcam_return_alive(winner)
{
    self endon("disconnect");

    if (self.sessionstate != "playing")
    {
        // Même suite que la réapparition du jeu, au même endroit, sans changer le nombre de vivants.
        self.prevrevivepos = undefined;
        self.forcespawnorigin = self.darkcall_killcam_origin;
        self.forcespawnangles = self.darkcall_killcam_angles;
        self.isrespawn = 1;
        self.alreadyaddedtoalivecount = 1;
        self scripts\mp\playerlogic::spawnplayer(0, 0);
        self.spawnprotection = 1;
        self.plotarmor = 1;
        wait 0.1;

        foreach (weapon in self.darkcall_killcam_weapons)
        {
            if (isdefined(weapon) && !self hasweapon(weapon))
                self scripts\cp_mp\utility\inventory_utility::_giveweapon(weapon, undefined, undefined, 1);
        }
        if (isdefined(self.darkcall_killcam_weapon) && self hasweapon(self.darkcall_killcam_weapon))
            self switchtoweaponimmediate(self.darkcall_killcam_weapon);
    }
    darkcall_killcam_finish(winner);
}

darkcall_killcam_return_dead(winner)
{
    self endon("disconnect");

    target = darkcall_killcam_target(self, winner);
    if (isdefined(target))
    {
        number = target getentitynumber();
        self scripts\mp\utility\player::updatesessionstate("spectator");
        self allowspectateteam("freelook", 0);
        self allowspectateteam("none", 0);
        if (isdefined(target.team))
            self allowspectateteam(target.team, 1);

        self.forcespectatorclient = number;
        limit = gettime() + 1000;
        while (gettime() < limit)
        {
            wait 0.05;
            seen = self getspectatingplayer();
            if (!isdefined(target) || (isdefined(seen) && seen == target))
                break;
        }
        self.forcespectatorclient = -1;
        if (isdefined(target))
            self spectateclientnum(number, 1);
    }
    darkcall_killcam_finish(winner);
}

darkcall_killcam_target(viewer, winner)
{
    // Un gagnant en vie, sinon n’importe quel joueur en vie.
    other = undefined;
    foreach (player in level.players)
    {
        if (!isdefined(player) || player == viewer || !isalive(player) || !isdefined(player.sessionstate) || player.sessionstate != "playing")
            continue;
        if (darkcall_killcam_won(player, winner))
            return player;
        other = player;
    }
    return other;
}

darkcall_killcam_won(player, winner)
{
    if (!isdefined(winner))
        return 0;
    if (isstring(winner))
        return isdefined(player.team) && player.team == winner;
    return player == winner;
}

darkcall_killcam_finish(winner)
{
    self clearclienttriggeraudiozone(1);
    self playlocalsound("final_killcam_out");

    // 9 est l’état du jeu pour l’écran de victoire, 0 le retire.
    state = 0;
    if (darkcall_killcam_won(self, winner) || istrue(self._id_10D6D))
        state = 9;
    self setclientomnvar("post_game_state", state);

    self.darkcall_killcam_returned = 1;
    self thread scripts\mp\utility\game::setuipostgamefade(0);
}
