# Git Practice — Exercices

Repo fictif qui simule la structure de vegaReact.
Chaque exercice se fait dans ce repo. Lis bien l'état avant de commencer.

---

## Exercice 1 — Lire l'état du repo

**Objectif :** Comprendre ce qui se passe avant de toucher quoi que ce soit.

```bash
git log --oneline --graph --all
```

Tu dois voir deux branches qui ont divergé depuis le commit initial :
- `main` a 3 commits d'avance (Card, fix Button, export)
- `feature/checkbox` a 2 commits d'avance (Checkbox, export)

```bash
git rev-list --left-right --count main...feature/checkbox
```

Combien de commits d'avance/retard ?

---

## Exercice 2 — Rebase (situation du 29 avril)

**Objectif :** Mettre `feature/checkbox` à jour par rapport à `main`, comme on l'a fait aujourd'hui.

```bash
git checkout feature/checkbox
git rebase main
```

Git va s'arrêter sur un conflit dans `src/index.ts`.
Les deux branches ont modifié ce fichier. Ouvre-le, tu verras :

```
<<<<<<< HEAD
export { Button } ...
export { InputText } ...
export { Card } ...        ← vient de main
=======
export { Button } ...
export { InputText } ...
export { Checkbox } ...    ← vient de feature/checkbox
>>>>>>> c0e1f5d
```

**Résolution :** Garde les deux exports, supprime les marqueurs `<<<<`, `====`, `>>>>`.

```ts
export { Button } from "./components/Button";
export { InputText } from "./components/InputText";
export { Card } from "./components/Card";
export { Checkbox } from "./components/Checkbox";
```

Puis :
```bash
git add src/index.ts
git rebase --continue
git log --oneline --graph --all   # vérifie que la branche est bien rebasée
```

---

## Exercice 3 — Stash

**Objectif :** Mettre de côté du travail en cours pour changer de branche.

```bash
git checkout feature/checkbox
```

Commence à modifier `src/components/Checkbox/Checkbox.tsx` (ajoute n'importe quoi).

Maintenant tu veux aller sur `main` sans commiter :

```bash
git stash
git checkout main
# fais ce que tu veux sur main
git checkout feature/checkbox
git stash pop   # récupère tes changements
```

Vérifie avec `git status` à chaque étape.

---

## Exercice 4 — Amend (corriger le dernier commit)

**Objectif :** Tu as oublié un fichier dans ton dernier commit.

```bash
git checkout feature/checkbox
```

Crée un fichier `src/components/Checkbox/Checkbox.css` :

```css
.vega-checkbox {
  display: flex;
  align-items: center;
  gap: 0.5rem;
}
```

Tu réalises que tu aurais dû l'inclure dans le dernier commit.

```bash
git add src/components/Checkbox/Checkbox.css
git commit --amend   # modifie le dernier commit
```

Ton éditeur s'ouvre pour modifier le message. Sauvegarde et ferme.

```bash
git log --oneline   # le dernier commit contient maintenant le CSS
```

> ⚠️ Amend réécrit l'historique. Ne jamais faire ça sur un commit déjà pushé sur une branche partagée.

---

## Exercice 5 — Reset (défaire un commit)

**Objectif :** Tu as commité trop vite et tu veux défaire ça.

```bash
git checkout main
```

Crée un commit de test :
```bash
echo "// TODO: fix this" >> src/components/Button/Button.tsx
git add .
git commit -m "wip: test commit to undo"
git log --oneline   # tu vois le commit
```

Défaire le commit (garde les changements en local) :
```bash
git reset HEAD~1
git log --oneline   # le commit a disparu
git status          # mais les changements sont toujours là
git restore src/components/Button/Button.tsx  # annule aussi les changements
```

---

## Exercice 6 — Log avancé

Commandes utiles à tester :

```bash
git log --oneline --graph --all          # vue arborescente
git log --oneline -5                     # 5 derniers commits
git log --author="Vega Dev" --oneline    # par auteur
git diff main..feature/checkbox          # diff entre deux branches
git diff main..feature/checkbox --stat  # résumé du diff
git show HEAD                            # détail du dernier commit
git show HEAD:src/index.ts               # voir un fichier à un commit précis
```

---

## Reset du repo

Si tu veux tout réinitialiser pour recommencer :

```bash
git checkout main
git branch -D feature/checkbox
git checkout -b feature/checkbox 30742c5   # remplace par le hash du 1er commit
# refaire les commits Checkbox manuellement
```

Ou recrée le repo depuis zéro avec le script `./reset.sh`.
