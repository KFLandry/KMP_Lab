# Audit d’accessibilité Android — PokéQuiz

## Périmètre

Audit de la version Android exécutée sur un émulateur Android 17 (API 37), avec une résolution de 1080 × 2400 px et une densité de 420 dpi. L’interface observée était en anglais. L’examen a porté sur les parcours Accueil, Pokédex, fiche Pokémon, quiz, réponse et saisie du pseudo, ainsi que sur les libellés accessibles, les rôles, les actions, le contraste et l’agrandissement du texte.

Les critères de contraste utilisés sont de 4,5:1 pour le texte courant et de 3:1 pour le grand texte. Android recommande une zone tactile d’au moins 48 × 48 dp. [Guide d’accessibilité Android](https://developer.android.com/guide/topics/ui/accessibility/apps) · [WCAG 2.2 — contraste minimum](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html)

## Constats et corrections

### Accueil — commutateur sans nom accessible

**Constat.** Le commutateur du mode silhouette était annoncé comme un contrôle cochable sans libellé. Le texte visible était séparé du contrôle.

![Avant — accueil et commutateur du mode silhouette](avant-accueil.png)

**Correction.** Le commutateur et son libellé forment maintenant un contrôle unique avec un rôle Switch et un état annoncé. Sa ligne offre une hauteur minimale de 48 dp. L’écran peut défiler et les options de nombre de questions passent à la ligne si nécessaire. Le lien textuel vers le classement est devenu un bouton.

![Après — accueil corrigé](apres-accueil.png)

### Navigation — retour représenté par une flèche

**Constat.** La flèche seule dans la barre supérieure ne donnait pas de nom à l’action Retour. Sa zone mesurait 101 px de large, soit environ 38,5 dp.

![Avant — barre supérieure du Pokédex](avant-pokedex.png)

**Correction.** Les commandes de retour utilisent désormais un bouton avec un libellé traduit, « Back » ou « Retour ».

![Après — barre supérieure corrigée](apres-fiche.png)

### Pokédex — cartes annoncées de façon identique

**Constat.** Les six cartes visibles dans la grille avaient toutes la description « carte ». Les noms et numéros visibles des Pokémon n’étaient donc pas transmis comme contenu de la carte.

![Avant — cartes du Pokédex](avant-pokedex.png)

**Correction.** La description générique a été retirée. Chaque carte cliquable expose maintenant les textes qui lui sont propres, notamment le numéro et le nom du Pokémon. Le compteur utilise une taille de texte Material standard au lieu de 8 sp.

![Après — cartes du Pokédex](apres-pokedex.png)

### Fiche Pokémon — actions sans effet et types peu contrastés

**Constat.** L’image et les pastilles de type étaient annoncées comme interactives alors qu’elles n’exécutaient aucune action. Pour le type électrique, le texte blanc sur jaune avait un contraste de 1,50:1.

![Avant — écran du Pokédex et ses éléments de carte](avant-pokedex.png)

**Correction.** Les illustrations et les types sont présentés comme des informations, sans fausse action. L’image ne crée pas un arrêt de lecture redondant lorsque son nom est déjà affiché. Les types utilisent une surface informative et une couleur de texte calculée selon la luminance. Pour le type électrique, le contraste calculé est de 14,01:1.

![Après — fiche Pokémon](apres-fiche.png)

### Quiz — URL d’image annoncée et commandes difficiles à identifier

**Constat.** Le lecteur d’écran recevait l’URL brute de l’image mystère. Le champ perdait son intitulé visible après la saisie et l’action « Indice » était un petit texte cliquable.

![Avant — question du quiz](avant-question.png)

**Correction.** L’image est décrite par le numéro et les types du Pokémon, sans révéler son nom. Le champ conserve un libellé permanent. L’indice est un bouton et son apparition est annoncée comme une mise à jour polie.

![Après — question et indice](apres-question.png)

### Réponse — verdict non annoncé et contraste insuffisant

**Constat.** Le verdict visible (« Wrong answer ») était supprimé de l’arbre d’accessibilité. Le bandeau de bonne réponse, en texte blanc sur fond vert, avait un contraste de 1,76:1.

![Avant — écran de réponse au quiz](avant-reponse.png)

**Correction.** Le verdict est exposé comme titre et région dynamique polie. Le texte noir sur le vert de réussite atteint 11,91:1. Les points utilisent maintenant la couleur de texte du thème.

![Après — verdict accessible](apres-reponse.png)

### Pseudo — erreur non affichée sous le champ

**Constat.** Le modèle calculait un message de validation, mais le champ n’affichait pas ce message.

**Correction.** Le texte d’erreur localisé apparaît sous le champ. La capture montre le message lorsque le pseudo dépasse la limite de 16 caractères. L’état initial défectueux n’a pas été capturé avant la correction.

![Après — erreur de validation du pseudo](apres-erreur-pseudo.png)

### Thème clair — contraste des textes secondaires

**Constat.** Sur le fond clair, le texte secondaire avait un contraste de 1,85:1 et le texte de bonus de 1,49:1.

![Avant — accueil en thème clair](avant-accueil.png)

**Correction.** Les couleurs secondaires du thème ont été assombries. Le contraste calculé atteint 7,23:1 pour le texte secondaire et 6,13:1 pour le texte de bonus.

![Après — accueil avec les couleurs corrigées](apres-accueil.png)

## Vérification

L’APK debug Android s’est compilé et installé. La tâche `:shared:testAndroidHostTest` a réussi. Un parcours automatisé sur l’émulateur a vérifié l’accueil, le Pokédex, l’ouverture et le retour d’une fiche, l’indice, cinq réponses erronées, l’accès aux résultats et le message d’erreur du pseudo. L’alternative textuelle observée pour une question était « Mystery Pokémon, number 374. Types: steel, psychic. ».

À 200 % de taille de texte et en thème sombre, l’accueil reste défilable et ses commandes sont présentes. Le titre pixel « PokéQuiz » se répartit sur deux lignes et la mise en page devient très haute. Ce point visuel reste à améliorer pour les très grandes tailles de texte.

![Accueil à 200 % de taille de texte en thème sombre](apres-accueil-200-sombre.png)

### Audit TalkBack

**Parcours vérifié.** TalkBack (Android Accessibility Suite) a été activé sur l’émulateur Android 17 avec la synthèse vocale Google en anglais. La navigation au clavier a parcouru les choix de durée, le bouton de lancement, le retour, le champ de réponse et l’indice. Le focus visible se déplace sur les commandes; l’arbre d’accessibilité expose leurs libellés et états. La question expose l’alternative « Mystery Pokémon, number 165. Types: bug, flying. », le champ « French name » et le bouton « Hint ».

![Focus TalkBack sur le retour dans le quiz](talkback-question.png)

![Focus TalkBack sur le champ de réponse](talkback-champ-focus.png)

**Action et résultat.** Le bouton « Hint » a pu être activé au clavier; l’indice « Hint: C » est apparu dans l’interface et dans l’arbre d’accessibilité comme contenu de texte. Les journaux de l’émulateur confirment que TalkBack a demandé la synthèse vocale pendant le parcours.

![Indice affiché pendant le parcours TalkBack](talkback-indice.png)

**Bilan.** Aucun défaut TalkBack supplémentaire n’a été constaté sur ce parcours. L’environnement permet de vérifier le focus, les libellés, les états exposés et le déclenchement de la synthèse, mais pas d’écouter ni d’enregistrer directement le son; le contenu exact de chaque annonce n’a donc pas été validé à l’oreille.
