// DARK CALL - Bilan de partie 0.3.0, pour IW8 1.64.5.
// Précision, tirs à la tête, plus long tir et dégâts du joueur, affichés à gauche de l'écran à la fin d'une partie BR.
main()
{
    if (istrue(level.darkcall_bilan_started))
        return;

    level.darkcall_bilan_started = 1;
    level thread darkcall_bilan_match();
}

darkcall_bilan_match()
{
    // Cet événement n'existe qu'en Battle Royale. Les autres modes restent inchangés.
    level waittill("br_prematchEnded");

    // Ranked décide sur le même événement s'il ouvre une partie classée. On le laisse passer d'abord.
    wait 1;
    setdvarifuninitialized("darkcall_bilan", 1);
    if (!darkcall_bilan_allowed() || scripts\mp\utility\game::matchmakinggame())
        return;

    // Le jeu appelle déjà une fonction à chaque dégât. On la garde et on la rappelle toujours.
    level.darkcall_bilan_previous = level.preplayerdamaged;
    level.preplayerdamaged = ::darkcall_bilan_on_damage;

    foreach (player in level.players)
        player darkcall_bilan_attach();
    level thread darkcall_bilan_connections();
    level thread darkcall_bilan_watch_cinematic();

    level waittill("game_ended");
    level.darkcall_bilan_closed = 1;
    // Le réglage ou Ranked ont pu changer pendant la partie.
    if (darkcall_bilan_allowed())
        darkcall_bilan_finish();
}

darkcall_bilan_allowed()
{
    // Ces deux tableaux existent seulement en Ranked.
    return getdvarint("darkcall_bilan", 1) == 1 && !isdefined(level.dcr_ledger) && !isdefined(level.darkcall_scores);
}

darkcall_bilan_connections()
{
    level endon("game_ended");
    for (;;)
    {
        level waittill("connected", player);
        if (isdefined(player))
            player darkcall_bilan_attach();
    }
}

darkcall_bilan_attach()
{
    // Aucun suivi pour les bots, donc aucun coût à chacun de leurs tirs.
    if (!isplayer(self) || isbot(self) || isai(self) || isdefined(self.darkcall_bilan))
        return;

    record = spawnstruct();
    record.shots = 0;
    record.hits = 0;
    record.last_hit = -1;
    record.heads = 0;
    record.last_head = -1;
    record.longest = 0;
    self.darkcall_bilan = record;
    self thread darkcall_bilan_watch_shots(record);
}

darkcall_bilan_watch_shots(record)
{
    self endon("disconnect");
    level endon("game_ended");
    for (;;)
    {
        self waittill("weapon_fired", weapon);
        if (!darkcall_bilan_in_jail() && darkcall_bilan_is_gun(weapon))
            record.shots++;
    }
}

darkcall_bilan_on_damage(inflictor, attacker, victim, damage, flags, means, weapon, point, direction, hit_location, time_offset, model, part)
{
    if (isdefined(level.darkcall_bilan_previous))
        self thread [[ level.darkcall_bilan_previous ]](inflictor, attacker, victim, damage, flags, means, weapon, point, direction, hit_location, time_offset, model, part);

    if (istrue(level.darkcall_bilan_closed) || !isdefined(attacker) || !isdefined(attacker.darkcall_bilan))
        return;
    if (!isdefined(victim) || !isplayer(victim) || attacker == victim || !darkcall_bilan_is_direct(means))
        return;
    if (level.teambased && isdefined(attacker.team) && isdefined(victim.team) && attacker.team == victim.team)
        return;
    if (attacker darkcall_bilan_in_jail() || !darkcall_bilan_is_gun(weapon))
        return;

    record = attacker.darkcall_bilan;
    tick = gettime();
    // Les plombs d'une même cartouche arrivent ensemble et comptent pour un seul tir touché.
    if (record.last_hit != tick)
    {
        record.last_hit = tick;
        record.hits++;
    }

    // Même zone que les tirs à la tête du jeu.
    if (isdefined(hit_location) && (hit_location == "head" || hit_location == "helmet") && record.last_head != tick)
    {
        record.last_head = tick;
        record.heads++;
    }

    // Une balle peut toucher après la mort du tireur. Sa position n'est alors plus celle du tir.
    if (!isalive(attacker))
        return;
    range = distance(attacker.origin, victim.origin);
    if (range > record.longest)
        record.longest = range;
}

darkcall_bilan_in_jail()
{
    // Même règle que les dégâts du jeu : le duel du Goulag compte, l'attente en prison non.
    return istrue(self.gulag) && !istrue(self.gulagarena);
}

darkcall_bilan_is_direct(means)
{
    if (!isdefined(means))
        return 0;

    switch (means)
    {
        case "MOD_PISTOL_BULLET":
        case "MOD_RIFLE_BULLET":
        case "MOD_HEAD_SHOT":
        case "MOD_EXPLOSIVE_BULLET":
        case "MOD_IMPACT":
        case "MOD_PROJECTILE":
            return 1;
        default:
            return 0;
    }
}

darkcall_bilan_is_gun(weapon)
{
    if (!isdefined(weapon) || !scripts\mp\weapons::weaponcanstoreaccuracystats(weapon))
        return 0;

    switch (weaponclass(weapon))
    {
        case "rifle":
        case "smg":
        case "mg":
        case "pistol":
        case "sniper":
        case "spread":
            return 1;
        default:
            return 0;
    }
}

darkcall_bilan_watch_cinematic()
{
    level waittill("br_ending_start");
    level.darkcall_bilan_cinematic = 1;
    darkcall_bilan_hide_all();
}

darkcall_bilan_finish()
{
    // Les chiffres sont figés dès la fin de la partie.
    foreach (player in level.players)
    {
        if (isdefined(player) && isdefined(player.darkcall_bilan))
            player.darkcall_bilan.lines = player darkcall_bilan_lines(player.darkcall_bilan);
    }

    // Le jeu laisse environ 4 secondes avant la cinématique. Ce fil ne la retarde pas.
    wait 0.4;
    if (!istrue(level.darkcall_bilan_cinematic))
        darkcall_bilan_show_all();
    wait 3.4;
    darkcall_bilan_hide_all();

    // Deuxième passage sur l'écran de fin, une fois la cinématique terminée.
    limit = gettime() + 120000;
    while (!istrue(level.intermission))
    {
        if (gettime() >= limit)
            return;
        wait 0.5;
    }
    darkcall_bilan_show_all();
    wait 10;
    darkcall_bilan_hide_all();
}

darkcall_bilan_lines(record)
{
    lines = ["BILAN DE PARTIE"];

    // Le tir qui finit la partie peut toucher avant d'être compté. Un tir touché est toujours un tir.
    shots = int(max(record.shots, record.hits));
    if (shots > 0)
    {
        percent = int(record.hits * 100 / shots + 0.5);
        // 100 % veut dire aucun tir raté, même après l'arrondi.
        if (percent == 100 && record.hits < shots)
            percent = 99;
        lines[1] = "Précision : " + percent + " %  (" + record.hits + " / " + shots + " tirs)";
    }
    else
        lines[1] = "Précision : aucun tir";

    lines[2] = "Tirs à la tête : " + record.heads;

    // 39,37 unités du jeu par mètre, comme pour le tir de loin affiché par le jeu.
    if (record.longest > 0)
        lines[3] = "Plus long tir : " + int(record.longest / 39.37 + 0.5) + " m";
    else
        lines[3] = "Plus long tir : aucun";

    // Total tenu par le jeu, armure comprise, le même que celui de son tableau des scores.
    if (isdefined(self.pers) && isdefined(self.pers["damage"]))
        lines[4] = "Dégâts : " + int(self.pers["damage"]);

    return lines;
}

darkcall_bilan_show_all()
{
    foreach (player in level.players)
    {
        if (isdefined(player) && isdefined(player.darkcall_bilan) && isdefined(player.darkcall_bilan.lines))
            player darkcall_bilan_show(player.darkcall_bilan);
    }
}

darkcall_bilan_show(record)
{
    if (isdefined(record.elements))
        return;

    record.elements = [];
    panel = darkcall_bilan_hud(24, 100, 10);
    if (isdefined(panel))
    {
        panel setshader("white", 236, 95);
        panel.color = (0.03, 0.02, 0.06);
        panel fadeovertime(0.3);
        panel.alpha = 0.55;
        record.elements[record.elements.size] = panel;
    }

    foreach (index, line in record.lines)
    {
        row = darkcall_bilan_hud(32, 105 + index * 17, 11);
        if (!isdefined(row))
            break;

        row.font = "default";
        row.fontscale = 1.05;
        row.color = (0.98, 0.93, 1);
        if (index == 0)
            row.color = (0.82, 0.65, 1);
        row settext(line);
        row fadeovertime(0.3);
        row.alpha = 1;
        record.elements[record.elements.size] = row;
    }
}

darkcall_bilan_hud(x, y, sort)
{
    element = newclienthudelem(self);
    if (!isdefined(element))
        return undefined;

    // À gauche, en face de la Carte du dernier kill. En bas, le bandeau « Warzone Victory! » le cachait.
    element.horzalign = "left";
    element.vertalign = "top";
    element.alignx = "left";
    element.aligny = "top";
    element.x = x;
    element.y = y;
    element.sort = sort;
    element.alpha = 0;
    element.hidewheninmenu = 1;
    element.archived = 0;
    return element;
}

darkcall_bilan_hide_all()
{
    foreach (player in level.players)
    {
        if (!isdefined(player) || !isdefined(player.darkcall_bilan) || !isdefined(player.darkcall_bilan.elements))
            continue;

        foreach (element in player.darkcall_bilan.elements)
        {
            if (isdefined(element))
                element destroy();
        }
        player.darkcall_bilan.elements = undefined;
    }
}
