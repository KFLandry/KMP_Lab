# Audit d’accessibilité Android de PokéQuiz

## Environnement et méthode

APK debug sur l’AVD Medium_Phone_With_Google_Play_Store, Android 17 (API 37), écran de 1080 × 2400 px à 420 dpi, interface en anglais. Relevés initiaux en thème clair et à l’échelle de police 1,0. L’inspection associe les écrans rendus, les nœuds d’accessibilité Android et les sources Compose qui produisent ces nœuds. Les corrections apportées aux composants partagés se trouvent dans `shared/src/commonMain`. La validation porte sur Android.

Les contrastes ci-dessous sont calculés à partir des couleurs sRGB opaques du thème, selon la luminance relative. Les seuils retenus sont 4,5:1 pour le texte courant et 3:1 pour le grand texte. La recommandation Android pour les actions tactiles est 48 × 48 dp. Compose peut étendre la zone tactile au-delà du dessin visible. [Guide Android](https://developer.android.com/guide/topics/ui/accessibility/apps) · [WCAG 2.2, contraste minimum](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html)

## Constats et corrections

| Écran | Constat avant correction et impact | Correction |
|---|---|---|
| Accueil | Le commutateur exposait un nœud cochable sans nom. Son libellé était un frère indépendant. Le classement ressemblait à une petite légende. | Une seule ligne basculable réunit libellé, rôle Switch et état sur au moins 48 dp de hauteur. Le classement utilise un bouton texte. Le contenu défile et les choix de durée peuvent revenir à la ligne. |
| Navigation | Le retour de la barre exposait seulement « ← ». Sa largeur accessible mesurée était 101 px, soit 38,5 dp. Le texte de retour français dans la fiche et le classement était « < ». | Boutons avec libellé localisé « Retour » ou « Back ». |
| Pokédex | Six cartes visibles annonçaient toutes « carte » sans action de clic exposée. Les noms et numéros visibles étaient masqués. Le compteur utilisait 8 sp. | Les cartes cliquables reprennent la sémantique de leurs textes. Le compteur utilise la typographie Material labelMedium. |
| Fiche et illustrations | Les images et les types proposaient des clics sans effet. Le texte blanc sur le fond jaune du type electric donnait 1,50:1. | Les types sont des surfaces informatives. Le texte utilise le noir ou le blanc selon la luminance (14,01:1 pour electric). Les illustrations accompagnées du nom n’ajoutent plus de point d’arrêt. |
| Quiz | L’arbre exposait l’URL brute du sprite 437 et une action sans effet. L’intitulé de saisie disparaissait à la frappe. L’indice était un petit texte cliquable. | Description non visuelle par numéro et types, champ avec libellé permanent, bouton Indice et annonce polie du nouvel indice. |
| Réponse | Le verdict visible était effacé de l’arbre. Un utilisateur pouvait lire les points et la solution, sans entendre le verdict. Le bandeau de réussite blanc sur vert donnait 1,76:1. | Verdict exposé comme titre et région dynamique polie. Le texte noir sur le vert donne 11,91:1. Les points utilisent la couleur de texte du thème. |
| Pseudo | La validation produisait un message précis dans le modèle, mais le composant affichait seulement l’état d’erreur. | Le champ affiche le message localisé sous la saisie. Le pseudo maximal autorisé est de 16 caractères. |
| Thème clair | Sur le fond #FFFBFF, les textes secondaires donnaient 1,85:1 et le texte de bonus 1,49:1. Cette palette affectait aussi les choix du menu, les lignes du Pokédex et le classement. | Les nouvelles couleurs #605255 et #795C00 donnent respectivement 7,23:1 et 6,13:1. |

## Captures avant correction

[Accueil](avant-accueil.png) · [Pokédex](avant-pokedex.png) · [Question](avant-question.png) · [Verdict](avant-reponse.png)

Les captures situent les contrôles. Dans le relevé de l’accueil, le commutateur était marqué `NAF=true` (contrôle sans libellé exploitable) et mesurait déjà 126 × 126 px en incluant son extension tactile. Le défaut confirmé était l’absence de nom. Dans le Pokédex, les nœuds avaient `content-desc="carte"`. Dans le quiz, la description contenait un chemin `sprites/437/regular.png`. Le texte « Wrong answer » était absent du relevé du verdict.

