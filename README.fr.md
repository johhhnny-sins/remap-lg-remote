# Réattribuer les boutons de la télécommande LG Magic Remote : un bouton fait le travail d’un autre, réversible

![Un pouce appuie sur une télécommande à côté du titre Remap LG TV](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · **Français** · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

Remap LG Remote donne à un bouton de votre télécommande LG Magic Remote la fonction d’un autre bouton. Alexa, Netflix ou tout autre bouton inutilisé peut ainsi prendre une fonction utile, par exemple OK lorsque le bouton OK est usé. L’outil fonctionne sur un téléviseur LG webOS **rooté**, depuis un PC Windows, et **Undo.bat** rend à chaque bouton sa fonction d’origine.

**Utilisé sur :** LG 50QNED80 (webOS 25, version 10.3.2) avec une Magic Remote MR24

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Leave a tip" height="46"></a>
</p>

**Pourquoi celui-ci**

- **N’importe quel bouton peut devenir OK** : utile quand le bouton OK est usé
- **Aucun code à chercher** : vous appuyez sur les deux boutons de la télécommande
- **Une seule annulation pour tout** : **Undo.bat** rend à chaque bouton son ancienne fonction

> [!NOTE]
> **Première version (0.1), testée sur un seul téléviseur.** Lancez-la d’abord avec `-Simulate`.

## Dans quels cas l’utiliser

- **Un bouton est usé.** OK ne répond que si vous appuyez très fort, ou plus du tout. Transférez sa fonction à un bouton inutilisé et gardez la télécommande.
- **Vous appuyez sans cesse sur un bouton par erreur.** Donnez au bouton Alexa ou Netflix une fonction sans conséquence.
- **Un bouton est mal placé.** Donnez la même fonction à un second bouton, plus proche du pouce.

Vous choisissez les deux boutons en appuyant dessus : aucun code à connaître.

Est-ce le bouton ou le téléviseur ? Probablement le bouton si les flèches, Home et le volume répondent normalement, si des piles neuves ne changent rien et si OK fonctionne quand vous appuyez très fort. Essayez d’abord de nettoyer autour du bouton (voir la [FAQ](#faq)).

## Ce qui a été testé

| Configuration | Résultat |
|---|---|
| LG 50QNED80, webOS 10.3.2, télécommande MR24, avec CleanYourTV installé | Le bouton Alexa envoie OK. Simulation, installation, état et annulation. |
| Démarrage après avoir débranché le téléviseur | Pas encore testé |
| OK avec le pointeur à l’écran | Non confirmé. Le téléviseur utilise alors un autre code, voir la [FAQ](#faq). |
| Autres combinaisons, par exemple Rakuten TV avec la fonction de Home | Testées uniquement sur un téléviseur simulé |
| Téléviseur simulé | Choix par appui sur les deux boutons, deux boutons à la fois, simulation, état, annulation et conservation des règles d’autres outils |
| Autres téléviseurs et télécommandes LG, autres versions de webOS | Non testés. L’outil s’arrête s’il ne trouve pas ce dont il a besoin. |
| Téléviseurs LG sans root | Ne fonctionne pas |

## Ce que fait l’outil

| Étape | Ce qui change |
|---|---|
| Il écoute | Vous appuyez sur le bouton à modifier |
| Il demande | Vous appuyez sur Entrée pour OK, ou sur **P** puis sur le bouton à imiter |
| Il réattribue | Dès lors, le téléviseur reçoit le code du second bouton |
| Il conserve | Un petit script installé sur le téléviseur réapplique le réglage à chaque démarrage, au bout d’une minute environ |

Le bouton réattribué perd sa fonction d’origine. Les autres boutons et les règles créées par d’autres outils ne changent pas. Vous pouvez modifier plusieurs boutons : lancez l’outil une fois pour chacun.

Il y a deux limites : OK ne peut pas être modifié, car vous ne pourriez plus rien sélectionner, et l’outil doit pouvoir détecter le bouton. Ne modifiez pas non plus Power et Back, afin de toujours pouvoir éteindre le téléviseur et revenir en arrière.

## Prérequis et dépendances

| Élément | Obligatoire ? | Où le trouver |
|---|---|---|
| Téléviseur LG webOS **rooté** | Oui | Cherchez votre modèle sur [CanI.RootMy.TV](https://cani.rootmy.tv/), puis suivez le [guide webosbrew](https://www.webosbrew.org/rooting/). Le root comporte ses propres risques. |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) avec SSH Server activé | Oui | Sur le téléviseur : Homebrew Channel → Settings → **SSH Server**, puis redémarrez le téléviseur |
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | Oui | L’outil utilise le composant avec lequel CleanYourTV intercepte les boutons. Il n’est pas inclus ici. |
| Windows 10 ou 11, avec PowerShell 5.1 et OpenSSH Client | Oui | Inclus dans Windows. Si `ssh` est absent : Paramètres → Système → Fonctionnalités facultatives. |
| Téléviseur et PC sur le même réseau | Oui | |
| Connexion à Internet | Pour le téléchargement uniquement | |

## Démarrage rapide

![Quatre étapes : ouvrir Start.bat, appuyer sur le bouton, choisir sa nouvelle fonction, annuler](images/steps.png)

1. Allumez le téléviseur et cherchez son adresse IP dans les paramètres réseau.
2. Extrayez tout le ZIP. Ne lancez rien depuis l’archive.
3. Ouvrez **Start.bat** et saisissez l’adresse IP.
4. Lorsque l’outil vous le demande, appuyez deux ou trois fois sur le bouton à modifier.
5. Appuyez sur Entrée pour en faire un bouton OK. Pour toute autre fonction, tapez `P`, appuyez sur Entrée, puis sur le bouton à imiter.
6. Essayez-le sur le téléviseur.

## Annuler

Ouvrez **Undo.bat** et saisissez l’adresse IP. Tous les boutons réattribués retrouvent aussitôt leur fonction d’origine. Si vous n’avez pas le PC sous la main, exécutez ceci sur le téléviseur en tant que root :

```sh
sh /var/lib/webosbrew/init.d/70-remap-lg-remote undo
```

Le composant qui intercepte les boutons reste chargé, sans les règles de cet outil, jusqu’au redémarrage du téléviseur.

## Ligne de commande

```powershell
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Learn
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773 -Simulate
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773,1086=ok
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Undo
```

- `-Learn` : affiche les codes des boutons sur lesquels vous appuyez pendant 15 secondes
- `-Map` : `button=code`, séparés par des virgules. Dans l’exemple, Rakuten TV fonctionne comme Home et Alexa comme OK. Chaque nouveau lancement s’ajoute au précédent.
- `-Simulate` : montre ce que ferait `-Map`
- `-Key` : le chemin de votre clé SSH, si elle n’est pas à l’emplacement par défaut

Codes relevés sur la télécommande MR24. Les vôtres peuvent être différents, vérifiez-les avec `-Learn` :

| Bouton | Code |
|---|---|
| Alexa | 1086 |
| Rakuten TV | 1044 |
| Home | 773 |
| Flèche droite | 106 |
| OK, en naviguant avec les flèches | 28 |
| OK, avec le pointeur à l’écran | 272 |

## Utilisation avec Claude Code, Codex ou une autre IA en terminal

[`AGENTS.md`](AGENTS.md) explique à l’agent comment travailler sans risque sur le téléviseur. Codex le lit automatiquement et Claude Code le charge via `CLAUDE.md`. Dans tout autre outil, demandez-lui de lire d’abord `AGENTS.md`.

> Lis AGENTS.md. Mon téléviseur LG rooté est à l’adresse 192.168.1.50. Aide-moi à faire fonctionner un bouton de la télécommande comme un autre et demande-moi avant toute modification.

## Comparaison avec d’autres outils

| Outil | Taille | Comment choisir le bouton |
|---|---|---|
| **Remap LG Remote** | **0,5 MB, plus CleanYourTV** | **Vous appuyez dessus sur la télécommande** |
| [LG Input Hook 1.5.1](https://github.com/Simon34545/lginputhook) | 2,9 MB | Vous cherchez son code dans un journal |

Vérifié le 30 décembre 2026. LG Input Hook fonctionne sans CleanYourTV et peut aussi désactiver un bouton ou lancer une commande.

## Alternatives

| Outil | Préférable si vous voulez |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | Un bouton qui ouvre une application ou une entrée, depuis un menu sur le téléviseur. Ce menu ne propose pas l’action OK. |
| [LG Input Hook](https://github.com/Simon34545/lginputhook) | Une application sur le téléviseur qui désactive un bouton, le remplace ou exécute une commande, sans CleanYourTV |

Le téléviseur est lent, lui aussi ? [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv) libère de la mémoire, également sur les téléviseurs LG rootés.

## FAQ

**Puis-je réattribuer le bouton Netflix, Alexa ou Prime Video ?** Oui, si l’outil détecte le bouton quand vous appuyez dessus. Pour l’instant, seul le bouton Alexa a été réattribué sur un vrai téléviseur.

**Le bouton OK de ma télécommande LG ne marche plus. Faut-il d’abord le nettoyer ?** Oui. Retirez les piles et nettoyez autour de la molette avec un coton-tige humidifié d’alcool isopropylique. Si cela ne suffit pas, transférez sa fonction à un autre bouton.

**Est-ce possible sans root ?** Non. LG ne permet pas aux applications ordinaires de changer ce qu’envoie un bouton.

**L’outil peut-il endommager le téléviseur ?** Il ne modifie ni le firmware ni les partitions système. Il charge un composant dans le service LG qui lit la télécommande, tant que le téléviseur est allumé. Si ce service s’arrête deux fois peu après, le script abandonne et la télécommande reste telle que LG l’a conçue. Le composant disparaît après une annulation ou un redémarrage sans le script.

**Mon nouveau bouton OK ne clique pas à l’endroit du pointeur.** Le téléviseur utilise le code 28 avec les flèches et 272 avec le pointeur, et un bouton ne peut envoyer que l’un des deux. Appuyez d’abord sur une flèche, puis sur le bouton.

**Après l’allumage, le bouton a encore son ancienne fonction.** Le script démarre environ une minute après le téléviseur. Une sortie de veille n’est pas un redémarrage.

**Le message "Button already has another rule" s’affiche ?** CleanYourTV ou un autre outil utilise ce bouton. Supprimez-y la règle, puis réessayez.

## Contribuer

Ouvrez une [issue](../../issues) avec le modèle du téléviseur, la version de webOS, le modèle de la télécommande (par exemple MR24) et les codes trouvés. Ne publiez ni mots de passe ni clés SSH.

Une question ou une idée ? Écrivez dans [Discussions](../../discussions).

## Licence

[PolyForm Noncommercial 1.0.0](LICENSE). Gratuit pour un usage non commercial. Pour un usage commercial, demandez d’abord dans une [issue](../../issues). Projet indépendant, sans lien avec LG, Amazon, Rakuten ni le projet webosbrew. À utiliser à vos risques.

Le composant qui intercepte les boutons, [inputhookpp](https://github.com/sundermann/inputhookpp) (GPL-3.0), est fourni avec CleanYourTV. Il n’est ni inclus ni modifié ici.

La bannière utilise deux photos de Pixabay ([photo principale](https://pixabay.com/photos/remote-control-isolated-cut-out-hand-2116231/), [pouce levé](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)), qui restent soumises à la [licence de contenu Pixabay](https://pixabay.com/service/license-summary/).
