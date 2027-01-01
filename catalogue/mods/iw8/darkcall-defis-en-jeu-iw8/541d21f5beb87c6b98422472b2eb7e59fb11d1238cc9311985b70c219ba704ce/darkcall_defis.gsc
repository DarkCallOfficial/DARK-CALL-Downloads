// DARK CALL, Défis en jeu 0.3.2, IW8 1.64.5.
// Montre les défis au début de la partie, puis « Mission accomplie » quand un défi est réussi.
// Mesures et couleurs relevées dans les menus du jeu : ChallengesSummary et WZChallengesSummaryItem pour les défis,
// splashtable.csv (contractSuccess) pour la mission. 1 unité ici = 2,25 pixels en 1080p.
// Affichage seulement. Ce script n’écrit aucun kill, aucun XP et aucun camo.
main()
{
    if (isdefined(level.darkcall_defis_started))
        return;

    level.darkcall_defis_started = 1;
    level.darkcall_defis_loaded_at = gettime();
    // Ranked remet ce réglage à 0 au départ de la partie, il faut donc le lire avant.
    level.darkcall_defis_ranked = darkcall_defis_ranked_mode();
    level thread darkcall_defis_watch_ranked();
    level thread darkcall_defis_match();
}

darkcall_defis_ranked_mode()
{
    mode = getdvarint("dcr_ranked_mode", 0);
    if (mode == 0)
        mode = getdvarint("darkcall_ranked_mode", 0);
    return mode;
}

darkcall_defis_watch_ranked()
{
    level endon("br_prematchEnded");
    for (;;)
    {
        // Le launcher peut envoyer le choix Ranked pendant le pré-match.
        level.darkcall_defis_ranked = darkcall_defis_ranked_mode();
        wait 0.25;
    }
}

darkcall_defis_match()
{
    level waittill("br_prematchEnded");
    // Laisse le mod Ranked prendre sa décision avant de créer un affichage.
    wait 1;

    if (level.darkcall_defis_ranked != 0 || isdefined(level.dcr_ledger) || isdefined(level.darkcall_scores))
    {
        // Une partie classée va changer le vrai total. L’ancien ne doit pas réapparaître ensuite.
        if (level.darkcall_defis_ranked != 2)
        {
            setdvar("darkcall_defis_total", "-1");
            setdvar("darkcall_defis_auto", "");
        }
        return;
    }
    if (istrue(level.matchmakingmatch))
        return;

    // 0 éteint, 1 allumé.
    setdvarifuninitialized("darkcall_defis", 1);
    // Total tapé par l’hôte. -1 veut dire inconnu.
    setdvarifuninitialized("darkcall_defis_total", -1);
    // Rempli par le launcher : version.échéance.fin du cycle.kills restants.camo
    setdvarifuninitialized("darkcall_defis_auto", "");

    // Un défi déjà réussi avant cette partie n’est pas annoncé une deuxième fois.
    level.darkcall_defis_seen = [];
    foreach (goal in darkcall_defis_daily())
    {
        if (goal.done)
            level.darkcall_defis_seen[goal.name] = 1;
    }
    // Progression lit ce repère et n’écrit pas son propre message en double.
    level.darkcall_defis_announces = 1;
    level.darkcall_defis_cinematic = 0;
    level thread darkcall_defis_watch_cinematic();
    level thread darkcall_defis_announce();
    darkcall_defis_intro();
}

darkcall_defis_watch_cinematic()
{
    level waittill("br_ending_start");
    level.darkcall_defis_cinematic = 1;
}

darkcall_defis_enabled()
{
    return getdvarint("darkcall_defis", 1) != 0;
}

// Les défis et le total appartiennent à l’hôte. Lui seul les voit.
darkcall_defis_host()
{
    foreach (player in level.players)
    {
        if (isdefined(player) && isplayer(player) && !isbot(player) && player ishost())
            return player;
    }
    return undefined;
}

darkcall_defis_can_show()
{
    if (!isdefined(self.sessionstate) || self.sessionstate != "playing" || !isalive(self) || istrue(self.killcam))
        return 0;
    // Champs lus directement : un appel à br_public ne se résout pas dans IW8 1.64.5 et fait planter le jeu.
    if (istrue(self.gulag) || istrue(self.jailed) || istrue(self.gulagarena))
        return 0;
    // Compteur du jeu, positif quand il masque son HUD.
    return !isdefined(self.hidehudenabled) || self.hidehudenabled <= 0;
}

// Défis du jour ---------------------------------------------------------------

// Le mod Progression tient cette liste à jour : nom:cible:progrès:récompense donnée:XP,...
darkcall_defis_daily()
{
    goals = [];
    pieces = strtok(getdvar("darkcall_jour_defis"), ",");
    for (index = 0; index < pieces.size; index++)
    {
        parts = strtok(pieces[index], ":");
        if (parts.size != 5 || int(parts[1]) <= 0)
            continue;
        goal = spawnstruct();
        goal.name = parts[0];
        goal.target = int(parts[1]);
        goal.progress = int(min(int(parts[2]), goal.target));
        goal.done = goal.progress >= goal.target;
        goal.reward = int(parts[4]);
        goal.xp = 0;
        // L’XP est annoncée seulement si elle a vraiment été donnée.
        if (int(parts[3]) > 0)
            goal.xp = int(parts[4]);
        goals[goals.size] = goal;
    }
    return goals;
}

// Mêmes phrases que le menu (challengeutils.lua).
darkcall_defis_sentence(name, target)
{
    count = darkcall_defis_number(target);
    s = "s";
    if (target == 1)
        s = "";

    switch (name)
    {
        case "kills":
            return "Élimine " + count + " ennemi" + s;
        case "assaut":
            return "Élimine " + count + " ennemi" + s + " au fusil d'assaut";
        case "degats":
            return "Inflige " + count + " points de dégâts";
        case "precision":
            return "Élimine " + count + " ennemi" + s + " au fusil de précision";
        case "tete":
            return "Élimine " + count + " ennemi" + s + " d'une balle dans la tête";
        case "mitraillette":
            return "Élimine " + count + " ennemi" + s + " à la mitraillette";
        case "serie":
            return "Élimine " + count + " ennemi" + s + " sans mourir";
        case "pistolet":
            return "Élimine " + count + " ennemi" + s + " au pistolet";
        case "loin":
            return "Élimine " + count + " ennemi" + s + " de loin";
        case "pompe":
            return "Élimine " + count + " ennemi" + s + " au fusil à pompe";
        case "melee":
            return "Élimine " + count + " ennemi" + s + " au corps à corps";
        case "temps":
            return "Reste en vie " + count + " minute" + s + " en tout";
        case "parties":
            return "Joue " + count + " partie" + s + " jusqu'à la fin";
        case "longue":
            return "Reste en vie " + count + " minute" + s + " d'affilée";
        case "victoires":
            return "Gagne " + count + " partie" + s;
        case "caisses":
            return "Ouvre " + count + " caisse" + s;
        case "marche":
            return "Parcours " + count + " mètre" + s + " à pied";
        case "contrats":
            return "Réussis " + count + " contrat" + s;
        case "argent":
            return "Aie " + count + " $ sur toi en même temps";
    }
    // Défi plus récent que ce mod.
    return "";
}

// Mêmes titres que le menu (challengeutils.lua).
darkcall_defis_title(name)
{
    switch (name)
    {
        case "temps":
        case "parties":
        case "longue":
        case "victoires":
            return "Survie";
        case "caisses":
        case "marche":
        case "contrats":
        case "argent":
            return "Exploration";
    }
    return "Combat";
}

// 12500 devient « 12 500 ».
darkcall_defis_number(value)
{
    if (value < 1000)
        return "" + value;
    rest = value % 1000;
    zeros = "";
    if (rest < 10)
        zeros = "00";
    else if (rest < 100)
        zeros = "0";
    return int(value / 1000) + " " + zeros + rest;
}

// Prochain camo de la saison ---------------------------------------------------

// Vide si le total est inconnu : aucun nombre n’est inventé.
darkcall_defis_camo()
{
    text = darkcall_defis_camo_sent(getdvar("darkcall_defis_auto"), darkcall_defis_now());
    if (text == "")
        text = darkcall_defis_camo_typed();
    return text;
}

// Dans IW8-Mod, getsystemtime() compte les secondes depuis l’ouverture du jeu : ce n’est pas une date.
// Le menu DARK CALL laisse la vraie heure dans darkcall_heure quand la partie part, en « jours:secondes » depuis
// 1970 (UTC). Même lecture que darkcall_winter_heure(). Rend 0 quand l’heure manque.
darkcall_defis_now()
{
    parts = strtok(getdvar("darkcall_heure"), ":");
    if (parts.size == 2 && int(parts[0]) > 20000)
        return int(parts[0]) * 86400 + int(parts[1]) + int((gettime() - level.darkcall_defis_loaded_at) / 1000);

    now = getsystemtime();
    if (now >= 1000000000)
        return now;
    return 0;
}

darkcall_defis_camo_sent(raw, now)
{
    if (now == 0)
        return "";
    parts = strtok(raw, ".");
    if (parts.size != 5 || parts[0] != "1")
        return "";

    expires = int(parts[1]);
    left = int(parts[3]);
    if (now >= expires || expires > now + 1200 || now >= int(parts[2]) || left < 0)
        return "";
    if (parts[4] == "0" && left == 0)
        return darkcall_defis_camo_all();
    if (left == 0)
        return "";

    switch (parts[4])
    {
        case "a":
            return darkcall_defis_camo_left("Nebula Drift", left);
        case "b":
            return darkcall_defis_camo_left("Chevron Void", left);
        case "c":
            return darkcall_defis_camo_left("Crimson Rift", left);
        case "d":
            return darkcall_defis_camo_left("Or liquide", left);
    }
    return "";
}

// Paliers de assets/saison1/saison.json. Or liquide (1500) attend que son défi existe sur le serveur.
darkcall_defis_camo_typed()
{
    total = getdvarint("darkcall_defis_total", -1);
    // Un texte tapé par erreur vaut 0 pour le moteur. Il ne doit pas devenir un faux total.
    if (total < 0 || ("" + total) != getdvar("darkcall_defis_total"))
        return "";
    if (total < 100)
        return darkcall_defis_camo_left("Nebula Drift", 100 - total);
    if (total < 500)
        return darkcall_defis_camo_left("Chevron Void", 500 - total);
    if (total < 1000)
        return darkcall_defis_camo_left("Crimson Rift", 1000 - total);
    return darkcall_defis_camo_all();
}

darkcall_defis_camo_left(name, left)
{
    s = "s";
    if (left == 1)
        s = "";
    return "Camo " + name + " : encore " + darkcall_defis_number(left) + " kill" + s + " en Ranked";
}

darkcall_defis_camo_all()
{
    return "Camos de la saison : tous réussis";
}

// Début de la partie -----------------------------------------------------------

darkcall_defis_intro()
{
    // Le panneau attend que l’hôte voie son HUD, puis reste 12 secondes à l’écran, une seule fois.
    left = 12;
    limit = gettime() + 120000;
    while (left > 0 && gettime() < limit && !istrue(level.gameended))
    {
        host = darkcall_defis_host();
        visible = isdefined(host) && darkcall_defis_enabled() && host darkcall_defis_can_show();
        if (visible && !isdefined(level.darkcall_defis_panel))
        {
            goals = darkcall_defis_intro_goals();
            camo = darkcall_defis_camo();
            if (goals.size == 0 && camo == "")
                return;
            level.darkcall_defis_panel = host darkcall_defis_intro_draw(goals, camo);
        }
        if (isdefined(level.darkcall_defis_panel))
        {
            darkcall_defis_fade(level.darkcall_defis_panel, visible, 0.3);
            if (visible)
                left -= 0.5;
        }
        wait 0.5;
    }
    if (isdefined(level.darkcall_defis_panel))
        darkcall_defis_remove(level.darkcall_defis_panel.parts);
    level.darkcall_defis_panel = undefined;
}

// Un défi plus récent que ce mod n’a pas de phrase ici : il n’est pas montré.
darkcall_defis_intro_goals()
{
    goals = [];
    foreach (goal in darkcall_defis_daily())
    {
        goal.text = darkcall_defis_sentence(goal.name, goal.target);
        goal.count = darkcall_defis_number(goal.progress) + "/" + darkcall_defis_number(goal.target);
        if (goal.text != "")
            goals[goals.size] = goal;
    }
    return goals;
}

// Le panneau « Défis quotidiens » du menu Warzone, en haut à droite. Ranked utilise cette place, mais jamais en même temps.
darkcall_defis_intro_draw(goals, camo)
{
    // Largeur du menu, agrandie si une phrase est plus longue. La colonne des nombres est la même pour chaque défi.
    width = max(191, camo.size * 4.7 + 14);
    column = 22;
    foreach (goal in goals)
    {
        width = max(width, goal.text.size * 4.7 + 14);
        column = max(column, goal.count.size * 3.6 + 6);
    }
    width = int(width);
    column = int(column);
    left = -24 - width;
    right = -24;
    height = 24 + goals.size * 42;
    if (camo != "")
        height += 14;

    white = (0.898, 0.89, 0.89);
    grey = (0.663, 0.651, 0.631);
    line = (0.549, 0.549, 0.549);
    blue = (0.475, 0.851, 1);

    parts = [];
    level.darkcall_defis_missing = 0;
    parts[parts.size] = darkcall_defis_box("right", "left", left, 60, width, height, (0.086, 0.086, 0.086), 0.6);
    parts[parts.size] = darkcall_defis_text("right", "left", left + 7, 64, "TES DÉFIS", 0.9, white);
    foreach (index, goal in goals)
    {
        top = 80 + index * 42;
        bar = width - 14 - column;
        parts[parts.size] = darkcall_defis_text("right", "left", left + 7, top + 4, darkcall_defis_title(goal.name), 0.9, white);
        parts[parts.size] = darkcall_defis_text("right", "left", left + 7, top + 16, goal.text, 0.9, grey);
        parts[parts.size] = darkcall_defis_text("right", "left", left + 7, top + 30, goal.count, 0.7, white);
        parts[parts.size] = darkcall_defis_box("right", "left", left + 7 + column, top + 32, bar, 5, (0, 0, 0), 0.3);
        // Un défi à zéro n’a pas de barre remplie : un fond de largeur 0 prendrait la taille de l’image.
        filled = int(bar * goal.progress / goal.target);
        if (goal.done)
            parts[parts.size] = darkcall_defis_box("right", "left", left + 7 + column, top + 32, bar, 5, blue, 1, 12);
        else if (filled > 0)
            parts[parts.size] = darkcall_defis_box("right", "left", left + 7 + column, top + 32, filled, 5, (0.647, 0.616, 0.584), 1, 12);
        if (goal.done)
            parts[parts.size] = darkcall_defis_text("right", "right", right - 7, top + 4, "Réussi", 0.9, blue);
        else if (goal.reward > 0)
            parts[parts.size] = darkcall_defis_text("right", "right", right - 7, top + 4, darkcall_defis_number(goal.reward) + " XP", 0.9, (1, 0.82, 0.188));
    }
    if (camo != "")
        parts[parts.size] = darkcall_defis_text("right", "left", left + 7, 83 + goals.size * 42, camo, 0.9, grey);
    // Les traits passent en dernier : s’il manque de la place à l’écran, ce sont eux que le jeu laisse tomber.
    lines = goals.size;
    if (camo != "" && goals.size > 0)
        lines++;
    for (index = 0; index < lines; index++)
        parts[parts.size] = darkcall_defis_box("right", "left", left + 5, 78 + index * 42, width - 10, 1, line, 0.25, 11);
    return darkcall_defis_panel(parts);
}

// Mission accomplie ------------------------------------------------------------

darkcall_defis_announce()
{
    limit = undefined;
    // Pas d’arrêt à game_ended : la victoire et la partie terminée comptent juste après.
    for (;;)
    {
        foreach (goal in darkcall_defis_daily())
        {
            if (!goal.done || isdefined(level.darkcall_defis_seen[goal.name]))
                continue;
            host = darkcall_defis_host();
            if (!isdefined(host) || !darkcall_defis_enabled() || !(host darkcall_defis_can_announce()))
                break;
            if (host darkcall_defis_mission(goal))
                level.darkcall_defis_seen[goal.name] = 1;
        }

        if (istrue(level.intermission))
        {
            if (!isdefined(limit))
                limit = gettime() + 15000;
            if (gettime() >= limit)
                return;
        }
        wait 0.5;
    }
}

darkcall_defis_can_announce()
{
    if (!istrue(level.gameended))
        return darkcall_defis_can_show();
    // La kill cam finale garde l’écran pour elle.
    if (istrue(level.showingfinalkillcam))
        return 0;
    // Fin de partie : avant la cinématique de victoire, ou après elle.
    return !level.darkcall_defis_cinematic || istrue(level.intermission);
}

// Titre du bleu de l’annonce « contrat réussi » du jeu, sur le même fond et avec le même trait que le panneau des défis.
// Rend 0 si le jeu n’avait plus de place à l’écran : la mission sera annoncée au tour suivant.
darkcall_defis_mission(goal)
{
    // Au-dessus du viseur pendant la partie. À la fin, entre l’annonce du jeu et le Bilan de partie.
    top = 118;
    if (istrue(level.gameended))
        top = 226;
    text = darkcall_defis_sentence(goal.name, goal.target);
    height = 34;
    if (text != "")
        height += 16;
    if (goal.xp > 0)
        height += 16;
    width = int(max(196, text.size * 5.4)) + 24;

    parts = [];
    level.darkcall_defis_missing = 0;
    parts[parts.size] = darkcall_defis_box("center", "center", 0, top, width, height, (0.086, 0.086, 0.086), 0.6);
    title = darkcall_defis_text("center", "center", 0, top + 5, "MISSION ACCOMPLIE", 1.9, (0.337, 0.69, 0.929));
    parts[parts.size] = title;
    line = top + 35;
    if (text != "")
    {
        parts[parts.size] = darkcall_defis_text("center", "center", 0, line, text, 1.05, (0.949, 0.925, 0.906));
        line += 15;
    }
    if (goal.xp > 0)
        parts[parts.size] = darkcall_defis_text("center", "center", 0, line, "+" + darkcall_defis_number(goal.xp) + " XP", 1.05, (1, 0.82, 0.188));
    if (height > 34)
        parts[parts.size] = darkcall_defis_box("center", "center", 0, top + 31, width - 10, 1, (0.549, 0.549, 0.549), 0.25, 11);
    panel = darkcall_defis_panel(parts);
    if (!isdefined(panel))
        return 0;

    self playsoundtoplayer("br_splash_mission_complete", self);
    // Le titre arrive un peu grand puis se pose, comme les titres du jeu (fontpulse dans scripts/mp/hud.gsc).
    title.fontscale = 2.5;
    darkcall_defis_fade(panel, 1, 0.15);
    wait 0.05;
    title changefontscaleovertime(0.2);
    title.fontscale = 1.9;
    stop = gettime() + 5000;
    while (gettime() < stop && darkcall_defis_enabled() && darkcall_defis_can_announce())
        wait 0.1;
    darkcall_defis_fade(panel, 0, 0.3);
    wait 0.4;
    darkcall_defis_remove(panel.parts);
    return 1;
}

// Éléments à l’écran -------------------------------------------------------------

darkcall_defis_part(side, align, x, y, sort, alpha)
{
    part = newclienthudelem(self);
    if (!isdefined(part))
    {
        level.darkcall_defis_missing = 1;
        return undefined;
    }
    part.horzalign = side;
    part.vertalign = "top";
    part.alignx = align;
    part.aligny = "top";
    part.x = x;
    part.y = y;
    part.sort = sort;
    part.alpha = 0;
    part.darkcall_alpha = alpha;
    part.hidewheninmenu = 1;
    part.archived = 0;
    return part;
}

darkcall_defis_box(side, align, x, y, width, height, color, alpha, sort)
{
    if (!isdefined(sort))
        sort = 10;
    part = darkcall_defis_part(side, align, x, y, sort, alpha);
    if (isdefined(part))
    {
        part.color = color;
        part setshader("white", width, height);
    }
    return part;
}

darkcall_defis_text(side, align, x, y, text, scale, color)
{
    part = darkcall_defis_part(side, align, x, y, 13, 1);
    if (isdefined(part))
    {
        part.font = "default";
        part.fontscale = scale;
        part.color = color;
        part settext(text);
    }
    return part;
}

// Le jeu a un nombre limité d’éléments. S’il en manque un, on retire les autres et on réessaie plus tard.
darkcall_defis_panel(parts)
{
    if (level.darkcall_defis_missing)
    {
        darkcall_defis_remove(parts);
        return undefined;
    }
    panel = spawnstruct();
    panel.parts = parts;
    panel.visible = 0;
    return panel;
}

darkcall_defis_fade(panel, visible, time)
{
    // Rien n’est renvoyé au jeu si rien ne change.
    if (panel.visible == visible)
        return;
    panel.visible = visible;
    foreach (part in panel.parts)
    {
        if (!isdefined(part))
            continue;
        part fadeovertime(time);
        if (visible)
            part.alpha = part.darkcall_alpha;
        else
            part.alpha = 0;
    }
}

darkcall_defis_remove(parts)
{
    foreach (part in parts)
    {
        if (isdefined(part))
            part destroy();
    }
}
