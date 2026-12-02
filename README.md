# Tom Troc

Site d'échange de livres entre particuliers, développé en PHP (modèle MVC, programmation orientée objet), HTML et CSS, sans bibliothèque tierce.

## Déploiement

### Prérequis

- PHP 8.1 ou plus, avec les extensions `pdo_mysql`, `mbstring` et `fileinfo`
- MySQL 5.7 ou plus, ou MariaDB 10.3 ou plus
- Apache avec `mod_rewrite` et `AllowOverride All` (c'est le cas de XAMPP)

### Installation avec XAMPP

1. Récupérer le code dans le dossier `htdocs` de XAMPP :

   ```bash
   cd C:/xampp/htdocs
   git clone https://github.com/fncln/OC_Full_Stack_P4_TomTroc.git tomtroc
   ```

2. Démarrer Apache et MySQL depuis le panneau de contrôle de XAMPP.

3. Créer la base : dans phpMyAdmin (<http://localhost/phpmyadmin>), onglet « Importer », choisir `database/tomtroc.sql`.
   Ce fichier crée la base `tomtroc`, ses tables et ses données de départ. À importer une seule fois : pour recommencer, supprimer d'abord la base `tomtroc` dans phpMyAdmin.

4. Copier `config/config.example.php` vers `config/config.php`. Avec XAMPP, les valeurs par défaut conviennent (utilisateur `root`, mot de passe vide). Sinon, adapter `db_host`, `db_port`, `db_name`, `db_user` et `db_password`.
   Ce fichier n'est pas versionné : les identifiants de la base ne sont jamais publiés.

5. Ouvrir <http://localhost/tomtroc/>

### Autre méthode : serveur intégré de PHP

Après les étapes 3 et 4, depuis la racine du projet :

```bash
php -S localhost:8000 -t public
```

Le site est alors disponible sur <http://localhost:8000/>.

### En cas de problème

| Symptôme | Cause probable |
|---|---|
| « Fichier de configuration introuvable » | `config/config.php` n'existe pas : copier `config/config.example.php`. |
| Page d'erreur 500 | Base non importée, ou identifiants de `config/config.php` incorrects (mettre `'debug'` à `true` pour voir le détail). |
| Erreur 403 ou 404 d'Apache | `mod_rewrite` ou `AllowOverride All` n'est pas activé. |
| La photo ne s'enregistre pas | `public/uploads` n'est pas accessible en écriture, ou l'image dépasse 2 Mo. |
