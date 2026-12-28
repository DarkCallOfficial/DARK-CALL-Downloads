// Developed by cilism and enviuz

// Credits:
// Elbasedd - His "bot sauce" helped with bot ranks.
// RyGuy2Cool - Inspired me to actually study GSC.
// The Community - For inspiring me to make a GSC that solves a problem everyone has wanted a fix to.
// Testers! - Eeffoc, AKAJay, Vanguard, AceAdxm, JoelCantCode, Laura, and everyone who played it.

// ======================================================================
// CONFIG - Bots IW8. Relancer la partie après une modification.
// ======================================================================
iw10_config()
{
    cfg = spawnstruct();
    cfg.difficulty = 1;    // 0 Facile, 1 Normal, 2 Difficile, 3 Vétéran

    // Nom, palier moteur, erreur de visée, réaction, rotation, portée de
    // poursuite, intervalle de décision, durée relative des déplacements.
    // Le palier vide conserve le palier déjà attribué par le jeu.
    cfg.skills = [
        iw10_skill( "Facile",    "recruit",  1.40, 1.30, 0.78, 0.72, 1.30, 1.20 ),
        iw10_skill( "Normal",  "",         0.88, 0.93, 1.04, 1.00, 1.00, 1.00 ),
        iw10_skill( "Difficile", "hardened", 0.76, 0.81, 1.12, 1.18, 0.85, 0.92 ),
        iw10_skill( "Vétéran",   "veteran",  0.66, 0.70, 1.22, 1.35, 0.75, 0.82 )
    ];

    // Variation propre au bot. Planchers pour éviter la visée parfaite.
    cfg.trait_min = 0.94;
    cfg.trait_max = 1.06;
    cfg.error_min = 0.12;
    cfg.error_max = 8.00;
    cfg.error_gap = 0.05;
    cfg.reaction_min = 100;
    cfg.reaction_max = 1200;
    cfg.turn_min = 1.0;
    cfg.turn_max = 12.0;
    cfg.skill_spawn_delay = 0.5;

    // Valeurs de départ. Erreur min/max, réaction (ms), puis rotations
    // horizontale/verticale, avec et sans visée. Pas de lecture native au spawn.
    cfg.aim_default = [ 2.0, 3.0, 420, 6, 6, 6, 6 ];
    cfg.aim_vpn = [ 1.5, 2.5, 250, 4.0, 4.0, 4.0, 4.0 ];
    cfg.aim_realistic = [ 0.25, 0.50, 260, 10.0, 10.0, 10.0, 10.0 ];
    cfg.realistic_hip_distance = 50;
    cfg.throw_knife_chance = 0.01;

    // Poids, portée d'engagement, distance de combat, distance de déplacement,
    // délai de déplacement en ms, armes préférées. Les poids ci-dessous
    // totalisent 100. Un poids de 0 désactive le rôle.
    cfg.role_order = [ "rusher", "camper", "demon", "sniper", "flanker", "support", "balanced" ];
    cfg.roles = [];
    cfg.roles["camper"] = iw10_role( 15, 2300,  900,  220, 6500,
        [ "iw8_ar_sierra552", "iw8_ar_mcharlie", "s4_ar_chotel41" ] );
    cfg.roles["rusher"] = iw10_role( 18, 4200,  180,  750, 1000,
        [ "iw8_sm_mpapa5", "iw8_sm_mpapa7", "s4_sm_mpapa40", "s4_sm_ppapa41" ] );
    // Fonceur : charge ce qui est proche, au niveau choisi dans le menu.
    // Démon : rare, un niveau au-dessus, poursuit de loin et ne lâche pas sa cible.
    cfg.roles["demon"] = iw10_role( 8, 6500,  220,  600, 700,
        [ "iw8_sm_t9fastfire", "iw8_sm_mpapa7", "s4_ar_stango44" ] );
    cfg.roles["sniper"] = iw10_role( 12, 6200, 1550,  600, 2600,
        [ "iw8_sn_kilo98", "iw8_sn_t9accurate", "iw8_sn_alpha50" ] );
    cfg.roles["flanker"] = iw10_role( 14, 4300,  420,  780, 2600,
        [ "iw8_sm_t9fastfire", "iw8_sm_mpapa7", "s4_ar_stango44" ] );
    cfg.roles["support"] = iw10_role( 13, 2300,  780,    0, 3000,
        [ "iw8_ar_galima", "iw8_ar_t9standard", "s4_ar_chotel41" ] );
    cfg.roles["balanced"] = iw10_role( 20, 6500,  500, 1100, 1400, [] );

    // Distances en unités moteur (environ 39,37 unités par mètre).
    cfg.nav_radius = 350;
    cfg.goal_radius = 64;
    cfg.gas_margin = 500;          // Même marge pour les trajets et la fuite du gaz.
    cfg.sniper_height = 96;
    cfg.medic_range = 4000;
    cfg.support_medic_range = 5600;
    cfg.medic_approach_ms = 15000;

    // Réglages du salon privé. -1 signifie que le menu n'a rien choisi.
    cfg.min_bot_count = 1;
    cfg.default_bot_count = 32;   // Sans choix dans le menu.
    cfg.max_bot_count = 120;
    cfg.autofill = 1;
    // BR : conserver les modèles et profils natifs, répartir les décisions.
    cfg.light_ai = 1;
    cfg.scan_limit = 10;
    cfg.moves_per_tick = 4;       // Décisions de déplacement, hors urgence gaz et soins.
    cfg.patrol_delay_ms = 3500;   // Laisser le temps de finir une patrouille sans cible.
    cfg.squad_cache_ms = 1000;    // Partager les listes entre les Supports.
    cfg.gas_cache_ms = 1000;      // Un même point de repli pour le cercle courant.
    // Portée de tir et rythme des appuis par rôle. Le moteur garde sa cadence propre.
    cfg.fire_range = [];
    cfg.fire_range["camper"] = 2300;
    cfg.fire_range["rusher"] = 1700;
    cfg.fire_range["demon"] = 2800;
    cfg.fire_range["sniper"] = 6200;
    cfg.fire_range["flanker"] = 2400;
    cfg.fire_range["support"] = 2000;
    cfg.fire_range["balanced"] = 2200;
    cfg.combat_idle_delay = 0.5;
    cfg.target_scan_ms = 1250;
    cfg.target_candidates = 24; // Joueurs passés en revue par recherche.
    cfg.target_traces = 4;      // Lignes de vue mesurées par recherche, plus coûteuses.
    cfg.target_height = 48;
    // Budget commun par cycle pour les bots au sol sur Caldera.
    cfg.caldera_ground_delay = 0.10;
    cfg.caldera_ground_checks = 16;
    cfg.caldera_ground_starts = 2;
    cfg.caldera_target_searches = 4;
    cfg.caldera_ground_start_ms = 4000;
    // Autres cartes BR : rattraper les bots au sol dont le rôle n'a pas démarré.
    cfg.recover_ground_delay = 1.0;
    cfg.recover_ground_starts = 4;
    cfg.warmup_fire_range = 1600;
    cfg.warmup_fire_checks = 3;
    cfg.warmup_fire_delay = 0.20;
    cfg.combat_fire_delay = [ 0.45, 0.32, 0.25, 0.20 ];
    cfg.autofill_ready_delay = 2.0;
    cfg.autofill_batch_size = 8;
    cfg.caldera_batch_size = 4; // Réduire le pic de création sur Caldera.
    cfg.fallback_weapon = "iw8_ar_mcharlie";
    cfg.fallback_retry_ms = 5000; // Si le jeu retire l'arme de secours, attendre avant d'en redonner une.
    cfg.autofill_batch_pause = 0.30;
    cfg.autofill_retries = 3;   // Nouvelles demandes si un groupe n'arrive pas.
    cfg.autofill_retry_pause = 1.0;

    // Sauts du C-130 : répartir les bots entre ces deux parts du survol.
    // Sans cela, le moteur éjecte tous les passagers restants à la même image.
    cfg.jump_from = 0.12;
    cfg.jump_until = 0.80;
    cfg.jump_window_min = 15;
    cfg.jump_window_max = 150;
    cfg.jump_exit_margin = 3500; // Le moteur regarde cette distance devant l'avion.
    cfg.jump_gap_min = 0.10;
    cfg.jump_gap_max = 6.0;
    cfg.jump_squad_gap = 0.25;   // Écart entre les membres d'une escouade.

    // Sur Caldera, 0 coupe l'animation de saut pendant le survol, joueur compris.
    // Chaque saut animé crée deux objets et une scène liée au bot.
    cfg.caldera_jump_anims = 0;

    // Suivi sur Caldera, pour situer un plantage : pause normale, puis en vol.
    cfg.trace_delay = 5.0;
    cfg.trace_flight_delay = 1.0;

    // Destinations des bots sur Caldera, sans la mesure du jeu sur toute l'île.
    cfg.think_delay = 0.5;
    cfg.think_walk_min = 400;
    cfg.think_walk_max = 1500;
    cfg.think_walk_ms = 15000;   // Changer de destination après ce délai.
    cfg.think_retry_ms = 2000;   // Attente après un point introuvable.
    cfg.think_ammo_ms = 2000;

    // Bots gardés près des joueurs humains sur Caldera (39,37 unités par mètre).
    cfg.near_max = 11811;        // 300 m : au-delà, le bot est ramené.
    cfg.near_roam = 9842;        // 250 m : limite des destinations choisies par un bot.
    cfg.near_min = 2362;         // 60 m : jamais posé plus près.
    cfg.near_seen = 4724;        // 120 m si le point est devant un joueur.
    cfg.near_place = 7874;       // 200 m : distance maximale à l'arrivée.
    cfg.near_nav = 1500;         // Tolérance de hauteur pour trouver un sol navigable.
    cfg.near_air = 3000;         // Hauteur minimale au-dessus du joueur pour un bot en chute.
    cfg.near_delay = 0.25;       // Un seul bot déplacé par passage.
    cfg.near_checks = 8;
    cfg.near_tries = 3;
    cfg.near_wait_ms = 6000;     // Pause après un déplacement du même bot.
    cfg.near_retry_ms = 2000;
    cfg.near_jump_gap = 0.5;

    cfg.caldera_prematch_locations = 12; // Zones natives si la carte en propose assez.
    cfg.infil_ground_wait_ms = 45000;
    cfg.native_difficulties = [ "Recruit", "Regular", "Hardened", "Veteran" ];
    cfg.autofill_wait_limit_ms = 90000;

    // Affiche le type et la difficulté à la première apparition de chaque bot.
    cfg.debug_roles = getdvarint( "darkcall_bot_show_roles", 0 );

    // Bots plus réactifs, hors Caldera. Quatre valeurs : Facile, Normal, Difficile, Vétéran.
    cfg.hit_react_ms = [ 650, 430, 280, 170 ];     // Délai avant de répondre à un tir reçu.
    cfg.hit_switch_damage = [ 70, 45, 28, 15 ];    // Dégâts reçus avant de lâcher une cible visible plus proche.
    cfg.dodge_chance = [ 10, 25, 45, 65 ];         // Pas de côté, saut ou accroupi en combat, en %.
    cfg.hit_window_ms = 2500;    // Au-delà, le compte des dégâts reçus repart à zéro.
    cfg.threat_ms = 4500;        // Durée pendant laquelle le tireur reste la cible.
    cfg.threat_max_ms = 12000;
    cfg.dodge_gap_ms = 2200;

    // Butin réel du jeu : armes au sol et caisses (39,37 unités par mètre).
    cfg.loot_delay = 0.5;
    cfg.loot_radius = 1600;      // Caisses : 40 m, puis 80 m si rien n'est trouvé.
    cfg.loot_far_radius = 3200;
    cfg.loot_gun_radius = 250;   // Armes au sol : liste de tous les objets, donc tout près seulement.
    cfg.loot_scan_gap_ms = 250;  // Une seule recherche par quart de seconde pour tous les bots.
    cfg.loot_items = 200;        // Objets examinés par recherche.
    cfg.loot_height = 350;
    cfg.loot_nav = 150;
    cfg.loot_reach = 90;
    cfg.loot_travel_ms = 16000;
    cfg.loot_skip_ms = 60000;    // Objet refusé ou hors d'atteinte : l'oublier un moment.
    cfg.loot_retry_ms = 1500;
    cfg.loot_upgrade_ms = 8000;  // Rythme de recherche quand le bot a déjà une vraie arme.
    cfg.loot_better = 2;
    cfg.loot_cache_until = 8;    // Avec une arme de ce niveau, le bot ne cherche plus de caisse.
    cfg.loot_give_ms = 75000;    // Toujours sans vraie arme : en donner une déjà vue sur la carte.

    // Familles d'armes cherchées en priorité par chaque rôle.
    cfg.role_guns = [];
    cfg.role_guns["camper"] = [ "lm", "mg", "sh", "ar" ];
    cfg.role_guns["rusher"] = [ "sm", "sh" ];
    cfg.role_guns["demon"] = [ "sm", "ar" ];
    cfg.role_guns["sniper"] = [ "sn", "mr", "dm", "tr" ];
    cfg.role_guns["flanker"] = [ "sm", "ar" ];
    cfg.role_guns["support"] = [ "ar", "lm", "mg" ];
    cfg.role_guns["balanced"] = [ "ar", "sm" ];

    // Sans ennemi : longueur des trajets et temps passé à un poste.
    cfg.demon_range = 10000;     // 250 m : le démon cherche un adversaire jusque-là.
    cfg.demon_trait = 0.85;      // Visée et réaction du démon, plus bas = meilleur.
    cfg.patrol_nav = 600;
    cfg.patrol_leg_ms = 6000;
    cfg.patrol_min = [];
    cfg.patrol_max = [];
    cfg.patrol_min["rusher"] = 1400;
    cfg.patrol_max["rusher"] = 2200;
    cfg.patrol_min["demon"] = 1600;
    cfg.patrol_max["demon"] = 2600;
    cfg.patrol_min["flanker"] = 1000;
    cfg.patrol_max["flanker"] = 1700;
    cfg.patrol_min["support"] = 600;
    cfg.patrol_max["support"] = 1100;
    cfg.patrol_min["balanced"] = 700;
    cfg.patrol_max["balanced"] = 1400;
    cfg.post_tries = 4;
    cfg.post_min = 300;
    cfg.post_max = 1500;
    cfg.post_hold_min_ms = 35000;
    cfg.post_hold_max_ms = 60000;

    // Ne pas rester planté : cible hors d'atteinte, mur, toit, joueur encore dans les airs.
    cfg.unblock = getdvarint( "darkcall_bot_unblock", 1 ) != 0;
    cfg.blocked_ms = 4000;     // Sans avancer pendant ce temps : changer de chemin.
    cfg.blocked_move = 80;
    cfg.detour_ms = 8000;
    // Protection : jamais plus d'armes données que cela au même bot dans une vie.
    cfg.gifts_max = 6;

    // --- Nouveautés de la 1.2.0, une valeur par difficulté quand il y a une liste ---
    // Armes : une vraie arme du butin de la carte, donnée après un délai, sans fouiller la carte.
    cfg.gun_wait_min = 12;
    cfg.gun_wait_max = 40;
    cfg.gun_rarity = 2;          // 0 commun à 4 légendaire : pas mieux que rare.
    cfg.gun_choices = 3;         // Modèles différents par famille et par partie : moins à charger.
    cfg.gun_batch = 15;          // Armes triées par image, au départ de l'avion.
    // Bruits : tirs et course des adversaires (39,37 unités par mètre).
    cfg.hear_delay = 0.8;
    cfg.hear_shot = 3900;        // 100 m.
    cfg.hear_steps = 600;        // 15 m.
    cfg.hear_speed = 180;        // Plus lent, on n'entend rien.
    cfg.hear_shot_ms = 1200;
    cfg.hear_scale = [ 0.65, 0.85, 1.0, 1.15 ];
    cfg.hear_error = 0.12;       // Erreur sur le lieu, en part de la distance.
    cfg.hear_keep_ms = 12000;
    cfg.seen_ms = 6000;          // Mémoire du dernier endroit où l'ennemi a été vu.
    // Plaques : même durée et même effet qu'un joueur.
    cfg.plate_start = [ 1, 2, 3, 3 ];
    cfg.plate_max = 5;
    cfg.plate_find_ms = 45000;   // Une plaque « trouvée » de temps en temps.
    cfg.plate_calm_ms = 2500;    // Temps sans être touché avant d'en mettre une.
    // Repli : blessé et sans plaques, se mettre à couvert.
    cfg.cover_health = [ 0.25, 0.35, 0.45, 0.50 ];
    cfg.cover_step = 450;
    cfg.cover_near = 300;        // Ennemi plus près : se battre.
    cfg.cover_run_ms = 4000;
    cfg.cover_hold_ms = 5000;
    cfg.cover_gap_ms = 12000;
    // Grenades : une à la fois, contre un ennemi caché à moyenne distance.
    // Le bot la reçoit au moment de la lancer : rien de plus à faire tomber à sa mort.
    cfg.grenade_first_ms = 20000;
    cfg.grenade_give_ms = 60000;
    cfg.grenade_gap_ms = 20000;
    cfg.grenade_team_ms = 3000;    // Temps minimal entre deux grenades, tous bots confondus.
    cfg.grenade_min = 500;
    cfg.grenade_max = 1400;
    cfg.grenade_chance = [ 25, 45, 65, 80 ];
    // Argent, compté par centaines comme dans le jeu : 40 = 4 000 $.
    cfg.cash_wait_min = 15;
    cfg.cash_wait_max = 30;
    cfg.cash_max = 40;

    cfg.total_weight = 0;
    foreach ( role_name in cfg.role_order )
    {
        if ( cfg.roles[role_name].weight > 0 )
            cfg.total_weight += cfg.roles[role_name].weight;
    }

    selected = getdvarint( "darkcall_bot_difficulty", cfg.difficulty );
    cfg.difficulty = int( iw10_bound( selected, 0, cfg.skills.size - 1 ) );
    cfg.skill = cfg.skills[cfg.difficulty];
    return cfg;
}

iw10_skill( name, native_tier, error_scale, reaction_scale, turn_scale, range_scale, interval, move_scale )
{
    skill = spawnstruct();
    skill.name = name;
    skill.native_tier = native_tier;
    skill.error_scale = error_scale;
    skill.reaction_scale = reaction_scale;
    skill.turn_scale = turn_scale;
    skill.range_scale = range_scale;
    skill.interval = interval;
    skill.move_scale = move_scale;
    return skill;
}

iw10_role( weight, range, fight_distance, step, move_ms, weapons )
{
    role = spawnstruct();
    role.weight = weight;
    role.range = range;
    role.fight_distance = fight_distance;
    role.step = step;
    role.move_ms = move_ms;
    role.weapons = weapons;
    return role;
}

iw10_bound( value, low, high )
{
    if ( value < low )
        return low;
    if ( value > high )
        return high;
    return value;
}

// Seules cartes avec des bots. Partout ailleurs, le mod ne lance rien, quels que
// soient les réglages. Pour en ajouter une : son nom ici et dans CARTES_AVEC_BOTS
// du menu (brplaymenu.lua). Rebirth Island installée ici s'appelle mp_escape4 ;
// les autres noms sont ses variantes dans les scripts du jeu.
iw10_map_with_bots()
{
    foreach ( map in [ "mp_escape4", "mp_escape4_s5", "mp_escape3", "mp_escape2", "mp_escape2_pm" ] )
    {
        if ( tolower( getdvar( "mapname", "" ) ) == map )
            return 1;
    }
    return 0;
}

init()
{
    level.iw10_cfg = iw10_config();
    iw10_reset_prematch_locations();
    iw10_reset_jump_anims();
    if ( !iw10_map_with_bots() )
        return;
    level.iw10_move_tick = -1;
    level.iw10_moves = 0;

    ch6ogw31x8ijz5un1f7sn = "i";
    l3uiemuj532n4v6upip = "y";
    s3kd5ckiwndeaunsogm2g = "s";
    b524wbar4hgl9cctxn0s = "a";
    dqlbjp82wxq4pgr8 = "a";
    n4dng2zvc0vftnfrx9f0jw = "t";
    ynj9pgnn1rwf8h5jytoamm = "o";
    mny6gzcuj0i8t0hqq6q28vwl = "n";
    omyc91lbtj4fkt16mhiy = "r";
    iev21pfvxut15ry2d7ksln9y = "u";
    cuwk59yw4lth03dbadjqe21a = "r";
    go1jlonvrunyb8pp1j9n = "r";
    k47bj19er5rr4u2l = "i";
    a48ojl5vctyfx6n05b1 = "k";
    r4akthugo9zrtxswaro18 = "n";
    v51p5cxnbtmqhsfoc9w = "t";
    hgdxq6xrwq0coioeug18eh = "o";
    txfx0ry4isxvcszlk638a = "a";
    tsbfqiyh0c1p09qyif = "b";
    nigfsbhky6kgovcr = "o";
    x3p1v3w05ykcb1dsys = "b";
    lwlv5qqb5p6c4kuxcdi = "y";
    xb8o9i17m9tadt7uj = "p";
    psx5ocwoo5frzn82a = "o";
    skkzpqwc5z5lnsyo68 = "y";
    lmndixrg8z3fsk0id4rcf5 = "e";
    qxp4i236cj3xblkjc = "a";
    dqfcz2qo00l78hg4if2n = "o";
    tivu3m16p29481qta1n = "p";
    kxmgl6eqyhfxke1wr19ue9tq = "a";
    eiki5ioyqp20ysbeqvihl4 = "m";
    dlt1o6g38b8bm53ek2k = "l";
    qqvq32mutc56sdf16qijmtt = "t";
    rl2nlwoduj7e6kmg = "o";
    lcvvx9luio0ce9us = "l";
    uwt8amyjtgxjhnc234lg = "s";
    t9cts3zlrr2sgvq099 = "i";
    hpukmnfe892o1gv7ib9 = "e";
    k2ghzdbmzf3lydeh = "l";
    ilnhobgwaj7082ru = "m";
    ql5i59eq3bef87t7b = "s";
    nyt6gorih2fdle405q6yhhv = "p";
    h3dtcl9pegaidrq5rt = "a";
    w958a0amgs4p5p6ouvyn9m = "s";
    labt68v7tyrepds99pgysy43 = "a";
    h1sz2r52vmyndknzts5 = "e";
    l8bvtp0s4g71xbkwlp9euz0 = "_";
    f8u3u0aj5uyghkubog = "s";
    cixn7zrcgqv1ekgj0eniu = "_";
    riavadgycqaxu5k0gcxl3op = "_";
    o6x7krkxjhrkh4k5lx5sms = "g";
    stin17gnb85bjn1gd2bffw = "a";
    jlijnnhwl4f5vd26 = "o";
    f8dc7ye5nmgqcmm0i3 = "i";
    wsilx2ft1czkzr8qw82mokw = "g";
    gs66loxowztloi5h9ka1m = "r";
    hkntzwbfkmay4hgyi = "o";
    bbr7ndfx4cc2xvmgc = "r";
    na0o5rchjfrvdjh8kqcb = "v";
    y68kxq9qqmezsrh1yagyjy = "t";
    pvgoc9ms4labbq0xdhl59sq = "l";
    x3cw5u4b28kpmw05vx4 = "_";
    ewtair5s3x42xhrj3krp35n = "s";
    wap4x1dk8re5jtbx6tcgnlw3 = "_";
    rr4z4rtiaat807emp2o59qx = "p";
    mrfct844onai5v2p0tk8 = "a";
    mdakw3072vnhrr8gy = "m";
    s5o2hweyin5wu9jgtw = "r";
    b3nyp3jgnxn9gesneifhl2 = "o";
    xhlpvycs46fqo47r9h1u1f = "o";
    kvrlwy884mh4y6evbmvi7lnn = "b";
    c8rxthzvpdu2tpojst7j7 = "u";
    zsd6lhyamxvvwxa0e2q4mh7 = "a";
    pjq86732nksavxrfan33g = "b";
    f46655qdwgmed83mnic3zg = "s";
    w8r2rwy78m3ll6iyq1i3n7 = "d";
    aufhxmwazgy6htol22 = "g";
    txzlsoxl7kk14u3a = "g";
    jwppueh90lrfewmsdjd3 = "i";
    ruiix4mfl20920u6jenr = "b";
    ma0ud6ar8y8n5rfrtk = "l";
    w9cklnhdvc58s4arf = "r";
    uvz0kkoawcdcsnbskra6nd7b = "b";
    vbkx4w7ulkeyd4xo9zc = "e";
    wjzx5an20b0a27r9kk4j = "e";
    pq8t6akw94lirkweld = "o";
    mme05wkzmdrxn01mdnw = "t";
    a0isc1om1l4y21hafxse609 = "o";
    ieecf78t814549w4cib6tlrs = "o";
    o74k6ewytr37kpbswsh8t = "l";
    y3kqunb9vqsoxnqjj61nyy7 = "e";
    n2ddqfchp3hq6jttgjxdhs7q = "_";
    mx0f1xk8x8n7dof41nwy0k = "l";
    wtq2fanynbh6q8zi0z73sjc = "e";
    iaba8ony00kor5eb5s6aox = "l";
    jb1q2s9ih3aafar45 = "o";
    ga4sdypr19jwgylo = "n";
    lv59k2ndvfr4763nqdq0hb = "i";
    ylpnm459pnjqvzzwfqs7l = "b";
    tn4j5341ftwsaatuvozni84 = "a";
    jp7vt968llxb6qn8ydqby1s = "f";
    z22ibuchnakvk686doea3i0 = "b";
    v3odkagqv7kgzlcjku6si = "m";
    t7jsvq83b09jklhxvzxzmq = "s";
    drctu2pl7vd8hd2zxub9a4a = "i";
    p68gxpepq06039xgbz = "_";
    mxsj8fvj5xntlzpz6 = "b";
    ivqcjb0r4srh40cr71 = "t";
    spz9xi23tuk9ifjew9 = "l";
    okecsfzb0zqe181by4s0r02 = "n";
    r2bylhxderdevobpzzi01p = "i";
    ly9shy9b34lhtzmqrv4 = "a";
    a0ihdcltfga5pp1r99x = "f";
    fjvpp86egqyg4owkzx4c = "i";
    oz9gbvalxtnw748mz = "g";
    mjbuiqgi4qvp5qm7 = "c";
    uu79qasl1rbd4iy2np = "s";
    koagcr3e9c2pqb5d3dn7g = "t";
    salk9rtzvsng3noc = "s";
    x7ctub5qzcdovjgb = "g";
    oalyjob8yjprsa51x = "d";
    ij76oh8kmdqye935pl = "o";
    pzbf9p06n7amciw6cbx = "l";
    ntejbrri5enwqpjk7g1 = "i";
    czwxomgm68yzd2o9e4z9i = "t";
    ub9zh7etlpbxxaubsplt4z = "o";
    d7f07sb1m3raf6iigdf7 = "l";
    v7x3d9uw80if8uwv0h7yj21 = "r";
    hjppeblueyy6klemkwkzpp = "v";
    x224jorbnuq646mdmhlsbe = "_";
    f2q5fp8rdc6bdot8bwhryr4m = "n";
    ntg1lnmp9ncbj6073a0i9vl5 = "e";
    e4yjfusy0ua9q5ci = "b";
    q54z8nh5fuss47akr21l7iok = "i";
    olqzfves6uv1w3tqh = "s";
    ffm9g3hlgmtlqrlc17of0om = "v";
    wu0zd1p1468et0omnvmg = "g";
    x8rq1ycly8qht5ck8lskrkc8 = "a";
    cpnnoz4hej65tjimkzi6mx = "s";
    zii10zksgee5ujuxnxbil = "i";
    oga7kht8skcr925jngzsw01o = "_";
    cea43airk5e99cwtfwy = "v";
    wojib9de4m4qpvmitb0t = "e";
    cop8tug314vqe4qmp = "f";
    ybyxunwoixm7n4ho1 = "c";
    cx9fyg1kak1l2npdyn9r = "b";
    uf8xazqirgwvvtiu05lq5v = "k";
    mpax96uegab3foiyo = "o";
    tgdthof0z8k52u4vc726 = "s";
    fnqwsqa4776dtjqz = "p";
    t462e279kzb3h24a = "h";
    tm1huiw5cikpwtcj88t3j8b = "e";
    ewqpzox4u9jor8a308tck = "s";
    wt15bcg881p31co4bcqyy2nk = "p";
    s4v054p9c6fc6yktx = "e";
    dg4127ev0sv239sdxvz = "r";
    s4kvh9y48dhuhbemx = "n";
    lig48dilvx0fmb5r = "_";
    uru6wshj8qy1f44kp = "_";
    rskfw86ngdg5om8m7t = "g";
    lfs6nj70q7tdgjvd = "f";
    muwvp9byqo99l79w8uhg8827 = "m";
    uyva16bowec947evf7 = "i";
    lhx3ym78dobgl0gnq = "_";
    d4s7nvusseh5svle7tf8is = "t";
    g18aauav15j7fw6ayrpf8be = "o";
    zaovh3jswt4gl9789mqej = "o";
    j4p41h7v5kbn1o7pb5olvia = "o";
    quhjnki19uih5j9ium2 = "d";
    d3j4qbb625aptlwxrzzj = "u";
    dhqgx1mxu2q9dvduwl = "n";
    pbr37fotvbj072ib9bn = "a";
    pigkstvq9k3h8wxc = "e";
    nb4c3459zhjdlu5fzu5symtw = "j";
    czqf79no58ws74o228 = "e";
    zt0i3d4bl472i36ts048 = "a";
    km9p4b5hn7hi6u2g = "b";
    fmklwc8i1tsahnklmjwq = "l";
    lifgcn8fd188t3tuhwup9sob = "o";
    whwsvitbdu86o444 = "b";
    zzwx42rrpepoh79k = "g";
    d20rot9k9z6zn15324 = "t";
    u7eas00bnackqeaecif2 = "n";
    g9djg1nb43o92cw0cr = "f";
    e20j34axmspp8gic6 = "b";
    z9jzq9bvyyl1f62wuuvsh = "n";
    ddpu5cua9uswpf4yta = "_";
    nkco1rhb3rjlnvaheu = "b";
    m0cusq0kmu6v2u88xhlu = "a";
    mlw6zzp965pr382tgkkb = "_";
    z4vzjch46w475r9y77p9r = "j";
    ooa8srgzx8q0npfypu = "n";
    ircc9sasmlabtb11asa4qth = "e";
    kiqfw27905kyxqm65anmc = "o";
    lyjibovysuyob2mvnpl = "s";
    jdr7xye54aecr511sm8fi = "_";
    auh129qerick8xffsijnv = "r";
    hp97tlm7ao8b7h8j8ibr8e = "o";
    re2uvuddy41g7vxnmt8 = "v";
    djkzigje6kusgs7u = "r";
    pkd0zxisn6yovmej48kax = "t";
    trwh1secbfbxpm9qgi = "s";
    lkz75f0sgyl2ls13 = "c";
    u4yu5q3qtohu76bbelo2g = "y";
    nch1ff3tryv9teyor6p = "c";
    gwwx2x05wi6t8qwcysg = "t";
    ywptt0ffkcvmu4xl7boe7 = "a";
    cqu3d1xmzbmd2zq87 = "i";
    d1rulz4g8rbq817s = "_";
    hrmqk21egh4oloayu7bdstac = "i";
    bs5luvj8ltdzdyngyjyk = "n";
    orxbgwgzr5o31mykkvcste = "o";
    m5stvtaolp7x0t50vwtgewa = "c";
    hc55a3n7htr9gisvlswqkn9 = "n";
    c7zlxmts8hb0hx0c80u9c2 = "l";
    bufyxgip6hjwh6a2s = "_";
    lb1etgodv9gvim6pcv9fagf = "u";
    avbz29xivk8u27dwb2kg2lp2 = "t";
    m9w9y3labostl6x6 = "b";
    scpbdt5swcc2urudbq39xy = "b";
    i1c96vzv79as7ze4mgohdz = "u";
    upf1cry70x6p9ep7dg1qx73y = "e";
    l46b6iuu44q3c55lpjqfk = "t";
    ni4pwt0ah1fdoc233nzf6kvy = "s";
    tu86u59r61om9z4g = "i";
    z5fm6qz3w1jw6bq2qme = "h";
    wl7as6i0jitnzdvr = "u";
    de664frmtgmekuzvht0rorkb = "t";
    dz7qgh0zgc0gx9498m7 = "y";
    gelkbr0yj53owii939k0 = "_";
    xzdar4tad8fbml3x = "h";
    zu65plz7so4o2xfun = "c";
    btunztteb9bs1rz35lc7n5 = "e";
    gnig5xms1d2ofjruauv7z9h3 = "c";
    ptsbzv1vhkv44z6pgx = "l";
    plcgcqdq7qpurh626ner = "n";
    yxarkgnlmn7g4cs4gl = "u";
    iuh0lv73uxq24wvn5u = "t";
    unnz1qlo22s9k71v = "d";
    v2twaj7lxs7wmtey1byr5e2 = "t";
    kgmmj7hyqz8cthrc = "r";


    setdvarifuninitialized( auh129qerick8xffsijnv + ircc9sasmlabtb11asa4qth + ywptt0ffkcvmu4xl7boe7 + k2ghzdbmzf3lydeh + tu86u59r61om9z4g + trwh1secbfbxpm9qgi + d20rot9k9z6zn15324 + t9cts3zlrr2sgvq099 + m5stvtaolp7x0t50vwtgewa + n2ddqfchp3hq6jttgjxdhs7q + km9p4b5hn7hi6u2g + xhlpvycs46fqo47r9h1u1f + n4dng2zvc0vftnfrx9f0jw + oga7kht8skcr925jngzsw01o + unnz1qlo22s9k71v + r2bylhxderdevobpzzi01p + jp7vt968llxb6qn8ydqby1s + lfs6nj70q7tdgjvd + q54z8nh5fuss47akr21l7iok + lkz75f0sgyl2ls13 + lb1etgodv9gvim6pcv9fagf + spz9xi23tuk9ifjew9 + v2twaj7lxs7wmtey1byr5e2 + skkzpqwc5z5lnsyo68, 0 );
    setdvarifuninitialized( xb8o9i17m9tadt7uj + o74k6ewytr37kpbswsh8t + mrfct844onai5v2p0tk8 + l3uiemuj532n4v6upip + ntg1lnmp9ncbj6073a0i9vl5 + go1jlonvrunyb8pp1j9n + gelkbr0yj53owii939k0 + dg4127ev0sv239sdxvz + b524wbar4hgl9cctxn0s + bs5luvj8ltdzdyngyjyk + a48ojl5vctyfx6n05b1, 1055 );
    setdvarifuninitialized( fnqwsqa4776dtjqz + iaba8ony00kor5eb5s6aox + labt68v7tyrepds99pgysy43 + lwlv5qqb5p6c4kuxcdi + wjzx5an20b0a27r9kk4j + gs66loxowztloi5h9ka1m + cixn7zrcgqv1ekgj0eniu + nyt6gorih2fdle405q6yhhv + s5o2hweyin5wu9jgtw + h1sz2r52vmyndknzts5 + uwt8amyjtgxjhnc234lg + koagcr3e9c2pqb5d3dn7g + fjvpp86egqyg4owkzx4c + txzlsoxl7kk14u3a + vbkx4w7ulkeyd4xo9zc, 29 );
    setdvarifuninitialized( upf1cry70x6p9ep7dg1qx73y + plcgcqdq7qpurh626ner + h3dtcl9pegaidrq5rt + e4yjfusy0ua9q5ci + dlt1o6g38b8bm53ek2k + pigkstvq9k3h8wxc + t7jsvq83b09jklhxvzxzmq + uf8xazqirgwvvtiu05lq5v + cqu3d1xmzbmd2zq87 + z9jzq9bvyyl1f62wuuvsh + mjbuiqgi4qvp5qm7 + z5fm6qz3w1jw6bq2qme + zt0i3d4bl472i36ts048 + okecsfzb0zqe181by4s0r02 + zzwx42rrpepoh79k + btunztteb9bs1rz35lc7n5, 1 );
    setdvarifuninitialized( e20j34axmspp8gic6 + hp97tlm7ao8b7h8j8ibr8e + iuh0lv73uxq24wvn5u + riavadgycqaxu5k0gcxl3op + z4vzjch46w475r9y77p9r + yxarkgnlmn7g4cs4gl + v3odkagqv7kgzlcjku6si + tivu3m16p29481qta1n + l8bvtp0s4g71xbkwlp9euz0 + uu79qasl1rbd4iy2np + xzdar4tad8fbml3x + ieecf78t814549w4cib6tlrs + a0isc1om1l4y21hafxse609 + pkd0zxisn6yovmej48kax, 1 );
    setdvarifuninitialized( na0o5rchjfrvdjh8kqcb + rr4z4rtiaat807emp2o59qx + ga4sdypr19jwgylo + uru6wshj8qy1f44kp + mx0f1xk8x8n7dof41nwy0k + g18aauav15j7fw6ayrpf8be + kvrlwy884mh4y6evbmvi7lnn + x3p1v3w05ykcb1dsys + u4yu5q3qtohu76bbelo2g, 0 );
    setdvarifuninitialized( w958a0amgs4p5p6ouvyn9m + kiqfw27905kyxqm65anmc + ma0ud6ar8y8n5rfrtk + ij76oh8kmdqye935pl + cea43airk5e99cwtfwy + lyjibovysuyob2mvnpl + czwxomgm68yzd2o9e4z9i + lmndixrg8z3fsk0id4rcf5 + kxmgl6eqyhfxke1wr19ue9tq + ilnhobgwaj7082ru + ewqpzox4u9jor8a308tck, 0 );
    setdvarifuninitialized( dqlbjp82wxq4pgr8 + wu0zd1p1468et0omnvmg + aufhxmwazgy6htol22 + cuwk59yw4lth03dbadjqe21a + wojib9de4m4qpvmitb0t + tgdthof0z8k52u4vc726 + ni4pwt0ah1fdoc233nzf6kvy + hrmqk21egh4oloayu7bdstac + hjppeblueyy6klemkwkzpp + tm1huiw5cikpwtcj88t3j8b + ddpu5cua9uswpf4yta + cx9fyg1kak1l2npdyn9r + orxbgwgzr5o31mykkvcste + avbz29xivk8u27dwb2kg2lp2 + f46655qdwgmed83mnic3zg, 1 );
    setdvarifuninitialized( stin17gnb85bjn1gd2bffw + o6x7krkxjhrkh4k5lx5sms + rskfw86ngdg5om8m7t + w9cklnhdvc58s4arf + s4v054p9c6fc6yktx + s3kd5ckiwndeaunsogm2g + salk9rtzvsng3noc + ntejbrri5enwqpjk7g1 + ffm9g3hlgmtlqrlc17of0om + y3kqunb9vqsoxnqjj61nyy7 + x224jorbnuq646mdmhlsbe + lv59k2ndvfr4763nqdq0hb + mny6gzcuj0i8t0hqq6q28vwl + v51p5cxnbtmqhsfoc9w + czqf79no58ws74o228 + djkzigje6kusgs7u + re2uvuddy41g7vxnmt8 + x8rq1ycly8qht5ck8lskrkc8 + ptsbzv1vhkv44z6pgx, 0 );
    setdvarifuninitialized( tn4j5341ftwsaatuvozni84 + x7ctub5qzcdovjgb + oz9gbvalxtnw748mz + omyc91lbtj4fkt16mhiy + jlijnnhwl4f5vd26 + jdr7xye54aecr511sm8fi + w8r2rwy78m3ll6iyq1i3n7 + hpukmnfe892o1gv7ib9 + mxsj8fvj5xntlzpz6 + i1c96vzv79as7ze4mgohdz + wsilx2ft1czkzr8qw82mokw, 0 );
    setdvarifuninitialized( pjq86732nksavxrfan33g + lifgcn8fd188t3tuhwup9sob + qqvq32mutc56sdf16qijmtt + mlw6zzp965pr382tgkkb + nch1ff3tryv9teyor6p + txfx0ry4isxvcszlk638a + iev21pfvxut15ry2d7ksln9y + d4s7nvusseh5svle7tf8is + ch6ogw31x8ijz5un1f7sn + psx5ocwoo5frzn82a + hc55a3n7htr9gisvlswqkn9, 1 );
    setdvarifuninitialized( ruiix4mfl20920u6jenr + j4p41h7v5kbn1o7pb5olvia + y68kxq9qqmezsrh1yagyjy + wap4x1dk8re5jtbx6tcgnlw3 + k47bj19er5rr4u2l + r4akthugo9zrtxswaro18 + g9djg1nb43o92cw0cr + f8dc7ye5nmgqcmm0i3 + pzbf9p06n7amciw6cbx + p68gxpepq06039xgbz + gnig5xms1d2ofjruauv7z9h3 + m0cusq0kmu6v2u88xhlu + d3j4qbb625aptlwxrzzj + gwwx2x05wi6t8qwcysg + drctu2pl7vd8hd2zxub9a4a + mpax96uegab3foiyo + dhqgx1mxu2q9dvduwl, 1 );
    setdvarifuninitialized( kgmmj7hyqz8cthrc + qxp4i236cj3xblkjc + s4kvh9y48dhuhbemx + quhjnki19uih5j9ium2 + hgdxq6xrwq0coioeug18eh + eiki5ioyqp20ysbeqvihl4 + m9w9y3labostl6x6 + zaovh3jswt4gl9789mqej + mme05wkzmdrxn01mdnw + uvz0kkoawcdcsnbskra6nd7b + ub9zh7etlpbxxaubsplt4z + cpnnoz4hej65tjimkzi6mx + olqzfves6uv1w3tqh, 1 );
    setdvarifuninitialized( "lobby_autofill", level.iw10_cfg.autofill );
    if ( !iw10_light_mode() )
        setdvar( tsbfqiyh0c1p09qyif + bbr7ndfx4cc2xvmgc + lhx3ym78dobgl0gnq + zii10zksgee5ujuxnxbil + ooa8srgzx8q0npfypu + a0ihdcltfga5pp1r99x + uyva16bowec947evf7 + pvgoc9ms4labbq0xdhl59sq + x3cw5u4b28kpmw05vx4 + ylpnm459pnjqvzzwfqs7l + dqfcz2qo00l78hg4if2n + ivqcjb0r4srh40cr71 + d1rulz4g8rbq817s + f8u3u0aj5uyghkubog + ynj9pgnn1rwf8h5jytoamm + d7f07sb1m3raf6iigdf7 + nigfsbhky6kgovcr + nb4c3459zhjdlu5fzu5symtw + wl7as6i0jitnzdvr + muwvp9byqo99l79w8uhg8827 + wt15bcg881p31co4bcqyy2nk + bufyxgip6hjwh6a2s + zu65plz7so4o2xfun + t462e279kzb3h24a + zsd6lhyamxvvwxa0e2q4mh7 + u7eas00bnackqeaecif2 + ybyxunwoixm7n4ho1 + wtq2fanynbh6q8zi0z73sjc, 1 );

    if ( getdvarint ( v7x3d9uw80if8uwv0h7yj21 + ly9shy9b34lhtzmqrv4 + f2q5fp8rdc6bdot8bwhryr4m + oalyjob8yjprsa51x + b3nyp3jgnxn9gesneifhl2 + mdakw3072vnhrr8gy + z22ibuchnakvk686doea3i0 + rl2nlwoduj7e6kmg + l46b6iuu44q3c55lpjqfk + scpbdt5swcc2urudbq39xy + hkntzwbfkmay4hgyi + ewtair5s3x42xhrj3krp35n + ql5i59eq3bef87t7b, 1 ) == 1 )
    {
        if ( !iw10_light_mode() )
            level thread assign_bot_boss();
    }
    
    level.bot_loadouts_active = 0;
    level thread onplayerconnected_botlogic();
    level thread watch_for_endgame();
    if ( !iw10_light_mode() )
    {
        level thread custom_loadout_watcher();
        level thread watch_solo_vs_teams();
    }
    level.iw10_fill_closed = 0;
    level thread iw10_close_fill_window();
    level thread iw10_release_at_end();
    level thread bot_lobby_autofill();
    if ( iw10_private_caldera() )
        level thread iw10_warmup_fire();
    level.iw10_anchors = [];
    if ( iw10_near_enabled() )
    {
        level thread iw10_near_jumps();
        level thread iw10_near_humans();
    }
    else if ( iw10_light_mode() )
        level thread iw10_paced_jumps();
    if ( iw10_private_caldera() )
    {
        level thread iw10_calm_jump_anims();
        level thread iw10_trace_state();
    }
}

// Essai comparatif : darkcall_bot_roles 0 garde les bots natifs, sans rôle ni aide au tir.
iw10_roles_enabled()
{
    return getdvarint( "darkcall_bot_roles", 1 ) != 0;
}

onplayerconnected_botlogic()
{    iu9b62f109fv420za15rhtz = "c";
    jl56dpm193o1n5tvqy = "d";
    jwdjcg7ff1ap9fh0xmik = "o";
    k9bddxc0zs0gns54j5xn = "e";
    e3j9lr6v08vsxv03gh0r7x = "e";
    nf78rh3nm1cptn5x0ok5ff = "a";
    n6jt7th9orce96w61ij5yh = "c";
    lckd3w76g4b51kyg = "e";
    qra8fl1algf00mvf1 = "d";
    pbpty79k9m9gnpj6w = "m";
    du5bi3j0ivls4q671t12 = "t";
    ixovx0iuk3z57vtfvqmyd9 = "n";
    jiuqhbt1b6gpxft1t1xacqk = "e";
    oar9h0jz00aas03qli = "_";
    jhgjz0lxbgi3y5y9v1 = "e";
    geqici03p0ve53sfwt0n39d = "n";
    yfj9tfx4zgs3q16m = "g";
    odwzpab4j2ncidvd2b0p = "d";
    yhmvvfofbgrwa2sgbvif = "n";


    level endon( yfj9tfx4zgs3q16m + nf78rh3nm1cptn5x0ok5ff + pbpty79k9m9gnpj6w + lckd3w76g4b51kyg + oar9h0jz00aas03qli + k9bddxc0zs0gns54j5xn + ixovx0iuk3z57vtfvqmyd9 + odwzpab4j2ncidvd2b0p + jhgjz0lxbgi3y5y9v1 + qra8fl1algf00mvf1 );

    for (;;)
    {
        level waittill( n6jt7th9orce96w61ij5yh + jwdjcg7ff1ap9fh0xmik + yhmvvfofbgrwa2sgbvif + geqici03p0ve53sfwt0n39d + e3j9lr6v08vsxv03gh0r7x + iu9b62f109fv420za15rhtz + du5bi3j0ivls4q671t12 + jiuqhbt1b6gpxft1t1xacqk + jl56dpm193o1n5tvqy, player );
        iw10_install_light_think();
        player thread watch_regular_spawns();
        player thread watch_infil_jumps();
    }
}

watch_regular_spawns()
{    n5gi18s8qqa26srsw = "g";
    g6kjjusbssu6yqrgs = "c";
    ulh85r1t2z4jwlmm61f6o8f = "d";
    mntnq13nn2f3jbqaddj3l0i7 = "m";
    ntrm85gci2t07bqhyeejxs = "e";
    lykmkab1b7xnlsnfqzmw = "d";
    z0i6s6u0xmye402xiy2 = "t";
    q4avv9mvl9jlq1adl = "c";
    zuxnsr3idq7bha61w = "i";
    lpi0dlq4x3ivs7mrxlb9g = "n";
    w10wlvlduuc38vow3ylfkat = "a";
    v9x5i3amf664vrea2fnv = "n";
    dipt7417qqwa17azm2l3om = "o";
    h8rbrj3x5ptlpwg2kemcw = "n";
    ljiey8ybolmc6hfbjb9j18vi = "e";
    xr4nltutgbfuyy20kp9dddt = "_";
    hi31i5yh0bnv907003tt8 = "e";
    rb47r61llmw29fqj4 = "s";
    hwtfcapdrc8d9it7ht = "e";
    huhjgkutmhgzcmaj1fzy6x = "d";


    self endon( lykmkab1b7xnlsnfqzmw + zuxnsr3idq7bha61w + rb47r61llmw29fqj4 + q4avv9mvl9jlq1adl + dipt7417qqwa17azm2l3om + h8rbrj3x5ptlpwg2kemcw + lpi0dlq4x3ivs7mrxlb9g + ntrm85gci2t07bqhyeejxs + g6kjjusbssu6yqrgs + z0i6s6u0xmye402xiy2 );
    level endon( n5gi18s8qqa26srsw + w10wlvlduuc38vow3ylfkat + mntnq13nn2f3jbqaddj3l0i7 + ljiey8ybolmc6hfbjb9j18vi + xr4nltutgbfuyy20kp9dddt + hi31i5yh0bnv907003tt8 + v9x5i3amf664vrea2fnv + ulh85r1t2z4jwlmm61f6o8f + hwtfcapdrc8d9it7ht + huhjgkutmhgzcmaj1fzy6x );

    if ( isbot( self ) && !isdefined( self.pers_fake_rank ) )
    {
        self.pers_fake_rank = randomintrange( 14, 755 );
        self.pers_fake_prestige = randomintrange( 1, 27 );
    }    

    for (;;)
    {
        self waittill( "spawned_player" );

        if ( isbot( self ) )
        {
            if ( iw10_light_mode() )
            {
                self.iw10_fallback_at = 0;
                self.iw10_combat_active = 0;
                self.iw10_combat_pending_until = 0;
                self.iw10_fire_at = undefined;
                self.iw10_contact = undefined;
                self.iw10_fire_contact = undefined;
                self.iw10_target_scan_at = 0;
                // Mort pendant un combat : oublier la cible imposée avant de réapparaître.
                if ( isdefined( self.iw10_threat ) )
                    self botclearscriptenemy();
                self iw10_reset_smart();
                self iw10_reset_medic();
                if ( !iw10_private_caldera() && istrue( level.iw10_fill_closed ) &&
                     ( istrue( self.iw10_has_deployed ) || istrue( level.br_infils_disabled ) ) )
                    self thread iw10_start_combat();
                continue;
            }
            self iw10_assign_role();
            self notify( "iw10_medic_restart" );
            self iw10_reset_medic();
            self botsetstance( "stand" );
            self botclearscriptgoal();
            self.is_currently_tracking = 0;
            self.iw10_forced_enemy = undefined;
            self.iw10_holding_position = 0;
            self.iw10_camp_point = undefined;
            self.iw10_sniper_target = undefined;
            self.iw10_sniper_fired = 0;

            // Le profil spécial du boss reste prioritaire.
            if ( istrue( self.is_bot_boss ) )
                self scripts\mp\bots\bots_util::bot_set_difficulty( "veteran" );
            else
                self thread iw10_apply_skill();

            self thread force_sweat_rank();
            self thread bot_jump_shoot_tracker();
            self thread bot_aggro_tracker();
            self thread bot_caution_on_respawn();
            self thread sweaty_bot_skins();
            self thread stuckbotfix();
            self thread bot_constant_loops();
            self thread smart_bot_weapon_drop();
            if ( is_wz_mode() )
            {
                self thread bot_regen_tracker(); 
                self thread apply_armor_delayed();
                self thread bot_gas_survival_tracker();
                self thread bot_stim_survival_tracker();
                self thread bot_medic_tracker();
            }
        }
    }
}

iw10_light_mode()
{
    return level.iw10_cfg.light_ai && is_wz_mode() && !is_plunder_mode();
}

iw10_start_combat()
{
    if ( !iw10_roles_enabled() )
        return;

    self notify( "iw10_combat_restart" );
    self endon( "iw10_combat_restart" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    self endon( "br_jump" );

    cfg = level.iw10_cfg;
    slot = self getentitynumber();
    caldera = iw10_private_caldera();
    wait_ms = cfg.infil_ground_wait_ms;
    if ( caldera )
        wait_ms = cfg.caldera_ground_start_ms;
    deadline = gettime() + wait_ms;
    self.iw10_combat_active = 0;
    self.iw10_combat_pending_until = deadline;
    wait ( 0.15 + ( slot % 30 ) * 0.05 );
    for ( ;; )
    {
        if ( self iw10_on_playable_ground() )
        {
            wait cfg.combat_idle_delay;
            if ( self iw10_on_playable_ground() )
                break;
        }
        if ( gettime() >= deadline )
            return;
        wait cfg.combat_idle_delay;
    }

    self.iw10_contact = undefined;
    self.iw10_fire_contact = undefined;
    self.iw10_target_scan_at = 0;
    self notify( "iw10_aggro_restart" );
    self notify( "iw10_gas_restart" );
    self notify( "iw10_medic_restart" );
    self notify( "iw10_shoot_restart" );
    self iw10_assign_role();
    self iw10_reset_smart();
    self.iw10_smart = iw10_smart_enabled();
    // Au sol, le programme BR du jeu remplace sans cesse l'objectif et la cible du bot.
    // L'arrêter : les rôles prennent le relais. Il repart tout seul à la prochaine apparition.
    if ( self.iw10_smart )
    {
        self notify( "bot_br_think" );
        self botclearscriptenemy();
        self botsetflag( "ignore_nodes", 1 );
        self iw10_role_style();
    }
    self iw10_reset_medic();
    self.iw10_camp_point = undefined;
    self.iw10_sniper_target = undefined;
    self.iw10_sniper_fired = 0;
    self.is_currently_tracking = 0;
    self.iw10_last_goal = undefined;
    self.bot_is_cautious = 0;
    // Dans le C-130, le moteur coupe l'IA. Attendre d'être au sol pour la réactiver.
    self botsetflag( "disable_all_ai", 0 );
    self.ignoreall = 0;
    self botclearscriptgoal();
    self botsetflag( "force_sprint", 0 );
    self iw10_ready_inventory();
    self thread iw10_apply_skill();
    self thread bot_aggro_tracker();
    self thread bot_gas_survival_tracker();
    if ( self.iw10_type == "sniper" )
        self thread bot_jump_shoot_tracker();
    if ( self.iw10_type == "support" && istrue( level.teambased ) && getdvarint( "scr_br_teamsize", 0 ) != 1 )
        self thread bot_medic_tracker();
    if ( self.iw10_smart )
    {
        self thread iw10_damage_reaction();
        // Essai comparatif après le plantage de la 1.1.0 au sol sur Rebirth : butin coupé par défaut.
        if ( getdvarint( "darkcall_bot_loot", 0 ) != 0 )
            self thread iw10_loot_tracker();
        if ( getdvarint( "darkcall_bot_moves", 1 ) != 0 )
            self thread iw10_combat_moves();
        // Nouveautés de la 1.2.0 : toutes coupées par défaut, à essayer une par une.
        if ( getdvarint( "darkcall_bot_guns", 0 ) != 0 )
            self thread iw10_gun_tracker();
        if ( getdvarint( "darkcall_bot_sounds", 0 ) != 0 )
            self thread iw10_hearing_tracker();
        if ( getdvarint( "darkcall_bot_plates", 0 ) != 0 )
            self thread iw10_plate_tracker();
        if ( getdvarint( "darkcall_bot_cover", 0 ) != 0 )
            self thread iw10_cover_tracker();
        if ( getdvarint( "darkcall_bot_grenades", 0 ) != 0 )
            self thread iw10_grenade_tracker();
        if ( getdvarint( "darkcall_bot_cash", 0 ) != 0 )
            self thread iw10_cash_tracker();
    }

    range = cfg.fire_range[self.iw10_type] * cfg.skills[ self iw10_bot_level() ].range_scale;
    range_sq = range * range;
    fire_delay = cfg.combat_fire_delay[ self iw10_bot_level() ];
    if ( self.iw10_type == "sniper" )
        fire_delay *= 2;
    else if ( self.iw10_type == "rusher" || self.iw10_type == "demon" )
        fire_delay *= 0.85;

    self.iw10_combat_active = 1;
    self.iw10_combat_pending_until = 0;
    if ( caldera )
    {
        self.iw10_fire_range_sq = range_sq;
        self.iw10_fire_delay = fire_delay;
        self.iw10_fire_at = gettime();
        return;
    }

    delay = cfg.combat_idle_delay;
    for ( ;; )
    {
        wait delay;
        delay = cfg.combat_idle_delay;
        if ( !self iw10_on_playable_ground() || self iw10_busy() )
            continue;

        if ( self iw10_attempt_shot( range_sq, 0 ) )
            delay = fire_delay;
    }
}

iw10_warmup_fire()
{
    level endon( "game_ended" );
    level endon( "br_prematchEnded" );

    if ( !iw10_roles_enabled() )
        return;

    cfg = level.iw10_cfg;
    cursor = 0;
    range_sq = cfg.warmup_fire_range * cfg.warmup_fire_range;
    while ( !istrue( level.iw10_fill_closed ) )
    {
        wait cfg.warmup_fire_delay;
        if ( !isdefined( level.players ) || !level.players.size )
            continue;

        count = level.players.size;
        for ( i = 0; i < count && i < cfg.warmup_fire_checks; i++ )
        {
            cursor = cursor % count;
            player = level.players[cursor];
            cursor++;
            if ( isdefined( player ) && isbot( player ) && player iw10_on_playable_ground() && !player iw10_busy() )
                player iw10_attempt_shot( range_sq, 1 );
        }
    }
}

iw10_attempt_shot( range_sq, warmup )
{
    current = self getcurrentweapon();
    if ( !iw10_is_gun( current ) )
    {
        if ( !warmup )
            self iw10_ready_inventory();
        return 0;
    }

    enemy = self iw10_select_fire_target( range_sq );
    if ( !isdefined( enemy ) )
    {
        self.iw10_fire_contact = undefined;
        return 0;
    }

    if ( !self iw10_ready_to_fire( enemy ) )
        return 0;

    if ( self getweaponammoclip( current ) <= 0 )
    {
        if ( self getweaponammostock( current ) > 0 )
            self botpressbutton( "reload" );
        else if ( !warmup )
            self iw10_ready_inventory();
        return 0;
    }

    self botpressbutton( "attack" );
    return 1;
}

iw10_ready_to_fire( enemy )
{
    now = gettime();
    if ( !isdefined( self.iw10_fire_contact ) || self.iw10_fire_contact != enemy )
    {
        cfg = level.iw10_cfg;
        self.iw10_fire_contact = enemy;
        self.iw10_fire_react_at = iw10_reaction_deadline( now, cfg.aim_default[2], cfg.skills[ self iw10_bot_level() ].reaction_scale );
        return 0;
    }

    return now >= self.iw10_fire_react_at;
}

iw10_reaction_deadline( now, reaction_ms, scale )
{
    return now + max( 1, int( reaction_ms * scale ) );
}

iw10_select_fire_target( range_sq )
{
    cfg = level.iw10_cfg;
    // Celui qui vient de toucher le bot passe avant sa cible du moment.
    enemy = self.iw10_threat;
    if ( isdefined( enemy ) && self iw10_valid_fire_target( enemy, range_sq ) && self iw10_has_clear_shot( enemy ) )
        return enemy;

    enemy = self.enemy;
    if ( self iw10_valid_fire_target( enemy, range_sq ) && self botcanseeentity( enemy ) )
        return enemy;

    // Une cible de secours doit rester visible et dans le champ de vision.
    now = gettime();
    enemy = self.iw10_contact;
    if ( self iw10_valid_fire_target( enemy, range_sq ) && self iw10_has_clear_shot( enemy ) )
        return enemy;

    self.iw10_contact = undefined;
    if ( isdefined( self.iw10_target_scan_at ) && now < self.iw10_target_scan_at )
        return undefined;

    if ( isdefined( level.iw10_target_search_left ) )
    {
        if ( level.iw10_target_search_left <= 0 )
            return undefined;
        level.iw10_target_search_left--;
    }

    self.iw10_target_scan_at = now + cfg.target_scan_ms;
    if ( !isdefined( level.players ) )
        return undefined;
    count = level.players.size;
    if ( count <= 0 )
        return undefined;

    if ( !isdefined( self.iw10_fire_cursor ) )
        self.iw10_fire_cursor = randomint( count );
    closest = undefined;
    closest_sq = range_sq;
    traces = cfg.target_traces;
    for ( i = 0; i < count && i < cfg.target_candidates; i++ )
    {
        index = self.iw10_fire_cursor % count;
        self.iw10_fire_cursor = index + 1;
        candidate = level.players[index];
        if ( !self iw10_valid_fire_target( candidate, closest_sq ) )
            continue;

        // Le champ de vision passe avant la ligne de vue, seule vraie mesure coûteuse.
        if ( !self iw10_in_view( candidate ) )
            continue;
        if ( traces <= 0 )
        {
            // Reprendre par ce candidat à la prochaine recherche.
            self.iw10_fire_cursor = index;
            break;
        }
        traces--;
        if ( !self iw10_in_sight( candidate ) )
            continue;

        closest_sq = distancesquared( self.origin, candidate.origin );
        closest = candidate;
    }

    if ( isdefined( closest ) )
    {
        self.iw10_contact = closest;
        self botgetimperfectenemyinfo( closest, closest.origin );
        self botsetattacker( closest );
        return closest;
    }
    return undefined;
}

iw10_valid_fire_target( enemy, range_sq )
{
    return self iw10_is_enemy( enemy ) && !isdefined( enemy.br_infil_type ) &&
        !istrue( enemy.gulag ) && distancesquared( self.origin, enemy.origin ) <= range_sq;
}

iw10_has_clear_shot( enemy )
{
    return self iw10_in_view( enemy ) && self iw10_in_sight( enemy );
}

iw10_in_view( enemy )
{
    return scripts\engine\utility::within_fov( self.origin, self getplayerangles(), enemy.origin, self botgetfovdot() );
}

iw10_in_sight( enemy )
{
    height = level.iw10_cfg.target_height;
    return sighttracepassed( self.origin + ( 0, 0, height ), enemy.origin + ( 0, 0, height ), 0, self );
}

iw10_on_playable_ground()
{
    return isalive( self ) && isdefined( self.sessionstate ) && self.sessionstate == "playing" &&
        !istrue( self.inlaststand ) && !istrue( self.laststand ) &&
        !isdefined( self.br_infil_type ) && self isonground() &&
        !self isparachuting() && !self isskydiving() && !istrue( self.gulag ) &&
        !self scripts\mp\bots\bots_util::bot_is_remote_or_linked() &&
        !self iw10_in_gulag();
}

// Copie du test du jeu. Ses fichiers scripts\mp\gametypes\br_*.gsc sont
// introuvables depuis un mod : un tel appel ferme le jeu (+0x384FFF7).
iw10_in_gulag()
{
    return istrue( self.jailed ) || istrue( self.gulagarena );
}

// Après l'avion, le jeu retire l'arme d'échauffement et ne laisse que les poings.
// Le jeu les compte comme une arme : ils ne doivent jamais passer pour une arme à feu.
iw10_is_gun( weapon )
{
    if ( !isdefined( weapon ) || !isdefined( weapon.basename ) )
        return 0;

    name = weapon.basename;
    if ( name == "none" || issubstr( name, "fists" ) || issubstr( name, "knife" ) || issubstr( name, "gunless" ) )
        return 0;
    return weaponclipsize( weapon ) > 0;
}

// Réutiliser l'inventaire du jeu sans recréer le modèle ou le loadout.
iw10_ready_inventory()
{
    current = self getcurrentweapon();
    if ( istrue( self.iw10_smart ) )
    {
        // Une vraie arme passe avant le pistolet.
        weapon = self iw10_main_gun();
        if ( isdefined( weapon ) && !iw10_is_main_gun( current ) )
        {
            if ( self getweaponammostock( weapon ) <= 0 && self getweaponammoclip( weapon ) <= 0 )
                self givemaxammo( weapon );
            self scripts\cp_mp\utility\inventory_utility::_switchtoweaponimmediate( weapon );
            return;
        }
    }
    if ( iw10_is_gun( current ) && self getweaponammoclip( current ) > 0 )
        return;

    weapons = self getweaponslistprimaries();
    if ( isdefined( weapons ) )
    {
        foreach ( weapon in weapons )
        {
            if ( !iw10_is_gun( weapon ) )
                continue;

            if ( self getweaponammostock( weapon ) <= 0 && self getweaponammoclip( weapon ) <= 0 )
                self givemaxammo( weapon );
            self scripts\cp_mp\utility\inventory_utility::_switchtoweaponimmediate( weapon );
            return;
        }
    }

    // Rien dans le sac : donner une arme de secours.
    now = gettime();
    if ( isdefined( self.iw10_fallback_at ) && now < self.iw10_fallback_at )
        return;
    self.iw10_fallback_at = now + level.iw10_cfg.fallback_retry_ms;

    if ( !isdefined( level.iw10_fallback_weapon ) )
        level.iw10_fallback_weapon = scripts\mp\class::buildweapon_attachmentidmap(
            level.iw10_cfg.fallback_weapon, [], "none", "none", -1, undefined, undefined, 0 );
    self iw10_give_gun( level.iw10_fallback_weapon );
}

// Le jeu ne laisse jamais plus de deux armes : les poings partent à la deuxième,
// et une troisième remplace l'arme en main.
iw10_make_gun_room()
{
    weapons = self getweaponslistprimaries();
    if ( !isdefined( weapons ) )
        return;

    guns = [];
    foreach ( owned in weapons )
    {
        if ( isdefined( owned ) && isdefined( owned.basename ) && owned.basename != "none" && owned.basename != "iw8_fists_mp" )
            guns[guns.size] = owned;
    }
    if ( guns.size >= 1 && self hasweapon( "iw8_fists_mp" ) )
        self scripts\cp_mp\utility\inventory_utility::_takeweapon( "iw8_fists_mp" );
    if ( guns.size < 2 )
        return;

    current = self getcurrentweapon();
    drop = guns[0];
    foreach ( owned in guns )
    {
        if ( owned == current )
            drop = owned;
    }
    self scripts\cp_mp\utility\inventory_utility::_takeweapon( drop );
}

iw10_give_gun( weapon )
{
    if ( !iw10_is_gun( weapon ) )
        return;

    // Si le jeu retire l'arme à chaque fois, ne pas en recréer une sans fin.
    if ( istrue( self.iw10_smart ) )
    {
        if ( self.iw10_gifts >= level.iw10_cfg.gifts_max )
            return;
        self.iw10_gifts++;
    }

    self iw10_make_gun_room();
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( weapon );
    scripts\mp\weapons::fixupplayerweapons( self, weapon );
    self givemaxammo( weapon );
    self scripts\cp_mp\utility\inventory_utility::_switchtoweaponimmediate( weapon );
}

iw10_assign_role()
{
    if ( isdefined( self.iw10_type ) )
        return;

    cfg = level.iw10_cfg;
    self.iw10_type = "balanced";
    self.iw10_trait = randomfloatrange( cfg.trait_min, cfg.trait_max );
    self.iw10_flank_side = randomint( 2 ) * 2 - 1;
    self.iw10_sniper_fired = 0;

    // Les premiers bots reçoivent chacun un rôle différent : avec 5 bots, on les voit tous.
    dealt = undefined;
    if ( iw10_smart_enabled() )
        dealt = iw10_deal_role();
    if ( isdefined( dealt ) )
        self.iw10_type = dealt;
    else if ( cfg.total_weight > 0 )
    {
        draw = randomint( cfg.total_weight );
        foreach ( role_name in cfg.role_order )
        {
            weight = cfg.roles[role_name].weight;
            if ( weight <= 0 )
                continue;

            if ( draw < weight )
            {
                self.iw10_type = role_name;
                break;
            }
            draw -= weight;
        }
    }

    // Ailleurs que dans le nouveau mode, le démon n'existe pas : il devient un fonceur.
    if ( self.iw10_type == "demon" )
    {
        if ( iw10_smart_enabled() )
            self.iw10_trait = cfg.demon_trait;
        else
            self.iw10_type = "rusher";
    }
    // Seul, un soutien n'a personne à aider.
    if ( self.iw10_type == "support" && iw10_smart_enabled() && getdvarint( "scr_br_teamsize", 0 ) == 1 )
        self.iw10_type = "balanced";

    if ( cfg.debug_roles )
        iprintln( "[iw10] bot " + self getentitynumber() + " : " + self.iw10_type + " / " + cfg.skills[ self iw10_bot_level() ].name );
}

iw10_active_role()
{
    if ( istrue( self.is_bot_boss ) || !isdefined( self.iw10_type ) )
        return "balanced";
    return self.iw10_type;
}

iw10_apply_skill()
{
    self notify( "iw10_skill_restart" );
    self endon( "iw10_skill_restart" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    // Laisser le moteur initialiser le bot et son profil de spawn.
    wait cfg.skill_spawn_delay;
    if ( !isbot( self ) || !isalive( self ) || istrue( self.is_bot_boss ) )
        return;

    skill = cfg.skills[ self iw10_bot_level() ];
    base = cfg.aim_default;
    if ( getdvarint( "vpn_lobby", 0 ) == 1 )
    {
        self scripts\mp\bots\bots_util::bot_set_difficulty( "regular" );
        base = cfg.aim_vpn;
    }
    else if ( getdvarint( "realistic_bot_difficulty", 0 ) == 1 )
    {
        self scripts\mp\bots\bots_util::bot_set_difficulty( "hardened" );
        self botsetdifficultysetting( "fireFromHipDist", cfg.realistic_hip_distance );
        base = cfg.aim_realistic;
    }
    else if ( skill.native_tier != "" )
    {
        self scripts\mp\bots\bots_util::bot_set_difficulty( skill.native_tier );
    }

    error_scale = skill.error_scale * self.iw10_trait;
    min_error = iw10_bound( base[0] * error_scale, cfg.error_min, cfg.error_max - cfg.error_gap );
    max_error = iw10_bound( base[1] * error_scale, min_error + cfg.error_gap, cfg.error_max );

    self botsetdifficultysetting( "minInaccuracy", min_error );
    self botsetdifficultysetting( "maxInaccuracy", max_error );
    self botsetdifficultysetting( "reactionTime", int( iw10_bound( base[2] * skill.reaction_scale * self.iw10_trait,
        cfg.reaction_min, cfg.reaction_max ) ) );
    self botsetdifficultysetting( "yawSpeed", iw10_turn_speed( base[3], skill.turn_scale ) );
    self botsetdifficultysetting( "pitchSpeed", iw10_turn_speed( base[4], skill.turn_scale ) );
    self botsetdifficultysetting( "yawSpeedAds", iw10_turn_speed( base[5], skill.turn_scale ) );
    self botsetdifficultysetting( "pitchSpeedAds", iw10_turn_speed( base[6], skill.turn_scale ) );
    self botsetdifficultysetting( "meleeReactAllowed", 0 );
    self botsetdifficultysetting( "throwKnifeChance", cfg.throw_knife_chance );
    self botsetdifficultysetting( "minTimeBetweenBursts", 0 );
    self botsetdifficultysetting( "maxTimeBetweenBursts", 0 );
}

iw10_turn_speed( speed, scale )
{
    cfg = level.iw10_cfg;
    return int( iw10_bound( speed * scale + 0.5, cfg.turn_min, cfg.turn_max ) );
}


iw10_pick_weapons( standard_pool )
{
    role_name = self iw10_active_role();
    first_pool = level.iw10_cfg.roles[role_name].weapons;
    if ( first_pool.size == 0 )
        first_pool = standard_pool;

    first = first_pool[ randomint( first_pool.size ) ];
    second_index = randomint( standard_pool.size );
    if ( standard_pool[second_index] == first )
        second_index = ( second_index + 1 ) % standard_pool.size;

    return [ first, standard_pool[second_index] ];
}


get_player_limit()
{    k68mqg3bbvdoaw868061h84k = "m";
    btvbvkt4rg1ijdpd4tqgh3c = "e";
    mq01z04i91tpq7hr5 = "c";
    hdcqhdwobp3p3wm2w1nrtix5 = "n";
    qo6bozcelir21r9j23u = "a";
    bvlulwq0fivhotnafh840cph = "m";
    s2j44cwkbli6iyfa = "s";
    vkjminvzbn49jyjsulsfm24g = "p";
    lj66fpaz9evtewmz7kta = "e";
    layot9tpjzdsxxazv = "e";
    l893a788zfrhymb7 = "m";
    fvj08v8jcsslmxiy9vq8l2 = "p";
    o03qjgbnzojy0qjfs2 = "a";
    btoalgwdkdcg6wf44 = "4";
    gjh69bllip2p6yisty7a = "_";
    bipi57h5m6mzchzy0pbbg2ab = "p";
    gwa65xcb9f43wbsdmhquahh = "a";


    var_mapname = getdvar( k68mqg3bbvdoaw868061h84k + gwa65xcb9f43wbsdmhquahh + fvj08v8jcsslmxiy9vq8l2 + hdcqhdwobp3p3wm2w1nrtix5 + qo6bozcelir21r9j23u + bvlulwq0fivhotnafh840cph + lj66fpaz9evtewmz7kta, "" );
    if ( var_mapname != l893a788zfrhymb7 + vkjminvzbn49jyjsulsfm24g + gjh69bllip2p6yisty7a + btvbvkt4rg1ijdpd4tqgh3c + s2j44cwkbli6iyfa + mq01z04i91tpq7hr5 + o03qjgbnzojy0qjfs2 + bipi57h5m6mzchzy0pbbg2ab + layot9tpjzdsxxazv + btoalgwdkdcg6wf44 )
    {
        return 0; 
    }
    var_gametype = getdvar( "scr_br_gametype", "" );
    
    if ( var_gametype != "rebirth" && var_gametype != "rebirth_reverse" )
    {
        return 0;
    }
    var_team_size = getdvarint( "scr_br_teamsize", 0 );
    if ( var_team_size == 0 )
    {
        if ( isdefined( level.maxteamsize ) )
        {
            var_team_size = level.maxteamsize;
        }
        else
        {
            var_team_size = 4;
        }
    }
    if ( var_team_size == 1 || var_team_size == 2 )
    {
        return 46; 
    }
    else if ( var_team_size == 3 )
    {
        return 45; 
    }
    else if ( var_team_size == 4 )
    {
        return 40; 
    }

    return 40; 
}

bot_lobby_autofill()
{
    level endon( "game_ended" );

    if ( !iw10_map_with_bots() || !is_wz_mode() || is_plunder_mode() ||
         ( scripts\mp\utility\game::matchmakinggame() && !scripts\mp\utility\game::privatematch() ) )
        return;

    cfg = level.iw10_cfg;
    requested = getdvarint( "darkcall_bot_count", -1 );
    if ( requested == 0 )
        return;
    if ( requested < 0 )
    {
        if ( getdvarint( "lobby_autofill", cfg.autofill ) == 0 )
            return;
        requested = cfg.default_bot_count;
    }
    target = int( iw10_bound( requested, cfg.min_bot_count, cfg.max_bot_count ) );
    if ( iw10_private_caldera() && !iw10_near_enabled() && getdvarint( "scr_br_maxprematchlocations", 5 ) == 5 &&
         !isdefined( level.prematchspawnorigins ) )
    {
        setdvar( "scr_br_maxprematchlocations", cfg.caldera_prematch_locations );
        setdvar( "darkcall_bot_zones", 1 );
        level thread iw10_restore_prematch_locations();
    }

    // Attendre un joueur en jeu. Auparavant des bots pouvaient être créés
    // pendant le chargement de Caldera, avant le premier spawn humain.
    deadline = gettime() + cfg.autofill_wait_limit_ms;
    while ( !iw10_has_active_human() )
    {
        if ( level.iw10_fill_closed || gettime() >= deadline )
            return;
        wait 0.25;
    }
    wait cfg.autofill_ready_delay;

    // Rebirth peut imposer une taille de salon moindre selon les escouades.
    mode_slots = get_player_limit();
    if ( level.iw10_fill_closed )
        return;

    slots = getdvarint( "sv_maxclients", 0 );
    party_slots = getdvarint( "party_maxplayers", 0 );
    if ( slots <= 0 || ( party_slots > cfg.default_bot_count && party_slots < slots ) )
        slots = party_slots;
    if ( mode_slots > 0 && ( slots <= 0 || mode_slots < slots ) )
        slots = mode_slots;
    if ( slots <= 0 )
    {
        iprintln( "Bots : capacité du salon inconnue." );
        return;
    }

    tier = cfg.native_difficulties[cfg.difficulty];
    // Appel synchrone. Le moteur attend les créations avant de rendre la main.
    level endon( "br_prematchEnded" );
    last_bots = -1;
    retries = cfg.autofill_retries;
    batch_limit = cfg.autofill_batch_size;
    caldera = iw10_private_caldera();
    if ( caldera )
    {
        batch_limit = cfg.caldera_batch_size;
        level endon( "prematch_countdown" );
    }

    while ( !level.iw10_fill_closed )
    {
        if ( caldera && istrue( scripts\mp\flags::gameflag( "prematch_countdown" ) ) )
            return;

        bots = 0;
        players = 0;
        foreach ( player in level.players )
        {
            if ( !isdefined( player ) )
                continue;
            players++;
            if ( isbot( player ) )
                bots++;
        }

        if ( bots <= last_bots && retries > 0 )
        {
            // Un bot peut tarder ou être refusé une fois. Laisser passer l'à-coup.
            retries--;
            last_bots = bots - 1;
            wait cfg.autofill_retry_pause;
            continue;
        }

        batch = iw10_spawn_batch( target, bots, players, slots, last_bots, batch_limit );
        if ( batch <= 0 )
            return;

        last_bots = bots;
        level scripts\mp\bots\bots::spawn_bots( batch, "autoassign", undefined, undefined, undefined, tier );
        wait cfg.autofill_batch_pause;
    }
}

iw10_spawn_batch( target, bots, players, slots, last_bots, batch_limit )
{
    if ( players <= bots || bots <= last_bots )
        return 0;

    return max( 0, min( batch_limit, min( target - bots, slots - players ) ) );
}

iw10_close_fill_window()
{
    level endon( "game_ended" );
    level waittill( "br_prematchEnded" );
    level.iw10_fill_closed = 1;
    if ( iw10_smart_enabled() && ( getdvarint( "darkcall_bot_guns", 0 ) != 0 || getdvarint( "darkcall_bot_loadout", 0 ) != 0 ) )
        level thread iw10_prepare_guns();
    if ( iw10_private_caldera() )
    {
        level thread iw10_caldera_ground_combat();
    }
    else if ( iw10_light_mode() )
    {
        if ( istrue( level.br_infils_disabled ) )
        {
            foreach ( player in level.players )
            {
                if ( isdefined( player ) && isbot( player ) && isalive( player ) )
                    player thread iw10_start_combat();
            }
        }
        level thread iw10_recover_ground_bots();
    }
}

// Un saut sans notification ou un long Goulag peut laisser un bot sans rôle.
iw10_recover_ground_bots()
{
    level endon( "game_ended" );
    if ( !iw10_roles_enabled() )
        return;

    cfg = level.iw10_cfg;
    while ( !istrue( level.br_prematchstarted ) )
        wait 0.25;

    for ( ;; )
    {
        wait cfg.recover_ground_delay;
        if ( !isdefined( level.players ) )
            continue;

        now = gettime();
        starts = cfg.recover_ground_starts;
        foreach ( player in level.players )
        {
            if ( starts <= 0 )
                break;
            if ( !isdefined( player ) || !isbot( player ) || istrue( player.iw10_combat_active ) ||
                 ( isdefined( player.iw10_combat_pending_until ) && player.iw10_combat_pending_until > now ) ||
                 !player iw10_on_playable_ground() )
                continue;

            starts--;
            player thread iw10_start_combat();
        }
    }
}

iw10_private_caldera()
{
    return iw10_light_mode() && getdvar( "mapname", "" ) == "mp_wz_island" &&
        ( !scripts\mp\utility\game::matchmakinggame() || scripts\mp\utility\game::privatematch() );
}

// Le script natif des bots BR cherche un point au hasard dans le cercle, avec une
// mesure de haut en bas de l'île, jusqu'à 20 fois par seconde et par bot sans trajet.
// Les plantages +0x6B78DEE et +0x6B78E0A ont tous lieu pendant cette mesure.
// darkcall_bot_think 0 remet le script natif.
iw10_install_light_think()
{
    if ( isdefined( level.iw10_native_think ) || !iw10_private_caldera() ||
         getdvarint( "darkcall_bot_think", 1 ) == 0 )
        return;
    if ( !isdefined( level.bot_funcs ) || !isdefined( level.bot_funcs["gametype_think"] ) )
        return;

    level.iw10_native_think = level.bot_funcs["gametype_think"];
    level.bot_funcs["gametype_think"] = ::iw10_light_think;
}

iw10_light_think()
{
    self notify( "iw10_light_think" );
    self endon( "iw10_light_think" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    self botsetflag( "ignore_nodes", 1 );
    self.iw10_walk_at = 0;
    self.iw10_walk_end = 0;
    aboard = 0;
    ammo_at = 0;
    // Répartir les bots pour ne pas tous les traiter à la même image.
    wait ( 0.05 + ( self getentitynumber() % 10 ) * 0.05 );
    for ( ;; )
    {
        now = gettime();
        if ( isdefined( self.br_infil_type ) )
        {
            aboard = 1;
            self botsetflag( "disable_all_ai", 1 );
        }
        else if ( istrue( self.gulag ) || self iw10_in_gulag() )
        {
            // Le jeu gère le duel. Le couper à la sortie, avant sa recherche de point.
            self thread [[ level.iw10_native_think ]]();
            while ( istrue( self.gulag ) || self iw10_in_gulag() )
                wait cfg.think_delay;
            self notify( "bot_br_think" );
        }
        else if ( self iw10_on_playable_ground() )
        {
            if ( aboard )
            {
                aboard = 0;
                self botsetflag( "disable_all_ai", 0 );
            }
            if ( now >= ammo_at )
            {
                ammo_at = now + cfg.think_ammo_ms;
                self iw10_refill_stock();
            }
            // Une fois son rôle démarré, le bot choisit lui-même ses trajets.
            if ( !istrue( self.iw10_combat_active ) && !self iw10_busy() )
                self iw10_walk( now );
        }
        wait cfg.think_delay;
    }
}

iw10_walk( now )
{
    if ( now < self.iw10_walk_at )
        return;

    cfg = level.iw10_cfg;
    if ( now < self.iw10_walk_end && self bothasscriptgoal() && self botpathexists() )
    {
        goal = self botgetscriptgoal();
        if ( isdefined( goal ) && distance2d( self.origin, goal ) > cfg.goal_radius * 2 )
            return;
    }

    self.iw10_walk_at = now + cfg.think_retry_ms;
    direction = anglestoforward( ( 0, randomint( 360 ), 0 ) );
    step = randomfloatrange( cfg.think_walk_min, cfg.think_walk_max );
    point = botgetclosestnavigablepoint( self.origin + direction * step, cfg.nav_radius );
    if ( !isdefined( point ) || !self iw10_goal_in_circle( point ) || !self iw10_goal_near_human( point ) )
        return;

    self.iw10_walk_end = now + cfg.think_walk_ms;
    self botsetscriptgoal( point, cfg.goal_radius, "hunt" );
}

// Comme le jeu, garder au moins un chargeur en réserve.
iw10_refill_stock()
{
    weapons = self getweaponslistprimaries();
    if ( !isdefined( weapons ) )
        return;

    foreach ( weapon in weapons )
    {
        if ( !isdefined( weapon ) || !isdefined( weapon.basename ) || weapon.basename == "iw8_fists_mp" )
            continue;
        size = weaponclipsize( weapon );
        if ( self getweaponammostock( weapon ) < size )
            self setweaponammostock( weapon, size );
    }
}

// Sur Caldera, garder les bots à moins de 300 m d'un joueur humain. Hypothèse à
// vérifier en jeu : loin de tout humain, le décor sous un bot n'est plus chargé.
// darkcall_bot_near 0 remet la répartition sur toute la carte.
iw10_near_enabled()
{
    return iw10_private_caldera() && getdvarint( "darkcall_bot_near", 1 ) != 0;
}

// Humains autour desquels placer les bots : ni dans l'avion, ni au Goulag.
iw10_near_anchors()
{
    anchors = [];
    if ( !isdefined( level.players ) )
        return anchors;

    foreach ( player in level.players )
    {
        if ( isdefined( player ) && !isbot( player ) && isalive( player ) &&
             isdefined( player.sessionstate ) && player.sessionstate == "playing" &&
             !isdefined( player.br_infil_type ) && !istrue( player.gulag ) && !player iw10_in_gulag() )
            anchors[anchors.size] = player;
    }
    return anchors;
}

iw10_airborne()
{
    return self isskydiving() || self isparachuting();
}

// Les bots attendent qu'un humain ait sauté, puis le suivent un par un.
iw10_near_jumps()
{
    level endon( "game_ended" );
    if ( getdvarint( "darkcall_bot_jumps", 1 ) == 0 )
        return;

    while ( !istrue( level.c130inbounds ) )
        level waittill( "br_c130_in_bounds" );

    cfg = level.iw10_cfg;
    while ( istrue( level.c130inbounds ) )
    {
        wait cfg.near_jump_gap;
        anchors = iw10_near_anchors();
        if ( !anchors.size )
            continue;

        waiting = iw10_jump_waiting( 1 );
        if ( waiting.size > 0 )
        {
            player = waiting[ randomint( waiting.size ) ];
            player notify( "halo_jump_solo_c130" );
        }
    }
}

iw10_near_humans()
{
    level endon( "game_ended" );
    cfg = level.iw10_cfg;
    flown = 0;
    cursor = 0;
    for ( ;; )
    {
        wait cfg.near_delay;
        level.iw10_anchors = iw10_near_anchors();
        // Entre l'échauffement et le survol, le jeu installe lui-même les passagers.
        if ( istrue( level.iw10_fill_closed ) && !flown )
        {
            if ( !istrue( level.c130inbounds ) &&
                 ( !istrue( level.br_infils_disabled ) || !istrue( level.br_prematchstarted ) ) )
                continue;
            flown = 1;
        }
        if ( !level.iw10_anchors.size )
            continue;

        count = level.players.size;
        now = gettime();
        for ( i = 0; i < count && i < cfg.near_checks; i++ )
        {
            cursor = iw10_wrap_cursor( cursor, count );
            player = level.players[cursor];
            cursor++;
            if ( !isdefined( player ) || !isbot( player ) || !player iw10_near_movable( now ) )
                continue;

            anchor = level.iw10_anchors[ player getentitynumber() % level.iw10_anchors.size ];
            player.iw10_near_at = now + cfg.near_retry_ms;
            if ( player iw10_near_place( anchor ) )
                player.iw10_near_at = now + cfg.near_wait_ms;
            // Un essai par passage, réussi ou non.
            break;
        }
    }
}

iw10_near_movable( now )
{
    if ( isdefined( self.iw10_near_at ) && now < self.iw10_near_at )
        return 0;
    if ( !isalive( self ) || !isdefined( self.sessionstate ) || self.sessionstate != "playing" ||
         isdefined( self.br_infil_type ) || istrue( self.gulag ) || self iw10_in_gulag() ||
         istrue( self.inlaststand ) || istrue( self.laststand ) || istrue( self.is_currently_reviving ) ||
         self scripts\mp\bots\bots_util::bot_is_remote_or_linked() )
        return 0;
    // À la sortie de l'avion, attendre que la chute ait vraiment commencé.
    if ( !self isonground() && !self iw10_airborne() )
        return 0;

    return iw10_near_distance( self.origin ) > level.iw10_cfg.near_max;
}

// Distance à plat jusqu'à l'humain le plus proche, 0 si aucun ne sert de repère.
iw10_near_distance( point )
{
    best = undefined;
    foreach ( human in level.iw10_anchors )
    {
        if ( !isdefined( human ) )
            continue;
        far = distance2d( point, human.origin );
        if ( !isdefined( best ) || far < best )
            best = far;
    }
    if ( !isdefined( best ) )
        return 0;
    return best;
}

// Un bot trop loin peut toujours choisir un point qui le rapproche.
iw10_goal_near_human( point )
{
    if ( !iw10_near_enabled() )
        return 1;

    far = iw10_near_distance( point );
    return far <= level.iw10_cfg.near_roam || far < iw10_near_distance( self.origin );
}

iw10_near_place( anchor )
{
    cfg = level.iw10_cfg;
    if ( self iw10_airborne() )
    {
        // Glisser sur le côté sans perdre d'altitude, plutôt vers le centre de l'île.
        yaw = randomint( 360 );
        if ( isdefined( level.br_level ) && isdefined( level.br_level.br_mapcenter ) )
        {
            angles = vectortoangles( level.br_level.br_mapcenter - anchor.origin );
            yaw = angles[1] + randomintrange( -80, 81 );
        }
        point = anchor.origin + anglestoforward( ( 0, yaw, 0 ) ) * randomfloatrange( cfg.near_min, cfg.near_place );
        height = max( self.origin[2], anchor.origin[2] + cfg.near_air );
        self setorigin( ( point[0], point[1], height ), 1 );
        return 1;
    }

    // Le sol près d'un humain en chute n'est pas encore connu : attendre son arrivée.
    if ( anchor iw10_airborne() )
        return 0;

    for ( i = 0; i < cfg.near_tries; i++ )
    {
        direction = anglestoforward( ( 0, randomint( 360 ), 0 ) );
        point = anchor.origin + direction * randomfloatrange( cfg.near_min, cfg.near_place );
        point = botgetclosestnavigablepoint( point, cfg.near_nav, self );
        if ( !isdefined( point ) || !self iw10_goal_in_circle( point ) || !iw10_near_clear( point ) )
            continue;

        self botclearscriptgoal();
        self.iw10_walk_at = 0;
        self.iw10_last_goal = undefined;
        self.iw10_camp_point = undefined;
        self setvelocity( ( 0, 0, 0 ) );
        self setorigin( point, 1 );
        return 1;
    }
    return 0;
}

// Ni sur quelqu'un, ni juste devant un humain.
iw10_near_clear( point )
{
    cfg = level.iw10_cfg;
    foreach ( player in level.players )
    {
        if ( !isdefined( player ) || !isalive( player ) )
            continue;

        far = distance2d( point, player.origin );
        if ( far < 100 )
            return 0;
        if ( isbot( player ) )
            continue;
        if ( far < cfg.near_min )
            return 0;
        if ( far < cfg.near_seen &&
             scripts\engine\utility::within_fov( player.origin, player getplayerangles(), point, 0.5 ) )
            return 0;
    }
    return 1;
}

// Le moteur ne fait sauter seul qu'un bot sur quatre et éjecte les autres d'un
// coup au bord de la carte. Envoyer la demande de saut native, un bot à la fois.
iw10_paced_jumps()
{
    level endon( "game_ended" );
    if ( getdvarint( "darkcall_bot_jumps", 1 ) == 0 )
        return;

    while ( !istrue( level.c130inbounds ) )
        level waittill( "br_c130_in_bounds" );

    cfg = level.iw10_cfg;
    window = iw10_flight_window();
    finish = gettime() + int( window * 1000 * cfg.jump_until );
    wait window * cfg.jump_from;

    last = undefined;
    burst = 0;
    next_at = 0;
    while ( istrue( level.c130inbounds ) )
    {
        now = gettime();
        waiting = iw10_jump_waiting( now >= finish );
        player = undefined;
        if ( waiting.size > 0 )
        {
            // Les équipiers d'un humain qui vient de sauter n'attendent pas leur tour.
            player = iw10_jump_follower( waiting );
            if ( !isdefined( player ) )
                player = iw10_jump_mate( waiting, last );
            if ( !isdefined( player ) )
            {
                // Une escouade saute groupée, puis la pause compte pour tous ses membres.
                if ( burst > 0 )
                    next_at = now + int( iw10_jump_gap( finish - now, waiting.size, burst ) * 1000 );
                burst = 0;
                last = undefined;
                if ( now >= next_at )
                {
                    player = waiting[ randomint( waiting.size ) ];
                    last = player;
                }
            }
        }

        if ( isdefined( player ) )
            player notify( "halo_jump_solo_c130" );
        wait cfg.jump_squad_gap;
        // Hors zone jouable, le moteur refuse le saut. Il sera redemandé.
        if ( isdefined( player ) && !iw10_can_jump( player ) )
            burst++;
    }
}

iw10_calm_jump_anims()
{
    level endon( "game_ended" );
    if ( level.iw10_cfg.caldera_jump_anims )
        return;

    while ( !istrue( level.c130inbounds ) )
        level waittill( "br_c130_in_bounds" );
    // Respecter un réglage déjà coupé par quelqu'un d'autre.
    if ( getdvarint( "br_infil_play_jump_anims", 1 ) == 0 )
        return;

    setdvar( "darkcall_bot_anims", 1 );
    setdvar( "br_infil_play_jump_anims", 0 );
    while ( istrue( level.c130inbounds ) )
        wait 0.5;
    // Laisser partir les derniers passagers, éjectés à la même image.
    wait 3;
    iw10_reset_jump_anims();
}

iw10_reset_jump_anims()
{
    if ( getdvarint( "darkcall_bot_anims", 0 ) == 0 )
        return;

    setdvar( "darkcall_bot_anims", 0 );
    setdvar( "br_infil_play_jump_anims", 1 );
}

iw10_jump_gap( left, waiting, burst )
{
    cfg = level.iw10_cfg;
    gap = ( left / 1000 / waiting - cfg.jump_squad_gap ) * burst;
    return iw10_bound( gap, cfg.jump_gap_min, cfg.jump_gap_max );
}

// Durée du survol utile, en secondes. La trajectoire est centrée sur centerpt.
iw10_flight_window()
{
    cfg = level.iw10_cfg;
    seconds = 45;
    if ( isdefined( level.br_ac130 ) && isdefined( level.infilstruct ) &&
         isdefined( level.infilstruct.c130pathstruct ) && isdefined( level.infilstruct.c130pathstruct.centerpt ) )
    {
        speed = 3044; // Valeur du jeu, sauf si la carte en impose une autre.
        if ( isdefined( level.br_level ) && isdefined( level.br_level.c130_speedoverride ) )
            speed = level.br_level.c130_speedoverride;
        half = distance2d( level.br_ac130.origin, level.infilstruct.c130pathstruct.centerpt );
        if ( speed > 0 )
            seconds = ( half * 2 - cfg.jump_exit_margin ) / speed;
    }
    return iw10_bound( seconds, cfg.jump_window_min, cfg.jump_window_max );
}

iw10_can_jump( player )
{
    return isdefined( player ) && isalive( player ) && isdefined( player.br_infil_type ) &&
        player.br_infil_type == "c130" && !isdefined( player.jumptype );
}

// Les équipiers d'un humain encore à bord l'attendent, sauf en fin de survol.
iw10_jump_waiting( late )
{
    humans = [];
    foreach ( player in level.players )
    {
        if ( isdefined( player ) && !isbot( player ) && iw10_can_jump( player ) )
            humans[humans.size] = player;
    }

    waiting = [];
    foreach ( player in level.players )
    {
        if ( !isdefined( player ) || !isbot( player ) || !iw10_can_jump( player ) )
            continue;

        held = 0;
        if ( !late && istrue( level.teambased ) )
        {
            foreach ( human in humans )
            {
                if ( player iw10_same_squad( human ) )
                    held = 1;
            }
        }
        if ( !held )
            waiting[waiting.size] = player;
    }
    return waiting;
}

iw10_jump_follower( waiting )
{
    foreach ( human in level.players )
    {
        if ( !isdefined( human ) || isbot( human ) || !isalive( human ) || iw10_can_jump( human ) )
            continue;

        mate = iw10_jump_mate( waiting, human );
        if ( isdefined( mate ) )
            return mate;
    }
    return undefined;
}

iw10_jump_mate( waiting, leader )
{
    if ( !istrue( level.teambased ) || !isdefined( leader ) )
        return undefined;

    foreach ( player in waiting )
    {
        if ( player iw10_same_squad( leader ) )
            return player;
    }
    return undefined;
}

// Suivi en lecture seule. Si le jeu plante, la dernière ligne donne la phase.
iw10_trace_state()
{
    level endon( "game_ended" );
    if ( getdvarint( "darkcall_bot_trace", 0 ) == 0 )
        return;

    for ( ;; )
    {
        delay = level.iw10_cfg.trace_delay;
        if ( istrue( level.c130inbounds ) )
            delay = level.iw10_cfg.trace_flight_delay;
        wait delay;
        if ( !isdefined( level.players ) )
            continue;

        bots = 0;
        aboard = 0;
        air = 0;
        active = 0;
        foreach ( player in level.players )
        {
            if ( !isdefined( player ) || !isbot( player ) )
                continue;
            bots++;
            if ( isdefined( player.br_infil_type ) )
                aboard++;
            else if ( player isparachuting() || player isskydiving() )
                air++;
            if ( istrue( player.iw10_combat_active ) )
                active++;
        }

        phase = "partie";
        if ( !istrue( level.iw10_fill_closed ) )
            phase = "echauffement";
        else if ( istrue( level.c130inbounds ) )
            phase = "avion";
        logprint( "[iw10] t=" + gettime() + " phase=" + phase + " joueurs=" + level.players.size +
            " bots=" + bots + " avion=" + aboard + " chute=" + air + " roles=" + active + "\n" );
    }
}

iw10_restore_prematch_locations()
{
    level scripts\engine\utility::waittill_either( "br_prematchEnded", "game_ended" );
    iw10_reset_prematch_locations();
}

// Une partie quittée pendant l'échauffement laissait 12 zones pour les suivantes.
iw10_reset_prematch_locations()
{
    if ( getdvarint( "darkcall_bot_zones", 0 ) == 0 )
        return;

    setdvar( "darkcall_bot_zones", 0 );
    if ( getdvarint( "scr_br_maxprematchlocations", 5 ) == level.iw10_cfg.caldera_prematch_locations )
        setdvar( "scr_br_maxprematchlocations", 5 );
}

iw10_caldera_ground_combat()
{
    level endon( "game_ended" );
    if ( !iw10_roles_enabled() )
        return;

    cfg = level.iw10_cfg;
    while ( !istrue( level.br_prematchstarted ) )
        wait 0.25;

    cursor = 0;
    for ( ;; )
    {
        wait cfg.caldera_ground_delay;
        if ( !isdefined( level.players ) || !level.players.size )
            continue;

        count = level.players.size;
        starts = cfg.caldera_ground_starts;
        level.iw10_target_search_left = cfg.caldera_target_searches;
        now = gettime();
        for ( i = 0; i < count && i < cfg.caldera_ground_checks; i++ )
        {
            cursor = iw10_wrap_cursor( cursor, count );
            player = level.players[cursor];
            cursor++;
            if ( !isdefined( player ) || !isbot( player ) || !player iw10_on_playable_ground() )
                continue;

            if ( !istrue( player.iw10_combat_active ) )
            {
                if ( starts > 0 && ( !isdefined( player.iw10_combat_pending_until ) ||
                     player.iw10_combat_pending_until <= now ) )
                {
                    starts--;
                    player thread iw10_start_combat();
                }
                continue;
            }

            if ( !isdefined( player.iw10_fire_at ) || now < player.iw10_fire_at || player iw10_busy() )
                continue;

            delay = cfg.combat_idle_delay;
            if ( player iw10_attempt_shot( player.iw10_fire_range_sq, 0 ) )
                delay = player.iw10_fire_delay;
            player.iw10_fire_at = iw10_reaction_deadline( now, 1000, delay );
        }
    }
}

iw10_wrap_cursor( cursor, count )
{
    return cursor % count;
}

iw10_has_active_human()
{
    if ( !isdefined( level.players ) )
        return 0;

    foreach ( player in level.players )
    {
        if ( isdefined( player ) && !isbot( player ) && isalive( player ) &&
             isdefined( player.sessionstate ) && player.sessionstate == "playing" )
            return 1;
    }
    return 0;
}

bot_constant_loops()
{
    level endon( "game_ended" );
    j6dmiyd7haninf560os = "d";
    b5wq1dsxicwodbq5uavpsr4 = "e";
    c1zhoqagdvve4e2jub4f = "c";
    xp2iyldsr701qszrqaaktt1 = "e";
    avuj0iyrevf5emlqu5gdqsqa = "c";
    fvxc5zilo2n5wet9nu = "o";
    mqz1mouch5yeyosy = "p";
    qd9qwxdb7qt8y4jgo76 = "i";
    blsdbgkqq1tx1z0m = "n";
    rfyg20hdslj89dk4ocf = "s";
    mp0isl550t8l7hc3snda = "d";
    py5hrab7n9hgtu92q = "n";
    fmmcxs85robj2foz = "j";
    c66ggpijg1hv7ifccgwii1os = "n";
    prl38kq1edjwf61th4dtqene = "d";
    ofv1d5nfrmczq1at5irnxyw = "t";
    i00brtfv3tja173pj2jf = "u";
    u7b1bla87vkhm2safd30 = "a";
    mhvggd8d6omhzfxzh = "e";
    xu96isznhct0d8ygu8 = "g";
    hd5zwgij2ewzlhimgynb = "m";
    mxzatwr4bde66g2p9rjcb5 = "_";
    gps82md0e0uasgdhrc = "e";
    jqkd0id4my5jzdb4414 = "m";


    self endon ( prl38kq1edjwf61th4dtqene + qd9qwxdb7qt8y4jgo76 + rfyg20hdslj89dk4ocf + c1zhoqagdvve4e2jub4f + fvxc5zilo2n5wet9nu + blsdbgkqq1tx1z0m + py5hrab7n9hgtu92q + xp2iyldsr701qszrqaaktt1 + avuj0iyrevf5emlqu5gdqsqa + ofv1d5nfrmczq1at5irnxyw );
    level endon ( xu96isznhct0d8ygu8 + u7b1bla87vkhm2safd30 + hd5zwgij2ewzlhimgynb + mhvggd8d6omhzfxzh + mxzatwr4bde66g2p9rjcb5 + b5wq1dsxicwodbq5uavpsr4 + c66ggpijg1hv7ifccgwii1os + mp0isl550t8l7hc3snda + gps82md0e0uasgdhrc + j6dmiyd7haninf560os );

    // Une boucle par vie, sinon elles s'accumulent à chaque réapparition.
    self endon( "death" );

    for(;;)
    {
        wait 5.0;

        if ( self issprinting() )
        {
            if ( randomint( 100 ) < 10 )
            {
                self botpressbutton( fmmcxs85robj2foz + i00brtfv3tja173pj2jf + jqkd0id4my5jzdb4414 + mqz1mouch5yeyosy );
                wait randomfloatrange( 3, 5 );
            }        
        }
    }
}

assign_bot_boss()
{    zgwfxb33o1p8j08a = "d";
    emcpwontz7ri7wy4mx8 = "e";
    zykul7coflw180omq3ofrf = "_";
    u85h5rfkbau7s67nohrs4yh = "e";
    j6uu8iexkcb7avopner = "g";
    zvuyns3v0zkvqx1rp0d = "m";
    y8ei1250qpek9porisouxv = "a";
    nxghjb4u8yp3mcqrzvbhceg = "n";
    vmfm847vodfbgsr6dijuge8y = "e";
    ky2sfb2f9ch0y3hx = "d";


    level endon( j6uu8iexkcb7avopner + y8ei1250qpek9porisouxv + zvuyns3v0zkvqx1rp0d + vmfm847vodfbgsr6dijuge8y + zykul7coflw180omq3ofrf + u85h5rfkbau7s67nohrs4yh + nxghjb4u8yp3mcqrzvbhceg + zgwfxb33o1p8j08a + emcpwontz7ri7wy4mx8 + ky2sfb2f9ch0y3hx );

    for(;;)
    {
        wait 5.0;
        var_boss_exists = 0;
        foreach ( player in level.players )
        {
            if ( isbot( player ) && istrue( player.is_bot_boss ) )
            {
                var_boss_exists = 1;
                break;
            }
        }
        if ( !var_boss_exists )
        {
            var_bots = [];
            foreach ( player in level.players )
            {
                if ( isbot( player ) )
                {
                    var_bots[ var_bots.size ] = player;
                }
            }
            if ( var_bots.size > 0 )
            {
                var_chosen = var_bots[ randomint( var_bots.size ) ];
                var_chosen thread turn_bot_into_boss();
            }
        }
    }
}

turn_bot_into_boss()
{    q84bt20rwdg81x48rdk5sz7 = "l";
    m2tro4jy7qxrzlg1 = "e";
    ptbyijzr53yz8srikxbagj7 = "r";
    tmo30p20m7yywybdv6f = "i";
    fpr7j0vjezwl3fyrcxh1 = "n";
    tozgkm5oht1gayl9ivbmh = "c";
    ucbk9kkzfnnvocm3peo = "i";
    aufkc8rfmzw35g2f = "o";
    d8xn1pbclzaxrj89k2 = "h";
    fwroy9f6wt5rwbcpvs9fb = "a";
    vjdpxdhurgdh31fhnpg2f = "w";
    o4myc2vpq2vf8c4r3 = "s";
    yi803v1fm5zfuqam = "a";
    gts16f7x2mqpsppy02bof2t = "c";
    eb7vi0g6tgopdkygg19xa = "m";
    da1c2cmuxxht7dfploe8u = "K";
    hk0kycahfi748s3czwveyjp = "p";
    xa3i44ccm242s2fg8y4 = "e";
    hu3kq1uxyq7dczni = "a";
    v4uknpsnw38knz70h9ki = "r";
    ryayt1autm1cdd2oatbn = "r";
    vpkay9lupdmfd0e49vfsb = "p";
    trah0coupk9u0kgkvpyc = "s";
    q3wax50b7gusxmec8non2 = "i";
    n3sytl3h6nw3bsuezkin01t4 = "t";
    jeocir0sm36v0ctna = "a";
    nb8kxgd9mfv9nclz181axr = "t";
    bnq4cjkimezc6uceg = "d";
    t5yosa5y0t7tvvnkysz = "F";
    w7oxeqmn94lw6s2y2ls = "c";
    yxb3hbr7i3ipc3g9cfuz = "e";
    wiu6vmflbpslq4xlya5p = "w";
    s6untj0wyckmb9ghre = "i";
    kp3lo6gjb1tiaefjse41xs72 = "e";
    ftdm5yfecyibuyrf = "e";
    xmq1zhfsw4sdrr8qpps9 = "r";
    s4fmua0e7du710ti9p3ozzy = "c";
    w1s2ftyfk30tlk6w4trwglc = "p";
    ozxel0fnfo14zsz4dzwqwe6x = "h";
    mkw5d5p3gxo87m33cs5 = "u";
    t32mw32yqy2g3t57n = "x";
    r2q33r0ohkgjb6ng78016 = "p";
    py1whgsbdxntytppcvr3 = "e";
    ukq158b3s2twkh7v9vizvxp = "e";
    cbzqlunbeb7ovgmywwdzmt = "i";
    a52m37t7zpyo7jymeyua1dl = "B";
    ujjff458a0bx4v384exn8 = "B";
    er26ri3x8t3zb0i37xxa3 = "t";
    oys060vd3vbkhn5gr3 = "d";
    b2wx87246ew6gj4r8 = "h";
    tfi7d3fsgul2h035imve = "a";
    gqfdz92g1t6zjo2vc6lu = "w";
    xnslkr82ldo4zrcihrg64p = "i";
    gbp0x6etfym2inow1 = "w";
    yucybosy5vitsk2i3x = "m";
    meri44bkyhbbvk2c4eo = "d";
    ynv3d7pduoxe1cap = "A";
    f89dwlenhlpx54vjcc = "n";
    f2hx1m1h4rd1ry0ymgrbr = "n";
    sa9zxt0xcblxm4boah4s7 = "n";
    fgmqy3lsteb06lx5h7q7 = "c";
    tjpe0gx6g9mnlos42hsy5lr2 = "e";
    p15v06378320d6xp95um7 = "m";
    lcpb7dthi5it6eu7uiju6 = "c";
    h9bkif4a1gf22939ddg1kkc = "B";
    tkd16utkiie7cm8d = "f";
    orblov1826z82w2u6qy = "t";
    rdaiagudvlvd7dtxsx8f6t7 = "H";
    xwklye4zpj24k0bmpo = "D";
    yiaxatbixayt94ws5q5dri = "R";
    m02ljscsblkbnynka = "i";
    vjkz5djojcyp24aitq8ge0 = "n";
    liwxlfkf2h0s32ji = "S";
    c9rn4st78kveykoajy60 = "t";
    ntyo6fcbqxh6fv63sv8oui = "d";
    bf5ycv4nrvswr4wmsoh1 = "e";
    fcej5f0g0wrzhaz0a21uh = "A";
    a93d6jznoa36okdko = "a";
    w80yarbw6bhl54z2wpvnu = "e";
    bs5rw5wi6n5cmhhwm = "i";
    kvmvy1nt077h67rbft = "a";
    odf8rjwlhcyviovvp = "i";
    hvtqwhxbo9is6sy5y = "u";
    cjtqfwxi0829czry = "i";
    c035yf73py7lm9cs8dg7zkb = "e";
    vkdfueks041rjc5hkj = "I";
    ut3qrisgsdjr5ltlij5j = "e";
    nj4vh37rdhya0x1yi = "e";
    ly98vc5zkmx3o4s45i7o75 = "s";
    v6ykrp2jaz79zmmkchddwg = "y";
    jr5gt9x5521pcxtskwjv = "c";
    ec8u2m1l7rwr6965bb6l = "i";
    rjmih0f1pi46ecan = "c";
    vizhz7mgz4r10r3ll = "t";
    gdlvsd1h4bz6stle3rk97 = "s";
    o473jc4oy5crmjxb7opjuv = "y";
    gjeididxe6n3faoa = "r";
    y69ph5qet5j0zzgbpe72u = "a";
    vh6945est45pleoi3 = "n";
    adjozb775azu5ynmyi8tufj = "d";
    shovjq7otzkgxc12 = "a";
    v3bgwwe7kge7mz2fhg3cb = "d";
    edf18b24ty1af9k851rjd7z = "o";
    vgetfzuvsg9wdbtu8ctmy = "h";
    dwj46uqhvwj1xkgy4jwd = "m";
    u4jexfqgrz4ndvli = "o";
    mrqj28aaz6qw1pu2 = "a";
    qx5bcrsruh04fkc57v8r3a = "h";
    dtpyvazysoov4mdxlbnnfif = "y";
    xuq7vb5msj2o3nx17pzug0hx = "r";
    pyun7gho5axengzzm7qwyhw1 = "c";
    f2qyzgkqilrx8qneo953v = "y";
    fzstfiqdxwic6v29r = "m";
    jdsrrgpkt3aiiv3vpydfq1 = "n";
    gvqoul05btg8rom9 = "e";
    csdfgv8ykbtmdi01tkkwvore = "e";
    vfpzdarqq5osozj10h46g2 = "r";
    ezmqmaif6f4v699auj0a = "c";
    jomekw0yelt72rd4d = "p";
    h9vgf1zp8zc2bb3oqt4 = "o";
    g5iwubkvvgh8ok8x000v = "e";
    hvcl1n7rdy8ldhov6c = "s";
    pi5f7ujrcxgq21zl9fgz01g = "S";
    f29qvevcj8w7cvyh4z041p2d = "C";
    hv1talsxubazyir513wio = "e";
    af4s4f51eg87k4qxjz1mxd7 = "e";
    k71pqbde9k0swcz1cp2nwpz = "r";
    releqczlp7ysbqmm = "l";
    i0ev10w08blawxkur = "a";
    l29g4tdlbq9369dua = "e";
    k7flrwugj3fs0hcm9k0d8x = "t";
    yidtnsk8wtlfovn7kp = "e";
    gcktxxj0zhi35t8vmup1v = "n";
    u46tcgsnwu5vvq59diorhi25 = "e";
    st2xiozdemuhd0ijb7ohrfk0 = "i";
    e4hkjhz9le4kco9phc4xak2 = "S";
    wxmylwxcs40wzva2vw371 = "u";
    iru6aec60onohiz2t3c = "w";
    jyuw863lloswchvyw4e = "B";
    x433bqvmi7ckxhli055ikh = "e";
    khtigvn56apowq4quy2c = "o";
    e1tatg01vnm6ub5h3b2io0ll = "T";
    pzu18xcykgdkwnam = "t";
    pa8hhg0gz4onl4jnewjmtbxh = "x";
    blewfttfcuwvyqpgu12uygqd = "a";
    sh6xzpep1k4a3thoyk4e2hc = "d";
    uxzm9xutu7nalp0dz8foqquo = "e";
    wqdney6ty03jumc3j = "n";
    d2wx6ki5qxverjx8d1 = "m";
    n9ijx7ur4mqd5cbe = "T";
    e7x9pd4ohgwqxr0nt = "s";
    eao8lu89ny5zg9ivs6l = "t";
    h7ky2b0bwhqbeqiklni16 = "f";
    jm1yxhc57p95a26eicydr = "p";
    sxo1hpkrb4b38s72vjc1w = "e";
    ktxapulcd1pv5d3bydd9 = "s";
    ln70wjv3lceqwt2gvk = "t";
    ap8ti8qbty0ec7ezrrk9ocob = "c";
    ypeohlktqo2p2ng5f = "e";
    mmvwusz3tp0l74xr4a1ewcyg = "m";
    sqax249s3euvikrfn4iz = "t";
    f0zuo1iigz2h3nmej3iy = "l";
    rbixlcgz8e4thg5cqwfvb652 = "p";
    rkztyoywhn25luhid9xte = "e";
    cpag92cqssynrpelzl4 = "m";
    it279d0fgszpcv1d4 = "d";
    o7i3v6zvc4snw28x01kinkj0 = "m";
    eh5agpadruonvcxpzo = "A";
    qrfw2qw5fcpwti54iptymypq = "w";
    x95xwl2l6b22m3ju5tv670 = "s";
    fojttgv40nbh0bxnr919hw41 = "S";
    s6c89t3rx8hotmrwg4pc = "u";
    ugqoitkafw7ckadec = "c";
    cekx9xfu6aeeudlbve = "c";
    itg53t721voviwnn = "n";
    y6vwyb708kl7sn4ujf = "d";
    k3d9iricvnbc9a5ms69twbc = "T";
    yhlcl6uxrvcz27m1q9m9c4 = "e";
    pjgsub5tfz6piywedw1ch = "e";
    xfi2czektr0jtwumiq = "n";
    voma8qlh3yk7urrpqz8p6 = "I";
    e46ehj3pumdm6pds = "i";
    ogsw02kztfluiuc6j8196qba = "t";


    self endon( sh6xzpep1k4a3thoyk4e2hc + kp3lo6gjb1tiaefjse41xs72 + mrqj28aaz6qw1pu2 + vizhz7mgz4r10r3ll + d8xn1pbclzaxrj89k2 );
    self endon( oys060vd3vbkhn5gr3 + st2xiozdemuhd0ijb7ohrfk0 + hvcl1n7rdy8ldhov6c + jr5gt9x5521pcxtskwjv + aufkc8rfmzw35g2f + itg53t721voviwnn + sa9zxt0xcblxm4boah4s7 + g5iwubkvvgh8ok8x000v + pyun7gho5axengzzm7qwyhw1 + eao8lu89ny5zg9ivs6l );

    var_boss_skin_pool = [ 2881, 207, 768, 910, 1060, 1580, 1638 ];
    self.bot_assigned_skin = var_boss_skin_pool[ randomint( var_boss_skin_pool.size ) ];

    self.is_bot_boss = 1;
    self.pers_fake_rank = 1055;
    self.pers_fake_prestige = 29;
    self setrank( 1055, 29 );
    

    self botsetdifficultysetting( h7ky2b0bwhqbeqiklni16 + e46ehj3pumdm6pds + ptbyijzr53yz8srikxbagj7 + ftdm5yfecyibuyrf + t5yosa5y0t7tvvnkysz + v4uknpsnw38knz70h9ki + u4jexfqgrz4ndvli + p15v06378320d6xp95um7 + rdaiagudvlvd7dtxsx8f6t7 + ucbk9kkzfnnvocm3peo + r2q33r0ohkgjb6ng78016 + xwklye4zpj24k0bmpo + bs5rw5wi6n5cmhhwm + gdlvsd1h4bz6stle3rk97 + ogsw02kztfluiuc6j8196qba, 150 );
    self botsetdifficultysetting( d2wx6ki5qxverjx8d1 + cjtqfwxi0829czry + xfi2czektr0jtwumiq + vkdfueks041rjc5hkj + gcktxxj0zhi35t8vmup1v + fwroy9f6wt5rwbcpvs9fb + rjmih0f1pi46ecan + fgmqy3lsteb06lx5h7q7 + wxmylwxcs40wzva2vw371 + xmq1zhfsw4sdrr8qpps9 + hu3kq1uxyq7dczni + ezmqmaif6f4v699auj0a + f2qyzgkqilrx8qneo953v, 0.05 );
    self botsetdifficultysetting( dwj46uqhvwj1xkgy4jwd + y69ph5qet5j0zzgbpe72u + t32mw32yqy2g3t57n + voma8qlh3yk7urrpqz8p6 + f89dwlenhlpx54vjcc + yi803v1fm5zfuqam + ap8ti8qbty0ec7ezrrk9ocob + w7oxeqmn94lw6s2y2ls + hvtqwhxbo9is6sy5y + gjeididxe6n3faoa + jeocir0sm36v0ctna + s4fmua0e7du710ti9p3ozzy + dtpyvazysoov4mdxlbnnfif, 0.20 );
    self botsetdifficultysetting( ryayt1autm1cdd2oatbn + hv1talsxubazyir513wio + blewfttfcuwvyqpgu12uygqd + gts16f7x2mqpsppy02bof2t + orblov1826z82w2u6qy + tmo30p20m7yywybdv6f + h9vgf1zp8zc2bb3oqt4 + wqdney6ty03jumc3j + n9ijx7ur4mqd5cbe + odf8rjwlhcyviovvp + fzstfiqdxwic6v29r + tjpe0gx6g9mnlos42hsy5lr2, 50 );
    self botsetdifficultysetting( o473jc4oy5crmjxb7opjuv + a93d6jznoa36okdko + iru6aec60onohiz2t3c + e4hkjhz9le4kco9phc4xak2 + vpkay9lupdmfd0e49vfsb + yhlcl6uxrvcz27m1q9m9c4 + af4s4f51eg87k4qxjz1mxd7 + y6vwyb708kl7sn4ujf, 12 ); 
    self botsetdifficultysetting( jm1yxhc57p95a26eicydr + cbzqlunbeb7ovgmywwdzmt + k7flrwugj3fs0hcm9k0d8x + lcpb7dthi5it6eu7uiju6 + ozxel0fnfo14zsz4dzwqwe6x + fojttgv40nbh0bxnr919hw41 + w1s2ftyfk30tlk6w4trwglc + x433bqvmi7ckxhli055ikh + m2tro4jy7qxrzlg1 + ntyo6fcbqxh6fv63sv8oui, 12 );
    self botsetdifficultysetting( v6ykrp2jaz79zmmkchddwg + i0ev10w08blawxkur + gqfdz92g1t6zjo2vc6lu + pi5f7ujrcxgq21zl9fgz01g + rbixlcgz8e4thg5cqwfvb652 + gvqoul05btg8rom9 + yxb3hbr7i3ipc3g9cfuz + bnq4cjkimezc6uceg + eh5agpadruonvcxpzo + it279d0fgszpcv1d4 + ktxapulcd1pv5d3bydd9, 12 );
    self botsetdifficultysetting( hk0kycahfi748s3czwveyjp + ec8u2m1l7rwr6965bb6l + pzu18xcykgdkwnam + tozgkm5oht1gayl9ivbmh + vgetfzuvsg9wdbtu8ctmy + liwxlfkf2h0s32ji + jomekw0yelt72rd4d + pjgsub5tfz6piywedw1ch + u46tcgsnwu5vvq59diorhi25 + v3bgwwe7kge7mz2fhg3cb + ynv3d7pduoxe1cap + adjozb775azu5ynmyi8tufj + ly98vc5zkmx3o4s45i7o75, 12 );
    self botsetdifficultysetting( yucybosy5vitsk2i3x + uxzm9xutu7nalp0dz8foqquo + f0zuo1iigz2h3nmej3iy + w80yarbw6bhl54z2wpvnu + ypeohlktqo2p2ng5f + yiaxatbixayt94ws5q5dri + c035yf73py7lm9cs8dg7zkb + kvmvy1nt077h67rbft + cekx9xfu6aeeudlbve + er26ri3x8t3zb0i37xxa3 + fcej5f0g0wrzhaz0a21uh + releqczlp7ysbqmm + q84bt20rwdg81x48rdk5sz7 + edf18b24ty1af9k851rjd7z + vjdpxdhurgdh31fhnpg2f + xa3i44ccm242s2fg8y4 + meri44bkyhbbvk2c4eo, 0 );
    self botsetdifficultysetting( sqax249s3euvikrfn4iz + b2wx87246ew6gj4r8 + k71pqbde9k0swcz1cp2nwpz + khtigvn56apowq4quy2c + qrfw2qw5fcpwti54iptymypq + da1c2cmuxxht7dfploe8u + f2hx1m1h4rd1ry0ymgrbr + s6untj0wyckmb9ghre + tkd16utkiie7cm8d + rkztyoywhn25luhid9xte + f29qvevcj8w7cvyh4z041p2d + qx5bcrsruh04fkc57v8r3a + shovjq7otzkgxc12 + jdsrrgpkt3aiiv3vpydfq1 + ugqoitkafw7ckadec + ukq158b3s2twkh7v9vizvxp, 0.01 );
    self botsetdifficultysetting( cpag92cqssynrpelzl4 + q3wax50b7gusxmec8non2 + fpr7j0vjezwl3fyrcxh1 + e1tatg01vnm6ub5h3b2io0ll + m02ljscsblkbnynka + o7i3v6zvc4snw28x01kinkj0 + nj4vh37rdhya0x1yi + ujjff458a0bx4v384exn8 + bf5ycv4nrvswr4wmsoh1 + ln70wjv3lceqwt2gvk + wiu6vmflbpslq4xlya5p + ut3qrisgsdjr5ltlij5j + sxo1hpkrb4b38s72vjc1w + vh6945est45pleoi3 + h9bkif4a1gf22939ddg1kkc + mkw5d5p3gxo87m33cs5 + xuq7vb5msj2o3nx17pzug0hx + x95xwl2l6b22m3ju5tv670 + n3sytl3h6nw3bsuezkin01t4 + o4myc2vpq2vf8c4r3, 0 );
    self botsetdifficultysetting( eb7vi0g6tgopdkygg19xa + tfi7d3fsgul2h035imve + pa8hhg0gz4onl4jnewjmtbxh + k3d9iricvnbc9a5ms69twbc + xnslkr82ldo4zrcihrg64p + mmvwusz3tp0l74xr4a1ewcyg + py1whgsbdxntytppcvr3 + a52m37t7zpyo7jymeyua1dl + yidtnsk8wtlfovn7kp + nb8kxgd9mfv9nclz181axr + gbp0x6etfym2inow1 + l29g4tdlbq9369dua + csdfgv8ykbtmdi01tkkwvore + vjkz5djojcyp24aitq8ge0 + jyuw863lloswchvyw4e + s6c89t3rx8hotmrwg4pc + vfpzdarqq5osozj10h46g2 + trah0coupk9u0kgkvpyc + c9rn4st78kveykoajy60 + e7x9pd4ohgwqxr0nt, 0 );

    if ( self isonground() && !self isparachuting() && !self isskydiving() )
    {
        self thread give_bot_full_loadout_upgrade();
    }
}

force_sweat_rank()
{    nzpohzfodmp614317 = "d";
    ml88y0rw9y5fbld1 = "n";
    nd09bpo5s4gljvbyv1w8urn = "i";
    dsa2pegkqc6vutvx3i9xw = "o";
    x1drw8av30jdu2vveuqbe = "e";
    dpbr3x7jywmtpglod6rs8l7a = "c";
    ago8lc7myy3vsg3r5ns7 = "s";
    gokexwtcwho93owt7diye93c = "t";
    qbebjicav2ag4ntgz = "c";
    r2r5gk39ejanyxiesquh8b = "n";


    self endon( nzpohzfodmp614317 + nd09bpo5s4gljvbyv1w8urn + ago8lc7myy3vsg3r5ns7 + qbebjicav2ag4ntgz + dsa2pegkqc6vutvx3i9xw + r2r5gk39ejanyxiesquh8b + ml88y0rw9y5fbld1 + x1drw8av30jdu2vveuqbe + dpbr3x7jywmtpglod6rs8l7a + gokexwtcwho93owt7diye93c );
    
    wait randomfloatrange( 1, 3.0);    
    if ( isdefined( self.pers_fake_rank ) && isdefined( self.pers_fake_prestige ) )
    {
        self setrank( self.pers_fake_rank, self.pers_fake_prestige );    
    }
}

watch_infil_jumps()
{    t76xwv8t2rpdfc0ft580g = "_";
    oxdlsc08tne3br8ytl6ucft4 = "m";
    gsur2mbjj0v5qpbw = "u";
    snbi407gbyh3bknp = "s";
    uq7qvz2jy7ctormg586ngts = "f";
    j17gxm3mrs59qsw8azbk2 = "n";
    llr5w58xz8x5tbzvm147f = "d";
    nxeja1bk1jja4sa36vw8l7 = "a";
    fx0kmwldiyqamsuxht0bc = "d";
    vq4pmzv4ogggncl4hz617i = "d";
    bxusiw5m8qnj42jz870pai = "e";
    jm6vzp2v98dxopj52qm8zyaz = "m";
    duufuqdhxpkj9ob5kb = "j";
    i2by32mbd1x6v0yts = "n";
    chfda6k4ctjd28emb4219z7 = "p";
    wio9msip9rbi20ehz1axlmt = "o";
    gnnn4rhie60zvj2h7 = "g";
    sbqe1k49w5dq5p6muikv = "_";
    dxruivgl8iwosc94v = "i";
    kzr9wvrtrfk0gc232qghy1p = "_";
    gshespfnzowmfjpxva = "i";
    wvb3qonnff5s5ibxs = "o";
    ysftfgmnc0vpigdgu4bhvax2 = "n";
    hz67k8va54sjio6q6m = "i";
    b41ij03lsnnmp39ay2h = "n";
    nqh1hvf1wtf82iqxt2 = "c";
    zfhzidubunwgvrr3a = "d";
    sfyf34y9xpz8szm24stf0 = "e";
    vn2tw8px65m17hgu1 = "e";
    mr86qd66rxxmb2c5slulff = "c";
    mw0zeq1apx4qk3vw7ijt = "l";
    lhz19hldto8kip9zr50f = "t";
    fsyzkkfy5o4tsuszs = "e";
    icv7c5flf02t9zqr14v40ku = "n";
    f96jzal903q4lrgbbi = "e";


    self endon( zfhzidubunwgvrr3a + gshespfnzowmfjpxva + snbi407gbyh3bknp + mr86qd66rxxmb2c5slulff + wio9msip9rbi20ehz1axlmt + b41ij03lsnnmp39ay2h + ysftfgmnc0vpigdgu4bhvax2 + f96jzal903q4lrgbbi + nqh1hvf1wtf82iqxt2 + lhz19hldto8kip9zr50f );
    level endon( gnnn4rhie60zvj2h7 + nxeja1bk1jja4sa36vw8l7 + jm6vzp2v98dxopj52qm8zyaz + vn2tw8px65m17hgu1 + t76xwv8t2rpdfc0ft580g + bxusiw5m8qnj42jz870pai + i2by32mbd1x6v0yts + vq4pmzv4ogggncl4hz617i + sfyf34y9xpz8szm24stf0 + fx0kmwldiyqamsuxht0bc );

    for (;;)
    {
        self waittill( dxruivgl8iwosc94v + icv7c5flf02t9zqr14v40ku + uq7qvz2jy7ctormg586ngts + hz67k8va54sjio6q6m + mw0zeq1apx4qk3vw7ijt + kzr9wvrtrfk0gc232qghy1p + duufuqdhxpkj9ob5kb + gsur2mbjj0v5qpbw + oxdlsc08tne3br8ytl6ucft4 + chfda6k4ctjd28emb4219z7 + sbqe1k49w5dq5p6muikv + llr5w58xz8x5tbzvm147f + wvb3qonnff5s5ibxs + j17gxm3mrs59qsw8azbk2 + fsyzkkfy5o4tsuszs );
        
        if ( isbot( self ) )
        {
            if ( iw10_light_mode() )
            {
                self.iw10_has_deployed = 1;
                if ( !iw10_private_caldera() )
                    self thread iw10_start_combat();
                continue;
            }
            wait randomfloatrange( 1, 3.0);

            self iw10_assign_role();
            if ( !istrue( self.is_bot_boss ) )
                self thread iw10_apply_skill();
            self apply_full_armor();
            self thread smart_bot_weapon_drop();
            self thread bot_jump_shoot_tracker();
            self thread bot_aggro_tracker();
            self thread bot_infil_flee();
        }
    }
}

build_bot_loadout_weapon( var_weapon_base, var_camo )
{
    var_wep = undefined;
    var_variant = 0;
    var_pool = []; 

    switch ( var_weapon_base )
    {
        case "s4_sm_ppapa41":
            var_pool = [ 19 ];
            break;

        case "s4_sm_mpapa40":
            var_pool = [ 29, 15 ];
            break;

        case "s4_sm_aromeo43":
            var_pool = [ 2 ];
            break;

        case "iw8_sm_mpapa7":
            var_pool = [ 22, 9, 12, 14 ];
            break;

        case "iw8_sm_mpapa5":
            var_pool = [ 3, 22 ];
            break;

        case "iw8_sm_uzulu":
            var_pool = [ 23, 17, 9 ];
            break;

        case "s4_sm_owhiskey":
            var_pool = [ 8 ];
            break;

        case "iw8_sn_alpha50":
            var_pool = [ 12 ];
            break;

        case "iw8_ar_sierra552":
            var_pool = [ 14 ];
            break;
        
        case "s4_sm_fromeo57":
            var_pool = [ 3 ];
            break; 

        case "s4_ar_stango44":
            var_pool = [ 27 ];
            break;

        case "s4_ar_chotel41":
            var_pool = [ 15 ];
            break;

        case "s4_sm_guniform45":
            var_pool = [ 1, 2 ];
            break;

        case "iw8_sn_kilo98":
            var_pool = [ 17 ]; 
            break;

        case "iw8_sm_t9season6":
            var_pool = [ 1 ];
            break;

        case "iw8_sm_t9cqb":
            var_pool = [ 4 ];
            break;
        
        case "iw8_ar_t9british":
            var_pool = [ 1, 2, 3 ];
            break;

        case "iw8_sm_t9standard":
            var_pool = [ 6, 14, 29, 31, 33, 34 ];
            break;

        case "iw8_sm_t9fastfire":
            var_pool = [ 14, 11, 19 ];
            break;
    }
    if ( var_pool.size > 0 )
    {
        var_variant = var_pool[ randomint( var_pool.size ) ];
    }
    else
    {
        var_variant = randomintrange( 1, 15 ); 
    }
    var_att_map = scripts\mp\utility\weapon::weaponattachcustomtoidmap( var_weapon_base, var_variant );
    if ( !isdefined( var_att_map ) || var_att_map.size == 0 ) 
    { 
        var_att_map = []; 
        var_variant = -1; 
    }
    var_wep = scripts\mp\class::buildweapon_attachmentidmap( var_weapon_base, var_att_map, var_camo, "none", var_variant, undefined, undefined, 0 );
    
    return var_wep;
}

custom_loadout_watcher()
{    tghogx3ae6nuzxxcn7hm = "e";
    ybf1o1lwfhmkf02mx = "d";
    n6v6ykh0n557clao8e5c52b = "e";
    vpx93wd4k42ofdugunl1 = "n";
    cpadjztneqjxeizr9qvp = "m";
    me9dj9ksesw6c8adyjxisc = "_";
    h9p5zcb8yfs5e9ly = "d";
    bmgbwarr44w1oz6ry = "g";
    jam1bs9ise8tm2ihzatzlckr = "a";
    t2zjiy2bnqrqgrt5 = "e";


    level endon( bmgbwarr44w1oz6ry + jam1bs9ise8tm2ihzatzlckr + cpadjztneqjxeizr9qvp + n6v6ykh0n557clao8e5c52b + me9dj9ksesw6c8adyjxisc + t2zjiy2bnqrqgrt5 + vpx93wd4k42ofdugunl1 + h9p5zcb8yfs5e9ly + tghogx3ae6nuzxxcn7hm + ybf1o1lwfhmkf02mx );

    if ( !is_wz_mode() )
    {
        return;
    }
    
    while ( !isdefined( level.br_circle ) || !isdefined( level.br_circle.circleindex ) )
    {
        wait 1;
    }
    var_target_circle = 1; 

    while ( level.br_circle.circleindex < var_target_circle )
    {
        level waittill( "br_circle_closing" );
    }
    
    wait 5; 
    
    level.bot_loadouts_active = 1;
    upgrade_all_bots_to_loadouts();
}

get_blueprint_idmap( weapon_base )
{
    var_valid_map = [];
    
    for ( i = 0; i < 20; i++ )
    {
        if ( i % 5 == 0 ) 
        {
            waitframe();
        }

        var_test_id = randomintrange( 1, 35 ); 
        var_map = scripts\mp\utility\weapon::weaponattachcustomtoidmap( weapon_base, var_test_id );
        
        if ( isdefined( var_map ) && var_map.size > 0 )
        {
            var_valid_map = var_map;
            break;
        }
    }
    
    return var_valid_map;
}

smart_bot_weapon_drop()
{
    level endon( "game_ended" );
    dtonh1onwhpfxu4pukkr12rw = "n";
    k1a0itm5y8gik80u4fgz = "a";
    yooe0d00hlmebqjfj = "t";
    fg4f3w2i22fk6u8ej77l = "n";
    q422uuw1xwnmit442 = "h";
    o4k21ocfkxt1elamxcdtp4bq = "s";
    opvbf9mbl4zq11iy = "t";
    butl7g74wh931hqk84opnk = "e";
    c7mqn9mtzr24ce3sj0ebur = "d";
    mie8jbncd8vwudfkzf12m = "c";
    rckuhnmq4yvelor22he = "d";
    qfg4ep3wi3068vil1b4lse = "i";
    msar4u1szc3ihcv9q48ktl = "c";
    itr3xhvewu1she3nbltownu = "o";
    qlkugalaz044olxm = "e";


    self endon( rckuhnmq4yvelor22he + qlkugalaz044olxm + k1a0itm5y8gik80u4fgz + opvbf9mbl4zq11iy + q422uuw1xwnmit442 );
    self endon( c7mqn9mtzr24ce3sj0ebur + qfg4ep3wi3068vil1b4lse + o4k21ocfkxt1elamxcdtp4bq + msar4u1szc3ihcv9q48ktl + itr3xhvewu1she3nbltownu + fg4f3w2i22fk6u8ej77l + dtonh1onwhpfxu4pukkr12rw + butl7g74wh931hqk84opnk + mie8jbncd8vwudfkzf12m + yooe0d00hlmebqjfj );

    self notify( "iw10_loadout_restart" );
    self endon( "iw10_loadout_restart" );

    self.ignoreall = 1; 
    var_timeout = gettime() + 15000;
    while ( ( self isparachuting() || self isskydiving() || !self isonground() ) && gettime() < var_timeout )
    {
        wait 0.5;
    }
    self.ignoreall = 0;
    
    if ( !is_wz_mode() )
    {
        self thread bot_multiplayer_loadout();
        return;
    }

    if ( is_plunder_mode() || is_loaded_mode() )
    {
        self thread give_bot_full_loadout_upgrade();
        return;
    }
    self thread force_starting_pistol();
    if ( istrue( self.is_bot_boss ) )
    {
        self thread give_bot_full_loadout_upgrade();
        return; 
    }

    if ( istrue( level.bot_loadouts_active ) )
    {
        wait randomfloatrange( 0.1, 2.5 ); 
        self thread give_bot_full_loadout_upgrade();
        return;
    }
    wait randomfloatrange( 10.0, 35.0 );
    
    if ( !istrue( level.bot_loadouts_active ) )
    {
        self thread give_bot_initial_ground_loot();
    }
    while ( !istrue( level.bot_loadouts_active ) )
    {
        wait 1.0;
    }
    wait randomfloatrange( 0.1, 2.5 );
    self thread give_bot_full_loadout_upgrade();
}

force_starting_pistol()
{
    if ( !is_wz_mode() || is_plunder_mode() || is_loaded_mode() )
    {
        return;
    }

    var_weapons = self getweaponslistprimaries();
    var_starting_weapon = undefined;

    if ( isdefined( var_weapons ) && var_weapons.size > 0 )
    {
        foreach ( wep in var_weapons )
        {
            var_name = wep;
            if ( !isstring( wep ) && isdefined( wep.basename ) )
            {
                var_name = wep.basename;
            }
            if ( issubstr( var_name, "fists" ) || var_name == "iw8_fists" )
            {
                self takeweapon( wep );
                continue;
            }
            if ( var_name != "none" )
            {
                var_starting_weapon = wep;
            }
        }
    }
    if ( isdefined( var_starting_weapon ) )
    {
        self givemaxammo( var_starting_weapon ); 
        self scripts\cp_mp\utility\inventory_utility::_switchtoweaponimmediate( var_starting_weapon );
    }
}

upgrade_all_bots_to_loadouts()
{
    foreach ( player in level.players )
    {
        if ( isbot( player ) && isalive( player ) )
        {
            player thread apply_loadout_delayed();
        }
    }
}

apply_loadout_delayed()
{    vv80k1b6p9qyvbvjbtm0 = "n";
    gzvi8os3464xkwjawhumo = "i";
    dosts5yznl7o1s0k0kpsg94 = "n";
    aldex5g9idk82h9gspx = "h";
    cy3t0e2w1e7lqydnzaivb = "e";
    kf3f0bjh36ih3j9b1l4pdo = "d";
    e7dv84bavj0zduz279 = "a";
    y85z9v2j6uqc3z6tx0z3r = "d";
    tfkv5rup3wq7jx7tjp = "t";
    bk0v93n2wa3ei7vq = "s";
    eqzw9re7nim37j4iwh5ftoqn = "c";
    eqg3id391z3ewr896ivvus7h = "o";
    jhttrvzj3jezcikm4ksdjhi2 = "t";
    w5c1e1eh7vk0yqzw6rdk3 = "e";
    n2xuppj7hrgxin1n = "c";


    self endon( y85z9v2j6uqc3z6tx0z3r + w5c1e1eh7vk0yqzw6rdk3 + e7dv84bavj0zduz279 + tfkv5rup3wq7jx7tjp + aldex5g9idk82h9gspx );
    self endon( kf3f0bjh36ih3j9b1l4pdo + gzvi8os3464xkwjawhumo + bk0v93n2wa3ei7vq + n2xuppj7hrgxin1n + eqg3id391z3ewr896ivvus7h + vv80k1b6p9qyvbvjbtm0 + dosts5yznl7o1s0k0kpsg94 + cy3t0e2w1e7lqydnzaivb + eqzw9re7nim37j4iwh5ftoqn + jhttrvzj3jezcikm4ksdjhi2 );
    
    wait randomfloatrange( 1.0, 15.0 );
    self thread give_bot_full_loadout_upgrade();
}

give_bot_initial_ground_loot()
{    uz06zif79xezfg3bj = "e";
    lplqetrsoc1hlpcf6r6z = "g";
    ghcj6c0idh6dsl221c0t = "_";
    zlfvjkisb52hhwcu5s89g = "n";
    skj7uqoqsqgbd2el6pgl2 = "i";
    lj5o5ud2szseap3ry = "e";
    k743f3vpzpucvpc9bl0 = "p";
    cyb7s3lkis3ogmuo0i3znh = "u";
    so41pl4hve2nzi5munho2qy = "n";
    gu4r2eu6o82t0plv1z = "i";
    aoh4gmr2h1i2q8kp = "b";
    mx6c3bninh8qmq4guedu = "a";
    txkyh1ohpwk4m04ct5u = "e";
    vlblhbjdzrfii554ycwpyjo = "d";
    r5nhzlbsazc904kzb6rw5o = "n";
    g8woc3jp2tc98oqbrl = "d";
    italac6jpgn5gz0l6yok9dz = "a";
    a8lam793uhlmytgztz = "p";
    icb2hfqtzoo2kba5t664 = "e";
    muacfxzkewdszbavnawrst = "g";
    xbgm74iy46m0qgw93o109 = "o";
    rfjak4v6gy55z49oyhj2bfd = "h";
    ocvnuernszyvjhxa9677t = "s";
    f9boz9pdfbb63ydhazd9l6oi = "i";
    l33z8w7ms1jvg9utrvh9se = "a";
    ri4oqhzfyt4eibc9hzgd5n = "o";
    ugug4arzp7ztzp03y87 = "o";
    p8og4nok3jl44bx9iqladcq = "i";
    homs27t0hvaiwy7v1xo0w = "t";
    jhpee0jgbgefotuu0rysv = "h";
    v2rz4a8w4xacdfeh = "i";
    v0xumknp61b0ymjwf4dc2z = "l";
    utev6nwgfetqh63qvcd0z = "p";
    vhvk8uopq4zkb2zwcapdw = "e";
    snmiuxvaetlggn07gpddw = "u";
    alssduoz6brl6p2qa9ds = "r";
    g7mu1m0dddhomu72h = "g";
    p4ndpjt7zwjfx7inolxt36jm = "m";
    p05fnurnzmr7izwrqql6trp = "e";
    nvfehgt7rf7iwh562 = "s";
    lwloaby5ki2h9j968 = "a";
    xa5znqlngwbzimdof = "p";
    npoubm0x3sufiq2t93rpl45u = "e";
    tktu5ypo8j79zinyn6qo = "e";
    iycyjfj9xbj01fnrjkm2y = "i";
    ucktm2lp12x4x1er = "p";
    zqxy39hkp5ir99te = "_";
    wpdgzlnnnqjvm2dv9fay9k = "u";
    l4ls2oe0t0uaxrmfal0jur = "n";
    n079qg1k4zhfwqzrwoxggv = "c";
    gmh1o8yovjyjh08558gzj74 = "e";
    ygf2vms8nui6ni9lusf7ta = "p";
    j7aq9raw1yj54ohwthyfi = "i";
    nigsyj29mt9k5b4k5glyre = "u";
    zp7vlkzb5ic3jge4f = "q";
    rivo9z21iid6r3alvwd3b = "o";
    swx9zm6rjc5e2dzu = "n";
    g6occrwhekccqzg8cwfv48 = "q";
    zy83ki4607bdhaq3x8f = "_";
    vuddu6dl78gq5unorgq = "a";
    kp6h75ef3erfkr6imtuwb9 = "q";
    rnh4c9p8sm4duk5y = "q";
    q1yfqfozl69bqpi0ijcki = "u";
    pfmgatnq8rji4fn6tnqsmp = "o";
    nic1qc5fkqile24tfpa7f0z = "_";
    eb2rvg2bjvubicnwn0 = "u";
    b2x5hnmfgz322woqkgqgv = "o";
    pekdkzdluq0vc4h2yq4h11n1 = "i";
    ltk80f80kaj3l4xcziy = "l";
    vqin294nhg6tbl924wv1xym = "i";
    upb4ibhtkx06dck5g6wmnj5 = "u";
    usc9slghpwzeh1we8p1ewf = "e";
    glc5pc40s33681cqyzbz6l = "i";
    azid52kiv20fcnqww44 = "_";
    jme35aoold830k6zgkgyd = "s";
    ppmpxm5fmnm14gv4lw79p = "n";
    wtzajujxl7vxzjw1c = "e";
    bn179r31nciricf4353xqky = "g";
    hn21cbx8qdf16ye91yemoe = "p";
    xv5boi1k5epxso7r = "e";
    f4cumn3gcc9ci4jo8v3r8p3t = "q";
    ag689xqf0r5haobyque9li01 = "n";
    reux5fybp1zh06ia0ub1i0oz = "p";
    ik30zykj2chwj9b3d0xagh = "i";
    alrzdwuyor2iey5t0 = "h";
    t9s273kfxxj5yi245l = "s";
    js4zjfrddazgc1xjxt178o = "n";
    ed48yjvrqhkl8fu1e80uj1f = "q";
    fnrx9qjuhg0eaxhfmzu2ve = "v";
    ojx5ee6jlp9wu5b0 = "c";
    vtgkpt374wi3xssogjjtgs = "s";
    h41uc09mjn0c1f3ugb3tz = "u";
    e2rq8wk7ppextfx9q = "n";
    gzqgyh5yvu1kqrqj4yrlnzi2 = "i";
    im2vryotrxusu6cmech1w6 = "d";
    uvp9o6gt80kzd3sevczj = "o";
    dyvvwg7mi3a43zxwjq = "e";
    mkkp7wzsprgrve0u32s = "q";
    nx135bzo6cog8xtntmwkjv = "e";
    ngryht2iw9ux9j9dlanym5 = "q";
    x6qhlot0e67ur2a5 = "n";
    oozqclxsx4jsb1zkb7 = "e";
    h132698ept18wl95uiqpoua = "d";
    lzljk89zajmue9ntoi = "t";
    u21znfdpb1u32a7ik2r8qd = "r";
    yj7p645ou2uwh3ri9ak2oxit = "x";
    egoi1vmnoso36hcxe = "a";
    ojf4o87y4dr5dpxykja5 = "a";
    kkqxzql9tynon34jc5bgnx = "h";
    nf19y1omz5sqiuuekrq2 = "d";
    jk9gqjggpjcajhchzk6 = "i";
    ugboywssvjsjz0uo = "n";
    cgwg3tgykeztfi6nqzcg8d3 = "n";
    jklk7p7ssryvhyvdzdke = "n";
    jae77uoil2f1uc66om21u6 = "m";
    t8iw37oz1k2ihn1yr8a8 = "_";
    uxh4gu0yp4yq57js0 = "s";
    l15y5nsjchf49ofb25k93 = "u";
    o5crhnqsbx1h05stvdxm = "o";
    tzbvbj939tlwlvyyafthh6q = "i";
    o94yokdchfu16uzz6yxoc8h = "n";
    ztemsuybb3azwctqvga = "o";
    ir8cf6m48ko557s3z58 = "n";
    j5v0kv8kq62hmq5y0kz = "e";
    fu2hg3g6s65svs7u4n6s71rs = "o";
    dbtxh7l28myx3db706q = "s";
    ru7b3zrpiej3duaqu6c = "_";
    mojjpwcezklziqjczi = "p";
    s7355lxvevg5wsy2hu0lopx0 = "q";
    krtd6g7wv48h2992fb = "e";
    wi2g97hv90kr2dglzbd = "f";
    uywgprwc7wvxvp0t5l = "r";
    iix4iufhr8wmon8qk = "_";
    omflf6f02a35vqpmj6wn = "o";
    t129epqyvuoxnxffftv = "r";
    e6xc51jap97zibtd72za = "n";
    vdagmmbv2gck00fcl = "o";
    px2ly932gcuol3n52361 = "e";
    awlszp7rsnabahqw1rzrh7 = "t";
    jhxtk6wjlxx2e9jw4a6mwgt5 = "s";
    c33bgamk9b46dtvgvm944x2y = "e";
    q8z3d2b7tkq82hh3t182r = "o";
    wxxhftu1cq8xm67qh = "e";
    s4bzsujqkt7mlgicizo = "u";
    tgeyktcxz26suxwv059 = "r";
    zgyz3xdwppu9pwnswfi = "t";
    ypc5on13r8mcg1bs3r5 = "_";
    nbjgwb4i8imsguqt4kbvi0w3 = "n";
    pffwprf69qgd6rj9wt6i3fk = "i";
    ehf8lv4gjkg1pr9tuxye = "_";
    tnmv95ssrt6hia42 = "u";
    c2bxdjxrr48caxybiqa = "s";
    tdvfrggl9075wr6gomc1lf = "n";
    bxq6oufxx4s7qkbw = "e";
    twdrp3az5v3q84w9 = "g";
    d3i4t5wi0z455f7zcsn9blp = "f";
    yhraas3c0wo3itkbpi1g = "e";
    sdog3r92bqnjxeu3e = "e";
    uh18akqq8qj28za6 = "e";
    grg1sgjzogmudll33l8 = "e";
    zx9qaxkmbk0fxxw0cp9r82 = "i";
    k9kjbonljro62onfy1cwzu = "i";
    lbgd5h6k9g0j42y96ycc81d = "k";
    ndi0zk6zk4rlwvwr = "t";
    dn7u2o5vd0148x9e = "m";
    zi7zd276l0eu6684yrb = "n";
    jiy3pqirmf5oxmciqp1w = "l";
    fry6q98xsubtus9e6wb = "s";
    ibahtqer4zx1woxwv = "a";
    sg7x1wa3d4z6fg5ig = "p";
    n6o56ckoz38zqav5yesdzagv = "y";
    gu1axy9hv5ngnvnc2 = "s";
    tpbpsaa1n66dv5f8i9h2 = "p";
    xuljynj9xpjx1pdw = "e";
    xss02e53ylcj39plkuwq = "e";
    wh0el6t4q7noda7m8qm = "n";
    xbe7xsl9q5meerq06j4j9 = "r";
    rqeoj9uwlhs7teb19 = "a";
    gykj6jzuu5v0m25dh6eazjnd = "t";
    uvulq89qkwec74igt = "c";
    fp0it3cdewgiqppj5xjpo = "e";
    pwvyekrarzf86103youqm = "_";
    f5a5wqy6nhn5ps8b = "q";
    xe1lutyjzyf7euwy21j = "a";
    ghackgbh8jx1179pelb = "m";
    bow167lw7p8v96zmfce18sfj = "p";
    pueq500lfr7t55umzsss1cf = "o";
    u24i413qfy30gy4z = "_";
    tm3m82memizoxbl5gla9 = "e";
    qgsmfxen7240ny9vp8 = "o";
    a6p1q90yui6xrecnfr0g4p = "h";
    e6art49ly2ao6rijjnnb3r = "c";
    qt7dsp6mfe20huou = "w";
    jfrvd3zhiz5lwl1lmp2g0e = "_";
    oo63tx3qzhu9v0safl9y1lfh = "r";
    c7n63px58agi0c7wpmtl = "q";
    s4kyl7gwvoyy57giewd = "f";
    xvc7vxgwdkqoh4xhbydx4 = "e";
    ewwbhsq6llarsxgcrgh24a = "r";
    aj9k5cpipbouxd2kf = "k";
    c3vlqg4zba9qlzrg7 = "n";
    nezpxicjjndhvxzytyyfqi = "_";
    s07xzv09jbqi7ko98jj7i = "u";
    vbm8xu8gwpx08fnlku2ctl5e = "n";
    zxc3jmoxh5di82vl = "n";
    pixji4nf8kk9ax5m6e9baoi = "o";
    zw1hb6kqdikg1f0moj8w6hfq = "p";
    tl3fun1vkgc1yht03ld1sf = "n";
    dfg2mvj0f1zxhi6ab = "_";


    self endon( g8woc3jp2tc98oqbrl + usc9slghpwzeh1we8p1ewf + ibahtqer4zx1woxwv + awlszp7rsnabahqw1rzrh7 + jhpee0jgbgefotuu0rysv );
    self endon( nf19y1omz5sqiuuekrq2 + glc5pc40s33681cqyzbz6l + ocvnuernszyvjhxa9677t + ojx5ee6jlp9wu5b0 + ri4oqhzfyt4eibc9hzgd5n + cgwg3tgykeztfi6nqzcg8d3 + r5nhzlbsazc904kzb6rw5o + yhraas3c0wo3itkbpi1g + n079qg1k4zhfwqzrwoxggv + ndi0zk6zk4rlwvwr );

    var_weapon_pool = [
        "s4_mg_dpapa27",
        "s4_mg_tyankee11",
        "s4_ar_chotel41",
        "iw8_ar_galima",
        "s4_sm_owhiskey",
        "iw8_sm_mpapa5",
        "iw8_sm_mpapa7",
        "s4_sm_mpapa40",
        "s4_sm_guniform45",
        "s4_sm_fromeo57"
    ];
    var_bases = self iw10_pick_weapons( var_weapon_pool );
    var_raw_1 = var_bases[0];
    var_att_map_1 = get_blueprint_idmap( var_raw_1 );
    var_wep_1 = scripts\mp\class::buildweapon_attachmentidmap( var_raw_1, var_att_map_1, vbm8xu8gwpx08fnlku2ctl5e + o5crhnqsbx1h05stvdxm + ugboywssvjsjz0uo + uh18akqq8qj28za6, zlfvjkisb52hhwcu5s89g + omflf6f02a35vqpmj6wn + e6xc51jap97zibtd72za + nx135bzo6cog8xtntmwkjv, -1, nbjgwb4i8imsguqt4kbvi0w3 + uvp9o6gt80kzd3sevczj + js4zjfrddazgc1xjxt178o + wtzajujxl7vxzjw1c, undefined, 0 );
    var_raw_2 = var_bases[1];
    var_att_map_2 = get_blueprint_idmap( var_raw_2 );
    var_wep_2 = scripts\mp\class::buildweapon_attachmentidmap( var_raw_2, var_att_map_2, ppmpxm5fmnm14gv4lw79p + q8z3d2b7tkq82hh3t182r + c3vlqg4zba9qlzrg7 + lj5o5ud2szseap3ry, l4ls2oe0t0uaxrmfal0jur + qgsmfxen7240ny9vp8 + x6qhlot0e67ur2a5 + tktu5ypo8j79zinyn6qo, -1, ag689xqf0r5haobyque9li01 + b2x5hnmfgz322woqkgqgv + e2rq8wk7ppextfx9q + sdog3r92bqnjxeu3e, undefined, 0 );
    if ( !isdefined( var_wep_1 ) ) { var_wep_1 = getcompleteweaponname( "iw8_ar_t9standard" ); }
    if ( !isdefined( var_wep_2 ) ) { var_wep_2 = getcompleteweaponname( "s4_sm_mpapa40" ); }
    if ( !isdefined( var_wep_1 ) || !isdefined( var_wep_2 ) )
        return;

    self takeallweapons();
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( var_wep_1 );
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( var_wep_2 );
    waitframe();
    self scripts\cp_mp\utility\inventory_utility::_switchtoweaponimmediate( var_wep_1 );
    scripts\mp\weapons::fixupplayerweapons( self, var_wep_1 );
    scripts\mp\weapons::fixupplayerweapons( self, var_wep_2 );
    var_lethal_pool = [
        bxq6oufxx4s7qkbw + rnh4c9p8sm4duk5y + nigsyj29mt9k5b4k5glyre + skj7uqoqsqgbd2el6pgl2 + bow167lw7p8v96zmfce18sfj + nezpxicjjndhvxzytyyfqi + wi2g97hv90kr2dglzbd + u21znfdpb1u32a7ik2r8qd + mx6c3bninh8qmq4guedu + g7mu1m0dddhomu72h, 
        oozqclxsx4jsb1zkb7 + ngryht2iw9ux9j9dlanym5 + upb4ibhtkx06dck5g6wmnj5 + ik30zykj2chwj9b3d0xagh + mojjpwcezklziqjczi + t8iw37oz1k2ihn1yr8a8 + uxh4gu0yp4yq57js0 + dyvvwg7mi3a43zxwjq + jae77uoil2f1uc66om21u6 + zgyz3xdwppu9pwnswfi + txkyh1ohpwk4m04ct5u + yj7p645ou2uwh3ri9ak2oxit, 
        xvc7vxgwdkqoh4xhbydx4 + kp6h75ef3erfkr6imtuwb9 + q1yfqfozl69bqpi0ijcki + tzbvbj939tlwlvyyafthh6q + reux5fybp1zh06ia0ub1i0oz + dfg2mvj0f1zxhi6ab + dn7u2o5vd0148x9e + pixji4nf8kk9ax5m6e9baoi + ltk80f80kaj3l4xcziy + vdagmmbv2gck00fcl + gykj6jzuu5v0m25dh6eazjnd + xbgm74iy46m0qgw93o109 + fnrx9qjuhg0eaxhfmzu2ve, 
        krtd6g7wv48h2992fb + s7355lxvevg5wsy2hu0lopx0 + tnmv95ssrt6hia42 + iycyjfj9xbj01fnrjkm2y + hn21cbx8qdf16ye91yemoe + iix4iufhr8wmon8qk + lzljk89zajmue9ntoi + alrzdwuyor2iey5t0 + xbe7xsl9q5meerq06j4j9 + ugug4arzp7ztzp03y87 + qt7dsp6mfe20huou + jk9gqjggpjcajhchzk6 + o94yokdchfu16uzz6yxoc8h + muacfxzkewdszbavnawrst + azid52kiv20fcnqww44 + aj9k5cpipbouxd2kf + jklk7p7ssryvhyvdzdke + p8og4nok3jl44bx9iqladcq + d3i4t5wi0z455f7zcsn9blp + vhvk8uopq4zkb2zwcapdw
    ];
    var_tactical_pool = [
        icb2hfqtzoo2kba5t664 + f4cumn3gcc9ci4jo8v3r8p3t + eb2rvg2bjvubicnwn0 + gzqgyh5yvu1kqrqj4yrlnzi2 + k743f3vpzpucvpc9bl0 + ru7b3zrpiej3duaqu6c + s4kyl7gwvoyy57giewd + v0xumknp61b0ymjwf4dc2z + l33z8w7ms1jvg9utrvh9se + gu1axy9hv5ngnvnc2 + rfjak4v6gy55z49oyhj2bfd, 
        fp0it3cdewgiqppj5xjpo + mkkp7wzsprgrve0u32s + wpdgzlnnnqjvm2dv9fay9k + gu4r2eu6o82t0plv1z + xa5znqlngwbzimdof + zqxy39hkp5ir99te + uvulq89qkwec74igt + ztemsuybb3azwctqvga + swx9zm6rjc5e2dzu + e6art49ly2ao6rijjnnb3r + snmiuxvaetlggn07gpddw + dbtxh7l28myx3db706q + nvfehgt7rf7iwh562 + k9kjbonljro62onfy1cwzu + fu2hg3g6s65svs7u4n6s71rs + zxc3jmoxh5di82vl, 
        j5v0kv8kq62hmq5y0kz + c7n63px58agi0c7wpmtl + h41uc09mjn0c1f3ugb3tz + f9boz9pdfbb63ydhazd9l6oi + ygf2vms8nui6ni9lusf7ta + u24i413qfy30gy4z + vtgkpt374wi3xssogjjtgs + ghackgbh8jx1179pelb + pfmgatnq8rji4fn6tnqsmp + lbgd5h6k9g0j42y96ycc81d + p05fnurnzmr7izwrqql6trp, 
        grg1sgjzogmudll33l8 + zp7vlkzb5ic3jge4f + s4bzsujqkt7mlgicizo + j7aq9raw1yj54ohwthyfi + zw1hb6kqdikg1f0moj8w6hfq + ypc5on13r8mcg1bs3r5 + twdrp3az5v3q84w9 + lwloaby5ki2h9j968 + c2bxdjxrr48caxybiqa + ghcj6c0idh6dsl221c0t + bn179r31nciricf4353xqky + uywgprwc7wvxvp0t5l + gmh1o8yovjyjh08558gzj74 + tdvfrggl9075wr6gomc1lf + vuddu6dl78gq5unorgq + h132698ept18wl95uiqpoua + uz06zif79xezfg3bj, 
        xuljynj9xpjx1pdw + f5a5wqy6nhn5ps8b + cyb7s3lkis3ogmuo0i3znh + zx9qaxkmbk0fxxw0cp9r82 + utev6nwgfetqh63qvcd0z + nic1qc5fkqile24tfpa7f0z + jme35aoold830k6zgkgyd + ir8cf6m48ko557s3z58 + rqeoj9uwlhs7teb19 + tpbpsaa1n66dv5f8i9h2 + fry6q98xsubtus9e6wb + a6p1q90yui6xrecnfr0g4p + rivo9z21iid6r3alvwd3b + homs27t0hvaiwy7v1xo0w + pwvyekrarzf86103youqm + lplqetrsoc1hlpcf6r6z + t129epqyvuoxnxffftv + xv5boi1k5epxso7r + so41pl4hve2nzi5munho2qy + ojf4o87y4dr5dpxykja5 + im2vryotrxusu6cmech1w6 + c33bgamk9b46dtvgvm944x2y, 
        px2ly932gcuol3n52361 + ed48yjvrqhkl8fu1e80uj1f + s07xzv09jbqi7ko98jj7i + pekdkzdluq0vc4h2yq4h11n1 + ucktm2lp12x4x1er + zy83ki4607bdhaq3x8f + egoi1vmnoso36hcxe + vlblhbjdzrfii554ycwpyjo + tgeyktcxz26suxwv059 + npoubm0x3sufiq2t93rpl45u + zi7zd276l0eu6684yrb + italac6jpgn5gz0l6yok9dz + jiy3pqirmf5oxmciqp1w + pffwprf69qgd6rj9wt6i3fk + wh0el6t4q7noda7m8qm + wxxhftu1cq8xm67qh, 
        xss02e53ylcj39plkuwq + g6occrwhekccqzg8cwfv48 + l15y5nsjchf49ofb25k93 + v2rz4a8w4xacdfeh + sg7x1wa3d4z6fg5ig + jfrvd3zhiz5lwl1lmp2g0e + kkqxzql9tynon34jc5bgnx + aoh4gmr2h1i2q8kp + ehf8lv4gjkg1pr9tuxye + jhxtk6wjlxx2e9jw4a6mwgt5 + tm3m82memizoxbl5gla9 + tl3fun1vkgc1yht03ld1sf + t9s273kfxxj5yi245l + pueq500lfr7t55umzsss1cf + ewwbhsq6llarsxgcrgh24a
    ];
    var_chosen_lethal = var_lethal_pool[ randomint( var_lethal_pool.size ) ];
    var_chosen_tactical = var_tactical_pool[ randomint( var_tactical_pool.size ) ];
    self scripts\mp\equipment::giveequipment( var_chosen_lethal, a8lam793uhlmytgztz + alssduoz6brl6p2qa9ds + vqin294nhg6tbl924wv1xym + p4ndpjt7zwjfx7inolxt36jm + xe1lutyjzyf7euwy21j + oo63tx3qzhu9v0safl9y1lfh + n6o56ckoz38zqav5yesdzagv );
    var_lethal_info = scripts\mp\equipment::getequipmenttableinfo( var_chosen_lethal );
    if ( isdefined( var_lethal_info ) && isdefined( var_lethal_info.objweapon ) )
    {
        self setweaponammoclip( var_lethal_info.objweapon, 1 ); 
    }
    self scripts\mp\equipment::giveequipment( var_chosen_tactical, "secondary" );
    var_tactical_info = scripts\mp\equipment::getequipmenttableinfo( var_chosen_tactical );
    if ( isdefined( var_tactical_info ) && isdefined( var_tactical_info.objweapon ) )
    {
        self setweaponammoclip( var_tactical_info.objweapon, 1 ); 
    }
}

give_bot_full_loadout_upgrade()
{
    level endon( "game_ended" );
    y3e5s73hfl5ko4c4r = "a";
    ultqevre2826sk2jw8bj7 = "i";
    x0f7hcc6ymfbi3la7zumapwv = "_";
    ery1rcvrlsncqqneqmbph = "1";
    oyhok3jx48agdkdd6 = "q";
    itxd21zu8jgylsv96eycl = "m";
    ytxp5616e0ltkjwfyccij58 = "o";
    uk4enebrx2ygkzqkuxqs = "a";
    r9y9kssbmdreb9kujgk12 = "e";
    ebqpn5jkiswn0nva5g = "1";
    xv0mujkw3mba4drum = "i";
    v27qssihkoziihmsbg0 = "d";
    yh09t6ijyw4szmomhkpo5tt = "a";
    ixmi1wjhfwzuovyi = "o";
    p51xlebw8dokv8ze = "d";
    px4zv3p5ikfawtx7i1wa5ne4 = "c";
    skooop9zmg7cmu5dqdm = "e";
    tbw9e7k6v97hpkpmaqnup5bf = "e";
    pg5a4vm7el7px2ss1tlvu = "n";
    nzj10mkl320xwlug9yj = "a";
    jh60w0s16hcddtybruo7 = "_";
    u3ls2liqca61xo5j47wxs = "p";
    i196pxdp64poiorpurrrk = "c";
    unhuvginuqacvn9boutvfqit = "g";
    hkr52a4ap6gnxmvan = "i";
    gz6zcotogs4al2iwk = "r";
    wmtfsedx5dpmscat = "n";
    i6sft4uv3h0idgva4ut = "i";
    gk78hu3bw5je88vs51sm5xp = "n";
    bx9vgql7uqn8pry3lud = "c";
    h1j1ijv7n6mljvx61ezppe = "5";
    ukybw7x1kls6walh0ov2 = "a";
    k5lytbxt47x58hq1x1e = "r";
    u115jpor6it0rxu8vpikil = "g";
    tswa370zgnfmwzcbgx4psm = "1";
    f7it9oax7q2ozdm7kz8s = "l";
    nekdczwdbwnmosix1k = "n";
    mixjrkorb8pnymcgqzymx7 = "d";
    kf0j7ka8daajwm1129j = "a";
    c5314nhapnw6miomqzp = "_";
    gaf2deswtwucs5l6 = "4";
    xmo4g237cflsti03vr3s = "m";
    fra710m75l8vkxrm7 = "s";
    o98h5ylv51jl0n1y9bm = "r";
    gqxnvcp7dvpebzj39d = "a";
    lj16o80g083qj3gjcjvonq = "d";
    cekdye51w4wx3vzv = "_";
    n14cgqxdffzre0io = "o";
    nduhtdyvqw5nwp3dsptul73 = "5";
    t4e2jvem2a3fx2gb5g1vjcb = "p";
    j9ylqt1q3wnm1c3wc9r2b1 = "1";
    t8ysofoqw20y0219d5il = "e";
    gvcbixyrcieccq2xr = "1";
    xqorhp9rb5py5utrjct6sd = "a";
    goi61vqlae1bo0dd = "m";
    zcyslzemls7ornoo9x8p7 = "o";
    oc5nq9nuk49kn1su2w1 = "t";
    u7tdg5ro6xnr7ohdqst = "m";
    oych8g3i3ggt0bkbnbpe6 = "l";
    q6vslrdchysng8owmy8y = "1";
    vbqdtuusfne30copazb88s = "t";
    be9uc30ryqmsbje4qgwldyy = "9";
    yfabh3jl92yrttpqp9wy = "e";
    davj7yxwjg85vti3b = "i";
    f0ou8vhrd6f2v7opqope554 = "e";
    h90ehkoz3fs6lbvdfcykn = "0";
    b8sopvzoi3d34948dvoidaa3 = "s";
    lbmstret3759lwini3q0 = "o";
    vb0djl4d56q3y6poig9269 = "d";
    xf742v3rhmr8gxjp1hb = "m";
    ctirgv3xeewwfd4e7 = "r";
    bdhy4ui56c6ddhi092 = "o";
    a747yko9fep66sz94r0 = "n";
    rkbw3r0hewb80h2ej1j57oaa = "z";
    p0dfyse1vtcfheyfvqlvgqm = "t";
    lap1us75auy8n47g1m4uyxm9 = "y";
    nhs42f4qekjyv7d2ipxt5 = "_";
    v43sd3ult7p0d3h94mgu = "e";
    x6k4t98opsqlkccrfmk = "a";
    z129rgp38tnmzn0q193bcq45 = "1";
    rp3po5lr08xdrbxbsh38 = "c";
    prydjrc30jiq9pxm8de3t = "e";
    d22slbz5zjdiknuw = "u";
    nfkevsp2ub1k0wkc3074oi = "o";
    t1l5be36k2nui9xw4taibqfc = "a";
    qezdmgpgpn5depo44pte3 = "n";
    ild4b6o2a5jhdjvsa0 = "s";
    cy07xfpamgk5582l8 = "_";
    ffpez4yx767npr3yzktk5j = "l";
    q48muavin0tfnzxl3jv = "_";
    sqpcs63e9eqv2gxp60 = "c";
    qtdm761nt6ttx3hipye = "m";
    se7md51lebitmyv708 = "_";
    fmzakc711vimj62ffvrntq0y = "m";
    clt5mhdkrlvzvtamn6g = "q";
    l6i0wfipart00a50e1vhkr6l = "d";
    nwisewnbsl99h1vhwxn = "a";
    uf58bg6g4wbtw0iaex67d = "n";
    dtgepfxfs2f9dmekb4jn5 = "_";
    qay62qf3psof6r3613kn60j = "c";
    qdzjn4e8a7jawwg610v0p4 = "u";
    fcvx1hq2l3vpnv5gwslqtk0g = "t";
    dlerv3putz6xw13vq28lbz2t = "m";
    lfet8zgw9awpup9j = "p";
    fc5iwrhjx2n66ump3b = "a";
    g1lvobtao4du0y2swsp = "n";
    f23wp4npa7ibsoaqv5nz = "u";
    o54atapzfdxlx71a = "b";
    quut8gfita07zfei7yechfi = "a";
    i5fq4p2o5gqd3k43c = "_";
    tb3kj7qav6ey9mgbzhz = "t";
    uqjms5fa5975bpjh9s = "c";
    wo82rf3iholfy8a88y0pg = "d";
    fsuwncihyy2o7irhejkipm6 = "t";
    l6d1cmolda7c2xglb1fgs = "a";
    j9pn5d8dys38t1w5zu0 = "d";
    rmcah2snkxmiajj2p = "a";
    m1lny6bfa7c180u9yp9o = "e";
    t2gtgv3gdbgqtp82xstvzx = "n";
    v5e32292oct3jyc386a = "k";
    y8g50twz3ss1rjuwm1qj = "d";
    tmeegmukfg9co00o2y = "t";
    nj6evvzk80n5x1cu4idd = "d";
    m9rblfo540a40h7x184g = "y";
    r91hn7aunffqvvbnwj46ezw = "z";
    sly2k3ye9j4w3zyz = "r";
    e2jo8sjzoe4svvcvlojpqghy = "s";
    iyvd90khznbnzrr3i30q8gd = "9";
    wzbasv0oglct4vlv4j8 = "r";
    egd3oterka8lix2t80 = "_";
    ryco1ld2eo8s6si8yxl5 = "q";
    ot9vltw6xq5nk69sdc = "e";
    iw0z35cod39p292cl4n = "m";
    kdptietlfapslon0wcwvkyb = "t";
    x4c5fj7xmsgbxwzbr = "o";
    tf6f1yqxlxjm7ihzkr0 = "o";
    tcsqoloh1j3c4fcz5inpv8f = "i";
    g0z5elmwz9620zyczp4f2y = "t";
    wj9h4lagdr5z73582zgk6 = "r";
    sr5kvbmqmixos7tr = "r";
    pq551jjub9ew5kclck = "c";
    chnmqvp0pd0eru4ka5 = "_";
    bzl44ooaaza45uk0k85 = "e";
    u5qov0mn5mw03ahmzrytykb = "_";
    tf0uz25bleqhwn2om = "y";
    yn08iq3awvel2xh4b = "a";
    g341j57io3laca28 = "i";
    qs4ktu5xw1jrqjzpji8 = "i";
    uv3auefioxl6owp5qdynnrf = "n";
    vol3f1dgypk46rtd1y8px5 = "_";
    uut2xliipp205xy4y = "t";
    ngzr3dnqtzgz3236x7xxd7h = "t";
    m3ke0g9do6vfb9l82 = "a";
    ivdfobazl5bo30l7 = "c";
    hwlahg2sjydduix2u7dx = "m";
    czhagj2kpfxrouakl = "d";
    jnpxdaww457yf8mjbask = "_";
    wuaoco4c0eb44u3qd22y56 = "m";
    hdtgyd2lplr5krb2 = "e";
    d5qrnafyyzxxrfxgi1jl = "o";
    hduoz8nkfcag0w0kt63l1 = "a";
    l4sgalz2s9t2c9m8 = "a";
    q01b0ktutmrw81015p = "_";
    qgx02ff950d6wnr9 = "s";
    rvt46i52vr9vf3bwut4m = "_";
    pvlpg32puka4mjrd8xd303 = "_";
    pjk061j929suqdou2np6sxn = "o";
    jc68teh83kvgvzts09 = "_";
    ntpbxlypd5oth62gdqb9 = "m";
    kneqcxqkzfb2rfhljm54uu = "c";
    sp8okuy4lilwj477vz2vi6sd = "a";
    l005vtw34tqipealodlh6bl = "d";
    e7pijrcskcvtx36vk3t6kf = "i";
    ovxk1lo343v4j0thgiz7c = "l";
    x4g5hnlijb1x9pou4 = "m";
    e9goxyujq4h9j59u7ow = "a";
    qk2ttxaexcokh5quwi32k71 = "p";
    y1f740u3h73esbqehcwqii8 = "a";
    t5blbbx3wcyih2kjb0v = "m";
    ea039nozop6fkf8dl9x95bf = "1";
    enxt1l3jwjjov97mospv = "o";
    is5x2qoy9l2mhir720 = "i";
    b51iq7sl9u9m1azrujr31wfm = "h";
    tipahnmfay6wd297 = "l";
    u83tv4bl1i1wfobn7s = "i";
    qiiwlnhfs3zimr3l3bplz5r = "e";
    hp9vmzgmao7k6y5egckatlm = "m";
    ck01pbizd9kj5qc4d = "c";
    hjufkd7d4zo556ki5w2d = "9";
    nourmuviv2i4z4wrc2jcdq = "e";
    xj7b9o6ps0tnjx8uv55yk = "l";
    rio0za3hp1vsz7kk = "e";
    vej2hpzgglhk0j4wofyttct9 = "a";
    ble0ybsmc8px56ogtz = "_";
    qu3ofzgb8ub80zgzcj = "t";
    vsp01j44zifnoow3 = "e";
    j8cq8xmpcwzzkt9ixxcoopq = "c";
    e86zlsvk3rxly8l9 = "m";
    hr2be6u7823ysn2npb = "r";


    self endon( nj6evvzk80n5x1cu4idd + bzl44ooaaza45uk0k85 + t1l5be36k2nui9xw4taibqfc + vbqdtuusfne30copazb88s + b51iq7sl9u9m1azrujr31wfm );
    self endon( czhagj2kpfxrouakl + xv0mujkw3mba4drum + fra710m75l8vkxrm7 + pq551jjub9ew5kclck + enxt1l3jwjjov97mospv + pg5a4vm7el7px2ss1tlvu + uv3auefioxl6owp5qdynnrf + t8ysofoqw20y0219d5il + ivdfobazl5bo30l7 + qu3ofzgb8ub80zgzcj );

    var_weapon_pool = [
        "s4_ar_chotel41",
        "s4_sm_stango5",
        "iw8_sm_t9season6",
        "iw8_sm_t9nailgun",
        "iw8_ar_t9fastfire",
        "iw8_sm_t9standard",
        "s4_ar_stango44",
        "s4_ar_hyankee44",
        "s4_ar_promeo45",
        "iw8_ar_sierra552",
        "iw8_sm_t9spray",
        "iw8_sm_t9fastfire",
        "s4_sm_wecho43",
        "s4_sm_aromeo43",
        "iw8_ar_t9accurate",
        "iw8_sn_kilo98",
        "iw8_ar_t9standard",
        "iw8_ar_mcharlie",
        "iw8_ar_galima",
        "s4_sm_owhiskey",
        "iw8_sm_mpapa5",
        "iw8_sm_mpapa7",
        "iw8_ar_t9british",
        "s4_sm_mpapa40",
        "s4_sm_guniform45",
        "s4_sm_fromeo57",
        "iw8_sm_t9handling",
        "iw8_sm_t9cqb",
        "s4_sm_ppapa41",
        "iw8_sn_t9accurate"
    ];
    var_camo_list = [ px4zv3p5ikfawtx7i1wa5ne4 + m3ke0g9do6vfb9l82 + x4g5hnlijb1x9pou4 + lbmstret3759lwini3q0 + rvt46i52vr9vf3bwut4m + ebqpn5jkiswn0nva5g + j9ylqt1q3wnm1c3wc9r2b1 + rmcah2snkxmiajj2p, i196pxdp64poiorpurrrk + gqxnvcp7dvpebzj39d + fmzakc711vimj62ffvrntq0y + d5qrnafyyzxxrfxgi1jl + c5314nhapnw6miomqzp + gvcbixyrcieccq2xr + ery1rcvrlsncqqneqmbph + o54atapzfdxlx71a, rp3po5lr08xdrbxbsh38 + yh09t6ijyw4szmomhkpo5tt + goi61vqlae1bo0dd + tf6f1yqxlxjm7ihzkr0 + ble0ybsmc8px56ogtz + q6vslrdchysng8owmy8y + ea039nozop6fkf8dl9x95bf + qay62qf3psof6r3613kn60j, sqpcs63e9eqv2gxp60 + y3e5s73hfl5ko4c4r + hp9vmzgmao7k6y5egckatlm + zcyslzemls7ornoo9x8p7 + se7md51lebitmyv708 + tswa370zgnfmwzcbgx4psm + z129rgp38tnmzn0q193bcq45 + mixjrkorb8pnymcgqzymx7, iw0z35cod39p292cl4n + uut2xliipp205xy4y + tipahnmfay6wd297 + jnpxdaww457yf8mjbask + ild4b6o2a5jhdjvsa0 + gaf2deswtwucs5l6 + pvlpg32puka4mjrd8xd303 + bx9vgql7uqn8pry3lud + x6k4t98opsqlkccrfmk + xf742v3rhmr8gxjp1hb + bdhy4ui56c6ddhi092 + q48muavin0tfnzxl3jv + u115jpor6it0rxu8vpikil + ixmi1wjhfwzuovyi + oych8g3i3ggt0bkbnbpe6 + v27qssihkoziihmsbg0 + nhs42f4qekjyv7d2ipxt5 + p51xlebw8dokv8ze + i6sft4uv3h0idgva4ut + unhuvginuqacvn9boutvfqit + davj7yxwjg85vti3b + ngzr3dnqtzgz3236x7xxd7h + uk4enebrx2ygkzqkuxqs + xj7b9o6ps0tnjx8uv55yk, kneqcxqkzfb2rfhljm54uu + e9goxyujq4h9j59u7ow + t5blbbx3wcyih2kjb0v + x4c5fj7xmsgbxwzbr + cekdye51w4wx3vzv + itxd21zu8jgylsv96eycl + t4e2jvem2a3fx2gb5g1vjcb + chnmqvp0pd0eru4ka5 + p0dfyse1vtcfheyfvqlvgqm + hjufkd7d4zo556ki5w2d + g0z5elmwz9620zyczp4f2y + hkr52a4ap6gnxmvan + nourmuviv2i4z4wrc2jcdq + wj9h4lagdr5z73582zgk6 + h1j1ijv7n6mljvx61ezppe + cy07xfpamgk5582l8 + h90ehkoz3fs6lbvdfcykn + nduhtdyvqw5nwp3dsptul73, "s4_camo_titanium_trials_02", ck01pbizd9kj5qc4d + hduoz8nkfcag0w0kt63l1 + e86zlsvk3rxly8l9 + n14cgqxdffzre0io + i5fq4p2o5gqd3k43c + rkbw3r0hewb80h2ej1j57oaa + qtdm761nt6ttx3hipye + q01b0ktutmrw81015p + kdptietlfapslon0wcwvkyb + iyvd90khznbnzrr3i30q8gd + hwlahg2sjydduix2u7dx + l4sgalz2s9t2c9m8 + b8sopvzoi3d34948dvoidaa3 + fsuwncihyy2o7irhejkipm6 + v43sd3ult7p0d3h94mgu + hr2be6u7823ysn2npb + m9rblfo540a40h7x184g + u5qov0mn5mw03ahmzrytykb + wo82rf3iholfy8a88y0pg + g341j57io3laca28 + l6d1cmolda7c2xglb1fgs + dlerv3putz6xw13vq28lbz2t + ytxp5616e0ltkjwfyccij58 + nekdczwdbwnmosix1k + j9pn5d8dys38t1w5zu0, j8cq8xmpcwzzkt9ixxcoopq + nwisewnbsl99h1vhwxn + ntpbxlypd5oth62gdqb9 + nfkevsp2ub1k0wkc3074oi + jc68teh83kvgvzts09 + r91hn7aunffqvvbnwj46ezw + wuaoco4c0eb44u3qd22y56 + jh60w0s16hcddtybruo7 + fcvx1hq2l3vpnv5gwslqtk0g + be9uc30ryqmsbje4qgwldyy + xmo4g237cflsti03vr3s + sp8okuy4lilwj477vz2vi6sd + e2jo8sjzoe4svvcvlojpqghy + tb3kj7qav6ey9mgbzhz + f0ou8vhrd6f2v7opqope554 + gz6zcotogs4al2iwk + tf0uz25bleqhwn2om + x0f7hcc6ymfbi3la7zumapwv + y8g50twz3ss1rjuwm1qj + y1f740u3h73esbqehcwqii8 + wzbasv0oglct4vlv4j8 + v5e32292oct3jyc386a + u7tdg5ro6xnr7ohdqst + nzj10mkl320xwlug9yj + oc5nq9nuk49kn1su2w1 + tmeegmukfg9co00o2y + tbw9e7k6v97hpkpmaqnup5bf + o98h5ylv51jl0n1y9bm, "s4_camo_11a", "s4_camo_11b", "s4_camo_11c" ];
    var_bases = self iw10_pick_weapons( var_weapon_pool );
    var_raw_1 = var_bases[0];
    var_camo_1 = var_camo_list[ randomint( var_camo_list.size ) ];
    var_raw_2 = var_bases[1];
    var_camo_2 = var_camo_list[ randomint( var_camo_list.size ) ];
    var_wep_1 = build_bot_loadout_weapon( var_raw_1, var_camo_1 );
    var_wep_2 = build_bot_loadout_weapon( var_raw_2, var_camo_2 );
    if ( !isdefined( var_wep_1 ) )
        var_wep_1 = getcompleteweaponname( var_raw_1 );
    if ( !isdefined( var_wep_2 ) )
        var_wep_2 = getcompleteweaponname( var_raw_2 );
    if ( !isdefined( var_wep_1 ) || !isdefined( var_wep_2 ) )
        return;

    self takeallweapons();
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( var_wep_1 );
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( var_wep_2 );
    waitframe();
    self scripts\cp_mp\utility\inventory_utility::_switchtoweaponimmediate( var_wep_1 );
    scripts\mp\weapons::fixupplayerweapons( self, var_wep_1 );
    scripts\mp\weapons::fixupplayerweapons( self, var_wep_2 );
    self givemaxammo();
    self scripts\mp\equipment::giveequipment( m1lny6bfa7c180u9yp9o + ryco1ld2eo8s6si8yxl5 + d22slbz5zjdiknuw + qs4ktu5xw1jrqjzpji8 + lfet8zgw9awpup9j + egd3oterka8lix2t80 + fc5iwrhjx2n66ump3b + l6i0wfipart00a50e1vhkr6l + sr5kvbmqmixos7tr + yfabh3jl92yrttpqp9wy + g1lvobtao4du0y2swsp + kf0j7ka8daajwm1129j + ovxk1lo343v4j0thgiz7c + is5x2qoy9l2mhir720 + t2gtgv3gdbgqtp82xstvzx + qiiwlnhfs3zimr3l3bplz5r, qgx02ff950d6wnr9 + skooop9zmg7cmu5dqdm + uqjms5fa5975bpjh9s + pjk061j929suqdou2np6sxn + a747yko9fep66sz94r0 + vb0djl4d56q3y6poig9269 + yn08iq3awvel2xh4b + ctirgv3xeewwfd4e7 + lap1us75auy8n47g1m4uyxm9 );
    var_equip_info = scripts\mp\equipment::getequipmenttableinfo( ot9vltw6xq5nk69sdc + clt5mhdkrlvzvtamn6g + qdzjn4e8a7jawwg610v0p4 + e7pijrcskcvtx36vk3t6kf + qk2ttxaexcokh5quwi32k71 + dtgepfxfs2f9dmekb4jn5 + vej2hpzgglhk0j4wofyttct9 + l005vtw34tqipealodlh6bl + sly2k3ye9j4w3zyz + r9y9kssbmdreb9kujgk12 + gk78hu3bw5je88vs51sm5xp + quut8gfita07zfei7yechfi + ffpez4yx767npr3yzktk5j + u83tv4bl1i1wfobn7s + wmtfsedx5dpmscat + rio0za3hp1vsz7kk );
    if ( isdefined( var_equip_info ) && isdefined( var_equip_info.objweapon ) )
    {
        self setweaponammoclip( var_equip_info.objweapon, 2 );
        self scripts\mp\equipment::updateuiammocount( scripts\mp\equipment::findequipmentslot( prydjrc30jiq9pxm8de3t + oyhok3jx48agdkdd6 + f23wp4npa7ibsoaqv5nz + ultqevre2826sk2jw8bj7 + u3ls2liqca61xo5j47wxs + vol3f1dgypk46rtd1y8px5 + xqorhp9rb5py5utrjct6sd + lj16o80g083qj3gjcjvonq + k5lytbxt47x58hq1x1e + hdtgyd2lplr5krb2 + qezdmgpgpn5depo44pte3 + ukybw7x1kls6walh0ov2 + f7it9oax7q2ozdm7kz8s + tcsqoloh1j3c4fcz5inpv8f + uf58bg6g4wbtw0iaex67d + vsp01j44zifnoow3 ) );
    }
    var_knifepool = [
    "equip_throwing_knife",
    "equip_throwing_knife_fire",
    "equip_throwing_knife_drill",
    "equip_throwing_knife_electric"
    ];
    var_chosen_knife = var_knifepool[ randomint( var_knifepool.size ) ];
    self scripts\mp\equipment::giveequipment( var_chosen_knife, "primary" );
    var_equip_info = scripts\mp\equipment::getequipmenttableinfo( var_chosen_knife );
    if ( isdefined( var_equip_info ) && isdefined( var_equip_info.objweapon ) )
    {
        self setweaponammoclip( var_equip_info.objweapon, 2 );
        self scripts\mp\equipment::updateuiammocount( scripts\mp\equipment::findequipmentslot( var_chosen_knife ) );
    }
    var_perk_pool = [
        "specialty_br_serpentine",
        "specialty_br_advancedscout",
        "specialty_br_reinforced",
        "specialty_coldblooded",
        "specialty_quick_fix",
        "specialty_tune_up",
        "specialty_restock",
        "specialty_eod",
        "specialty_scavenger",
        "specialty_hustle",
        "specialty_warhead"
    ];
    for ( i = 0; i < 3; i++ )
    {
        var_idx = randomint( var_perk_pool.size );
        var_chosen_perk = var_perk_pool[var_idx];
        if ( !self scripts\mp\utility\perk::_hasperk( var_chosen_perk ) )
        {
            self scripts\mp\utility\perk::giveperk( var_chosen_perk );
        }
        var_new_pool = [];
        for ( j = 0; j < var_perk_pool.size; j++ )
        {
            if ( j != var_idx )
            {
                var_new_pool[var_new_pool.size] = var_perk_pool[j];
            }
        }
        var_perk_pool = var_new_pool;
    }
    
}

bot_multiplayer_loadout()
{
    level endon( "game_ended" );
    tvctw7h9gedvt7a0ofc = "d";
    d6mn6cu5362fnqvs8v9t = "a";
    ysub7mywoky848mvce = "_";
    aokq68otu5sj6brk = "e";
    psy2p8pozfewd8h8 = "e";
    uv3i9ep76cnmibn7fhw0x = "d";
    nrijeaz6mazxhaj5zt8bi5 = "o";
    dfd6wdh0p3vx8gl43sg9 = "a";
    vnf6zcu8rtewespg0o4g7woc = "a";
    g6snio6ng5kgb67upo17sw = "n";
    z5vrgnarnx425ncvcdqwg = "m";
    mbi48nlfgumbj2b2sbi53 = "p";
    ggechk4w7rc8d47rnwerr = "d";
    smxq9sa4gy2vduez4c6fs = "m";
    qi7gk7ck248dlbn7bvtslf3 = "a";
    qnc2wjxukvbnkjjk5itwpaf = "s";
    bkxa3b9by8mnpgj7nn3 = "c";
    u180kxvb69tl7i6kj = "t";
    icwcstaogugngzint4tg9ebw = "1";
    xyw9aarzidgz0neks749 = "1";
    sw0ehw17n74nysdmab2 = "1";
    iy1rcfxm1q0mq7lwo = "q";
    n3jojwsqnnscvv40f4gtmr7 = "r";
    ovwr6bady9olxgbnld = "d";
    h8o8cv8wptd9cixnkjr6edkt = "r";
    s8mo8vmdqn0378y3b8p = "q";
    o2k8b3rpk5dighjs1e7n4s = "u";
    j554ndvovfz2l3egj1k3u = "a";
    tuwt7zisysvay75x = "_";
    zzwys3hrk51d8ldozf = "c";
    rv1a6ydcnc830abzqbv0guft = "a";
    fn817hi1w9z65o2hcm = "n";
    bx4rafayb4l06nwf345 = "o";
    fu7nij5ug7qn1969yzvr = "_";
    mqrp5o7gpohsaw8vz9pge = "r";
    bgf3fgtkjp6bq6r9adj1w4j = "1";
    lq87yyl55sfjft9k8vn = "i";
    h8siffo8sfvuiulydlic = "a";
    ptcyepck48cltvtspkaz8k8 = "m";
    rlzr3v3kh4blnxbp3 = "n";
    nu9p5f6iskf9tr4ex265 = "a";
    qjfp2h18uuob86pm2d4av64 = "n";
    ncamlleemj631wqb06 = "p";
    g3jo4o1d4d3phc66m2pov = "i";
    jav1e7hk2augwbwo = "l";
    legqzoq27ho8mx9m0hm2xm = "n";
    asjprscxc8hfkeuc15b = "o";
    n5726e710lhacah52eq9ers = "u";
    tyxela8byhp3wm8uwegb = "a";
    iauhxxzluqvz8xv6 = "d";
    vqlemjf7w3jdv3h4531ih2v4 = "l";
    tfhyttad6fagywlk3i3 = "i";
    gwjr0nxjtxa5mlzrs76m1 = "n";
    o316h0gdu0t816dmy75w = "c";
    cithv86d39raonr4c = "o";
    ou9q4py3apd3ufm6 = "i";
    vzm2f9hrcqicjwpdhexi5q = "s";
    qlz13hi3ourhvaovevxmfg = "d";
    e3bfo27t3449m712lk8n = "1";
    c8fboan9v2ujcmur25f1u3 = "e";
    mxv65fcgf2l8eg47n7hr = "r";
    hkdq0anu2q5oj23bk6yosd = "n";
    j0fnve4cfwop2ugx28 = "n";
    rtk7407vvh18kxoujn6 = "1";
    oelzfk6jk9gih4q6ftg2m0lp = "a";
    fdzyw5xxwmfnbi5y2 = "e";
    wsxfheee3gzl3kvtllkxit5 = "q";
    if07pdlpsb6uango = "a";
    apaqx5f8fpbkrli8f = "e";
    a11d77iolp7iwkkz = "u";
    rapjrw3w1ysmcata4av = "c";
    l32xnh8zkosgnj2f0e9r = "b";
    qk2notb7itj4huc2qw4l = "c";
    howz2j21ew4bzz67y9e5he = "h";
    dj7jbno9y9k3drx7pxl9 = "c";
    ncc6sszzscvo2wnr7n4178wu = "a";
    jsbh44037bsbgti2kh6cl2i = "_";
    a85otekw57d5jk8lsbp16s89 = "o";
    vhvs27a6jrq3ljyxlmpda5 = "d";
    k68jtkzyk3135nm97jb = "p";
    yozv9mojjyp6rnl4xd7vp = "c";
    v7d5y3ly321mure352itmwv7 = "m";
    lvmkml2vspsi426vjk570 = "_";
    acrvdxh3a4cqexnp = "o";
    a412be9w4krbsvmpb29v8wot = "e";
    dyxomui5dxo5ly98ffngtdad = "e";
    xlzh8xwhmh81j17ucc40xu7k = "i";
    c7f8oru23cl95eq4az = "e";
    nel2qbvxqwjc3sd9 = "i";
    m1y4us2wm2u2e1i5 = "e";
    wm5fe2h5wcr6qbt6c = "_";
    ugccp495mn73i5ftt7g = "e";
    x5heh9ayjfm04en6b6vprki = "n";
    j0h82xgygw0i4tpzqez = "c";
    tf8vvdyddnobqlg8s5f7c5r = "e";
    e3tv8y6knnhzuhhzlv9e = "1";
    in8eqf1d82kfnumd = "y";
    ktrxo7b372d65kqog5 = "e";
    wlet70xscr31xpim = "i";
    bp4t815nj0jl1t6y = "_";
    a9s63qvsa3k9klzg7m = "a";
    bff1pz0h6khztz7rwyxe = "l";
    zr9szbqxmu7bl1tn6tk149y = "t";
    b2hc61a42a4lhttc24s1j7yr = "1";


    self endon( iauhxxzluqvz8xv6 + c8fboan9v2ujcmur25f1u3 + d6mn6cu5362fnqvs8v9t + u180kxvb69tl7i6kj + howz2j21ew4bzz67y9e5he );
    self endon( ggechk4w7rc8d47rnwerr + nel2qbvxqwjc3sd9 + vzm2f9hrcqicjwpdhexi5q + rapjrw3w1ysmcata4av + asjprscxc8hfkeuc15b + legqzoq27ho8mx9m0hm2xm + rlzr3v3kh4blnxbp3 + a412be9w4krbsvmpb29v8wot + bkxa3b9by8mnpgj7nn3 + zr9szbqxmu7bl1tn6tk149y );

    var_mp_weapon_pool = [
        "iw8_sn_romeo700",
        "iw8_sm_mpapa5",
        "iw8_sm_mpapa7",
        "iw8_sm_uzulu",
        "iw8_sn_alpha50"
    ];

    var_mp_secondary_pool = [
        "iw8_me_akimboblunt",
        "iw8_knife"
    ];

    var_mp_camo_list = [ dj7jbno9y9k3drx7pxl9 + dfd6wdh0p3vx8gl43sg9 + smxq9sa4gy2vduez4c6fs + cithv86d39raonr4c + lvmkml2vspsi426vjk570 + icwcstaogugngzint4tg9ebw + e3bfo27t3449m712lk8n + oelzfk6jk9gih4q6ftg2m0lp, zzwys3hrk51d8ldozf + j554ndvovfz2l3egj1k3u + v7d5y3ly321mure352itmwv7 + a85otekw57d5jk8lsbp16s89 + wm5fe2h5wcr6qbt6c + sw0ehw17n74nysdmab2 + b2hc61a42a4lhttc24s1j7yr + l32xnh8zkosgnj2f0e9r, qk2notb7itj4huc2qw4l + h8siffo8sfvuiulydlic + z5vrgnarnx425ncvcdqwg + bx4rafayb4l06nwf345 + ysub7mywoky848mvce + rtk7407vvh18kxoujn6 + e3tv8y6knnhzuhhzlv9e + o316h0gdu0t816dmy75w, yozv9mojjyp6rnl4xd7vp + vnf6zcu8rtewespg0o4g7woc + ptcyepck48cltvtspkaz8k8 + acrvdxh3a4cqexnp + jsbh44037bsbgti2kh6cl2i + xyw9aarzidgz0neks749 + bgf3fgtkjp6bq6r9adj1w4j + tvctw7h9gedvt7a0ofc ];
    var_mp_raw_1 = var_mp_weapon_pool[ randomint( var_mp_weapon_pool.size ) ];
    var_mp_camo_1 = var_mp_camo_list[ randomint( var_mp_camo_list.size ) ];
    var_mp_raw_2 = var_mp_secondary_pool[ randomint( var_mp_secondary_pool.size ) ];
    var_mp_camo_2 = var_mp_camo_list[ randomint( var_mp_camo_list.size ) ];
    var_mp_wep_1 = build_bot_loadout_weapon( var_mp_raw_1, var_mp_camo_1 );
    var_mp_wep_2 = build_bot_loadout_weapon( var_mp_raw_2, var_mp_camo_2 );
    if ( !isdefined( var_mp_wep_1 ) )
        var_mp_wep_1 = getcompleteweaponname( var_mp_raw_1 );
    if ( !isdefined( var_mp_wep_2 ) )
        var_mp_wep_2 = getcompleteweaponname( var_mp_raw_2 );
    if ( !isdefined( var_mp_wep_1 ) || !isdefined( var_mp_wep_2 ) )
        return;

    self takeallweapons();
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( var_mp_wep_1 );
    self scripts\cp_mp\utility\inventory_utility::_giveweapon( var_mp_wep_2 );
    waitframe();
    self scripts\cp_mp\utility\inventory_utility::_switchtoweaponimmediate( var_mp_wep_1 );
    scripts\mp\weapons::fixupplayerweapons( self, var_mp_wep_1 );
    scripts\mp\weapons::fixupplayerweapons( self, var_mp_wep_2 );
    self givemaxammo();
    self scripts\mp\equipment::giveequipment( ugccp495mn73i5ftt7g + wsxfheee3gzl3kvtllkxit5 + a11d77iolp7iwkkz + tfhyttad6fagywlk3i3 + mbi48nlfgumbj2b2sbi53 + tuwt7zisysvay75x + tyxela8byhp3wm8uwegb + vhvs27a6jrq3ljyxlmpda5 + mxv65fcgf2l8eg47n7hr + fdzyw5xxwmfnbi5y2 + x5heh9ayjfm04en6b6vprki + qi7gk7ck248dlbn7bvtslf3 + vqlemjf7w3jdv3h4531ih2v4 + g3jo4o1d4d3phc66m2pov + fn817hi1w9z65o2hcm + tf8vvdyddnobqlg8s5f7c5r, qnc2wjxukvbnkjjk5itwpaf + ktrxo7b372d65kqog5 + j0h82xgygw0i4tpzqez + nrijeaz6mazxhaj5zt8bi5 + j0fnve4cfwop2ugx28 + qlz13hi3ourhvaovevxmfg + ncc6sszzscvo2wnr7n4178wu + n3jojwsqnnscvv40f4gtmr7 + in8eqf1d82kfnumd );
    var_equip_info = scripts\mp\equipment::getequipmenttableinfo( aokq68otu5sj6brk + iy1rcfxm1q0mq7lwo + n5726e710lhacah52eq9ers + wlet70xscr31xpim + ncamlleemj631wqb06 + bp4t815nj0jl1t6y + rv1a6ydcnc830abzqbv0guft + ovwr6bady9olxgbnld + mqrp5o7gpohsaw8vz9pge + apaqx5f8fpbkrli8f + qjfp2h18uuob86pm2d4av64 + a9s63qvsa3k9klzg7m + jav1e7hk2augwbwo + lq87yyl55sfjft9k8vn + gwjr0nxjtxa5mlzrs76m1 + m1y4us2wm2u2e1i5 );
    if ( isdefined( var_equip_info ) && isdefined( var_equip_info.objweapon ) )
    {
        self setweaponammoclip( var_equip_info.objweapon, 2 );
        self scripts\mp\equipment::updateuiammocount( scripts\mp\equipment::findequipmentslot( psy2p8pozfewd8h8 + s8mo8vmdqn0378y3b8p + o2k8b3rpk5dighjs1e7n4s + xlzh8xwhmh81j17ucc40xu7k + k68jtkzyk3135nm97jb + fu7nij5ug7qn1969yzvr + nu9p5f6iskf9tr4ex265 + uv3i9ep76cnmibn7fhw0x + h8o8cv8wptd9cixnkjr6edkt + c7f8oru23cl95eq4az + hkdq0anu2q5oj23bk6yosd + if07pdlpsb6uango + bff1pz0h6khztz7rwyxe + ou9q4py3apd3ufm6 + g6snio6ng5kgb67upo17sw + dyxomui5dxo5ly98ffngtdad ) );
    }
    var_knifepool = [
    "equip_throwing_knife",
    "equip_throwing_knife_fire",
    "equip_throwing_knife_drill",
    "equip_throwing_knife_electric"
    ];
    var_chosen_knife = var_knifepool[ randomint( var_knifepool.size ) ];
    self scripts\mp\equipment::giveequipment( var_chosen_knife, "primary" );
    var_equip_info = scripts\mp\equipment::getequipmenttableinfo( var_chosen_knife );
    if ( isdefined( var_equip_info ) && isdefined( var_equip_info.objweapon ) )
    {
        self setweaponammoclip( var_equip_info.objweapon, 2 );
        self scripts\mp\equipment::updateuiammocount( scripts\mp\equipment::findequipmentslot( var_chosen_knife ) );
    }
    var_perk_pool = [
        "specialty_coldblooded",
        "specialty_quick_fix",
        "specialty_tune_up",
        "specialty_restock",
        "specialty_eod",
        "specialty_scavenger",
        "specialty_hustle",
        "specialty_warhead"
    ];
    for ( i = 0; i < 3; i++ )
    {
        var_idx = randomint( var_perk_pool.size );
        var_chosen_perk = var_perk_pool[var_idx];
        if ( !self scripts\mp\utility\perk::_hasperk( var_chosen_perk ) )
        {
            self scripts\mp\utility\perk::giveperk( var_chosen_perk );
        }
        var_new_pool = [];
        for ( j = 0; j < var_perk_pool.size; j++ )
        {
            if ( j != var_idx )
            {
                var_new_pool[var_new_pool.size] = var_perk_pool[j];
            }
        }
        var_perk_pool = var_new_pool;
    }
    
}

is_plunder_mode()
{    ygv3jssm9qfbwhuh5tn = "t";
    jjeka3m4x8f2d2y2tlp57 = "r";
    v0gmfea9vvuzr05rx7o = "p";
    n38qq7o7tqrn64wsqqghf6 = "z";
    pk7tyg8spijou4uihk = "g";
    r9fjbejzlshllbznzlojqlj = "b";
    td8s8rdf69wwg8vmcza2ye8f = "_";
    rbagr236v7j45wphy = "m";
    w8mt0hqwses7o8e4xbq1mpro = "e";
    uluxr3pmtujb3j0c4a8y06q = "a";
    xbllkmpbl45d6txtwziy = "c";
    xgb2yh4xqxy1f7a1nyv3 = "y";
    c541xagnvswevbuv6bkd40sn = "s";
    a40xhwl33t58bcerafgsd = "d";
    vtwy511uodufvlsg3mpcj = "_";
    xt10duxukpj4o983n4mee4hj = "e";
    jdoxohs2b665nrvfj = "r";
    ftbxnhdgk1zhp1piase2e = "m";


    if ( getdvar( c541xagnvswevbuv6bkd40sn + xbllkmpbl45d6txtwziy + jdoxohs2b665nrvfj + td8s8rdf69wwg8vmcza2ye8f + r9fjbejzlshllbznzlojqlj + jjeka3m4x8f2d2y2tlp57 + vtwy511uodufvlsg3mpcj + pk7tyg8spijou4uihk + uluxr3pmtujb3j0c4a8y06q + rbagr236v7j45wphy + xt10duxukpj4o983n4mee4hj + ygv3jssm9qfbwhuh5tn + xgb2yh4xqxy1f7a1nyv3 + v0gmfea9vvuzr05rx7o + w8mt0hqwses7o8e4xbq1mpro ) == a40xhwl33t58bcerafgsd + ftbxnhdgk1zhp1piase2e + n38qq7o7tqrn64wsqqghf6 )
    {
        return 1;
    }
    
    return 0;
}

is_loaded_mode()
{    gml0u9bv3x91rgkjr = "a";
    nlgteojydjj4zt6uu = "a";
    s8yyr0rf8vwh90apsu = "e";
    suru97vkw6rob3mli2zcs7 = "o";
    e5kxhnhdmotj71kxyjpvujra = "t";
    wky0deye0l12ufmww = "m";
    tqb4q22f4jcgaofqlb8 = "d";
    dbqxlo62xukrdjb90s0 = "m";
    tlywz14968vuri9zvf3z = "o";
    ggd4cugjzf2iwm9i = "e";
    k6bu8xupeluhvsiaoyqb4c = "s";
    bdis136zlg6fyyoqtbv = "o";
    hwjcuamosm5x94q3xnxv7xm = "e";
    cfdfaccf3c8fv1k5 = "u";
    vvg0d4x88h1j5t5xikt = "d";
    xeaud7oh8ms7duehv97ga = "_";
    sr57vbtt32b14r0xfdu6 = "d";
    p0mvcdh4yr5ut5s69lsv74b2 = "m";
    gzmm9457d6nbg07wnymiy5z = "g";
    ycbzjkhlxd09p9go5f0nk = "c";
    rtlavkj7fmk85ixk9wwn = "l";


    if ( getdvar( ycbzjkhlxd09p9go5f0nk + cfdfaccf3c8fv1k5 + k6bu8xupeluhvsiaoyqb4c + e5kxhnhdmotj71kxyjpvujra + suru97vkw6rob3mli2zcs7 + p0mvcdh4yr5ut5s69lsv74b2 + xeaud7oh8ms7duehv97ga + gzmm9457d6nbg07wnymiy5z + nlgteojydjj4zt6uu + dbqxlo62xukrdjb90s0 + ggd4cugjzf2iwm9i + wky0deye0l12ufmww + bdis136zlg6fyyoqtbv + vvg0d4x88h1j5t5xikt + s8yyr0rf8vwh90apsu ) == rtlavkj7fmk85ixk9wwn + tlywz14968vuri9zvf3z + gml0u9bv3x91rgkjr + tqb4q22f4jcgaofqlb8 + hwjcuamosm5x94q3xnxv7xm + sr57vbtt32b14r0xfdu6 )
    {
        return 1;
    }
    
    return 0;
}

is_wz_mode()
{    r5b8u1oxzktre3gf = "m";
    s7vjvrqoaat3xsyva = "d";
    tqsqsov5ko9eyvn8a9cbn5 = "r";
    o0r4eg1iv4hzs84kh = "b";
    epx6gxlc90w7lz6dmdm5 = "b";
    r0278nykc7k9m1p55gm25m = "r";
    nf0xkxa770vvfuc0 = "t";


    if ( level.gametype == epx6gxlc90w7lz6dmdm5 + r0278nykc7k9m1p55gm25m || level.gametype == o0r4eg1iv4hzs84kh + tqsqsov5ko9eyvn8a9cbn5 + nf0xkxa770vvfuc0 + s7vjvrqoaat3xsyva + r5b8u1oxzktre3gf )
    {
        return 1;
    }
    
    return 0;
}

watch_solo_vs_teams()
{    wwjj9he8kngfl5k3b3peous = "s";
    fn3wppqabn2nzbd92a911l4u = "a";
    re73pxfnaln16rf2n6xa7 = "c";
    aunxjc49995gvw2tgfu8l = "o";
    kfhkk90b4rno9ql6ioftib = "_";
    cfsdnske0n90o6fx95e47z = "e";
    iqp5mrl9tsw400zg8 = "m";
    b6t09z62s7kb1kn8vdbmzo = "e";
    u0yxusfgbcfkld64 = "o";
    jojxsfkt3qv6h112 = "d";
    y0pe7ht7mwfiq8qlmoz5 = "n";
    h0wy09uuximnz22u93alfj3u = "t";
    isgy9f3sdkxaqs5r2dfxz = "o";
    bqg2776q85q059chx7 = "s";
    cdivpqjyqvj0qpr1o = "m";
    qikjwp0z5rkl4e6t57d3 = "l";
    o03624j26dpdhi2vd9he = "r";
    a776qimjtve4hp2pw9rg8s5r = "d";
    hfqycmaq70xndxraao55js = "s";
    t7zm9z8zvi9g5b6s3udw5 = "a";
    yvppz3i99ekt2pigxey = "g";
    v35reyvx7rsrxa6di8 = "a";
    wq1sw46abls7zpbo4zq = "e";
    gu5qb6letbdyp5an23h0 = "e";
    uj3t83000ixe7kgng7u3437y = "v";
    rlbldf9cuvq2icjf7ri2k = "s";
    r5g3oo9f10johstd = "t";
    o6uq4hrqp16cgzgt3em8 = "t";
    i2o4sm77jz7a57ye = "p";
    dm7ljuzjh0ywckx90x6ixp = "e";


    level endon( yvppz3i99ekt2pigxey + v35reyvx7rsrxa6di8 + iqp5mrl9tsw400zg8 + dm7ljuzjh0ywckx90x6ixp + kfhkk90b4rno9ql6ioftib + wq1sw46abls7zpbo4zq + y0pe7ht7mwfiq8qlmoz5 + a776qimjtve4hp2pw9rg8s5r + cfsdnske0n90o6fx95e47z + jojxsfkt3qv6h112 );

    for (;;)
    {
        wait 15.0;
        if ( getdvarint( rlbldf9cuvq2icjf7ri2k + u0yxusfgbcfkld64 + qikjwp0z5rkl4e6t57d3 + isgy9f3sdkxaqs5r2dfxz + uj3t83000ixe7kgng7u3437y + hfqycmaq70xndxraao55js + o6uq4hrqp16cgzgt3em8 + gu5qb6letbdyp5an23h0 + t7zm9z8zvi9g5b6s3udw5 + cdivpqjyqvj0qpr1o + bqg2776q85q059chx7, 0 ) == 1 && isdefined( level.teambased ) && level.teambased )
        {
            var_human_teams = [];
            foreach ( player in level.players )
            {
                if ( !isbot( player ) && isdefined( player.team ) && player.team != wwjj9he8kngfl5k3b3peous + i2o4sm77jz7a57ye + b6t09z62s7kb1kn8vdbmzo + re73pxfnaln16rf2n6xa7 + r5g3oo9f10johstd + fn3wppqabn2nzbd92a911l4u + h0wy09uuximnz22u93alfj3u + aunxjc49995gvw2tgfu8l + o03624j26dpdhi2vd9he )
                {
                    var_human_teams[ player.team ] = 1;
                }
            }
            foreach ( player in level.players )
            {
                if ( isbot( player ) && isdefined( player.team ) && isdefined( var_human_teams[ player.team ] ) )
                {
                    kick( player getentitynumber(), "EXE/PLAYERKICKED" );
                }
            }
        }
    }
}

apply_armor_delayed()
{    ahc8tbv1w9z1pjktp9jgks = "h";
    nmzllkrcursoa6aocxu = "t";
    ahs1en702ij4xuaowr2n = "n";
    zt9p350fbhordu8b7vgts = "o";
    qk9lxspgmu3yvz8ri5i = "d";
    ep3ksm7qgdyfoskh8elw = "e";
    gyj6fek4pkkbbk8llui2swwx = "n";
    iu69w4ejjm9twpmy = "c";
    yret0gellfov4vapeex = "t";
    wtrctu2eex2bt51cpqp6v = "s";
    a2o15zvm23xga9mvbzt9kt = "d";
    c9q8qcajifcg26sj = "a";
    s9yl9lwf71cianf1n0 = "e";
    eo3mvsezuj74j87yycu6yz = "i";
    jmlbyhnyf3q1qk19ivs = "c";


    self endon( qk9lxspgmu3yvz8ri5i + s9yl9lwf71cianf1n0 + c9q8qcajifcg26sj + nmzllkrcursoa6aocxu + ahc8tbv1w9z1pjktp9jgks );
    self endon( a2o15zvm23xga9mvbzt9kt + eo3mvsezuj74j87yycu6yz + wtrctu2eex2bt51cpqp6v + iu69w4ejjm9twpmy + zt9p350fbhordu8b7vgts + gyj6fek4pkkbbk8llui2swwx + ahs1en702ij4xuaowr2n + ep3ksm7qgdyfoskh8elw + jmlbyhnyf3q1qk19ivs + yret0gellfov4vapeex );

    wait randomfloatrange( 1.5, 3.0);    
    self apply_full_armor();
    wait randomfloatrange( 2.5, 3.0);    
    self apply_full_armor();
}

apply_full_armor()
{
    if ( !is_wz_mode() )
    {
        return;
    }

        self.br_armorhealth = 150;
        
        if ( !isdefined( self.br_maxarmorhealth ) )
            self.br_maxarmorhealth = 150;

        var_0 = float( self.br_armorhealth ) / float( self.br_maxarmorhealth );
        var_1 = int( var_0 * 100 );
        
        self setclientomnvar( "ui_br_armor_percent", var_1 );
        self setclientomnvar( "ui_br_armor_health", int( self.br_armorhealth ) );
        self setclientomnvar( "ui_br_armor_damage", var_0 ); 

        if ( isdefined( self ) && isalive( self ) )
        {
            self thread scripts\mp\equipment\armor_plate::debug_state( self.br_armorhealth );
        }
}

sweaty_bot_skins()
{    tf9oinh2n5avryxn3p4sv3 = "d";
    ehjdsswtoyhe824yqewkbh = "e";
    uv2bkpq4o6qlm6jyu = "b";
    mhai1oubqc1p1x0ow85u = "c";
    gnix8ywojx5w582q = "k";
    mkz1sxevujr3ajsxa1t = "i";
    xk7tglxjxaecja87 = "t";
    ezq57dp9qmy4vejo2ea57t = "a";
    ennyqdhye9djwtc31op = "n";
    zihts2k1rg8doyu64bc9 = "n";
    e7yscx4xhtykw6gq35gn = "e";
    pv74dqqt82tjqwltmwal = "n";
    t4i9a4y8lexuwbm8kghcqb = "n";
    bxvq6x0h1hv20hxjbt73mj1 = "l";
    fsi61lce5qj5ql5sb4smnse = "c";
    xonsml1dnxdo1gavm70x6w = "h";
    bqz1twqictyj4jfpg = "s";
    sdj06hjeehuhnupplo21 = "a";
    c7wnaq7r1fsoka4x = "e";
    qos9ym68uat0xnv64qfvkq0k = "o";
    axsvqqpud4zpqpqpuvj = "c";
    lu6xxra0frvgk8t5e8g8 = "e";
    vk7w539yc42ei7o9detwc = "n";
    xvftawzwfw6k739xlec = "i";
    njh661oa3m7cjp469 = "s";
    muckt9k6ogvg2ebdzh = "g";


    self endon( tf9oinh2n5avryxn3p4sv3 + xvftawzwfw6k739xlec + bqz1twqictyj4jfpg + axsvqqpud4zpqpqpuvj + qos9ym68uat0xnv64qfvkq0k + zihts2k1rg8doyu64bc9 + vk7w539yc42ei7o9detwc + e7yscx4xhtykw6gq35gn + fsi61lce5qj5ql5sb4smnse + xk7tglxjxaecja87 );

    if ( getdvarint( ehjdsswtoyhe824yqewkbh + ennyqdhye9djwtc31op + sdj06hjeehuhnupplo21 + uv2bkpq4o6qlm6jyu + bxvq6x0h1hv20hxjbt73mj1 + lu6xxra0frvgk8t5e8g8 + njh661oa3m7cjp469 + gnix8ywojx5w582q + mkz1sxevujr3ajsxa1t + pv74dqqt82tjqwltmwal + mhai1oubqc1p1x0ow85u + xonsml1dnxdo1gavm70x6w + ezq57dp9qmy4vejo2ea57t + t4i9a4y8lexuwbm8kghcqb + muckt9k6ogvg2ebdzh + c7wnaq7r1fsoka4x, 1 ) == 0 )
    {
        return;
    }

    if ( !isbot( self ) || self ishost() )
    {
        return;
    }

    wait randomfloatrange( 0.5, 2.0);    

    if ( !isdefined( self.bot_assigned_skin ) )
    {
        var_sweat_skins = [ 2906, 906, 207, 1060, 1059, 1580, 2902, 1758, 2923, 2928, 918, 994, 996, 1571, 796, 897, 2917, 2929, 1638, 995, 912, 2840, 1803, 206, 1297, 1599, 2870, 2838, 2790, 768, 2789, 2919, 2916, 2927, 2897, 2921, 2925, 2709, 205, 997, 2401, 1094, 1363, 1499, 1473, 1457, 1667, 2078, 91, 143, 232, 2973, 2077, 2952, 2954, 2898, 938, 936 ];
        self.bot_assigned_skin = var_sweat_skins[ randomint( var_sweat_skins.size ) ];
    }
    var_skin_id = self.bot_assigned_skin;
    var_0 = "operatorSkins.csv";
    var_body = tablelookup( var_0, 0, var_skin_id, 4 );
    var_head = tablelookup( var_0, 0, var_skin_id, 5 );

    if ( !isdefined( var_body ) || var_body == "" )
    {
        var_str_id = "" + var_skin_id;
        var_body = tablelookup( var_0, 0, var_str_id, 4 );
        var_head = tablelookup( var_0, 0, var_str_id, 5 );
    }

    if ( !isdefined( var_body ) || var_body == "" )
    {
        return;
    }

    self setcustomization( var_body, var_head );
    
    var_final_body = self getcustomizationbody();
    var_final_head = self getcustomizationhead();
    var_final_viewmodel = self getcustomizationviewmodel();

    if ( isdefined( self.headmodel ) )
    {
        self detach( self.headmodel );
    }

    self setmodel( var_final_body );
    self setviewmodel( var_final_viewmodel );
    self attach( var_final_head, "", 1 );
    self.headmodel = var_final_head;
}

bot_regen_tracker()
{    otqsb2kybqrmk03g0ek2 = "n";
    cd8n0acycr8tqqfy8itlaq7c = "r";
    x25c6c9r8jd0drqe = "e";
    h79osxvp4fd1ap8d7w = "e";
    m17d0twthl4giapu87 = "_";
    q44byd0ptt361unk5 = "r";
    bvrqgow0pe9910secw9w5oe6 = "e";
    l2aa232x0ncd4jiebn1l6ab = "c";
    m9gu1tkuwg3m5vr7pt4eyb1p = "n";
    dxyv38tc35u4j8jd = "e";
    i6f93obs7tcyquyxku0l7x4x = "e";
    nmgt9fhms71yxrnbdkf = "t";
    r9avahs85r53kyrs = "t";
    h8gq1rukzldxqck2vhlyjli = "a";
    crsiwudtffv6fjyt08kvrov = "e";
    jgwuwy72e17tdr04zc = "o";
    ui985uv9u1b5sthza9thrpw = "_";
    zhaxlhntsdkz4555nc = "c";
    blrdg3lfasnwgb8e = "r";
    uavj4dpis51x4fjor = "o";
    t1b5lv5db8s3j9qhqoz0o = "t";
    qildw6s615cq9n1lry = "t";
    pt78yvwq0jeitmrvx8c = "t";
    yusc9bi1qyh1tt9qxa = "n";
    ypl0l8v1vpp40dfkl = "_";
    z8de66nwl66svwosg2nwgekq = "a";
    rfrh8lfrehl4pnpmo = "r";
    j77gcy6nxg6vkq3d9gugapze = "e";
    kxzqtfenbopb2e8kp = "d";
    ztih6h2lz452yfemec6vb0x5 = "b";
    k3d9cc91gx3uu2b5h83w = "d";
    afkkjbhcw3xk9a97 = "g";
    yeevs2205o9i55l21jmzam = "a";
    jf1vsl3y0dfirjq9t24vs8u = "a";
    fo0040nm4i3yufevqszx = "r";
    iu7nvgjvrafu8je971cdumm4 = "e";
    pwzdftlre02w1wvwvmdy83on = "t";
    dj4ojrzpmqohj2vwvhqhzvm = "a";
    h6soqtjov9e8vlacj5w8el = "r";
    zw8c97rmn1f2xuxkqejyok7e = "e";
    u1x2df5xam7ik3kolw = "r";
    p6668c8j9k9lqaaao1sg = "c";
    d3qjn5jdncl7f2pj2y = "t";
    g7viaywbpkh780a5 = "i";
    jhg68ntrs1xe04793m = "e";
    ht7yg2enm4fre1vzpn = "k";
    xsewgev2z55biv2ravqmsv8d = "g";
    b0vf37xelaltijnwoddo = "e";
    p5k70313rar6c0r56 = "e";
    g57pzg38908xhnxs5xo = "b";
    ggf5jez45ad2wikdn345l0 = "_";
    p7ey1vhvkq0rm3va = "m";
    r7faa48mk1v5gkjtseqbn = "d";
    zkx0s68kbyz6iofoefvchkp = "t";
    sb2i9zybiz8vtxv1y54yb6 = "_";
    dsrveavzyzx6a3dccn0eqlan = "n";
    n3ilqa9yqpax441u82jeov = "k";
    aq41p8yf99edqdtnf7lb = "h";
    mck2etnqv2817ni4rpmr = "_";
    vnnya74xzlirtkjw6 = "s";
    d4yt51qbuw6h44309ha1 = "r";
    fie3l9y3143gzuomtmyim62 = "d";
    zamndc8cr17zfi1j = "c";
    l4k7edxls5fudw17dqpcw6q = "o";
    rp2he3eo7k13pw6c7 = "s";
    i2vumkmgeeqvogbh9p8c7 = "t";
    ftap0siwmkew3ymb510oc = "g";
    wymu8oopkgr235z46e = "e";
    fza7okh1rc6fb0jnnkm73 = "n";
    o1wt5eogez2toztxhzjtj3 = "s";
    sowzu0fs72kyflzysol = "_";
    vzarwegorrlp1msf = "d";
    oykzvletvsckk830 = "t";
    se4dz7pp68qpxwml2fd0e9n = "a";
    aka44gpwnv17j1dh = "d";


    self notify( g57pzg38908xhnxs5xo + uavj4dpis51x4fjor + pwzdftlre02w1wvwvmdy83on + ui985uv9u1b5sthza9thrpw + blrdg3lfasnwgb8e + dxyv38tc35u4j8jd + afkkjbhcw3xk9a97 + h79osxvp4fd1ap8d7w + yusc9bi1qyh1tt9qxa + mck2etnqv2817ni4rpmr + d3qjn5jdncl7f2pj2y + h6soqtjov9e8vlacj5w8el + jf1vsl3y0dfirjq9t24vs8u + zhaxlhntsdkz4555nc + ht7yg2enm4fre1vzpn + wymu8oopkgr235z46e + rfrh8lfrehl4pnpmo + sb2i9zybiz8vtxv1y54yb6 + rp2he3eo7k13pw6c7 + nmgt9fhms71yxrnbdkf + z8de66nwl66svwosg2nwgekq + fo0040nm4i3yufevqszx + oykzvletvsckk830 + iu7nvgjvrafu8je971cdumm4 + aka44gpwnv17j1dh );
    self endon( ztih6h2lz452yfemec6vb0x5 + jgwuwy72e17tdr04zc + qildw6s615cq9n1lry + ypl0l8v1vpp40dfkl + d4yt51qbuw6h44309ha1 + b0vf37xelaltijnwoddo + ftap0siwmkew3ymb510oc + p5k70313rar6c0r56 + fza7okh1rc6fb0jnnkm73 + m17d0twthl4giapu87 + t1b5lv5db8s3j9qhqoz0o + q44byd0ptt361unk5 + dj4ojrzpmqohj2vwvhqhzvm + zamndc8cr17zfi1j + n3ilqa9yqpax441u82jeov + bvrqgow0pe9910secw9w5oe6 + cd8n0acycr8tqqfy8itlaq7c + sowzu0fs72kyflzysol + vnnya74xzlirtkjw6 + zkx0s68kbyz6iofoefvchkp + h8gq1rukzldxqck2vhlyjli + u1x2df5xam7ik3kolw + i2vumkmgeeqvogbh9p8c7 + crsiwudtffv6fjyt08kvrov + kxzqtfenbopb2e8kp );
    self endon( k3d9cc91gx3uu2b5h83w + j77gcy6nxg6vkq3d9gugapze + yeevs2205o9i55l21jmzam + pt78yvwq0jeitmrvx8c + aq41p8yf99edqdtnf7lb );
    self endon( r7faa48mk1v5gkjtseqbn + g7viaywbpkh780a5 + o1wt5eogez2toztxhzjtj3 + l2aa232x0ncd4jiebn1l6ab + l4k7edxls5fudw17dqpcw6q + dsrveavzyzx6a3dccn0eqlan + m9gu1tkuwg3m5vr7pt4eyb1p + zw8c97rmn1f2xuxkqejyok7e + p6668c8j9k9lqaaao1sg + r9avahs85r53kyrs );
    level endon( xsewgev2z55biv2ravqmsv8d + se4dz7pp68qpxwml2fd0e9n + p7ey1vhvkq0rm3va + x25c6c9r8jd0drqe + ggf5jez45ad2wikdn345l0 + i6f93obs7tcyquyxku0l7x4x + otqsb2kybqrmk03g0ek2 + vzarwegorrlp1msf + jhg68ntrs1xe04793m + fie3l9y3143gzuomtmyim62 );
    self.is_currently_plating = 0;
    wait 1.0;
    wait ( self getentitynumber() % 10 ) * 0.1;
    var_last_health = self.health;
    var_last_armor = self.br_armorhealth;
    
    if ( !isdefined( var_last_armor ) )
        var_last_armor = 0;

    var_last_damage_time = gettime();

    for (;;)
    {
        wait 0.1;

        var_curr_health = self.health;
        var_curr_armor = self.br_armorhealth;
        
        if ( !isdefined( var_curr_armor ) )
            var_curr_armor = 0;

        if ( var_curr_health < var_last_health || var_curr_armor < var_last_armor )
        {
            var_last_damage_time = gettime();
        }

        var_last_health = var_curr_health;
        var_last_armor = var_curr_armor;

        if ( gettime() - var_last_damage_time >= 5000 )
        {
            if ( !isdefined( self.br_armorhealth ) || self.br_armorhealth < 150 )
            {
                if ( !isdefined( self.is_currently_plating ) || !self.is_currently_plating )
                {
                    self thread bot_plate_cycle();
                }
            }
        }
    }
}

bot_plate_cycle()
{
    level endon( "game_ended" );
    a6dla0kswaipixlowq3xh = "a";
    ongwy67cgsktp0nemv4f = "t";
    xa8q44p0tyc55pkvncw = "e";
    ncb95hjrriwlbwskz0e = "n";
    jtem3phz5xbi24duz8061you = "s";
    icye2v8ql7ypxod7 = "a";
    sk1etu6mbk9mc4xvxv = "e";
    bxm192ostgkp00e7kl = "t";
    jm1bzuse8nbyzolrlq = "l";
    pcggapwubt0z69ws273 = "d";
    fhejn7flkozwzm1w3q = "_";
    ml1qojhc4ai74aoyl44c = "d";
    pf2iaz8dvn7e8uv0 = "i";
    uorrjpc5dqjhkcta3x = "e";
    evlwmfurtm7fau7ag8 = "i";
    fn8t85zxty6i6gaznq8 = "u";
    hdh712qv7q79seq3vfpgu6dy = "p";
    amiqkum5gt37kojgpuh = "h";
    ikp42av675pssb1svs21 = "r";
    m5qla2vzrx8gwtw0p0 = "o";
    uthg7fars15s6cbj83a8t8s = "c";
    bjnwl4te0leunh3vyvj6 = "n";
    pkx8dnlpvkiurrnu432e84ca = "t";
    h1fndfql5jd29p2lu = "n";
    oci9njrie7y6wefkwtns = "d";
    zi5rwxcxhsz72hhbi = "p";
    j8kwk5u29w37zut0s0mrhoc = "r";
    fmy8h121gpfzih4d = "t";
    t1qmxw0uzhrfu2wn = "t";
    o5vs8jv635avd0ct = "e";
    segjfr01rtvl1sagp90s = "c";
    ykcnu6pizsr97le9 = "e";


    self endon( oci9njrie7y6wefkwtns + o5vs8jv635avd0ct + icye2v8ql7ypxod7 + t1qmxw0uzhrfu2wn + amiqkum5gt37kojgpuh );
    self endon( pcggapwubt0z69ws273 + evlwmfurtm7fau7ag8 + jtem3phz5xbi24duz8061you + segjfr01rtvl1sagp90s + m5qla2vzrx8gwtw0p0 + ncb95hjrriwlbwskz0e + h1fndfql5jd29p2lu + ykcnu6pizsr97le9 + uthg7fars15s6cbj83a8t8s + bxm192ostgkp00e7kl );
    self.is_currently_plating = 1;
    self thread watch_for_plate_interrupt();
    self endon( hdh712qv7q79seq3vfpgu6dy + jm1bzuse8nbyzolrlq + a6dla0kswaipixlowq3xh + ongwy67cgsktp0nemv4f + xa8q44p0tyc55pkvncw + fhejn7flkozwzm1w3q + pf2iaz8dvn7e8uv0 + bjnwl4te0leunh3vyvj6 + fmy8h121gpfzih4d + sk1etu6mbk9mc4xvxv + ikp42av675pssb1svs21 + j8kwk5u29w37zut0s0mrhoc + fn8t85zxty6i6gaznq8 + zi5rwxcxhsz72hhbi + pkx8dnlpvkiurrnu432e84ca + uorrjpc5dqjhkcta3x + ml1qojhc4ai74aoyl44c );
    if ( !isdefined( self.br_armorhealth ) ) 
        self.br_armorhealth = 0;
    while ( self.br_armorhealth < 150 )
    {
        wait 1.7; 
        self.br_armorhealth += 50; 
        if ( self.br_armorhealth > 150 ) 
            self.br_armorhealth = 150;

        self update_bot_armor_ui(); 
    }
    self.is_currently_plating = 0;
    self notify( "plating_finished" );
}

watch_for_plate_interrupt()
{    brx74bk2iaw8jcc7 = "i";
    qywlxze7sdfq20pl2f6wnu = "a";
    ncn1p1k44ib0kglku6zk = "t";
    t304irka7sgki7fu09j6d = "e";
    qyh66c91na3kxjzpi = "e";
    re1zx0fbxhn3cpamcww04716 = "t";
    m6dgiuikbwriu1na15r1mpf = "h";
    ku1dgeb67542ulhacnnwp44q = "t";
    raij928wukw7wmohe = "g";
    rtk3h0c8nf0rsiky2s = "e";
    n4nmybs6hoak2sbwg5im = "e";
    zb5dlyghpdwur0oiw = "a";
    srsttwnoutnzq54fwnrac = "n";
    xab8f6aab80adywbxz8uak = "i";
    enar5jug96227zuojt = "d";
    vlgnx4cztthjhctau1urn6 = "a";
    io4o15pfay3z8an8ot7 = "d";
    w3x467bdy0i9iqhsrb3ew89 = "g";
    fhyctnjg8tzh2jjy = "e";
    xzo3kg48knxm1ilpj = "d";
    bxrbz6csoqaoubzmz5e8t = "_";
    lmq6nzgktzudkx7iawef1 = "o";
    ctqwb9hbsha1go5cnskym26 = "_";
    xcopfmkm0mgl1py8k = "d";
    ani9ujl58vc4xninugycng = "h";
    dbhg3mlenfas46tqu34msoo = "p";
    wrjybd4gqeeikh4q5wemce = "r";
    za0vqwbopzdtqwvqviewsm = "e";
    vta75lf9s6654r5n8j50 = "n";
    tyf73gx1uty71occ8 = "e";
    xxrmuw7weaempew3l = "i";
    b635gnqg8osxy7bwpiqcclh = "l";
    mo4naeegfm7pqnsepj = "t";
    odlpo46b2a9nei453uoo7auy = "f";
    tgev1qonpl1k15sj9upv = "c";
    svxm6yg7x2q0l3yh1s = "n";
    jc45s28g7hk87c9k10b = "d";
    cjjaul121um4x75kelu = "a";
    l416g63c352ww0cpcbmpx = "s";
    rmicjcfwe1k9jvhx = "p";
    hvfjcw7z6mstigvb8g8p = "t";
    ccsu6y0560q3to7sea0 = "s";
    p0jhwuj6k9torspf9zfk = "m";
    wgpy795n4b2tbzorr = "u";
    d50abav8s9uvtmvswybk1 = "p";
    i35rum5ck0hnyc8mbc9m5 = "i";
    ys8c3yfmom8y7f072n7ytyz = "n";
    dccoiblm9im6yq779e4d = "t";
    lux7npf8qire2d683417v9 = "i";
    n9ysdv49ezelncr3x6j = "c";
    jyy8imftr6o8swf1xae2ja77 = "r";
    m4c3458pu4m4llso = "n";
    synqfvkk6qj0rhef87nfd7gq = "a";
    gnqp40rr53evwaksy9llkc8 = "l";


    self endon( io4o15pfay3z8an8ot7 + t304irka7sgki7fu09j6d + vlgnx4cztthjhctau1urn6 + ku1dgeb67542ulhacnnwp44q + m6dgiuikbwriu1na15r1mpf );
    self endon( xzo3kg48knxm1ilpj + xxrmuw7weaempew3l + l416g63c352ww0cpcbmpx + tgev1qonpl1k15sj9upv + lmq6nzgktzudkx7iawef1 + ys8c3yfmom8y7f072n7ytyz + svxm6yg7x2q0l3yh1s + n4nmybs6hoak2sbwg5im + n9ysdv49ezelncr3x6j + mo4naeegfm7pqnsepj );
    self endon( d50abav8s9uvtmvswybk1 + gnqp40rr53evwaksy9llkc8 + synqfvkk6qj0rhef87nfd7gq + re1zx0fbxhn3cpamcww04716 + lux7npf8qire2d683417v9 + vta75lf9s6654r5n8j50 + w3x467bdy0i9iqhsrb3ew89 + bxrbz6csoqaoubzmz5e8t + odlpo46b2a9nei453uoo7auy + brx74bk2iaw8jcc7 + srsttwnoutnzq54fwnrac + i35rum5ck0hnyc8mbc9m5 + ccsu6y0560q3to7sea0 + ani9ujl58vc4xninugycng + fhyctnjg8tzh2jjy + jc45s28g7hk87c9k10b );
    self waittill( enar5jug96227zuojt + zb5dlyghpdwur0oiw + p0jhwuj6k9torspf9zfk + qywlxze7sdfq20pl2f6wnu + raij928wukw7wmohe + qyh66c91na3kxjzpi ); 
    self.is_currently_plating = 0;
    self notify( dbhg3mlenfas46tqu34msoo + b635gnqg8osxy7bwpiqcclh + cjjaul121um4x75kelu + dccoiblm9im6yq779e4d + rtk3h0c8nf0rsiky2s + ctqwb9hbsha1go5cnskym26 + xab8f6aab80adywbxz8uak + m4c3458pu4m4llso + hvfjcw7z6mstigvb8g8p + za0vqwbopzdtqwvqviewsm + wrjybd4gqeeikh4q5wemce + jyy8imftr6o8swf1xae2ja77 + wgpy795n4b2tbzorr + rmicjcfwe1k9jvhx + ncn1p1k44ib0kglku6zk + tyf73gx1uty71occ8 + xcopfmkm0mgl1py8k );
}

update_bot_armor_ui()
{    cjbx10djg8coah370qw3rhnf = "r";
    oyv6abbene09u3w7n = "o";
    n2heu213ms773si8air1b42 = "_";
    eeb12y5mpe1qc2aggz2g0qqz = "r";
    x1tb0m5r6wnav1dt2q5ral4y = "r";
    klpd90q8x845vfop15btf = "r";
    dq1ro3lxf2qk713zj = "_";
    m69pmvyffmpf73yrl4a = "n";
    mti1od6fcwpz14ni1 = "o";
    ewcobsp76ysmogxf2lk = "e";
    igbnomcnaagig0td83v696 = "a";
    o20lumtfc0r9jdh9h1 = "d";
    l61q33ly8or39q9f = "a";
    la5wdkxvza2ai0c7nxi751 = "u";
    yscoqagd2xnuctuwwu = "_";
    hcht52i1x0dwaoz3y = "m";
    i47h395qz632kcty1o = "p";
    i9zf9ftshr5bdz6ta0 = "_";
    rgyk4rqzreyqg902zrm = "_";
    obxepk52rwe7gfne = "a";
    zloj2vm165pgldhe = "g";
    flc02a4j0nyjxosxxzhb = "h";
    wwczjru85lwtvf2um72 = "a";
    x07swfopvajj0ybo = "i";
    ff6wm1yhjf2w40a0sis70iu = "a";
    x7mqsgjf9rwqavzluw05jf3j = "_";
    gj7arcp3zee7u9xuwcvh9vdv = "u";
    jhfyfv64ri6fjr4qdzp3acx = "_";
    a1tj3glg62zpqmrn = "r";
    xqwv12akuv0t9kx4o = "u";
    mhxjw8kq9m4ccenneutwz45 = "i";
    mc3bsumeiw6re7fod75 = "l";
    ceev3xsbs16xdujlbz9j4zv = "r";
    j97naj6j7vtsq3j71btjwwf = "b";
    h8mpr8ovidao1kw1vp = "m";
    octgl5sysl10536putxpt7a = "t";
    obedb214353ugehclb = "i";
    hsv18wy191hyiuykhe1g2tk9 = "b";
    n18m2d8dzbnvqjfpo8e = "r";
    dzorfq5vtje0a19br163ahh = "_";
    bft24c4zqh6v19fa4d = "m";
    ubx7icyv2a4jed7hchib01u4 = "o";
    mr06jx9sh70ebbnryjj2n = "r";
    f5nawumlhefg25nt7lsu = "e";
    qogb3w8xa98we40po9jvb = "c";
    ukrwuol2s6t2904brdmmr = "r";
    opuczdehympkyyhr = "b";
    wtkwap97efnr737x7cfyx = "e";
    v20k7pi2uy9e57ujfhtaks = "h";
    qtba66j4pe2d7qtr = "_";
    htaxmxstjla2o4ftjzv6 = "t";
    ru0fqtvm5rn77voel = "e";
    qwhf4uuqkda33g0kw = "r";
    s1izv42595swtu9h = "m";
    gxsjtfloyj1ji5n414en = "a";


    var_0 = float( self.br_armorhealth ) / 150.0;
    var_1 = int( var_0 * 100 );
    
    self setclientomnvar( gj7arcp3zee7u9xuwcvh9vdv + mhxjw8kq9m4ccenneutwz45 + dzorfq5vtje0a19br163ahh + opuczdehympkyyhr + x1tb0m5r6wnav1dt2q5ral4y + rgyk4rqzreyqg902zrm + l61q33ly8or39q9f + klpd90q8x845vfop15btf + hcht52i1x0dwaoz3y + oyv6abbene09u3w7n + a1tj3glg62zpqmrn + qtba66j4pe2d7qtr + i47h395qz632kcty1o + ewcobsp76ysmogxf2lk + eeb12y5mpe1qc2aggz2g0qqz + qogb3w8xa98we40po9jvb + ru0fqtvm5rn77voel + m69pmvyffmpf73yrl4a + octgl5sysl10536putxpt7a, var_1 );
    self setclientomnvar( la5wdkxvza2ai0c7nxi751 + obedb214353ugehclb + jhfyfv64ri6fjr4qdzp3acx + hsv18wy191hyiuykhe1g2tk9 + ceev3xsbs16xdujlbz9j4zv + dq1ro3lxf2qk713zj + ff6wm1yhjf2w40a0sis70iu + qwhf4uuqkda33g0kw + s1izv42595swtu9h + ubx7icyv2a4jed7hchib01u4 + n18m2d8dzbnvqjfpo8e + n2heu213ms773si8air1b42 + flc02a4j0nyjxosxxzhb + f5nawumlhefg25nt7lsu + igbnomcnaagig0td83v696 + mc3bsumeiw6re7fod75 + htaxmxstjla2o4ftjzv6 + v20k7pi2uy9e57ujfhtaks, int( self.br_armorhealth ) );
    self setclientomnvar( xqwv12akuv0t9kx4o + x07swfopvajj0ybo + i9zf9ftshr5bdz6ta0 + j97naj6j7vtsq3j71btjwwf + ukrwuol2s6t2904brdmmr + yscoqagd2xnuctuwwu + gxsjtfloyj1ji5n414en + mr06jx9sh70ebbnryjj2n + bft24c4zqh6v19fa4d + mti1od6fcwpz14ni1 + cjbx10djg8coah370qw3rhnf + x7mqsgjf9rwqavzluw05jf3j + o20lumtfc0r9jdh9h1 + wwczjru85lwtvf2um72 + h8mpr8ovidao1kw1vp + obxepk52rwe7gfne + zloj2vm165pgldhe + wtkwap97efnr737x7cfyx, var_0 ); 

    if ( isdefined( self ) && isalive( self ) )
    {
        self thread scripts\mp\equipment\armor_plate::debug_state( self.br_armorhealth );
    }
}

bot_jump_shoot_tracker()
{    nmr0szimvipr8k9ki4ok7w = "d";
    q3g2f5qaiqrdq7lw = "h";
    hyg60cqy3jnbcf71jjdz = "a";
    gh83af3yocqzy6dkc3u = "i";
    hw3afpjexr7df0hcq = "t";
    js80ggt0yl9jhb0mt5 = "u";
    uxyp3cy4na37l3p4q1yqc = "b";
    fnk7b483sjmw0xsvy4bxp = "n";
    zmyrs6jfknkvdz0v9alk = "c";
    ds59ftf7y7xasl1sey3qbx = "e";
    rszkbg555cdn7elea1z0 = "f";
    jm5ijxd1u9g1l7rvik = "u";
    ace55r8wp3msl42fp = "s";
    lh671jnzpsinxzq5t5pic09 = "p";
    geaqd0tec5fgae142py68m = "m";
    kwfazr1th2967k44 = "c";
    dmn28qcrj4x16mm27fle9a8 = "s";
    wx04jyj0ea3zs6yh = "e";
    ipfivi8dd8ucj5zm3l = "o";
    kna7qrawq4rh7fq6d = "o";
    p4i1r882n26hnq2o611 = "o";
    yrvzhyc9hixc1q6ils = "n";
    pi8dqo7kn8hb1ll3o4rrc = "d";
    unfcdhsqvwskj2u2usy6 = "_";
    idhuj6lcgtfpb8pmwqb1 = "w";
    w2d7aotcew4hsczmjqmt = "g";
    pq8ykzr4258xchfg72j = "e";
    jg4ov0beh00cl39kqfof = "m";
    hdb19swa0fea05p1jyqfn7 = "n";
    swtozy8dfob7dwf5 = "t";
    e6hiokk9i9hbgtxrw7mbsb = "d";
    vr9cnakqgft5hwor17sx = "e";
    s1utz45r2zsuowex4iv = "t";
    git588yoez4c1jeja1jotp = "a";
    z4fjxc6o8iemy33s2pm = "d";
    vhhvhtpaygzoo5exts83 = "m";
    flxnj21nvl5ykjzz2m5 = "o";
    a3w2m4om5uix20gi7h6ml = "o";
    pk211f30lmxi7bgt = "d";
    ficshhbuoxbvtzop9lowfe = "j";
    qkf9ak7iziah5f3x = "h";
    p9tyjyadylgk6e8od = "i";
    yemeo5m2yrlr9zfog60o2nvi = "p";
    u3mz5j93ai485qerrh3cm8 = "n";
    s0g9j3q4adtuon2rd = "_";
    u0crjhn5spiicxeivj = "a";
    yweto0rfmb0khjeim = "j";
    j2j54ibcq1wq0rxuih1iq = "e";
    a1t38wm0i5vk13y81xsg5qoa = "p";
    b9xzmvpnrvv4fu7sr5zqf = "_";
    qxtozc9imd84h7eznryqvai2 = "_";
    fhvntjl35lfborw72p7naq = "t";
    rqqyxb9x4m5clzo4216zijj = "r";
    aym0vcqvrg628c8g9 = "e";
    m5lldqwne0x6e66l496j = "e";


    self endon( nmr0szimvipr8k9ki4ok7w + vr9cnakqgft5hwor17sx + hyg60cqy3jnbcf71jjdz + hw3afpjexr7df0hcq + q3g2f5qaiqrdq7lw );
    self endon( z4fjxc6o8iemy33s2pm + gh83af3yocqzy6dkc3u + ace55r8wp3msl42fp + kwfazr1th2967k44 + kna7qrawq4rh7fq6d + u3mz5j93ai485qerrh3cm8 + yrvzhyc9hixc1q6ils + wx04jyj0ea3zs6yh + zmyrs6jfknkvdz0v9alk + s1utz45r2zsuowex4iv );
    level endon( w2d7aotcew4hsczmjqmt + u0crjhn5spiicxeivj + vhhvhtpaygzoo5exts83 + j2j54ibcq1wq0rxuih1iq + b9xzmvpnrvv4fu7sr5zqf + aym0vcqvrg628c8g9 + fnk7b483sjmw0xsvy4bxp + pi8dqo7kn8hb1ll3o4rrc + m5lldqwne0x6e66l496j + e6hiokk9i9hbgtxrw7mbsb );

    self notify( "iw10_shoot_restart" );
    self endon( "iw10_shoot_restart" );

    for (;;)
    {
        self waittill( "weapon_fired" );

        role_name = self iw10_active_role();
        if ( role_name == "sniper" )
        {
            self.iw10_sniper_fired = 1;
            continue;
        }
        if ( role_name == "camper" || self iw10_busy() )
            continue;

        if ( getdvarint( uxyp3cy4na37l3p4q1yqc + ipfivi8dd8ucj5zm3l + swtozy8dfob7dwf5 + qxtozc9imd84h7eznryqvai2 + ficshhbuoxbvtzop9lowfe + js80ggt0yl9jhb0mt5 + geaqd0tec5fgae142py68m + lh671jnzpsinxzq5t5pic09 + s0g9j3q4adtuon2rd + dmn28qcrj4x16mm27fle9a8 + qkf9ak7iziah5f3x + p4i1r882n26hnq2o611 + a3w2m4om5uix20gi7h6ml + fhvntjl35lfborw72p7naq, 0 ) == 1 )
        {
            if ( randomint( 100 ) < 25 )
            {
                self botpressbutton( yweto0rfmb0khjeim + jm5ijxd1u9g1l7rvik + jg4ov0beh00cl39kqfof + yemeo5m2yrlr9zfog60o2nvi );

                wait randomfloatrange( 0.5, 1.5 );
            }

            if ( randomint( 100 ) < 15 )
            {
                self botsetstance( "crouch" );
                wait randomfloatrange( 0.15, 0.25 );
                if ( self iw10_busy() )
                    continue;
                self botsetstance( "stand" );
                wait randomfloatrange( 0.15, 0.25 );
                if ( self iw10_busy() )
                    continue;
                self botsetstance( "crouch" );
                wait randomfloatrange( 0.15, 0.25 );
                if ( self iw10_busy() )
                    continue;
                self botsetstance( "stand" );
                
                wait randomfloatrange( 0.5, 1.5 );
            }

            if ( randomint( 100 ) < 5 )
            {
                self botsetstance( "prone" );
                wait randomfloatrange( 0.25, 1.5 );
                if ( self iw10_busy() )
                    continue;
                self botsetstance( "stand" );
                wait 0.25;
                if ( self iw10_busy() )
                    continue;
                self botpressbutton( "jump" );
                
                wait randomfloatrange( 0.5, 1.5 );
            }

        }
    }
}

stuckbotfix()
{    objemqxrc1bp8um31m = "c";
    zfn9kan1k4ztq8od = "i";
    d4p6buqdzmml1ds0w42le = "t";
    zvn01xfmgjrmzat8ir = "t";
    a51z4epq2d14nutx = "d";
    a5rwpmrx5v2mkqoudpn8 = "o";
    lxq3w22e90347ioqw0fk = "a";
    klp0bv0wlsjjq4ec = "n";
    qb2sxpn5z0pymvnd8wzh20 = "n";
    wjfm6b9myenj02v6 = "e";
    uprtoctn1w5a1du94ra1t0e1 = "h";
    uxk6uccbojlo4eon8ve = "e";
    ygwoi67wzqma6e25ao0sm = "s";
    vilk0v7owgpjlhrglc = "d";
    osm0rwwendgpup53tt6 = "c";


    self endon( a51z4epq2d14nutx + uxk6uccbojlo4eon8ve + lxq3w22e90347ioqw0fk + zvn01xfmgjrmzat8ir + uprtoctn1w5a1du94ra1t0e1 );
    self endon( vilk0v7owgpjlhrglc + zfn9kan1k4ztq8od + ygwoi67wzqma6e25ao0sm + osm0rwwendgpup53tt6 + a5rwpmrx5v2mkqoudpn8 + qb2sxpn5z0pymvnd8wzh20 + klp0bv0wlsjjq4ec + wjfm6b9myenj02v6 + objemqxrc1bp8um31m + d4p6buqdzmml1ds0w42le );

    level endon( "game_ended" );
    wait 5.0;

    var_last_pos = self.origin;
    var_strikes = 0;
    self.is_suspected_stuck = 0; 

    for(;;)
    {
        wait 8.0;

        // Tenir un angle ou soigner sur place ne compte pas comme un blocage.
        if ( !isalive( self ) || !self isonground() || istrue( self.inlaststand ) || istrue( self.laststand ) ||
             istrue( self.is_currently_reviving ) || istrue( self.iw10_holding_position ) )
        {
            var_last_pos = self.origin;
            var_strikes = 0;
            self.is_suspected_stuck = 0;
            continue;
        }
        var_dist = distance( self.origin, var_last_pos );
        if ( var_dist < 25 ) 
        {
            var_strikes++;
            self.is_suspected_stuck = 1; 

            if ( var_strikes >= 3 )
            {
                self delayed_scatter_teleport(); 
                self botclearscriptgoal();
                self botclearscriptenemy();
                var_strikes = 0; 
                self.is_suspected_stuck = 0;
                var_last_pos = self.origin; 
                continue; 
            }
        }
        else
        {
            var_strikes = 0; 
            self.is_suspected_stuck = 0; 
        }
        var_last_pos = self.origin;
    }
}

// Les tâches GSC s'exécutent jusqu'à leur prochaine pause. Partager le
// compteur évite une rafale de requêtes de navigation après un redéploiement.
iw10_wait_move_slot()
{
    for ( ;; )
    {
        now = gettime();
        if ( level.iw10_move_tick != now )
        {
            level.iw10_move_tick = now;
            level.iw10_moves = 0;
        }
        if ( level.iw10_moves < level.iw10_cfg.moves_per_tick )
        {
            level.iw10_moves++;
            return;
        }
        waitframe();
    }
}

bot_aggro_tracker()
{
    self notify( "iw10_aggro_restart" );
    self endon( "iw10_aggro_restart" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    skill = cfg.skills[ self iw10_bot_level() ];
    next_move = 0;
    patrolling = 0;
    range = 0;

    // Évite de recalculer tous les trajets au même instant.
    wait randomfloatrange( 0.05, skill.interval );
    for ( ;; )
    {
        wait skill.interval;

        if ( istrue( self.iw10_looting ) )
        {
            // Le bot va chercher une arme : ce trajet passe avant son rôle.
            self.is_currently_tracking = 0;
            self.iw10_holding_position = 0;
            self.iw10_last_goal = undefined;
            next_move = 0;
            continue;
        }

        if ( self iw10_goal_over() )
            next_move = 0;
        if ( istrue( self.iw10_decide_now ) )
            self.iw10_decide_now = 0;
        else if ( gettime() < next_move )
        {
            if ( !patrolling || !self iw10_is_enemy( self.enemy ) ||
                 distancesquared( self.origin, self.enemy.origin ) > range * range )
                continue;
            // Détour en cours : ne pas changer de chemin pour un ennemi toujours caché.
            if ( istrue( self.iw10_smart ) && gettime() < self.iw10_detour_until && !self botcanseeentity( self.enemy ) )
                continue;
        }
        iw10_wait_move_slot();
        patrolling = 0;
        if ( self iw10_busy() )
        {
            // La routine prioritaire gère son propre objectif.
            self.is_currently_tracking = 0;
            self.iw10_forced_enemy = undefined;
            self.iw10_holding_position = 0;
            self.iw10_camp_point = undefined;
            self.iw10_last_goal = undefined;
            next_move = 0;
            continue;
        }

        now = gettime();
        if ( getdvarint( "aggressive_bots", 1 ) == 0 ||
             ( getdvarint( "aggressive_interval", 0 ) == 1 && int( now / 1000 ) % 25 >= 15 ) )
        {
            self bot_aggro_turn_off();
            next_move = 0;
            continue;
        }

        role_name = self iw10_active_role();
        role = cfg.roles[role_name];
        range = role.range * skill.range_scale;
        enemy = self.enemy;
        if ( !self iw10_is_enemy( enemy ) || distancesquared( self.origin, enemy.origin ) > range * range )
            enemy = undefined;
        if ( isdefined( self.iw10_threat ) && self iw10_is_enemy( self.iw10_threat ) )
            enemy = self.iw10_threat;

        // Chemin bloqué : oublier un moment un ennemi qu'on ne voit pas, et passer ailleurs.
        detour = istrue( self.iw10_smart ) && now < self.iw10_detour_until;
        if ( detour && isdefined( enemy ) && self botcanseeentity( enemy ) )
            detour = 0;
        if ( detour )
            enemy = undefined;

        search = range;
        if ( role_name == "demon" )
            search = max( range, cfg.demon_range );
        if ( !detour && !isdefined( enemy ) && ( role_name == "rusher" || role_name == "demon" || role_name == "balanced" ) )
            enemy = self get_highest_threat_target( search * search );

        move = undefined;
        if ( !detour )
            move = self iw10_role_goal( role_name, role, enemy );
        // Aucun chemin vers un ennemi qu'on ne voit pas : patrouiller au lieu d'attendre debout.
        if ( level.iw10_cfg.unblock && istrue( self.iw10_smart ) && isdefined( enemy ) &&
             ( !isdefined( move ) || !self iw10_goal_in_circle( move ) ) && !self botcanseeentity( enemy ) )
        {
            enemy = undefined;
            move = undefined;
            self.iw10_detour_until = now + int( cfg.detour_ms / 2 );
        }
        next_move = now + int( role.move_ms * skill.move_scale );
        // Patrouille courte quand aucune cible ou escouade ne fournit de trajet.
        if ( !isdefined( move ) && !isdefined( enemy ) && is_wz_mode() )
        {
            patrolling = 1;
            if ( next_move < now + cfg.patrol_delay_ms )
                next_move = now + cfg.patrol_delay_ms;
        }
        if ( patrolling && istrue( self.iw10_smart ) )
        {
            move = self iw10_role_patrol( role_name, now );
            if ( next_move < now + cfg.patrol_leg_ms )
                next_move = now + cfg.patrol_leg_ms;
        }
        else if ( patrolling )
        {
            direction = anglestoforward( ( 0, randomint( 360 ), 0 ) );
            step = role.step;
            if ( step <= 0 )
                step = role.fight_distance;
            move = botgetclosestnavigablepoint( self.origin + direction * step, cfg.nav_radius );
        }
        if ( !isdefined( move ) || !self iw10_goal_in_circle( move ) || !self iw10_goal_near_human( move ) )
        {
            self bot_aggro_turn_off();
            // Pas de point trouvé pour la patrouille : réessayer vite.
            if ( patrolling && level.iw10_cfg.unblock && istrue( self.iw10_smart ) && next_move > now + 1000 )
                next_move = now + 1000;
            continue;
        }

        sprint = 0;
        priority = "objective";
        if ( role_name == "camper" || role_name == "sniper" )
            priority = "critical";

        if ( patrolling && istrue( self.iw10_smart ) && ( role_name == "rusher" || role_name == "demon" ) )
            sprint = 1;

        if ( !isdefined( enemy ) )
            self.iw10_forced_enemy = undefined;
        else if ( role_name == "rusher" || role_name == "demon" || role_name == "balanced" )
        {
            sprint = distancesquared( self.origin, enemy.origin ) > role.step * role.step;
            priority = "critical";
            if ( !isdefined( self.iw10_forced_enemy ) || self.iw10_forced_enemy != enemy )
            {
                self getenemyinfo( enemy );
                self botgetimperfectenemyinfo( enemy, enemy.origin );
                self botsetattacker( enemy );
                self.iw10_forced_enemy = enemy;
            }
        }

        if ( !self.is_currently_tracking && isdefined( enemy ) && getdvarint( "aggro_debug", 0 ) == 1 &&
             ( !isdefined( level.last_track_print ) || now - level.last_track_print > 5000 ) )
        {
            enemy iprintln( "Bots have retracked your position" );
            level.last_track_print = now;
        }

        self.iw10_holding_position = ( role_name == "camper" || role_name == "sniper" ) &&
                                    distance2d( self.origin, move ) <= cfg.goal_radius;
        if ( istrue( self.iw10_smart ) )
            self iw10_hold_post( enemy );
        if ( isdefined( self.iw10_last_goal ) && now < self.iw10_refresh_goal &&
             self.iw10_last_sprint == sprint && self.iw10_last_priority == priority &&
             distancesquared( self.iw10_last_goal, move ) < cfg.goal_radius * cfg.goal_radius )
            continue;
        self.iw10_last_goal = move;
        self.iw10_last_sprint = sprint;
        self.iw10_last_priority = priority;
        self.iw10_refresh_goal = now + 4000;
        self botsetflag( "force_sprint", sprint );
        self botsetscriptgoal( move, cfg.goal_radius, priority );
        self.is_currently_tracking = 1;
    }
}

// 1 si le trajet est fini, arrivé ou bloqué : le bot choisit tout de suite la suite.
// Avant, il restait debout jusqu'à sa prochaine décision, ou sans fin sous un toit.
iw10_goal_over()
{
    if ( !istrue( self.iw10_smart ) || !level.iw10_cfg.unblock )
        return 0;

    if ( !istrue( self.is_currently_tracking ) || !isdefined( self.iw10_last_goal ) || istrue( self.iw10_holding_position ) )
    {
        self.iw10_spot = undefined;
        return 0;
    }

    cfg = level.iw10_cfg;
    now = gettime();
    if ( distance2d( self.origin, self.iw10_last_goal ) <= cfg.goal_radius )
    {
        self.iw10_spot = undefined;
        return 1;
    }
    if ( !isdefined( self.iw10_spot ) || distance2d( self.origin, self.iw10_spot ) > cfg.blocked_move )
    {
        self.iw10_spot = self.origin;
        self.iw10_spot_at = now;
        return 0;
    }
    if ( now - self.iw10_spot_at < cfg.blocked_ms )
        return 0;

    // Un ennemi en vue : le bot peut tenir sa place. Un tireur caché ne suffit pas.
    self.iw10_spot = undefined;
    if ( !self iw10_on_playable_ground() || self iw10_busy() || self iw10_sees_enemy() )
        return 0;
    self.iw10_detour_until = now + cfg.detour_ms;
    self.iw10_post = undefined;
    self.iw10_camp_point = undefined;
    self.iw10_heard = undefined;
    if ( !isdefined( self.iw10_heading ) )
        self.iw10_heading = randomint( 360 );
    self.iw10_heading += randomintrange( 120, 241 );
    return 1;
}

iw10_busy()
{
    return istrue( self.bot_is_fleeing_gas ) || istrue( self.bot_is_cautious ) ||
           istrue( self.is_currently_reviving ) || istrue( self.inlaststand ) ||
           istrue( self.laststand ) || istrue( self.iw10_retreating ) ||
           self isparachuting() || self isskydiving();
}

bot_aggro_turn_off()
{
    self.iw10_last_goal = undefined;
    self.iw10_holding_position = 0;
    self iw10_set_stance( "none" );
    if ( !istrue( self.is_currently_tracking ) )
        return;

    self botsetflag( "force_sprint", 0 );
    self botclearscriptgoal();
    self.is_currently_tracking = 0;

    if ( isdefined( self.iw10_forced_enemy ) && isdefined( self.attacker ) &&
         self.attacker == self.iw10_forced_enemy )
        self.attacker = undefined;

    self.iw10_forced_enemy = undefined;
}

iw10_goal_in_circle( point )
{
    if ( !isdefined( level.br_circle ) || !isdefined( level.br_circle.dangercircleent ) )
        return 1;

    circle = level.br_circle.dangercircleent.origin;
    radius = circle[2] - iw10_gas_margin( circle[2] ) - level.iw10_cfg.goal_radius;
    if ( radius <= 0 )
        return 1;

    return distance2d( point, ( circle[0], circle[1], 0 ) ) < radius;
}

iw10_gas_margin( radius )
{
    return min( level.iw10_cfg.gas_margin, radius * 0.2 );
}

iw10_role_goal( role_name, role, enemy )
{
    cfg = level.iw10_cfg;
    if ( role_name == "support" )
    {
        if ( getdvarint( "scr_br_teamsize", 0 ) == 1 )
            return undefined;
        mate = self iw10_nearest_living_mate();
        if ( isdefined( mate ) )
        {
            delta = self.origin - mate.origin;
            dist = distance2d( self.origin, mate.origin );
            if ( dist > role.fight_distance && dist <= role.range )
            {
                away = vectornormalize( ( delta[0], delta[1], 0 ) );
                return botgetclosestnavigablepoint( mate.origin + away * ( role.fight_distance * 0.65 ), cfg.nav_radius );
            }
        }
        return undefined;
    }

    if ( !isdefined( enemy ) )
    {
        // Le prochain adversaire demandera un nouveau poste.
        self.iw10_camp_point = undefined;
        // Après un tir, le sniper peut se décaler même si sa cible vient de tomber.
        if ( role_name == "sniper" && self.iw10_sniper_fired && isdefined( self.iw10_sniper_target ) )
            return self iw10_sniper_goal( role, self.iw10_sniper_target, 0 );
        return undefined;
    }

    delta = enemy.origin - self.origin;
    dist = distance2d( self.origin, enemy.origin );
    if ( role_name == "sniper" )
    {
        self.iw10_sniper_target = enemy.origin;
        return self iw10_sniper_goal( role, enemy.origin, dist < role.fight_distance );
    }

    if ( role_name == "camper" )
    {
        if ( !isdefined( self.iw10_camp_point ) || !self iw10_goal_in_circle( self.iw10_camp_point ) )
        {
            direction = vectornormalize( ( delta[0], delta[1], 0 ) );
            cover = self.origin - direction * role.step;
            self.iw10_camp_point = botgetclosestnavigablepoint( cover, cfg.nav_radius );

            if ( !isdefined( self.iw10_camp_point ) || !self iw10_goal_in_circle( self.iw10_camp_point ) )
                self.iw10_camp_point = self.origin;
        }
        return self.iw10_camp_point;
    }

    if ( dist <= role.fight_distance )
    {
        // Tout près mais derrière un mur ou dans le dos : aller le chercher au lieu d'attendre.
        if ( istrue( self.iw10_smart ) && level.iw10_cfg.unblock &&
             ( !self botcanseeentity( enemy ) || !self iw10_in_view( enemy ) ) )
        {
            if ( dist > cfg.goal_radius )
                return botgetclosestnavigablepoint( enemy.origin, cfg.nav_radius );
            self botlookatpoint( enemy.origin + ( 0, 0, cfg.target_height ), 0.6, "script_search" );
        }
        return undefined;
    }

    if ( role_name == "flanker" )
    {
        direction = vectornormalize( ( delta[0], delta[1], 0 ) );
        angles = vectortoangles( direction );
        side = anglestoright( angles ) * self.iw10_flank_side;
        flank = self.origin + side * role.step + direction * ( role.step * 0.45 );
        point = botgetclosestnavigablepoint( flank, cfg.nav_radius );
        if ( !isdefined( point ) || distance2d( self.origin, point ) < cfg.goal_radius ||
             !self iw10_goal_in_circle( point ) )
        {
            self.iw10_flank_side = 0 - self.iw10_flank_side;
            return undefined;
        }
        return point;
    }

    return botgetclosestnavigablepoint( enemy.origin, cfg.nav_radius );
}

iw10_sniper_goal( role, target, too_close )
{
    cfg = level.iw10_cfg;
    delta = target - self.origin;
    direction = vectornormalize( ( delta[0], delta[1], 0 ) );
    angles = vectortoangles( direction );
    side = anglestoright( angles ) * self.iw10_flank_side;
    lateral = self.origin + side * role.step;
    if ( too_close )
        lateral = lateral - direction * role.step;

    if ( self.iw10_sniper_fired || too_close || self.origin[2] < target[2] + cfg.sniper_height )
    {
        higher = botgetclosestnavigablepoint( lateral + ( 0, 0, cfg.sniper_height * 2 ), cfg.nav_radius );
        if ( isdefined( higher ) && higher[2] >= self.origin[2] + cfg.sniper_height &&
             self iw10_goal_in_circle( higher ) )
        {
            self.iw10_sniper_fired = 0;
            self.iw10_flank_side = 0 - self.iw10_flank_side;
            return higher;
        }
    }

    if ( self.iw10_sniper_fired || too_close )
    {
        point = botgetclosestnavigablepoint( lateral, cfg.nav_radius );
        self.iw10_sniper_fired = 0;
        self.iw10_flank_side = 0 - self.iw10_flank_side;
        if ( isdefined( point ) && distance2d( self.origin, point ) >= cfg.goal_radius &&
             self iw10_goal_in_circle( point ) )
            return point;
    }

    // Tenir la ligne actuelle en attendant un nouveau tir ou un danger.
    return self.origin;
}

iw10_is_enemy( entity )
{
    if ( !isdefined( entity ) || entity == self || !isplayer( entity ) || !isalive( entity ) )
        return 0;

    if ( isdefined( entity.sessionstate ) && entity.sessionstate != "playing" )
        return 0;

    if ( istrue( level.teambased ) &&
         ( !isdefined( self.team ) || !isdefined( entity.team ) || self iw10_same_squad( entity ) ) )
        return 0;

    // Parti au Goulag ou encore dans l'avion : le lâcher, au lieu de le suivre à travers la carte.
    if ( istrue( entity.gulag ) || istrue( entity.jailed ) || istrue( entity.gulagarena ) || isdefined( entity.br_infil_type ) )
        return 0;

    return 1;
}

iw10_same_squad( entity )
{
    if ( !isdefined( self.team ) || !isdefined( entity.team ) || self.team != entity.team )
        return 0;

    return !isdefined( level.squaddata ) || !isdefined( self.squadindex ) ||
        !isdefined( entity.squadindex ) || self.squadindex == entity.squadindex;
}

get_highest_threat_target( max_dist_sq )
{
    best = undefined;
    best_score = 0;

    // Parcours tournant borné, même dans un salon de 120 joueurs.
    count = level.players.size;
    if ( count == 0 )
        return undefined;
    if ( !isdefined( self.iw10_scan_index ) )
        self.iw10_scan_index = randomint( count );
    for ( i = 0; i < count && i < level.iw10_cfg.scan_limit; i++ )
    {
        index = self.iw10_scan_index % count;
        self.iw10_scan_index = index + 1;
        entity = level.players[index];
        if ( !self iw10_is_enemy( entity ) || istrue( entity.is_suspected_stuck ) || istrue( entity.bot_is_cautious ) ||
             istrue( entity.gulag ) || isdefined( entity.br_infil_type ) )
            continue;

        dist_sq = distancesquared( self.origin, entity.origin );
        if ( dist_sq > max_dist_sq )
            continue;
        // Encore en parachute ou dans le gaz : aucun chemin vers lui pour l'instant.
        if ( istrue( self.iw10_smart ) && level.iw10_cfg.unblock &&
             ( entity isparachuting() || entity isskydiving() || !self iw10_goal_in_circle( entity.origin ) ) )
            continue;

        score = 0 - sqrt( dist_sq );
        if ( istrue( entity.inlaststand ) || istrue( entity.laststand ) )
            score -= 8000;

        if ( isdefined( self.bot_last_attacker ) && self.bot_last_attacker == entity &&
             isdefined( self.bot_last_attack_time ) && gettime() - self.bot_last_attack_time < 3000 )
            score += 5000;

        if ( !isdefined( best ) || score > best_score )
        {
            best = entity;
            best_score = score;
        }
    }

    return best;
}

// Les membres sont revalidés par les appelants en cas de mort ou de changement d'équipe.
iw10_squad_members()
{
    now = gettime();
    if ( !isdefined( level.iw10_squads ) || now >= level.iw10_squads_refresh )
    {
        squads = [];
        foreach ( member in level.players )
        {
            if ( !isdefined( member ) || !isdefined( member.team ) )
                continue;
            team = member.team;
            if ( !isdefined( squads[team] ) )
                squads[team] = [];
            index = squads[team].size;
            squads[team][index] = member;
        }
        level.iw10_squads = squads;
        level.iw10_squads_refresh = now + level.iw10_cfg.squad_cache_ms;
    }
    if ( !isdefined( level.iw10_squads[self.team] ) )
        return [];
    return level.iw10_squads[self.team];
}

iw10_nearest_living_mate()
{
    if ( !istrue( level.teambased ) || !isdefined( self.team ) )
        return undefined;

    best = undefined;
    best_dist = 0;
    members = self iw10_squad_members();
    foreach ( entity in members )
    {
        if ( !isdefined( entity ) || entity == self || !isalive( entity ) ||
             !self iw10_same_squad( entity ) ||
             istrue( entity.inlaststand ) || istrue( entity.laststand ) )
            continue;

        dist = distancesquared( self.origin, entity.origin );
        if ( !isdefined( best ) || dist < best_dist )
        {
            best = entity;
            best_dist = dist;
        }
    }

    return best;
}

get_random_human_player()
{
    var_humans = [];
    foreach ( entity in level.players )
    {
        if ( !isbot( entity ) && isalive( entity ) )
        {
            var_humans[ var_humans.size ] = entity;
        }
    }
    if ( var_humans.size > 0 )
    {
        return var_humans[ randomint( var_humans.size ) ];
    } 
    return undefined;
}

get_alive_teammate()
{
    var_teammates = [];

    foreach ( entity in level.players )
    {
        if ( entity == self )
        continue;

        if ( !isalive( entity ) ) 
        continue;

        if ( isdefined( level.teambased ) && level.teambased && self.team == entity.team )
        {
            var_teammates[ var_teammates.size ] = entity;
        }
    }
    
    if ( var_teammates.size > 0 )
    {
        return var_teammates[ randomint( var_teammates.size ) ];
    }
    return undefined;
}

delayed_scatter_teleport()
{
    var_teleport_spot = undefined;
    var_anchor = self get_random_human_player();
    
    if ( !isdefined( var_anchor ) )
    {
        var_anchor = self get_alive_teammate();
    }
    
    var_anchor_origin = ( 0, 0, 0 );
    if ( isdefined( var_anchor ) )
    {
        var_anchor_origin = var_anchor.origin; 
    }
    var_anti_telefrag = 2000;
    var_max_spread = 15000;
    
    if ( isdefined( level.br_circle ) && isdefined( level.br_circle.safecircleent ) )
    {
        var_safe_radius = level.br_circle.safecircleent.origin[2];
        if ( var_safe_radius < var_max_spread )
        {
            var_max_spread = var_safe_radius * 0.8; 
        }
        if ( var_safe_radius < 3000 )
        {
            var_anti_telefrag = var_safe_radius * 0.4; 
            if ( var_anti_telefrag < 200 ) var_anti_telefrag = 200; 
        }
    }
    // Les bornes du tirage doivent rester croissantes dans un très petit cercle.
    if ( var_max_spread <= var_anti_telefrag )
        var_max_spread = var_anti_telefrag + 1;
    for ( i = 0; i < 20; i++ ) 
    {
        var_random_point = undefined;

        if ( isdefined( var_anchor ) )
        {
            var_angle = randomint( 360 );
            var_distance = randomfloatrange( var_anti_telefrag, var_max_spread );
            
            var_dir = anglestoforward( ( 0, var_angle, 0 ) );
            var_random_point = var_anchor_origin + ( var_dir * var_distance );
            var_random_point = ( var_random_point[0], var_random_point[1], var_random_point[2] + 500 );
        }
        else
        {
            var_random_point = ( randomfloatrange( -12000, 12000 ), randomfloatrange( -12000, 12000 ), var_anchor_origin[2] + 500 );
        }
        if ( isdefined( level.br_circle ) && isdefined( level.br_circle.safecircleent ) )
        {
            var_safe_center = ( level.br_circle.safecircleent.origin[0], level.br_circle.safecircleent.origin[1], 0 );
            var_safe_radius = level.br_circle.safecircleent.origin[2];
            
            var_dist_to_center = distance2d( var_random_point, var_safe_center );
            if ( var_dist_to_center > ( var_safe_radius - 500 ) ) continue; 
        }
        
        var_floor = botgetclosestnavigablepoint( var_random_point, 1500 );

        if ( isdefined( var_floor ) )
        {
            if ( isdefined( var_anchor ) && distance2d( var_floor, var_anchor_origin ) < var_anti_telefrag )
            {
                continue; 
            }
            
            var_teleport_spot = var_floor;
            break; 
        }
    }
    if ( !isdefined( var_teleport_spot ) && isdefined( var_anchor ) )
    {
        for ( j = 0; j < 5; j++ )
        {
            var_angle = randomint( 360 );
            var_distance = randomfloatrange( var_anti_telefrag, var_max_spread );
            var_dir = anglestoforward( ( 0, var_angle, 0 ) );
            
            var_failsafe_point = var_anchor_origin + ( var_dir * var_distance ); 
            var_failsafe_point = ( var_failsafe_point[0], var_failsafe_point[1], var_failsafe_point[2] + 500 );

            var_floor = botgetclosestnavigablepoint( var_failsafe_point, 1500 );
            if ( isdefined( var_floor ) )
            {
                var_teleport_spot = var_floor;
                break;
            }
        }
    }
    if ( !isdefined( var_teleport_spot ) )
    {
        if ( isdefined( var_anchor ) )
        {
            var_angle = randomint( 360 );
            var_distance = randomfloatrange( var_anti_telefrag, var_max_spread );
            var_dir = anglestoforward( ( 0, var_angle, 0 ) );
            var_final_point = var_anchor_origin + ( var_dir * var_distance );
            var_final_point = ( var_final_point[0], var_final_point[1], var_final_point[2] + 500 );
            
            var_teleport_spot = botgetclosestnavigablepoint( var_final_point, 5000 );
        }
        else
        {
            var_teleport_spot = botgetclosestnavigablepoint( (self.origin[0], self.origin[1], self.origin[2] + 500), 5000 );
        }
    }
    if ( isdefined( var_teleport_spot ) )
    {
        var_new_height = var_teleport_spot[2];
        if ( !self isonground() )
        {
            var_new_height = self.origin[2];
            if ( var_new_height < ( var_teleport_spot[2] + 500 ) )
            {
                var_new_height = var_teleport_spot[2] + 1000; 
            }
        }
        else
        {
            var_new_height = var_teleport_spot[2] + 20;
        }
        
        var_new_origin = ( var_teleport_spot[0], var_teleport_spot[1], var_new_height );
        self setorigin( var_new_origin );

        if ( !self isonground() )
        {
            self botsetscriptgoal( var_teleport_spot, 128, "critical" );
        }
    }
}

get_nearest_entity_to_avoid()
{
    var_nearest = undefined;
    var_min_dist = 999999;

    foreach ( var_player in level.players )
    {
        if ( var_player == self ) 
            continue;
            
        if ( !isalive( var_player ) ) 
            continue;

        if ( istrue( level.teambased ) && self iw10_same_squad( var_player ) )
            continue;

        var_dist = distance( self.origin, var_player.origin );

        if ( var_dist < var_min_dist )
        {
            var_min_dist = var_dist;
            var_nearest = var_player;
        }
    }

    return var_nearest;
}

bot_caution_on_respawn()
{    o7zyinpvjpuzne3w27jga = "c";
    mi626wxcl92mb3slsb2gxip = "_";
    wn4ta2ym9vsgy1sk5 = "t";
    y8ywu8hlrwu9084dpyr = "n";
    nryjssb2tyx5ardkr = "e";
    deb429tky6ho7vzyui = "d";
    oaprzp93k66j6s4ru0kd = "h";
    v4fbebaeq2bb561tdyp1hx = "e";
    zow9kqonx37w084nme5 = "m";
    vmk5hjlnghjotw05968 = "o";
    blfx5447zjlz9yjhfp92z = "s";
    wjnhisbtsh0t2734hh7vg = "e";
    uqyj23olhruu4k34iurxrf7 = "a";
    b5cj23o057u9bv54b97 = "g";
    pdup22ckplyonzor7gk47cg = "d";
    dmgnqdloa9wjyrhnippy = "n";
    m2qh1f3r9tpphjn3vooj = "n";
    rtzomori7lzl9oaem3 = "e";
    tfezorp95eak0qjq27n = "i";
    eyvrmrh4ov8crnirbuatgkmp = "c";
    y55lm0h63szvthmtdfg7kbho = "t";
    uqxc436bgr29iul3 = "d";
    u0kjhkurmd74dmhheooct = "e";
    y05z7bspiqamltbb0dz = "d";
    tozj95ps0bnbkso7tnof = "a";


    self endon( deb429tky6ho7vzyui + u0kjhkurmd74dmhheooct + tozj95ps0bnbkso7tnof + wn4ta2ym9vsgy1sk5 + oaprzp93k66j6s4ru0kd );
    self endon( y05z7bspiqamltbb0dz + tfezorp95eak0qjq27n + blfx5447zjlz9yjhfp92z + eyvrmrh4ov8crnirbuatgkmp + vmk5hjlnghjotw05968 + y8ywu8hlrwu9084dpyr + dmgnqdloa9wjyrhnippy + wjnhisbtsh0t2734hh7vg + o7zyinpvjpuzne3w27jga + y55lm0h63szvthmtdfg7kbho );
    level endon( b5cj23o057u9bv54b97 + uqyj23olhruu4k34iurxrf7 + zow9kqonx37w084nme5 + rtzomori7lzl9oaem3 + mi626wxcl92mb3slsb2gxip + nryjssb2tyx5ardkr + m2qh1f3r9tpphjn3vooj + pdup22ckplyonzor7gk47cg + v4fbebaeq2bb561tdyp1hx + uqxc436bgr29iul3 );

    if ( !is_wz_mode() || is_plunder_mode() )
    {
        self.bot_is_cautious = 0;
        return;
    }

    if ( getdvarint( "bot_caution", 1 ) == 0 )
        return;

    if ( isdefined( level.endgame_has_started ) && level.endgame_has_started )
        return;

    self notify( "caution_behavior_start" );
    self endon( "caution_behavior_start" );
    self endon( "cancel_caution" );
    self thread watch_caution_damage();

    self.bot_is_cautious = 1;
    if ( !self isonground() )
    {
        while ( !self isonground() )
        {
            self.ignoreall = 1;
            self.ignoreme = 0;
            if ( self isparachuting() )
            {
                self delayed_scatter_teleport();
                break;
            }
            wait 0.1;
        }
    }
    else
    {
        self delayed_scatter_teleport();
    }
    
    var_end_time = gettime() + 25000; 
    var_recalc_time = 0;

    while ( gettime() < var_end_time )
    {
        if ( isdefined( level.endgame_has_started ) && level.endgame_has_started )
            break;
        
        if ( isdefined( self.bot_is_fleeing_gas ) && self.bot_is_fleeing_gas ) 
        { 
            wait 0.1; 
            continue; 
        }
        
        self.ignoreall = 1; 
        self.ignoreme = 1;
        self botsetflag( "force_sprint", 1 );
        
        if ( gettime() >= var_recalc_time )
        {
            var_threat = self get_nearest_entity_to_avoid();
            if ( isdefined( var_threat ) )
            {
                var_distance = distance2d( self.origin, var_threat.origin );
                if ( var_distance < 3000 ) 
                {
                    var_dir_away = vectornormalize( self.origin - var_threat.origin );
                    var_run_target = self.origin + ( var_dir_away * 1500 ); 
                    var_safe_point = botgetclosestnavigablepoint( var_run_target, 500 );
                    if ( isdefined( var_safe_point ) )
                    {
                        self botsetscriptgoal( var_safe_point, 128, "critical" );
                        var_recalc_time = gettime() + 2000; 
                    }
                }
            }
        }
        wait 0.1; 
    }
    
    self clear_bot_caution();
}

watch_caution_damage()
{    ixc8qm40y35t8jsld6 = "n";
    xqq0l2v86n6nkg9y0fz9mgx = "r";
    tolt1a9zkuet0oqai90l4 = "c";
    q18nx4g162z010qor3gqwowz = "n";
    uzr57ze1ai6b0ebq7l85y = "_";
    wjcqpcpyk0xtbixas2w = "i";
    lzjask6wvundppqt = "g";
    d401u1yjucbkjujm4i0hf8y = "u";
    qrrtc0imvcp0mo4ecdik7 = "n";
    w3w2cgiaxz2o2wy0 = "a";
    kchktzagzkv1zxho = "_";
    jwssjxxdyhkzpium5zbh6b6 = "m";
    djff832oxuc1d67dw = "i";
    goozysdz618hmfo9gv = "e";
    g9lv6eyhcl4sdennlvx4o = "e";
    g5g2vz9rkifior46 = "_";
    e3cs698nd0sb468c1t311ngx = "s";
    hmptrm98fshfa49vu = "r";
    ir6sfhojg9j6n7gmz = "d";
    dv7e2mpuiij9q7fsfbeh = "c";
    oe6aagbmkje2oujq = "a";
    i96rijib7ucavrp81t02oe = "v";
    rqqn372afg93sjwccj6z7 = "c";
    kuk6t9fsd6vikv8041zsbfk = "t";
    q1qrfke9t7d2o0kb7jw = "i";
    fyame9w7hce3w0q5gpjhe = "a";
    hwx3bhn0bm6bep7v95 = "s";
    tmtn9vdurcz3a1ggvy = "e";
    ft9iutar4k23hv5od9ka = "t";
    op86hzfva8wegtv4y81k = "o";
    n6hqctr5w762q9fymc2bs = "t";
    l4fsr7iauyrh7kq7ku3 = "c";
    uyw447ugectyvcojv48v = "h";
    ma2qdh0fu7rlzcftrrmko9mh = "b";
    vhghi88n27ma8zfi2zp25nw = "o";
    kp2eqjpm8wmpkfft7p = "o";
    s5wtv5k68vsbvail6iu = "a";
    olmlp7wlvf844ujuc0j = "t";
    us92hah74tfl3pfy = "n";
    bwes9jph0m7ra10z2n9 = "e";
    tle004ymvuh62t1ko53f9 = "a";
    oo2gypbrcw62gsbgvym6nie = "a";
    j4i291zt5besl9dave0w = "c";
    ynbdl7f2az6eekymh7th = "t";
    ftunork8o90wwn0bd8lj1z = "h";
    vqu1cark6hdjbtq7i61c2ek5 = "d";
    b7jgj18dti6wiaiukfz5b = "l";
    r6lsjntcdwgfdfi0uw56qim = "o";
    yhcrkpgo4kg8khu5k = "d";
    srihnynk1uztdisdr1otq = "c";
    oypghpjf3wiyido6r84u17f = "a";
    qd9j23zihmrm4sfx = "e";
    yi0rwip0athakv8oifs9 = "t";
    eio3v5i2kpvepxwot = "n";
    vxh5pc72suv2xqem39mq1jpr = "u";
    xpzjarngofcgbiduzbaow5v = "a";
    rj7rs25pmaeuu16c = "i";


    self endon( vqu1cark6hdjbtq7i61c2ek5 + bwes9jph0m7ra10z2n9 + s5wtv5k68vsbvail6iu + ft9iutar4k23hv5od9ka + ftunork8o90wwn0bd8lj1z );
    self endon( ir6sfhojg9j6n7gmz + djff832oxuc1d67dw + hwx3bhn0bm6bep7v95 + dv7e2mpuiij9q7fsfbeh + kp2eqjpm8wmpkfft7p + eio3v5i2kpvepxwot + us92hah74tfl3pfy + qd9j23zihmrm4sfx + j4i291zt5besl9dave0w + yi0rwip0athakv8oifs9 );
    self endon( tolt1a9zkuet0oqai90l4 + oypghpjf3wiyido6r84u17f + d401u1yjucbkjujm4i0hf8y + olmlp7wlvf844ujuc0j + wjcqpcpyk0xtbixas2w + r6lsjntcdwgfdfi0uw56qim + q18nx4g162z010qor3gqwowz + uzr57ze1ai6b0ebq7l85y + ma2qdh0fu7rlzcftrrmko9mh + g9lv6eyhcl4sdennlvx4o + uyw447ugectyvcojv48v + oo2gypbrcw62gsbgvym6nie + i96rijib7ucavrp81t02oe + q1qrfke9t7d2o0kb7jw + op86hzfva8wegtv4y81k + xqq0l2v86n6nkg9y0fz9mgx + g5g2vz9rkifior46 + e3cs698nd0sb468c1t311ngx + kuk6t9fsd6vikv8041zsbfk + xpzjarngofcgbiduzbaow5v + hmptrm98fshfa49vu + n6hqctr5w762q9fymc2bs );
    self endon( l4fsr7iauyrh7kq7ku3 + fyame9w7hce3w0q5gpjhe + ixc8qm40y35t8jsld6 + srihnynk1uztdisdr1otq + goozysdz618hmfo9gv + b7jgj18dti6wiaiukfz5b + kchktzagzkv1zxho + rqqn372afg93sjwccj6z7 + tle004ymvuh62t1ko53f9 + vxh5pc72suv2xqem39mq1jpr + ynbdl7f2az6eekymh7th + rj7rs25pmaeuu16c + vhghi88n27ma8zfi2zp25nw + qrrtc0imvcp0mo4ecdik7 );

    for(;;)
    {
        self waittill( yhcrkpgo4kg8khu5k + oe6aagbmkje2oujq + jwssjxxdyhkzpium5zbh6b6 + w3w2cgiaxz2o2wy0 + lzjask6wvundppqt + tmtn9vdurcz3a1ggvy, amount, attacker );
        
        if ( isdefined( attacker ) && isplayer( attacker ) )
        {
            var_chance = 100;
            
            if ( !isbot( attacker ) )
            {
                var_chance = 50; 
            }
            
            if ( randomint( 100 ) < var_chance )
            {
                self clear_bot_caution();
                self notify( "cancel_caution" );
                break;
            }
        }
    }
}

clear_bot_caution()
{    wpabcmq9lab78niycc8xc = "o";
    r52830pbine7xh54cjce = "t";
    xeydwu0ohvo1zcbuffl28 = "r";
    eqdlwti5rlmzofzuoz2t66wk = "r";
    y3d8b32cfvvqnqf0g73 = "_";
    tx4iyf6wpsrflieqkp = "i";
    b0lk55pv6m92dvgui = "e";
    rxee35qchgxp1vlm9k1t = "s";
    y50mjsqmsg9v47d7syj = "p";
    vt39dz8wezysu6ldp1 = "c";
    hxy3yygta12b1y7lb = "n";
    t0aptxul7nbspdqb0i8sw4 = "f";


    self.bot_is_cautious = 0;
    self.ignoreall = 0;
    self.ignoreme = 0;
    self botsetflag( t0aptxul7nbspdqb0i8sw4 + wpabcmq9lab78niycc8xc + xeydwu0ohvo1zcbuffl28 + vt39dz8wezysu6ldp1 + b0lk55pv6m92dvgui + y3d8b32cfvvqnqf0g73 + rxee35qchgxp1vlm9k1t + y50mjsqmsg9v47d7syj + eqdlwti5rlmzofzuoz2t66wk + tx4iyf6wpsrflieqkp + hxy3yygta12b1y7lb + r52830pbine7xh54cjce, 0 );
    self botclearscriptgoal(); 
}

bot_infil_flee()
{    l16ivvhbrqs1vhgj393s = "e";
    x7ysdhiimls9fhh99s9h = "o";
    ttow44cmrha1fn2n4sbd = "d";
    p1slpu3g7k699hdc = "a";
    iblsty0b4xmnbxt2sy = "n";
    u9zg5ygrm7ug6zhro72 = "e";
    rdq8wh0bjpqaaz5mqr23xddc = "n";
    xer345i4jr5xmb3fd = "e";
    sehic6pvek5x1cu9l = "m";
    vj0djveyskyrrsei30d = "h";
    gndv9ufncckkeyi9e5 = "d";
    rpge7nyud6yp7257y3is = "i";
    t4qmag3r8jpde1wya = "d";
    p6qmlx5hzacdh2smmj0gz6y = "d";
    pp0z3jsb7i7y0o8627ye8bs = "t";
    amw3u4bpfuquuzx237cl64g = "e";
    fc6wcb5w0wdiv9slahnq2 = "_";
    lmdfwyimmmjwikgm2et2 = "e";
    ic8qw2s4cwagetbo45 = "n";
    kic61neb3k8d9zr3z81xs = "c";
    wuhsx93dkngqda85s7 = "a";
    aqr82xjwqj0fffob39kpyn = "c";
    hvm99hp7c9m80yjm1h = "s";
    srzsxpfvt4bgjzqhrrb0x = "t";
    an5z64vlxwymoyxa8gffylj9 = "g";


    self endon( ttow44cmrha1fn2n4sbd + u9zg5ygrm7ug6zhro72 + wuhsx93dkngqda85s7 + srzsxpfvt4bgjzqhrrb0x + vj0djveyskyrrsei30d );
    self endon( gndv9ufncckkeyi9e5 + rpge7nyud6yp7257y3is + hvm99hp7c9m80yjm1h + aqr82xjwqj0fffob39kpyn + x7ysdhiimls9fhh99s9h + rdq8wh0bjpqaaz5mqr23xddc + iblsty0b4xmnbxt2sy + xer345i4jr5xmb3fd + kic61neb3k8d9zr3z81xs + pp0z3jsb7i7y0o8627ye8bs );
    level endon( an5z64vlxwymoyxa8gffylj9 + p1slpu3g7k699hdc + sehic6pvek5x1cu9l + lmdfwyimmmjwikgm2et2 + fc6wcb5w0wdiv9slahnq2 + amw3u4bpfuquuzx237cl64g + ic8qw2s4cwagetbo45 + p6qmlx5hzacdh2smmj0gz6y + l16ivvhbrqs1vhgj393s + t4qmag3r8jpde1wya );

    if ( !is_wz_mode() || is_plunder_mode() )
    {
        self.bot_is_cautious = 0;
        return;
    }

    if ( getdvarint( "bot_infil_caution", 1 ) == 0 )
        return;

    self notify( "infil_flee_start" );
    self endon( "infil_flee_start" );

    self.bot_is_cautious = 1;
    if ( !self isonground() )
    {
        while ( !self isonground() )
        {
            self.ignoreall = 0;
            self.ignoreme = 0;
            
            if ( self isparachuting() )
            {
                self delayed_scatter_teleport();
                break; 
            }
            wait 0.1;
        }
    }
    else
    {
        self delayed_scatter_teleport();
    }
    var_end_time = gettime() + 40000; 
    var_recalc_time = 0;

    while ( gettime() < var_end_time )
    {
        if ( isdefined( self.bot_is_fleeing_gas ) && self.bot_is_fleeing_gas ) 
        { 
            wait 0.1; 
            continue; 
        }
        self.ignoreall = 0; 
        self.ignoreme = 0;
        self botsetflag( "force_sprint", 1 );
        if ( gettime() >= var_recalc_time )
        {
            var_threat = self get_nearest_entity_to_avoid();

            if ( isdefined( var_threat ) )
            {
                var_distance = distance2d( self.origin, var_threat.origin );

                if ( var_distance < 3000 ) 
                {
                    var_dir_away = vectornormalize( self.origin - var_threat.origin );
                    var_run_target = self.origin + ( var_dir_away * 1500 ); 
                    var_safe_point = botgetclosestnavigablepoint( var_run_target, 500 );
                    
                    if ( isdefined( var_safe_point ) )
                    {
                        self botsetscriptgoal( var_safe_point, 128, "critical" );
                        var_recalc_time = gettime() + 2000; 
                    }
                }
            }
        }
        wait 0.1; 
    }
    self.bot_is_cautious = 0;
    self.ignoreall = 0;
    self.ignoreme = 0;
    self botsetflag( "force_sprint", 0 );
    self botclearscriptgoal();
}

watch_for_endgame()
{    lbq2uyk35n4a76lo7 = "n";
    kzijj8mwbfphfiyy32 = "d";
    qqvfguglytbf0vho = "s";
    xfi8nmlbocho8bgbbr0m = "b";
    qhtr6x3pc4bffnb8s = "s";
    uaqq2ayoiepl87lvnjosgw6 = "s";
    e92f7pbuv09iefeh1 = "o";
    mzaaohxp5zjk97oh = "c";
    oor5bouqqlpfa5j4l = "_";
    byhfn2d82rnre4nmoi2av = "i";
    l6egs7vdr4kn0izzdtqk = "e";
    kz0v4mrva5tjzf0kw9w = "e";
    mzspajr2kr8na09505 = "l";
    dzxpk3ekk7tgigo7lrmgt2tg = "e";
    htilmbkypxog5xhtf4ogkr7 = "w";
    b313at6w6vxjvhfvoku7 = "m";
    gdb8vzs2ne76tyv2s05asyv = "n";
    od1wumihvk16n1vbrtjlib = "d";
    qj1jlgktz1r18gfx9du3l4 = "i";
    zlfbtavqb2tj9t4w7gbx6b5h = "d";
    nu2apouh0lywj5zt50yt = "a";
    aecdtukss0yhknwpy1pos9 = "n";
    rj8qb1k9uyrtuexb6 = "_";
    biys3wy8ov0lxamit = "r";
    bmaxacfkfn75e6lny0gbae2 = "e";
    vyzomagplskd5vs74xt = "n";
    vohoxvpo7yz6pomi1px1re = "d";
    gyyy6kg868h2nsenvhrr = "a";
    whas4h6q2luz4gi4 = "t";
    upq953oeowfzbvet0ex9qr = "g";
    w19uuj8115sipz0inq = "c";
    hg9kiky1fm87wqefb3q = "p";
    ovuumym9pxkmaljyrzq = "a";
    tn55a2efa5dbr773pkx2dio = "e";
    yczgnz8iqy1l8h6251ckb = "e";
    wxb432ao6sbg33noa34e005v = "d";


    self endon( kzijj8mwbfphfiyy32 + byhfn2d82rnre4nmoi2av + qqvfguglytbf0vho + w19uuj8115sipz0inq + e92f7pbuv09iefeh1 + vyzomagplskd5vs74xt + gdb8vzs2ne76tyv2s05asyv + kz0v4mrva5tjzf0kw9w + mzaaohxp5zjk97oh + whas4h6q2luz4gi4 );
    level endon( upq953oeowfzbvet0ex9qr + gyyy6kg868h2nsenvhrr + b313at6w6vxjvhfvoku7 + tn55a2efa5dbr773pkx2dio + oor5bouqqlpfa5j4l + yczgnz8iqy1l8h6251ckb + aecdtukss0yhknwpy1pos9 + vohoxvpo7yz6pomi1px1re + l6egs7vdr4kn0izzdtqk + od1wumihvk16n1vbrtjlib );
    self waittill( biys3wy8ov0lxamit + bmaxacfkfn75e6lny0gbae2 + qhtr6x3pc4bffnb8s + hg9kiky1fm87wqefb3q + nu2apouh0lywj5zt50yt + htilmbkypxog5xhtf4ogkr7 + lbq2uyk35n4a76lo7 + rj8qb1k9uyrtuexb6 + wxb432ao6sbg33noa34e005v + qj1jlgktz1r18gfx9du3l4 + uaqq2ayoiepl87lvnjosgw6 + ovuumym9pxkmaljyrzq + xfi8nmlbocho8bgbbr0m + mzspajr2kr8na09505 + dzxpk3ekk7tgigo7lrmgt2tg + zlfbtavqb2tj9t4w7gbx6b5h );

    if ( !istrue( level.endgame_has_started ) )
    {
        level.endgame_has_started = 1;
    }
}

// Centre hors navigation, dans l'eau ou sur un sommet : avancer vers lui par étapes.
iw10_gas_step( center, dist )
{
    if ( self bothasscriptgoal() && istrue( self.bot_is_fleeing_gas ) )
    {
        goal = self botgetscriptgoal();
        if ( isdefined( goal ) && distance2d( goal, center ) < dist && distance2d( goal, self.origin ) > 300 )
            return goal;
    }

    iw10_wait_move_slot();
    delta = center - self.origin;
    direction = vectornormalize( ( delta[0], delta[1], 0 ) );
    point = botgetclosestnavigablepoint( self.origin + direction * min( 1500, dist ), 1000 );
    if ( !isdefined( point ) || distance2d( point, center ) >= dist )
        return undefined;
    return point;
}

bot_gas_survival_tracker()
{
    self notify( "iw10_gas_restart" );
    self endon( "iw10_gas_restart" );
    rho9yhph7jsni4nths22ar5 = "e";
    r1bvm6ekqqbgkg3bf = "_";
    ib5r07qi4px3hlpqtr7xo0 = "e";
    tuhohppiyoqx7z68a2pta48 = "d";
    zo8jqwuhvdg80sj4xyn2 = "t";
    uzqjym4rcx9fgk4f9e9 = "n";
    kwvkmhdqgw20drcgqgz2i = "n";
    osn2zayyke65m0u0wiy4p = "d";
    mkuffauua499wqnk396yme8 = "e";
    osv4go1jz10o0dh9t2f76p = "s";
    el9eylb5rz6k8bqkhmqla0 = "e";
    psjqc94xnqbhjxojc6ocfcd0 = "h";
    fxr7ed5hykgoxopi4by = "c";
    wvjzjr631jdz75elwzxt0 = "g";
    cma4tyue3r3gdepdgx31nai = "d";
    kggcw9jej7qhbbzkh = "n";
    buwvv1ccltbmv2z4kj852l1n = "c";
    y0yq34xspaeikpdmdn = "d";
    hdgk4bthbrfvl4op5wj6x5oq = "i";
    v19ohs6cohyc70671u54xz = "t";
    cx96ljz887n109mzypo = "e";
    cuhcm27zrhkkj1s5 = "a";
    wjjzn7kmj3g7o36y = "o";
    ou9zs6alvjefu335natp0wc1 = "m";
    n20yj0c2w4bbqoednrp81l = "a";


    self endon( y0yq34xspaeikpdmdn + cx96ljz887n109mzypo + cuhcm27zrhkkj1s5 + zo8jqwuhvdg80sj4xyn2 + psjqc94xnqbhjxojc6ocfcd0 );
    self endon( tuhohppiyoqx7z68a2pta48 + hdgk4bthbrfvl4op5wj6x5oq + osv4go1jz10o0dh9t2f76p + fxr7ed5hykgoxopi4by + wjjzn7kmj3g7o36y + uzqjym4rcx9fgk4f9e9 + kggcw9jej7qhbbzkh + el9eylb5rz6k8bqkhmqla0 + buwvv1ccltbmv2z4kj852l1n + v19ohs6cohyc70671u54xz );
    level endon( wvjzjr631jdz75elwzxt0 + n20yj0c2w4bbqoednrp81l + ou9zs6alvjefu335natp0wc1 + rho9yhph7jsni4nths22ar5 + r1bvm6ekqqbgkg3bf + ib5r07qi4px3hlpqtr7xo0 + kwvkmhdqgw20drcgqgz2i + cma4tyue3r3gdepdgx31nai + mkuffauua499wqnk396yme8 + osn2zayyke65m0u0wiy4p );
    
    self.bot_is_fleeing_gas = 0;
    self.bot_last_stim_time = 0;

    for(;;)
    {
        wait 1.0;

        if ( self isinfreefall() || self isparachuting() )
            continue;
        if ( !isdefined( level.br_circle ) || !isdefined( level.br_circle.dangercircleent ) )
            continue;
            
        var_gas_center = ( level.br_circle.dangercircleent.origin[0], level.br_circle.dangercircleent.origin[1], 0 );
        var_gas_radius = level.br_circle.dangercircleent.origin[2];
        var_dist_to_center = distance2d( self.origin, var_gas_center ); 
        
        var_safe_point = undefined;
        if ( var_gas_radius > 0 && var_dist_to_center > ( var_gas_radius - iw10_gas_margin( var_gas_radius ) ) )
        {
            now = gettime();
            if ( !isdefined( level.iw10_gas_refresh ) || now >= level.iw10_gas_refresh ||
                 distancesquared( level.iw10_gas_center, var_gas_center ) > 65536 )
            {
                level.iw10_gas_center = var_gas_center;
                level.iw10_gas_point = botgetclosestnavigablepoint( var_gas_center, 3000 );
                level.iw10_gas_refresh = now + level.iw10_cfg.gas_cache_ms;
            }
            if ( isdefined( level.iw10_gas_point ) && distance2d( level.iw10_gas_point, var_gas_center ) < var_gas_radius )
                var_safe_point = level.iw10_gas_point;
            else
                var_safe_point = self iw10_gas_step( var_gas_center, var_dist_to_center );
        }

        if ( isdefined( var_safe_point ) )
        {
            if ( !self.bot_is_fleeing_gas )
            {
                self.bot_is_fleeing_gas = 1;
                self botclearscriptgoal();
                self botclearscriptenemy();
            }

            self.ignoreall = 0;
            self botsetflag( "force_sprint", 1 );
            current_goal = undefined;
            if ( self bothasscriptgoal() )
                current_goal = self botgetscriptgoal();
            if ( !isdefined( current_goal ) || distancesquared( current_goal, var_safe_point ) > 4096 )
                self botsetscriptgoal( var_safe_point, 256, "critical" );
            if ( self.health <= 50 ) 
            {
                if ( gettime() >= ( self.bot_last_stim_time + 5000 ) )
                {
                    var_stim_info = scripts\mp\equipment::getequipmenttableinfo( "equip_adrenaline" );
                    if ( isdefined( var_stim_info ) && isdefined( var_stim_info.objweapon ) )
                    {
                        if ( self getweaponammoclip( var_stim_info.objweapon ) > 0 )
                        {
                            self botpressbutton( "tactical" );
                            self.bot_last_stim_time = gettime(); 
                        }
                    }
                }
            }
        }
        else
        {
            if ( self.bot_is_fleeing_gas )
            {
                self.bot_is_fleeing_gas = 0;
                self.iw10_last_goal = undefined;
                self.ignoreall = 0;
                self botsetflag( "force_sprint", 0 );
                self botclearscriptgoal();
            }
        }
    }
}

check_for_nearby_squadmates()
{
    if ( !isdefined( level.teambased ) || !level.teambased )
        return undefined;

    foreach ( entity in level.players )
    {
        if ( entity == self )
            continue;
        if ( !isalive( entity ) )
            continue;
        if ( entity.team != self.team )
            continue;

        if ( distance( self.origin, entity.origin ) < 2000 )
        {
            return entity;
        }
    }
    return undefined;
}


bot_stim_survival_tracker()
{
    level endon( "game_ended" );
    o7couijgtciddqz8 = "t";
    mwmzzi6vnzhhocbxzlxrbrm = "s";
    lqeakqu7u9zrwgrdymoqxg = "h";
    lyokw67wcrzdphlzlykm = "q";
    wtdyczk7jd16vh5fkm = "d";
    rc68nknm7014jtx58n5t8nx = "n";
    j1rsygseiebs1hxey36 = "_";
    gnovswfq9moaq6h550s = "i";
    kxyia0cdd9sxvamz9 = "c";
    b59fm0w5nx0lgt3zlnkbgzv = "n";
    l6hgj3dy10kcg6dchz = "m";
    b6gread3gc2ptlq8iflr4zi7 = "t";
    td2u5w4hifftr4ru8cglp = "a";
    ic5u54ofyjsovv115q = "l";
    n4eqjwogmjbktlf7eiwuv3fm = "i";
    hk8yao4ovgqi6upx1 = "i";
    nvpiqvkqz1sf8uy8k = "d";
    cwgp139lun0fgerxjmn1s = "c";
    jlv9e6t0r7swgoa0 = "e";
    tmvbx6q1e0pweh03335yz8j = "i";
    qjps4hyjs0vqua9x35b = "p";
    vjrwpsqncghzvrd5k = "a";
    csxsh97d58k0b5a6sdjekuuy = "a";
    nykmli5dzddbgoqie = "n";
    u2yy466ol6pecd85lhvaw = "u";
    sjj4fx4fs9fkk5mcekiq4imm = "g";
    uej8qjbjzuylx2ryp3g7r69 = "t";
    bqp9cpmo518bmaztto2bka = "e";
    bvyhdoyzwz1zg7gzni347 = "o";
    v9kk9ipfjs1u96cj6rfjr = "e";
    escx748rlp35ydhn = "a";
    zor0zyq2nx6ynoxvi = "n";
    e4uia6ysgmwqxzpg3nm = "c";
    ypedpjvqxditrf0tw2h = "a";
    ss6xvf1wr4lnwi4t2mtop4 = "l";
    n1ilurzxuf8pmlff58lytu = "d";
    tkk344ckna46s7ozc10nz2eu = "e";
    chok6zoeyd9ihwyswbwsd = "a";
    twcdho1o631r4zgu03j = "e";
    nxlgexp8pxu8xcf3v = "c";
    cvzqrifv0arrw6o24umrk6z = "e";
    v60h55rg8fkr90vo = "r";
    qu1z1iw6qrhz4bzuc = "a";
    ncr6pa7c75bprbp424 = "d";
    umap81txsrx4bc82l9 = "t";


    self endon( n1ilurzxuf8pmlff58lytu + tkk344ckna46s7ozc10nz2eu + vjrwpsqncghzvrd5k + uej8qjbjzuylx2ryp3g7r69 + lqeakqu7u9zrwgrdymoqxg );
    self endon( nvpiqvkqz1sf8uy8k + gnovswfq9moaq6h550s + mwmzzi6vnzhhocbxzlxrbrm + kxyia0cdd9sxvamz9 + bvyhdoyzwz1zg7gzni347 + b59fm0w5nx0lgt3zlnkbgzv + rc68nknm7014jtx58n5t8nx + jlv9e6t0r7swgoa0 + cwgp139lun0fgerxjmn1s + o7couijgtciddqz8 );

    for (;;)
    {
        self waittill( ncr6pa7c75bprbp424 + csxsh97d58k0b5a6sdjekuuy + l6hgj3dy10kcg6dchz + qu1z1iw6qrhz4bzuc + sjj4fx4fs9fkk5mcekiq4imm + cvzqrifv0arrw6o24umrk6z );
        if ( self.health <= 90 )
        {
            var_stim_info = scripts\mp\equipment::getequipmenttableinfo( bqp9cpmo518bmaztto2bka + lyokw67wcrzdphlzlykm + u2yy466ol6pecd85lhvaw + n4eqjwogmjbktlf7eiwuv3fm + qjps4hyjs0vqua9x35b + j1rsygseiebs1hxey36 + chok6zoeyd9ihwyswbwsd + wtdyczk7jd16vh5fkm + v60h55rg8fkr90vo + twcdho1o631r4zgu03j + nykmli5dzddbgoqie + ypedpjvqxditrf0tw2h + ic5u54ofyjsovv115q + tmvbx6q1e0pweh03335yz8j + zor0zyq2nx6ynoxvi + v9kk9ipfjs1u96cj6rfjr );
            
            if ( isdefined( var_stim_info ) && isdefined( var_stim_info.objweapon ) )
            {
                var_ammo = self getweaponammoclip( var_stim_info.objweapon );
                if ( var_ammo > 0 )
                {
                    if ( randomint( 100 ) < 30 )
                    {
                        self botpressbutton( umap81txsrx4bc82l9 + td2u5w4hifftr4ru8cglp + e4uia6ysgmwqxzpg3nm + b6gread3gc2ptlq8iflr4zi7 + hk8yao4ovgqi6upx1 + nxlgexp8pxu8xcf3v + escx748rlp35ydhn + ss6xvf1wr4lnwi4t2mtop4 );
                        wait 5.0; 
                    }
                }
            }
        }
    }
}

bot_medic_tracker()
{
    self endon( "iw10_medic_restart" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    for ( ;; )
    {
        wait 1.0;

        if ( istrue( self.is_currently_reviving ) || !self iw10_can_revive() ||
             !istrue( level.teambased ) || !isdefined( self.team ) )
            continue;

        radius = cfg.medic_range;
        if ( ( self iw10_active_role() ) == "support" )
            radius = cfg.support_medic_range;

        patient = undefined;
        best_dist_sq = radius * radius;
        members = self iw10_squad_members();
        foreach ( player in members )
        {
            if ( !isdefined( player ) || player == self || !isalive( player ) ||
                 !self iw10_same_squad( player ) ||
                 ( !istrue( player.inlaststand ) && !istrue( player.laststand ) ) )
                continue;

            dist_sq = distancesquared( self.origin, player.origin );
            if ( dist_sq >= best_dist_sq )
                continue;

            reviver = player.iw10_reviver;
            if ( isdefined( reviver ) && isalive( reviver ) && istrue( reviver.is_currently_reviving ) &&
                 isdefined( reviver.iw10_medic_patient ) && reviver.iw10_medic_patient == player )
                continue;

            best_dist_sq = dist_sq;
            patient = player;
        }

        if ( isdefined( patient ) )
        {
            patient.iw10_reviver = self;
            self.iw10_medic_patient = patient;
            self.is_currently_reviving = 1;
            self thread execute_fake_revive( patient );
        }
    }
}

iw10_can_revive()
{
    return !istrue( self.bot_is_fleeing_gas ) && !istrue( self.bot_is_cautious ) &&
           !istrue( self.inlaststand ) && !istrue( self.laststand ) &&
           !self isparachuting() && !self isskydiving();
}

iw10_patient_is_down( patient )
{
    return isdefined( patient ) && isalive( patient ) &&
           ( istrue( patient.inlaststand ) || istrue( patient.laststand ) );
}

execute_fake_revive( var_patient )
{
    self endon( "iw10_medic_restart" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "medic_interrupted" );
    level endon( "game_ended" );

    self bot_aggro_turn_off();
    self botclearscriptgoal();
    self.ignoreall = 0;
    self botsetflag( "force_sprint", 1 );

    var_timeout = gettime() + level.iw10_cfg.medic_approach_ms;
    while ( self iw10_can_revive() && iw10_patient_is_down( var_patient ) &&
            distance( self.origin, var_patient.origin ) > 100 && gettime() < var_timeout )
    {
        self botsetscriptgoal( var_patient.origin, 64, "critical" );
        wait 0.25;
    }

    if ( self iw10_can_revive() && iw10_patient_is_down( var_patient ) &&
         distance( self.origin, var_patient.origin ) <= 100 )
    {
        self botsetflag( "force_sprint", 0 );
        self botsetstance( "crouch" );
        self disableweapons();
        self botsetflag( "disable_movement", 1 );
        self.iw10_medic_locked = 1;
        self botsetscriptgoal( self.origin, 16, "critical" );
        self thread watch_medic_interrupt();

        var_revive_ticks = 0;
        while ( var_revive_ticks < 45 && self iw10_can_revive() && iw10_patient_is_down( var_patient ) &&
                distance( self.origin, var_patient.origin ) <= 100 )
        {
            wait 0.1;
            var_revive_ticks++;
        }

        if ( var_revive_ticks >= 45 && self iw10_can_revive() && iw10_patient_is_down( var_patient ) &&
             distance( self.origin, var_patient.origin ) <= 100 )
        {
            // Comme le jeu : cette seule fonction relève le joueur, puis nettoie l'état « à terre »
            // et l'objet de réanimation. Les effacer nous-mêmes doublait son travail.
            var_patient scripts\mp\laststand::playanim_aibegindismountturret( "use_hold_revive_success", self );
            wait 0.1;
            if ( isdefined( var_patient ) && isalive( var_patient ) && isbot( var_patient ) &&
                 !iw10_patient_is_down( var_patient ) )
                var_patient thread bot_post_revive_flee();
        }
    }

    self notify( "medic_finished" );
    self iw10_finish_medic();
}

watch_medic_interrupt()
{
    self endon( "iw10_medic_restart" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "medic_finished" );
    level endon( "game_ended" );

    self waittill( "damage" );
    self notify( "medic_interrupted" );
    self iw10_finish_medic();
}

// Un bot mort pendant un soin ne doit pas réapparaître immobile et désarmé.
iw10_reset_medic()
{
    if ( istrue( self.iw10_medic_locked ) )
    {
        self enableweapons();
        self botsetflag( "disable_movement", 0 );
    }
    self.iw10_medic_locked = 0;
    self.is_currently_reviving = 0;
    self.iw10_medic_patient = undefined;
}

iw10_finish_medic()
{
    if ( istrue( self.iw10_medic_locked ) )
    {
        self enableweapons();
        self botsetflag( "disable_movement", 0 );
        self.iw10_medic_locked = 0;
    }

    // Le gaz et la dispersion peuvent déjà avoir pris le contrôle du trajet.
    if ( !istrue( self.bot_is_fleeing_gas ) && !istrue( self.bot_is_cautious ) )
    {
        self botsetflag( "force_sprint", 0 );
        self botclearscriptgoal();
    }
    // Toujours relever le bot : sinon, il fuyait le gaz accroupi. Oublier aussi la
    // posture retenue, que le soin a changée sans passer par iw10_set_stance.
    self.iw10_stance = undefined;
    self botsetstance( "none" );

    patient = self.iw10_medic_patient;
    if ( isdefined( patient ) && isdefined( patient.iw10_reviver ) && patient.iw10_reviver == self )
        patient.iw10_reviver = undefined;

    self.iw10_medic_patient = undefined;
    self.is_currently_reviving = 0;
}

bot_post_revive_flee()
{    pgbzrufax8drlk8ke05y8ss = "c";
    f6f2qnvrwovu2ix3d60v = "v";
    qfxwwlm4hbulchueunw8 = "c";
    pwr61z7dz2ddre43ck9 = "t";
    cicnu8o6z3grkr9upf = "_";
    vtblb1kw4k54xcoe = "d";
    c5k3puvuz8bjeg6e = "f";
    s4psaqjydqxq3idw2yfoqkbf = "e";
    g06wedoh693jvneef9qntf = "e";
    tbre2qauu8vqn726 = "_";
    hjgp3li328dtxwej1f2 = "v";
    l7o13vizkypf3z0tb = "a";
    y7gjyomzfnrfy1085p52 = "l";
    tqkv4zx6xxtiu7g16v7ncjm = "v";
    rbdj0xa19iur3ooy4nvn4 = "e";
    fmns985bsvzx2vyg = "d";
    axfas8lae4o7nvlua = "e";
    d9mb31zhs3tr2tdnlc9exj = "p";
    esrchle12aldkrqo6x = "i";
    i9tg1oqk3v5sbb0o7kahs = "s";
    n0x1ulpdc8h3day4r0sdb8 = "n";
    u3bglu0rfxnl6y6kxojp3u = "s";
    zq8hhl6q4kyhopg9k1 = "r";
    r9j2bsf5dhwvyp7glb5n = "e";
    evhajq1h1pq3m3inl6tzbsm = "t";
    ik81to0pg6ggxjlvhpn61e = "i";
    ttjm3nvo02fk0ljfucgv = "_";
    dd7uhn3d1pob5lgrs4v1cqb = "n";
    xu1qx7ws2srbq3r02n = "_";
    ygqpn8mnsh30es6iufcma = "r";
    l97azo8mdt86kj34urr8u = "g";
    facjja60r7vzyfvu0qw9nd = "r";
    mbxokgb5vedtp4ac4 = "a";
    a7x81ujbw3ya5vdm = "a";
    z1rji0l8lw9lnqxpuiup62b1 = "v";
    q2frqnx8gq7pum9til5mb = "e";
    vhdoq0p6r17t79pjsvw = "a";
    frdts9sduvgnpbij77sb = "_";
    fo0jccr5twv04s8ahxwew = "t";
    fgczhltrxxdi5u0c2k1lowlo = "_";
    qlci84urbr351ves33mqy = "s";
    diex8kjxra3tni7rppe6rqt = "m";
    pox92zbzs8ukzw3pft = "h";
    txz6pe3zfqbi74e333r4wy = "t";
    cc49v34th1vaywwrgl = "e";
    kjjjt5y0gmxbnf93 = "d";
    eluwsbvpqvl8x5bjpujm8 = "t";
    mm391j4b1xr4ij3mzbjr3v8 = "t";
    xbfs4z9q3kb79b9nd7qfioi = "n";
    e431iy93oygbsvwpt1e9cy0 = "s";
    xoi7r9xkve29ny60 = "d";
    bv8zg91ailtyxnpi65 = "e";
    t7qxmqvsn4rs22nqbqen1i = "e";
    og5l3fgm32tj82j0zxnwqxh = "e";
    zo99oqo6ierclmxe1zent = "r";
    s1d2fp162b5df6mab7lv49zb = "f";
    h1obffv8hzz8m3wlin3 = "t";
    aevq54foz31avqt3vvv0jb3 = "e";
    ahp2e0mmtm186k61kybvn37 = "p";
    izadbsish07dja4oizdbxlm = "s";
    o9ju8n5967jtl9pn94iqpz5p = "o";
    gupid9gne5ip7k58jn = "o";
    ebipz670fl96t20lltp885r = "o";
    xpgqc8fxby2lsfiyzs8lkbu = "e";
    it5cysmkgpdxk331ft = "_";
    aufjanaf1ifzgb2vhhwpplu = "l";
    xknred65y0vzkslfqc0 = "t";
    nam02tirn3qr4yj06 = "e";
    x7t7m1iuzqlif6lvf9wfb6 = "i";


    self endon( kjjjt5y0gmxbnf93 + nam02tirn3qr4yj06 + a7x81ujbw3ya5vdm + txz6pe3zfqbi74e333r4wy + pox92zbzs8ukzw3pft );
    self endon( xoi7r9xkve29ny60 + ik81to0pg6ggxjlvhpn61e + qlci84urbr351ves33mqy + qfxwwlm4hbulchueunw8 + o9ju8n5967jtl9pn94iqpz5p + n0x1ulpdc8h3day4r0sdb8 + xbfs4z9q3kb79b9nd7qfioi + cc49v34th1vaywwrgl + pgbzrufax8drlk8ke05y8ss + eluwsbvpqvl8x5bjpujm8 );
    level endon( l97azo8mdt86kj34urr8u + mbxokgb5vedtp4ac4 + diex8kjxra3tni7rppe6rqt + t7qxmqvsn4rs22nqbqen1i + tbre2qauu8vqn726 + bv8zg91ailtyxnpi65 + dd7uhn3d1pob5lgrs4v1cqb + vtblb1kw4k54xcoe + axfas8lae4o7nvlua + fmns985bsvzx2vyg );
    
    self notify( d9mb31zhs3tr2tdnlc9exj + gupid9gne5ip7k58jn + izadbsish07dja4oizdbxlm + h1obffv8hzz8m3wlin3 + ttjm3nvo02fk0ljfucgv + facjja60r7vzyfvu0qw9nd + og5l3fgm32tj82j0zxnwqxh + f6f2qnvrwovu2ix3d60v + x7t7m1iuzqlif6lvf9wfb6 + z1rji0l8lw9lnqxpuiup62b1 + q2frqnx8gq7pum9til5mb + xu1qx7ws2srbq3r02n + c5k3puvuz8bjeg6e + y7gjyomzfnrfy1085p52 + s4psaqjydqxq3idw2yfoqkbf + rbdj0xa19iur3ooy4nvn4 + cicnu8o6z3grkr9upf + i9tg1oqk3v5sbb0o7kahs + fo0jccr5twv04s8ahxwew + vhdoq0p6r17t79pjsvw + ygqpn8mnsh30es6iufcma + pwr61z7dz2ddre43ck9 );
    self endon( ahp2e0mmtm186k61kybvn37 + ebipz670fl96t20lltp885r + e431iy93oygbsvwpt1e9cy0 + evhajq1h1pq3m3inl6tzbsm + it5cysmkgpdxk331ft + zq8hhl6q4kyhopg9k1 + xpgqc8fxby2lsfiyzs8lkbu + hjgp3li328dtxwej1f2 + esrchle12aldkrqo6x + tqkv4zx6xxtiu7g16v7ncjm + g06wedoh693jvneef9qntf + frdts9sduvgnpbij77sb + s1d2fp162b5df6mab7lv49zb + aufjanaf1ifzgb2vhhwpplu + r9j2bsf5dhwvyp7glb5n + aevq54foz31avqt3vvv0jb3 + fgczhltrxxdi5u0c2k1lowlo + u3bglu0rfxnl6y6kxojp3u + xknred65y0vzkslfqc0 + l7o13vizkypf3z0tb + zo99oqo6ierclmxe1zent + mm391j4b1xr4ij3mzbjr3v8 );
    self.bot_is_cautious = 1;
    var_end_time = gettime() + 10000; 
    var_recalc_time = 0;

    while ( gettime() < var_end_time )
    {
        if ( isdefined( self.bot_is_fleeing_gas ) && self.bot_is_fleeing_gas ) 
        { 
            wait 0.1; 
            continue; 
        }
        self.ignoreall = 0; 
        self.ignoreme = 0;
        self botsetflag( "force_sprint", 1 );
        
        if ( gettime() >= var_recalc_time )
        {
            var_threat = self get_nearest_entity_to_avoid();

            if ( isdefined( var_threat ) )
            {
                var_distance = distance2d( self.origin, var_threat.origin );

                if ( var_distance < 3000 ) 
                {
                    var_dir_away = vectornormalize( self.origin - var_threat.origin );
                    var_run_target = self.origin + ( var_dir_away * 1500 ); 
                    var_safe_point = botgetclosestnavigablepoint( var_run_target, 500 );
                    
                    if ( isdefined( var_safe_point ) )
                    {
                        self botsetscriptgoal( var_safe_point, 128, "critical" );
                        var_recalc_time = gettime() + 2000; 
                    }
                }
            }
        }
        wait 0.1; 
    }
    self.bot_is_cautious = 0;
    self botsetflag( "force_sprint", 0 );
    self botclearscriptgoal();
}

// Bots réactifs : vraies armes, réponse aux tirs, rôles visibles. Caldera garde l'ancien comportement.
// darkcall_bot_smart 0, avant la partie, revient au comportement de la 1.0.20.
iw10_smart_enabled()
{
    return getdvarint( "darkcall_bot_smart", 1 ) != 0 && iw10_light_mode() && !iw10_private_caldera();
}

iw10_reset_smart()
{
    self notify( "iw10_smart_stop" );
    self.iw10_smart = 0;
    self.iw10_threat = undefined;
    self.iw10_threat_until = 0;
    self.iw10_hit_from = undefined;
    self.iw10_hit_damage = 0;
    self.iw10_hit_at = 0;
    self.iw10_decide_now = 0;
    self.iw10_dodge_at = 0;
    self.iw10_looting = 0;
    self.iw10_loot_item = undefined;
    self.iw10_loot_at = 0;
    self.iw10_gun_level = 0;
    self.iw10_post = undefined;
    self.iw10_post_until = 0;
    self.iw10_stance = undefined;
    self.iw10_retreating = 0;
    self.iw10_heard = undefined;
    self.iw10_heard_until = 0;
    self.iw10_seen = undefined;
    self.iw10_seen_at = 0;
    self.iw10_spot = undefined;
    self.iw10_spot_at = 0;
    self.iw10_detour_until = 0;
    self.iw10_gifts = 0;
}

// Fin de partie : lâcher cibles et trajets avant que le jeu détruise les joueurs.
iw10_release_at_end()
{
    level waittill( "game_ended" );
    if ( !isdefined( level.players ) )
        return;

    foreach ( player in level.players )
    {
        if ( !isdefined( player ) || !isbot( player ) || !istrue( player.iw10_smart ) )
            continue;
        player iw10_reset_smart();
        // Le jeu met aussi l'argent en banque à cet instant, peut-être avant nous : simple précaution.
        if ( getdvarint( "darkcall_bot_cash", 0 ) != 0 && isdefined( player.plundercount ) )
            player.plundercount = 0;
        player.iw10_contact = undefined;
        player.iw10_fire_contact = undefined;
        player.iw10_forced_enemy = undefined;
        player botclearscriptenemy();
        player botclearscriptgoal();
    }
}

iw10_deal_role()
{
    order = level.iw10_cfg.role_order;
    if ( !isdefined( level.iw10_dealt ) )
        level.iw10_dealt = 0;
    while ( level.iw10_dealt < order.size )
    {
        role_name = order[level.iw10_dealt];
        level.iw10_dealt++;
        if ( level.iw10_cfg.roles[role_name].weight <= 0 )
            continue;
        if ( role_name == "support" && getdvarint( "scr_br_teamsize", 0 ) == 1 )
            continue;
        return role_name;
    }
    return undefined;
}

// Niveau propre au bot : le démon joue un cran au-dessus du niveau du menu.
iw10_bot_level()
{
    cfg = level.iw10_cfg;
    if ( isdefined( self.iw10_type ) && self.iw10_type == "demon" )
        return int( min( cfg.difficulty + 1, cfg.skills.size - 1 ) );
    return cfg.difficulty;
}

// Style natif du moteur : camper reste en place, run_and_gun et cqb avancent.
iw10_role_style()
{
    style = "run_and_gun";
    if ( self.iw10_type == "camper" || self.iw10_type == "sniper" )
        style = "camper";
    else if ( self.iw10_type == "flanker" )
        style = "cqb";
    self scripts\mp\bots\bots_util::bot_set_personality( style );
}

// --- Réponse aux tirs reçus ---

iw10_damage_reaction()
{
    self endon( "iw10_smart_stop" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    for ( ;; )
    {
        self waittill( "damage", amount, attacker );
        if ( !isdefined( amount ) || !isdefined( attacker ) || !self iw10_is_enemy( attacker ) )
            continue;

        now = gettime();
        if ( !isdefined( self.iw10_hit_from ) || self.iw10_hit_from != attacker || now - self.iw10_hit_at > cfg.hit_window_ms )
        {
            self.iw10_hit_from = attacker;
            self.iw10_hit_damage = 0;
        }
        self.iw10_hit_at = now;
        self.iw10_hit_damage += amount;

        // Déjà en train de répondre à ce tireur : prolonger, sans repayer le délai.
        if ( isdefined( self.iw10_threat ) && self.iw10_threat == attacker )
        {
            self.iw10_threat_until = max( self.iw10_threat_until, now + cfg.threat_ms );
            self iw10_dodge();
            continue;
        }

        wait ( cfg.hit_react_ms[ self iw10_bot_level() ] * self.iw10_trait * 0.001 );
        if ( !isdefined( attacker ) || !self iw10_is_enemy( attacker ) || self iw10_busy() )
            continue;
        if ( !self iw10_should_switch( attacker ) )
            continue;

        self thread iw10_face_threat( attacker );
        self iw10_dodge();
    }
}

iw10_should_switch( attacker )
{
    cfg = level.iw10_cfg;
    current = self.iw10_threat;
    if ( !isdefined( current ) )
        current = self.enemy;
    if ( !isdefined( current ) || current == attacker || !self iw10_is_enemy( current ) )
        return 1;
    if ( !self botcanseeentity( current ) )
        return 1;
    if ( distancesquared( self.origin, attacker.origin ) < distancesquared( self.origin, current.origin ) )
        return 1;
    return self.iw10_hit_damage >= cfg.hit_switch_damage[ self iw10_bot_level() ];
}

iw10_face_threat( attacker )
{
    self notify( "iw10_threat_restart" );
    self endon( "iw10_threat_restart" );
    self endon( "iw10_smart_stop" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    now = gettime();
    limit = now + cfg.threat_max_ms;
    hold = cfg.threat_ms;
    if ( self.iw10_type == "demon" )
    {
        // Le démon ne lâche pas celui qui lui a tiré dessus.
        hold *= 3;
        limit += cfg.threat_max_ms * 2;
    }
    self.iw10_threat = attacker;
    self.iw10_threat_until = now + hold;
    self.iw10_contact = attacker;
    self.iw10_fire_contact = attacker;
    self.iw10_fire_react_at = now;
    // Repéré : le campeur et le sniper changent de poste, les autres refont leur trajet.
    self.iw10_post = undefined;
    self.iw10_camp_point = undefined;
    self.iw10_sniper_fired = 1;
    self.iw10_decide_now = 1;
    self iw10_stop_looting( 0 );

    self getenemyinfo( attacker );
    self botsetattacker( attacker );
    self botsetscriptenemy( attacker );
    if ( !self iw10_in_view( attacker ) )
        self botlookatpoint( attacker.origin + ( 0, 0, cfg.target_height ), 0.6, "script_forced" );

    while ( isdefined( attacker ) && self iw10_is_enemy( attacker ) &&
            gettime() < self.iw10_threat_until && gettime() < limit )
        wait 0.25;

    self.iw10_threat = undefined;
    self.iw10_decide_now = 1;
    self botclearscriptenemy();
}

// --- Mouvements en combat ---

iw10_dodge()
{
    cfg = level.iw10_cfg;
    now = gettime();
    if ( now < self.iw10_dodge_at || self iw10_busy() || !self isonground() ||
         getdvarint( "darkcall_bot_moves", 1 ) == 0 )
        return 0;

    self.iw10_dodge_at = now + cfg.dodge_gap_ms;
    chance = cfg.dodge_chance[ self iw10_bot_level() ];
    if ( self.iw10_type == "demon" )
        chance *= 1.5;
    else if ( self.iw10_type == "rusher" )
        chance *= 1.15;
    else if ( self.iw10_type == "camper" || self.iw10_type == "sniper" )
        chance *= 0.5;
    if ( randomint( 100 ) >= chance )
        return 0;

    angles = self getplayerangles();
    side = 90;
    if ( randomint( 2 ) == 0 )
        side = -90;
    self botsetscriptmove( angles[1] + side, randomfloatrange( 0.35, 0.8 ), 1 );
    pick = randomint( 100 );
    if ( pick < 30 )
        self botpressbutton( "jump" );
    else if ( pick < 60 )
        self thread iw10_quick_crouch();
    return 1;
}

// Accroupi bref : une glissade si le bot court.
iw10_quick_crouch()
{
    self notify( "iw10_crouch_restart" );
    self endon( "iw10_crouch_restart" );
    self endon( "iw10_smart_stop" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    self iw10_set_stance( "crouch" );
    wait randomfloatrange( 0.4, 0.7 );
    if ( !istrue( self.iw10_holding_position ) )
        self iw10_set_stance( "none" );
}

iw10_set_stance( stance )
{
    if ( !istrue( self.iw10_smart ) || ( isdefined( self.iw10_stance ) && self.iw10_stance == stance ) )
        return;
    self.iw10_stance = stance;
    self botsetstance( stance );
}

iw10_combat_moves()
{
    self endon( "iw10_smart_stop" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    for ( ;; )
    {
        wait randomfloatrange( 1.0, 2.0 );
        if ( !self iw10_on_playable_ground() || self iw10_busy() )
            continue;

        if ( self iw10_fighting() )
        {
            self iw10_dodge();
            continue;
        }
        // Le démon glisse et saute souvent pendant sa course, le fonceur un peu.
        slide = 0;
        jump = 0;
        if ( self.iw10_type == "demon" )
        {
            slide = 35;
            jump = 20;
        }
        else if ( self.iw10_type == "rusher" )
            slide = 12;
        if ( slide > 0 && istrue( self.is_currently_tracking ) && istrue( self.iw10_last_sprint ) )
        {
            pick = randomint( 100 );
            if ( pick < slide )
                self thread iw10_quick_crouch();
            else if ( pick < slide + jump )
                self botpressbutton( "jump" );
        }
    }
}

iw10_fighting()
{
    if ( isdefined( self.iw10_threat ) )
        return 1;
    enemy = self.enemy;
    return self iw10_is_enemy( enemy ) && distancesquared( self.origin, enemy.origin ) < 2250000 &&
        self botcanseeentity( enemy );
}

// --- Rôles sans ennemi ---

iw10_role_patrol( role_name, now )
{
    cfg = level.iw10_cfg;
    if ( role_name == "camper" || role_name == "sniper" )
    {
        if ( !isdefined( self.iw10_post ) || now >= self.iw10_post_until || !self iw10_goal_in_circle( self.iw10_post ) )
        {
            self.iw10_post = self iw10_pick_post( role_name );
            self.iw10_post_until = now + randomintrange( cfg.post_hold_min_ms, cfg.post_hold_max_ms );
        }
        return self.iw10_post;
    }

    // Un bruit ou un ennemi perdu de vue : aller voir avant de reprendre la patrouille.
    heard = self iw10_heard_goal( role_name, now );
    if ( isdefined( heard ) )
        return heard;

    // Garder à peu près le même cap : le bot traverse la carte au lieu de tourner en rond.
    if ( !isdefined( self.iw10_heading ) )
        self.iw10_heading = randomint( 360 );
    self.iw10_heading = self.iw10_heading + randomintrange( -45, 46 );
    step = randomfloatrange( cfg.patrol_min[role_name], cfg.patrol_max[role_name] );
    point = botgetclosestnavigablepoint( self.origin + anglestoforward( ( 0, self.iw10_heading, 0 ) ) * step, cfg.patrol_nav );
    if ( isdefined( point ) && distance2d( self.origin, point ) > 200 && self iw10_goal_in_circle( point ) )
        return point;

    // Mur, eau ou gaz : demi-tour, avec un trajet court pour ne pas rester planté.
    self.iw10_heading = self.iw10_heading + 180 + randomintrange( -60, 61 );
    point = botgetclosestnavigablepoint( self.origin + anglestoforward( ( 0, self.iw10_heading, 0 ) ) * ( step * 0.5 ), cfg.patrol_nav );
    if ( !level.iw10_cfg.unblock || ( isdefined( point ) && self iw10_goal_in_circle( point ) ) ||
         !isdefined( level.br_circle ) || !isdefined( level.br_circle.dangercircleent ) )
        return point;

    // Petit cercle de fin de partie : les trajets habituels en sortent tous. Rester dedans.
    circle = level.br_circle.dangercircleent.origin;
    spot = ( circle[0], circle[1], self.origin[2] ) + anglestoforward( ( 0, randomint( 360 ), 0 ) ) * ( circle[2] * randomfloatrange( 0, 0.6 ) );
    return botgetclosestnavigablepoint( spot, cfg.patrol_nav );
}

// Campeur : à l'abri sous un toit. Sniper : le point le plus haut trouvé.
iw10_pick_post( role_name )
{
    cfg = level.iw10_cfg;
    best = self.origin;
    best_score = undefined;
    for ( i = 0; i < cfg.post_tries; i++ )
    {
        up = 0;
        if ( role_name == "sniper" )
            up = 250;
        spot = self.origin + anglestoforward( ( 0, randomint( 360 ), 0 ) ) * randomfloatrange( cfg.post_min, cfg.post_max );
        point = botgetclosestnavigablepoint( spot + ( 0, 0, up ), cfg.patrol_nav );
        if ( !isdefined( point ) || !self iw10_goal_in_circle( point ) )
            continue;

        if ( role_name == "sniper" )
            score = point[2] - self.origin[2];
        else
        {
            score = 0 - distance2d( self.origin, point ) * 0.1;
            if ( !sighttracepassed( point + ( 0, 0, 60 ), point + ( 0, 0, 450 ), 0, self ) )
                score += 500;
        }
        if ( !isdefined( best_score ) || score > best_score )
        {
            best = point;
            best_score = score;
        }
    }
    return best;
}

iw10_hold_post( enemy )
{
    if ( !istrue( self.iw10_holding_position ) )
    {
        self iw10_set_stance( "none" );
        return;
    }
    self iw10_set_stance( "crouch" );
    if ( isdefined( enemy ) )
        return;
    if ( isdefined( self.iw10_heard ) && gettime() < self.iw10_heard_until )
    {
        self botlookatpoint( self.iw10_heard + ( 0, 0, 50 ), 1.5, "script_search" );
        return;
    }
    // Surveiller un autre côté à chaque décision.
    yaw = randomint( 360 );
    self botlookatpoint( self.origin + anglestoforward( ( 0, yaw, 0 ) ) * 600 + ( 0, 0, 50 ), 1.5, "script_search" );
}

// --- Butin ---

iw10_loot_tracker()
{
    self endon( "iw10_smart_stop" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    give_at = gettime() + cfg.loot_give_ms;
    wait ( 0.5 + ( self getentitynumber() % 10 ) * 0.1 );
    for ( ;; )
    {
        wait cfg.loot_delay;
        if ( self iw10_busy() || self iw10_fighting() )
        {
            self iw10_stop_looting( 0 );
            continue;
        }
        // Une marche ou un petit saut n'annule pas le trajet.
        if ( !self iw10_on_playable_ground() )
            continue;

        now = gettime();
        if ( isdefined( self iw10_main_gun() ) )
        {
            if ( !iw10_is_main_gun( self getcurrentweapon() ) )
                self iw10_ready_inventory();
            if ( self.iw10_gun_level <= 0 )
                self.iw10_gun_level = 3;
        }
        else
        {
            self.iw10_gun_level = 0;
            if ( now >= give_at && !istrue( self.iw10_looting ) )
            {
                give_at = now + cfg.loot_give_ms;
                self iw10_give_seen_gun();
                continue;
            }
        }

        if ( istrue( self.iw10_looting ) )
            self iw10_loot_travel( now );
        else if ( now >= self.iw10_loot_at )
            self iw10_loot_search( now );
    }
}

iw10_loot_travel( now )
{
    cfg = level.iw10_cfg;
    item = self.iw10_loot_item;
    if ( !isdefined( item ) || !iw10_loot_available( item ) )
    {
        self iw10_stop_looting( 0 );
        return;
    }
    if ( now >= self.iw10_loot_end )
    {
        self iw10_stop_looting( 1 );
        return;
    }
    if ( distance2d( self.origin, item.origin ) > cfg.loot_reach || abs( self.origin[2] - item.origin[2] ) > cfg.loot_reach )
        return;

    self iw10_use_loot( item );
    self iw10_stop_looting( 1 );
    // Une caisse met un instant à sortir son contenu.
    self.iw10_loot_at = now + cfg.loot_retry_ms;
}

iw10_stop_looting( skip )
{
    if ( !istrue( self.iw10_looting ) )
        return;

    item = self.iw10_loot_item;
    if ( isdefined( item ) )
    {
        item.iw10_claimed_until = 0;
        if ( skip )
            item.iw10_skip_until = gettime() + level.iw10_cfg.loot_skip_ms;
    }
    self.iw10_loot_item = undefined;
    self.iw10_looting = 0;
    self.iw10_decide_now = 1;
    if ( !istrue( self.bot_is_fleeing_gas ) && !istrue( self.bot_is_cautious ) && !istrue( self.is_currently_reviving ) )
    {
        self botsetflag( "force_sprint", 0 );
        self botclearscriptgoal();
    }
}

iw10_loot_search( now )
{
    cfg = level.iw10_cfg;
    if ( isdefined( level.iw10_loot_scan_at ) && now < level.iw10_loot_scan_at )
        return;
    level.iw10_loot_scan_at = now + cfg.loot_scan_gap_ms;

    self.iw10_loot_at = now + cfg.loot_retry_ms;
    if ( self.iw10_gun_level > 0 )
        self.iw10_loot_at = now + cfg.loot_upgrade_ms;

    radius = cfg.loot_radius;
    if ( istrue( self.iw10_loot_far ) )
        radius = cfg.loot_far_radius;
    // Loin, demander seulement les caisses (partie « body »), comme le jeu le fait pour les portes.
    // Sans ce filtre, le moteur crée la liste de tous les objets de la zone. En multijoueur, le jeu ne le fait qu'à 64 unités.
    best = undefined;
    items = getentitylessscriptablearrayinradius( undefined, undefined, self.origin, cfg.loot_gun_radius );
    if ( isdefined( items ) && items.size > 0 )
        best = self iw10_loot_best( items, now );
    if ( !isdefined( best ) && self.iw10_gun_level < cfg.loot_cache_until )
    {
        items = getentitylessscriptablearrayinradius( undefined, undefined, self.origin, radius, "body" );
        if ( isdefined( items ) && items.size > 0 )
            best = self iw10_loot_best( items, now );
    }
    if ( !isdefined( best ) )
    {
        self.iw10_loot_far = !istrue( self.iw10_loot_far );
        return;
    }

    self.iw10_loot_far = 0;
    point = botgetclosestnavigablepoint( best.origin, cfg.loot_nav );
    if ( !isdefined( point ) || distance2d( point, best.origin ) > cfg.loot_reach - 10 || !self iw10_goal_in_circle( point ) )
    {
        best.iw10_skip_until = now + cfg.loot_skip_ms;
        return;
    }

    best.iw10_claimed_until = now + cfg.loot_travel_ms;
    self.iw10_loot_item = best;
    self.iw10_loot_end = now + cfg.loot_travel_ms;
    self.iw10_looting = 1;
    self iw10_set_stance( "none" );
    self botsetflag( "force_sprint", 1 );
    self botsetscriptgoal( point, 24, "critical" );
}

iw10_loot_best( items, now )
{
    cfg = level.iw10_cfg;
    best = undefined;
    best_value = 0;
    from = randomint( items.size );
    for ( i = 0; i < items.size && i < cfg.loot_items; i++ )
    {
        item = items[ ( from + i ) % items.size ];
        if ( !isdefined( item ) || !isdefined( item.type ) )
            continue;
        kind = iw10_loot_kind( item.type );
        if ( kind.name == "" )
            continue;
        if ( kind.name == "gun" )
            level.iw10_seen_guns[kind.family] = item.type;
        if ( ( isdefined( item.iw10_skip_until ) && now < item.iw10_skip_until ) ||
             ( isdefined( item.iw10_claimed_until ) && now < item.iw10_claimed_until ) ||
             abs( item.origin[2] - self.origin[2] ) > cfg.loot_height )
            continue;

        if ( kind.name == "gun" )
        {
            gun_level = self iw10_gun_value( kind );
            if ( gun_level < self.iw10_gun_level + cfg.loot_better )
                continue;
            value = 4000 + gun_level * 150;
        }
        else
        {
            if ( self.iw10_gun_level >= cfg.loot_cache_until )
                continue;
            value = 4600;
        }
        value -= distance( self.origin, item.origin );
        if ( value <= best_value || !iw10_loot_available( item ) )
            continue;
        best = item;
        best_value = value;
    }
    return best;
}

// Classer un type d'objet une seule fois par partie.
iw10_loot_kind( type )
{
    if ( !isdefined( level.iw10_loot_kinds ) )
    {
        level.iw10_loot_kinds = [];
        level.iw10_seen_guns = [];
    }
    if ( isdefined( level.iw10_loot_kinds[type] ) )
        return level.iw10_loot_kinds[type];

    kind = spawnstruct();
    kind.name = "";
    kind.family = "";
    kind.rarity = 0;
    // Caisses ordinaires seulement. Les spéciales ont un script à elles : la « rogue »
    // lit les classes sauvegardées du joueur, qu'un bot n'a pas.
    if ( type == "br_loot_cache" || type == "br_loot_cache_lege" )
        kind.name = "cache";
    else if ( isdefined( level.br_lootiteminfo ) && isdefined( level.br_lootiteminfo[type] ) &&
              isdefined( level.br_lootiteminfo[type].playerstartjailsetcontrols ) )
    {
        weapon = level.br_lootiteminfo[type].playerstartjailsetcontrols;
        if ( iw10_is_main_gun( weapon ) )
        {
            kind.name = "gun";
            kind.family = iw10_gun_family( weapon );
            // Rareté donnée par la table de butin du jeu.
            if ( isdefined( level.br_pickups.delay_hide_player_clip[type] ) )
                kind.rarity = int( iw10_bound( level.br_pickups.delay_hide_player_clip[type], 0, 4 ) );
        }
    }
    level.iw10_loot_kinds[type] = kind;
    return kind;
}

iw10_gun_family( weapon )
{
    if ( !isdefined( weapon ) || !isdefined( weapon.basename ) )
        return "";
    parts = strtok( weapon.basename, "_" );
    if ( parts.size < 2 )
        return "";
    return parts[1];
}

// Vraie arme : ni pistolet, ni mêlée, ni lance-roquettes.
iw10_is_main_gun( weapon )
{
    if ( !iw10_is_gun( weapon ) )
        return 0;
    family = iw10_gun_family( weapon );
    return family == "ar" || family == "sm" || family == "lm" || family == "mg" || family == "sh" ||
        family == "sn" || family == "mr" || family == "dm" || family == "tr";
}

iw10_main_gun()
{
    weapons = self getweaponslistprimaries();
    if ( !isdefined( weapons ) )
        return undefined;
    foreach ( weapon in weapons )
    {
        if ( iw10_is_main_gun( weapon ) )
            return weapon;
    }
    return undefined;
}

iw10_gun_value( kind )
{
    value = 3 + kind.rarity;
    foreach ( family in level.iw10_cfg.role_guns[ self iw10_active_role() ] )
    {
        if ( family == kind.family )
            return value + 4;
    }
    // Un fusil de sniper gêne les rôles de près.
    if ( kind.family == "sn" )
        value -= 1;
    return value;
}

iw10_loot_available( item )
{
    kind = iw10_loot_kind( item.type );
    if ( kind.name == "cache" )
    {
        state = item getscriptablepartstate( "body", 1 );
        return isdefined( state ) && ( state == "closed" || state == "closed_nocol" );
    }
    state = item getscriptablepartstate( item.type, 1 );
    return isdefined( state ) && state != "hidden";
}

// Passer par les fonctions que le jeu appelle quand un joueur appuie sur « utiliser ».
iw10_use_loot( item )
{
    kind = iw10_loot_kind( item.type );
    part = item.type;
    if ( kind.name == "cache" )
        part = "body";
    state = item getscriptablepartstate( part, 1 );
    if ( !isdefined( state ) )
        return;

    if ( isdefined( level.scriptable_used_funcs ) )
    {
        foreach ( func in level.scriptable_used_funcs )
        {
            if ( !isdefined( item ) )
                break;
            level [[ func ]]( item, part, state, self, 0 );
        }
    }
    if ( isdefined( item ) && isdefined( level._id_12F6D ) && isdefined( level._id_12F6D[part] ) )
    {
        foreach ( func in level._id_12F6D[part] )
        {
            if ( !isdefined( item ) )
                break;
            level [[ func ]]( item, part, state, self, 1 );
        }
    }

    // Ne croire le ramassage que si l'arme est vraiment dans le sac.
    if ( kind.name != "gun" )
        return;
    weapons = self getweaponslistprimaries();
    foreach ( weapon in weapons )
    {
        if ( iw10_is_main_gun( weapon ) && iw10_gun_family( weapon ) == kind.family )
            self.iw10_gun_level = self iw10_gun_value( kind );
    }
}

iw10_give_seen_gun()
{
    type = undefined;
    if ( isdefined( level.iw10_seen_guns ) )
    {
        foreach ( family in level.iw10_cfg.role_guns[ self iw10_active_role() ] )
        {
            if ( !isdefined( type ) && isdefined( level.iw10_seen_guns[family] ) )
                type = level.iw10_seen_guns[family];
        }
        if ( !isdefined( type ) )
        {
            foreach ( seen in level.iw10_seen_guns )
                type = seen;
        }
    }
    // Aucune arme vue sur la carte : garder le pistolet plutôt que d'en inventer une.
    if ( !isdefined( type ) )
        return;

    self iw10_give_gun( level.br_lootiteminfo[type].playerstartjailsetcontrols );
    self.iw10_gun_level = self iw10_gun_value( iw10_loot_kind( type ) );
}

// ======================================================================
// Nouveautés de la 1.2.0. Chacune a son réglage, lu à l'atterrissage du bot,
// et sa propre boucle : à 0, rien de ce code ne tourne.
// ======================================================================

// --- Armes : darkcall_bot_guns ---

// Les armes au sol de cette partie viennent de cette liste du jeu : elles sont donc déjà chargées.
// Triées une seule fois, par petits paquets : tout faire à la même image serait un à-coup.
iw10_prepare_guns()
{
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    pool = [];
    if ( isdefined( level.br_pickups ) && isdefined( level.br_pickups.br_lootguns ) )
    {
        done = 0;
        foreach ( type in level.br_pickups.br_lootguns )
        {
            done++;
            if ( done % cfg.gun_batch == 0 )
                waitframe();
            kind = iw10_loot_kind( type );
            if ( kind.name != "gun" || kind.rarity > cfg.gun_rarity )
                continue;
            if ( !isdefined( pool[kind.family] ) )
                pool[kind.family] = [];
            index = pool[kind.family].size;
            pool[kind.family][index] = type;
        }
    }
    few = [];
    foreach ( family, types in pool )
        few[family] = iw10_few_guns( types );
    level.iw10_gun_types = few;
    level.iw10_guns_ready = 1;
}

// Peu de modèles par famille : tous les bots d'une partie se partagent les mêmes.
iw10_few_guns( types )
{
    limit = level.iw10_cfg.gun_choices;
    if ( types.size <= limit )
        return types;
    few = [];
    from = randomint( types.size );
    step = int( types.size / limit );
    for ( i = 0; i < limit; i++ )
        few[i] = types[ ( from + i * step ) % types.size ];
    return few;
}

iw10_pick_gun()
{
    pool = level.iw10_gun_types;
    if ( !isdefined( pool ) )
        return undefined;
    foreach ( family in level.iw10_cfg.role_guns[ self iw10_active_role() ] )
    {
        if ( isdefined( pool[family] ) )
            return pool[family][ randomint( pool[family].size ) ];
    }
    return undefined;
}

iw10_gun_tracker()
{
    self endon( "iw10_smart_stop" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    wait randomfloatrange( cfg.gun_wait_min, cfg.gun_wait_max );
    for ( ;; )
    {
        wait 1.0;
        if ( !self iw10_on_playable_ground() || self iw10_busy() || self iw10_fighting() )
            continue;

        gun = self iw10_main_gun();
        // L'arme de secours (M13) ne compte pas : la remplacer par une arme du rôle.
        if ( isdefined( gun ) && ( self.iw10_gun_level > 0 || gun.basename != cfg.fallback_weapon + "_mp" ) )
        {
            if ( !iw10_is_main_gun( self getcurrentweapon() ) )
                self iw10_ready_inventory();
            wait 5.0;
            continue;
        }

        if ( !istrue( level.iw10_guns_ready ) )
            continue;
        type = self iw10_pick_gun();
        if ( !isdefined( type ) )
            return;
        self iw10_give_gun( level.br_lootiteminfo[type].playerstartjailsetcontrols );
        self.iw10_gun_level = self iw10_gun_value( iw10_loot_kind( type ) );
        // Une arme retirée par le jeu n'est pas redonnée en boucle.
        wait cfg.gun_wait_min;
    }
}

// --- Bruits et mémoire : darkcall_bot_sounds ---

iw10_hearing_tracker()
{
    self endon( "iw10_smart_stop" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    wait ( 0.2 + ( self getentitynumber() % 10 ) * 0.08 );
    for ( ;; )
    {
        wait cfg.hear_delay;
        if ( !self iw10_on_playable_ground() || self iw10_busy() )
            continue;

        now = gettime();
        if ( self iw10_fighting() )
        {
            enemy = self.iw10_threat;
            if ( !isdefined( enemy ) )
                enemy = self.enemy;
            if ( self iw10_is_enemy( enemy ) && self botcanseeentity( enemy ) )
            {
                self.iw10_seen = enemy.origin;
                self.iw10_seen_at = now;
            }
            continue;
        }

        if ( isdefined( self.iw10_seen ) )
        {
            // Le combat vient de finir : aller voir où l'ennemi a disparu.
            point = self.iw10_seen;
            self.iw10_seen = undefined;
            if ( now - self.iw10_seen_at < cfg.seen_ms )
                self iw10_notice( point, now );
            continue;
        }

        point = self iw10_hear( now );
        if ( isdefined( point ) )
            self iw10_notice( point, now );
    }
}

// Le bruit le plus proche, à peu près situé. Aucune ligne de vue mesurée.
iw10_hear( now )
{
    cfg = level.iw10_cfg;
    scale = cfg.hear_scale[ self iw10_bot_level() ];
    shot_sq = cfg.hear_shot * scale * cfg.hear_shot * scale;
    steps_sq = cfg.hear_steps * scale * cfg.hear_steps * scale;
    best = undefined;
    best_sq = shot_sq;
    foreach ( player in level.players )
    {
        if ( !self iw10_is_enemy( player ) )
            continue;
        dist_sq = distancesquared( self.origin, player.origin );
        if ( dist_sq >= best_sq )
            continue;

        // lastshotfiredtime est tenu à jour par le jeu à chaque tir.
        heard = isdefined( player.lastshotfiredtime ) && now - player.lastshotfiredtime < cfg.hear_shot_ms;
        if ( !heard && dist_sq < steps_sq && player isonground() )
            heard = lengthsquared( player getvelocity() ) > cfg.hear_speed * cfg.hear_speed;
        if ( !heard )
            continue;
        best = player.origin;
        best_sq = dist_sq;
    }
    if ( !isdefined( best ) )
        return undefined;

    error = 1 + sqrt( best_sq ) * cfg.hear_error;
    return best + ( randomfloatrange( 0 - error, error ), randomfloatrange( 0 - error, error ), 0 );
}

iw10_notice( point, now )
{
    cfg = level.iw10_cfg;
    goal = botgetclosestnavigablepoint( point, cfg.patrol_nav );
    if ( !isdefined( goal ) || !self iw10_goal_in_circle( goal ) )
        return;

    fresh = !isdefined( self.iw10_heard ) || now >= self.iw10_heard_until || distance2d( self.iw10_heard, goal ) > 600;
    if ( !fresh )
        return;

    self.iw10_heard = goal;
    self.iw10_heard_until = now + cfg.hear_keep_ms;
    self botlookatpoint( point + ( 0, 0, 50 ), 1.0, "script_search" );
    // Campeur et sniper surveillent de leur poste, les autres se déplacent.
    if ( self.iw10_type != "camper" && self.iw10_type != "sniper" )
        self.iw10_decide_now = 1;
}

iw10_heard_goal( role_name, now )
{
    if ( !isdefined( self.iw10_heard ) )
        return undefined;

    dist = distance2d( self.origin, self.iw10_heard );
    if ( now >= self.iw10_heard_until || dist < 250 || !self iw10_goal_in_circle( self.iw10_heard ) )
    {
        self.iw10_heard = undefined;
        return undefined;
    }
    // Le soutien ne quitte pas son équipe pour un bruit lointain.
    if ( role_name == "support" && dist > 1500 )
        return undefined;
    if ( role_name == "flanker" && dist > 1200 )
    {
        // Arriver par le côté.
        delta = self.iw10_heard - self.origin;
        angles = vectortoangles( ( delta[0], delta[1], 0 ) );
        side = botgetclosestnavigablepoint( self.iw10_heard + anglestoright( angles ) * ( self.iw10_flank_side * 600 ), level.iw10_cfg.patrol_nav );
        if ( isdefined( side ) && self iw10_goal_in_circle( side ) )
            return side;
    }
    return self.iw10_heard;
}

// --- Plaques : darkcall_bot_plates ---

iw10_sees_enemy()
{
    enemy = self.iw10_threat;
    if ( !isdefined( enemy ) )
        enemy = self.enemy;
    return self iw10_is_enemy( enemy ) && self botcanseeentity( enemy );
}

iw10_plate_calm()
{
    return self iw10_on_playable_ground() && !istrue( self.bot_is_fleeing_gas ) && !istrue( self.is_currently_reviving ) &&
        gettime() - self.iw10_hit_at >= level.iw10_cfg.plate_calm_ms && !self iw10_sees_enemy();
}

// Le bot compte ses plaques lui-même et change seulement sa valeur d'armure :
// l'animation et l'arme spéciale du jeu sont faites pour un vrai joueur.
iw10_plate_tracker()
{
    self endon( "iw10_smart_stop" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    plates = cfg.plate_start[ self iw10_bot_level() ];
    find_at = gettime() + cfg.plate_find_ms;
    for ( ;; )
    {
        wait randomfloatrange( 0.7, 1.0 );
        if ( gettime() >= find_at )
        {
            find_at = gettime() + cfg.plate_find_ms;
            if ( plates < cfg.plate_max )
                plates++;
        }
        if ( plates <= 0 || !isdefined( self.br_armorhealth ) || !isdefined( self.br_maxarmorhealth ) ||
             self.br_armorhealth > self.br_maxarmorhealth - 10 || !self iw10_plate_calm() )
            continue;

        done = 1;
        for ( i = 0; i < 8; i++ )
        {
            wait 0.25;
            if ( !self iw10_plate_calm() )
            {
                done = 0;
                break;
            }
        }
        if ( !done )
            continue;
        plates--;
        self.br_armorhealth = int( min( self.br_maxarmorhealth, self.br_armorhealth + self.br_maxarmorhealth / 3 ) );
    }
}

// --- Repli à couvert : darkcall_bot_cover ---

iw10_cover_tracker()
{
    self endon( "iw10_smart_stop" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    // Fonceur et démon ne reculent jamais.
    if ( self.iw10_type == "rusher" || self.iw10_type == "demon" )
        return;

    cfg = level.iw10_cfg;
    limit = cfg.cover_health[ self iw10_bot_level() ];
    next_at = 0;
    for ( ;; )
    {
        wait randomfloatrange( 0.4, 0.6 );
        now = gettime();
        if ( now < next_at || self.health > self.maxhealth * limit || !self iw10_on_playable_ground() || self iw10_busy() )
            continue;
        if ( isdefined( self.br_armorhealth ) && self.br_armorhealth > 0 )
            continue;
        enemy = self.iw10_threat;
        if ( !isdefined( enemy ) || !self iw10_is_enemy( enemy ) || distancesquared( self.origin, enemy.origin ) < cfg.cover_near * cfg.cover_near )
            continue;

        next_at = now + cfg.cover_gap_ms;
        point = self iw10_cover_point( enemy );
        if ( isdefined( point ) )
            self iw10_retreat( point );
    }
}

// Trois points à l'opposé du tireur, une ligne de vue chacun : le premier caché gagne.
iw10_cover_point( enemy )
{
    cfg = level.iw10_cfg;
    delta = self.origin - enemy.origin;
    angles = vectortoangles( ( delta[0], delta[1], 0 ) );
    eye = enemy.origin + ( 0, 0, 60 );
    foreach ( turn in [ 0, 60, -60 ] )
    {
        point = botgetclosestnavigablepoint( self.origin + anglestoforward( ( 0, angles[1] + turn, 0 ) ) * cfg.cover_step, cfg.nav_radius );
        if ( !isdefined( point ) || distance2d( self.origin, point ) < 100 || !self iw10_goal_in_circle( point ) )
            continue;
        if ( !sighttracepassed( eye, point + ( 0, 0, 50 ), 0, enemy ) )
            return point;
    }
    return undefined;
}

iw10_retreat( point )
{
    cfg = level.iw10_cfg;
    self iw10_stop_looting( 0 );
    self.iw10_retreating = 1;
    self.is_currently_tracking = 0;
    self.iw10_last_goal = undefined;
    self.iw10_holding_position = 0;
    self iw10_set_stance( "none" );
    self botsetflag( "force_sprint", 1 );
    self botsetscriptgoal( point, 48, "critical" );

    run_until = gettime() + cfg.cover_run_ms;
    hold_until = 0;
    for ( ;; )
    {
        wait 0.25;
        now = gettime();
        // Gaz, soin ou mise à terre : une autre routine a pris le trajet.
        if ( istrue( self.bot_is_fleeing_gas ) || istrue( self.is_currently_reviving ) || !self iw10_on_playable_ground() )
            break;
        if ( hold_until > 0 )
        {
            if ( now >= hold_until || self iw10_sees_enemy() )
                break;
        }
        else if ( distance2d( self.origin, point ) < 80 )
        {
            hold_until = now + cfg.cover_hold_ms;
            self botsetflag( "force_sprint", 0 );
            self iw10_set_stance( "crouch" );
        }
        else if ( now >= run_until )
            break;
    }

    self.iw10_retreating = 0;
    self iw10_set_stance( "none" );
    if ( !istrue( self.bot_is_fleeing_gas ) && !istrue( self.is_currently_reviving ) )
    {
        self botsetflag( "force_sprint", 0 );
        self botclearscriptgoal();
    }
    self.iw10_decide_now = 1;
}

// --- Grenades : darkcall_bot_grenades ---

iw10_grenade_tracker()
{
    self endon( "iw10_smart_stop" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    info = scripts\mp\equipment::getequipmenttableinfo( "equip_frag" );
    if ( !isdefined( info ) || !isdefined( info.objweapon ) )
        return;

    // Après le réglage de difficulté, qui remet les valeurs du jeu.
    wait ( cfg.skill_spawn_delay + 1 );
    self botsetdifficultysetting( "allowGrenades", 1 );
    throw_at = gettime() + randomintrange( int( cfg.grenade_first_ms / 2 ), cfg.grenade_first_ms );
    for ( ;; )
    {
        wait randomfloatrange( 0.6, 0.9 );
        now = gettime();
        if ( now < throw_at || ( isdefined( level.iw10_grenade_at ) && now < level.iw10_grenade_at ) )
            continue;
        if ( !self iw10_on_playable_ground() || self iw10_busy() )
            continue;

        enemy = self.iw10_threat;
        if ( !isdefined( enemy ) || !self iw10_is_enemy( enemy ) || self botcanseeentity( enemy ) )
            continue;
        dist = distance( self.origin, enemy.origin );
        if ( dist < cfg.grenade_min || dist > cfg.grenade_max )
            continue;

        throw_at = now + cfg.grenade_gap_ms;
        if ( randomint( 100 ) >= cfg.grenade_chance[ self iw10_bot_level() ] )
            continue;

        throw_at = now + cfg.grenade_give_ms;
        level.iw10_grenade_at = now + cfg.grenade_team_ms;
        given = 0;
        if ( !self hasweapon( info.objweapon ) || self getweaponammoclip( info.objweapon ) <= 0 )
        {
            given = 1;
            self scripts\mp\equipment::giveequipment( "equip_frag", "primary" );
            self scripts\mp\equipment::setequipmentammo( "equip_frag", 1 );
        }
        // Viser un peu plus haut quand l'ennemi est loin.
        self botlookatpoint( enemy.origin + ( 0, 0, dist * 0.2 ), 1.0, "script_forced" );
        wait 0.4;
        if ( self iw10_on_playable_ground() && !self iw10_busy() )
            self botpressbutton( "lethal" );
        wait 2.5;
        // Lancer raté ou empêché : la reprendre, au lieu de la laisser tomber à la mort du bot.
        if ( given && self hasweapon( info.objweapon ) && self getweaponammoclip( info.objweapon ) > 0 )
            self scripts\mp\equipment::takeequipment( "primary" );
    }
}

// --- Argent : darkcall_bot_cash ---

// Le bot « trouve » de l'argent en se déplaçant. À sa mort, le jeu le fait tomber comme pour un joueur.
iw10_cash_tracker()
{
    self endon( "iw10_smart_stop" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    cfg = level.iw10_cfg;
    if ( !istrue( level.br_plunder_enabled ) )
        return;
    for ( ;; )
    {
        wait randomfloatrange( cfg.cash_wait_min, cfg.cash_wait_max );
        if ( !self iw10_on_playable_ground() || self iw10_busy() || !isdefined( self.plundercount ) )
            continue;
        if ( self.plundercount < cfg.cash_max )
            self.plundercount = int( min( cfg.cash_max, self.plundercount + randomintrange( 1, 5 ) ) );
    }
}
