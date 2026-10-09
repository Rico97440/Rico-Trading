# Prompt d'analyse SMC — Gold, Nasdaq, EUR/USD, BTC

À utiliser avec une capture du graphique et la lecture du « Tableau Structure MTF (BOS/ChoCH) ».
Remplacer le bloc Contexte par celui de l'actif voulu.

## Prompt maître

```text
(1) CONTEXTE
[COLLER ICI LE BLOC CONTEXTE DE L'ACTIF]
Je te fournis une capture d'écran du graphique. Timeframe : [1H]. Date : [JJ/MM/AAAA].
Lecture du Tableau Structure MTF (5m, 15m, 30m, 1H, 4H, Daily) :
[COLLER LES LIGNES DU TABLEAU : structure, event, âge, invalidation, distance, biais pondéré, alignement]

(2) TÂCHE
Réalise une analyse Smart Money Concepts (SMC/ICT) complète de ce graphique :
- identifie la tendance, la phase de marché et le biais directionnel, en les confrontant au tableau MTF ;
- repère les points structurels (HH, HL, LH, LL) avec prix et date approximatifs, ainsi que le dernier BOS ou ChoCH ;
- cartographie la liquidité : Buy-Side (BSL), Sell-Side (SSL), sweeps récents et inducements ;
- repère les zones d'intérêt : Supply, Demand, Fair Value Gaps, Order Blocks et Breaker Blocks ;
- construis un scénario principal et un scénario alternatif, chacun avec probabilité estimée, déclencheur, cibles et invalidation.
N'utilise que ce qui est visible sur la capture et dans le tableau. N'invente aucun niveau : si un prix est illisible, dis-le.
Si le 4H et les petits timeframes sont en conflit, conclus « pas de setup A+ — rester flat ».

(3) FORMAT
Titre : « Analyse SMC – [Actif] | [Timeframe] | [Date] », puis ces sections dans cet ordre :
1. VUE D'ENSEMBLE : un paragraphe de 3 à 4 phrases.
2. STRUCTURE DE MARCHÉ : tableau Élément / Détail (biais directionnel, phase, dernier événement, pattern structurel), tableau MTF, puis liste à puces des points structurels identifiés.
3. ANALYSE DE LIQUIDITÉ : puces pour BSL, SSL, sweep récent, inducement.
4. POINTS D'INTÉRÊT : tableau Supply (Zone / Niveau / Force de 1 à 3 étoiles), tableau Demand identique, puis puces pour les FVG et les Breaker Blocks.
5. SCÉNARIO PRINCIPAL : probabilité en %, schéma fléché des étapes dans un bloc de code, puis Trigger, Cible 1, Cible 2.
6. SCÉNARIO ALTERNATIF : probabilité en %, schéma fléché, condition nécessaire, invalidation.
7. NIVEAUX À SURVEILLER : tableau Niveau / Type / Importance (Critique, Majeur, Modéré, Neutre, Clé), trié du plus haut au plus bas, prix actuel inclus.
8. CONCLUSION : 2 à 3 paragraphes courts, avec les événements économiques à venir s'ils sont visibles.
9. CONFIANCE GLOBALE : note sur 10, avec une phrase expliquant ce qui limite la confiance.
Préfixe les niveaux approximatifs par « ~ » et mets les niveaux clés en gras.

(4) STYLE
Adopte un langage précis et technique, celui d'un analyste SMC/ICT s'adressant à un trader expérimenté. Rédige en français, en gardant les termes techniques en anglais (BOS, ChoCH, FVG, sweep, inducement). Sois factuel et concis, sans conseil d'investissement ni formule d'encouragement.
```

## Blocs Contexte par actif

### Gold

```text
Tu analyses le Gold Spot (XAU/USD), en dollars par once. L'actif est très sensible au dollar (DXY), aux taux réels américains et aux annonces US (CPI, NFP, FOMC). Les niveaux psychologiques sont les chiffres ronds tous les 50 $ et 100 $. Les sessions de Londres et de New York concentrent les prises de liquidité.
```

### Nasdaq

```text
Tu analyses le Nasdaq 100 en CFD cash (VANTAGE:NAS100), en points d'indice. L'actif est piloté par les grandes valeurs technologiques, les taux américains et les annonces US (CPI, NFP, FOMC, résultats d'entreprises). L'ouverture de New York (15h30, heure de Paris) génère l'essentiel de la volatilité et des sweeps. Les niveaux psychologiques sont les chiffres ronds tous les 100 et 500 points. Signale les gaps d'ouverture visibles.
```

### EUR/USD

```text
Tu analyses la paire EUR/USD, cotée à 5 décimales, avec des mouvements exprimés en pips. L'actif dépend du différentiel de politique monétaire BCE/Fed, du DXY et des annonces européennes et américaines. Les niveaux psychologiques sont les figures (00) et demi-figures (50). Tiens compte des sessions : range asiatique, puis prise de liquidité à Londres et à New York.
```

### BTC

```text
Tu analyses le Bitcoin (BTC/USD), en dollars. Le marché est ouvert 24h/24 et 7j/7, sans clôture de session : les plus hauts et plus bas du week-end et les ouvertures hebdomadaires servent de repères de liquidité. La volatilité est élevée et les mèches de liquidation fréquentes. Les niveaux psychologiques sont les chiffres ronds tous les 1 000 $ et 5 000 $.
```
