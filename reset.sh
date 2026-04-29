#!/bin/bash
# Remet le repo dans l'état initial pour recommencer les exercices

set -e

echo "Remise à zéro du repo..."

# Revenir sur main propre
git checkout main
git reset --hard HEAD

# Supprimer les branches de feature si elles existent
git branch -D feature/checkbox 2>/dev/null || true
git branch -D feature/checkbox-rebased 2>/dev/null || true

# Recréer feature/checkbox depuis le 1er commit
FIRST_COMMIT=$(git log --oneline | tail -1 | cut -d' ' -f1)
git checkout -b feature/checkbox "$FIRST_COMMIT"

# Recreer Checkbox
mkdir -p src/components/Checkbox

cat > src/components/Checkbox/Checkbox.tsx << 'EOF'
import React from "react";

interface CheckboxProps {
  label: string;
  checked: boolean;
  onChange: (checked: boolean) => void;
}

export const Checkbox = ({ label, checked, onChange }: CheckboxProps) => {
  return (
    <label className="vega-checkbox">
      <input
        type="checkbox"
        checked={checked}
        onChange={(e) => onChange(e.target.checked)}
      />
      {label}
    </label>
  );
};
EOF

cat > src/components/Checkbox/index.ts << 'EOF'
export { Checkbox } from "./Checkbox";
EOF

git add . && git commit -m "feat: add Checkbox component"

cat > src/index.ts << 'EOF'
export { Button } from "./components/Button";
export { InputText } from "./components/InputText";
export { Checkbox } from "./components/Checkbox";
EOF

git add . && git commit -m "chore: export Checkbox from index"

git checkout feature/checkbox

echo ""
echo "Repo remis à zéro. Tu es sur feature/checkbox."
git log --oneline --graph --all
