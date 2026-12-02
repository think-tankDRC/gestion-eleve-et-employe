# EduPilot — Gestion scolaire (version pilote)

## Démarrage
Décompresser le ZIP et ouvrir `index.html` avec Chrome ou Edge. Une connexion Internet est requise pour les bibliothèques CDN (Tailwind, Font Awesome, Chart.js, scanner QR, Excel). Les exports PDF utilisent les copies locales de jsPDF 2.5.2 et jsPDF-AutoTable 3.8.4. La génération des codes QR utilise la copie locale de QRCode.js 1.0.0. Conserver le dossier `vendor` à côté de `index.html`. Pour une origine stable et la caméra : dans le dossier, lancer `python -m http.server 8080`, puis ouvrir http://localhost:8080. Aucune compilation frontend nécessaire.

Le mode démonstration s'ouvre directement, sans identifiants. Il utilise IndexedDB, avec des exemples fictifs. Les données restent dans le navigateur et ne sont pas synchronisées. N'y introduisez pas de données réelles. Les paramètres permettent de modifier les quatre couleurs, l'identité et le logo de l'école, et de sauvegarder les données en JSON. Le taux de change initial est fictif : modifier avant les essais.

## Supabase (pilote administrateur, pas production)
1. Créer un projet dédié et lancer `database.sql` dans SQL Editor.
2. Créer un utilisateur dans Authentication > Users, copier son UUID et ajouter celui-ci à `school_admins` depuis SQL Editor.
3. Dans `index.html`, renseigner `SUPABASE_URL` et `SUPABASE_ANON_KEY` avec l'URL et la clé publique, jamais la clé service_role.
4. Ouvrir l'application sous HTTPS ou localhost et se connecter. Les données de démonstration ne sont pas importées.

## Périmètre réalisé
Navigation SPA, tableaux CRUD, recherche, tri et pagination locale, fiches, QR et pointage, classes, horaires avec contrôle des conflits côté client, notes et bulletins simples, paiements partiels USD/CDF, paie, charges, caisse, rapports, paramètres, import et export via CDN. Les documents PDF sont des modèles génériques. Les données sont classées par année.

## Limites et travaux restants
Le SQL est un schéma JSONB de pilote administrateur, et non le modèle relationnel complet demandé. Les rôles granulaires, l'espace parent, la gestion des utilisateurs dans l'interface, les contraintes transactionnelles métier côté serveur, les journaux infalsifiables, la pagination distante, la gestion des accès aux documents, les sauvegardes/restaurations vérifiées, la synchronisation concurrente, les bourses/réductions et les paiements multiples de paie nécessitent un développement complémentaire. Les photos restent dans les dossiers JSON au lieu de Supabase Storage. Les bulletins ne comprennent pas encore tous les éléments du modèle officiel. Le calendrier est une liste, non une grille interactive. Les documents administratifs spécialisés, le classement, les filtres avancés, les affectations multiples de parents, la réinscription avec historique complet, les services email/SMS/WhatsApp et la PWA ne sont pas finalisés. Les contrôles financiers sont locaux, non transactionnels : ne pas utiliser en production avec de vraies données. Les CDN et la caméra sont à vérifier dans un navigateur connecté. La clé et le projet Supabase réels n'ont pas été fournis.

## Tests
Syntaxe JavaScript vérifiée avec Node. Voir TESTS.txt pour les autres tests réellement exécutés.
