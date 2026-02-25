# 🎓 EduManager — Application Java Web CRUD

> Application web Java complète de gestion d'étudiants, développée avec **Servlets**, **JSP**, **JDBC**, **MySQL** et **Apache Tomcat**, suivant l'architecture **MVC**.

---

## 📋 Table des matières

- [Aperçu](#aperçu)
- [Technologies utilisées](#technologies-utilisées)
- [Prérequis](#prérequis)
- [Installation et configuration](#installation-et-configuration)
- [Structure du projet](#structure-du-projet)
- [Base de données](#base-de-données)
- [Architecture MVC](#architecture-mvc)
- [Fonctionnalités](#fonctionnalités)
- [Déploiement](#déploiement)
- [Problèmes fréquents](#problèmes-fréquents)

---

## Aperçu

EduManager est une application web Java permettant de gérer une liste d'étudiants avec les opérations CRUD complètes (Créer, Lire, Mettre à jour, Supprimer). L'interface est un dashboard professionnel construit avec Bootstrap 5.

---

## Technologies utilisées

| Technologie | Version | Rôle |
|------------|---------|------|
| Java | 17 (LTS) | Langage principal |
| Jakarta Servlet | 6.0 | Contrôleurs HTTP |
| JSP + JSTL | 3.x | Vues dynamiques |
| JDBC | — | Connexion à la BDD |
| MySQL | 8.x | Base de données |
| Apache Tomcat | 10.x | Serveur d'application |
| Maven | 3.x | Gestion des dépendances |
| Bootstrap | 5.3.2 | Interface utilisateur |

---

## Prérequis

Avant de commencer, assurez-vous d'avoir installé :

- [JDK 17](https://adoptium.net) (Eclipse Temurin recommandé)
- [Apache Tomcat 10](https://tomcat.apache.org/download-10.cgi)
- [MySQL 8](https://dev.mysql.com/downloads/installer/)
- [Maven 3](https://maven.apache.org/download.cgi)
- [IntelliJ IDEA](https://www.jetbrains.com/idea/) (ou tout autre IDE Java)

---

## Installation et configuration

### 1. Cloner le projet

```bash
git clone https://github.com/votre-username/StudentApp.git
cd StudentApp
```

### 2. Configurer la base de données

Connectez-vous à MySQL et exécutez le script suivant :

```sql
CREATE DATABASE IF NOT EXISTS tp1_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE tp1_db;

CREATE TABLE student (
    id         INT           PRIMARY KEY AUTO_INCREMENT,
    nom        VARCHAR(50)   NOT NULL,
    prenom     VARCHAR(50)   NOT NULL,
    email      VARCHAR(100)  UNIQUE,
    age        INT           CHECK (age > 0 AND age < 120),
    filiere    VARCHAR(50),
    created_at TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

-- Données de test
INSERT INTO student (nom, prenom, email, age, filiere) VALUES
  ('Diallo',    'Mamadou',  'mamadou@mail.com',  21, 'Informatique'),
  ('Koné',      'Fatou',    'fatou@mail.com',    20, 'Mathématiques'),
  ('Traoré',    'Ibrahim',  'ibrahim@mail.com',  22, 'Physique'),
  ('Coulibaly', 'Aminata',  'aminata@mail.com',  19, 'Informatique');
```

> **Note Ubuntu** : Si vous ne pouvez pas vous connecter avec `mysql -u root -p`, utilisez `sudo mysql` puis exécutez :
> ```sql
> ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'votre_mot_de_passe';
> FLUSH PRIVILEGES;
> ```

### 3. Configurer les identifiants de connexion

Ouvrez `src/main/java/com/tp1/dao/StudentDAO.java` et modifiez :

```java
private String jdbcURL     = "jdbc:mysql://localhost:3306/tp1_db";
private String jdbcUsername = "root";
private String jdbcPassword = "votre_mot_de_passe";
```

### 4. Compiler le projet

```bash
mvn clean package
```

Le fichier `StudentApp.war` sera généré dans le dossier `target/`.

### 5. Déployer sur Tomcat

```bash
sudo cp target/StudentApp.war /var/lib/tomcat10/webapps/
sudo systemctl restart tomcat10
```

### 6. Accéder à l'application

Ouvrez votre navigateur et allez sur :

```
http://localhost:8080/StudentApp/
```

---

## Structure du projet

```
StudentApp/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/tp1/
│       │       ├── dao/
│       │       │   └── StudentDAO.java        # Accès aux données (CRUD SQL)
│       │       ├── model/
│       │       │   └── Student.java           # Classe modèle (JavaBean)
│       │       └── servlet/
│       │           └── StudentServlet.java    # Contrôleur principal
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml                   # Configuration servlet
│           ├── list.jsp                      # Vue : liste des étudiants
│           └── form.jsp                      # Vue : formulaire ajout/modification
├── pom.xml                                   # Configuration Maven
└── README.md
```

---

## Base de données

### Schéma de la table `student`

| Colonne | Type | Contrainte | Description |
|---------|------|-----------|-------------|
| `id` | INT | PK, AUTO_INCREMENT | Identifiant unique |
| `nom` | VARCHAR(50) | NOT NULL | Nom de famille |
| `prenom` | VARCHAR(50) | NOT NULL | Prénom |
| `email` | VARCHAR(100) | UNIQUE | Adresse email |
| `age` | INT | CHECK (1-119) | Âge de l'étudiant |
| `filiere` | VARCHAR(50) | — | Filière d'études |
| `created_at` | TIMESTAMP | DEFAULT NOW() | Date d'inscription |

---

## Architecture MVC

```
Navigateur
    │
    ▼
StudentServlet.java  ←── Contrôleur (C)
    │
    ├──► StudentDAO.java  ←── Modèle (M)
    │         │
    │         ▼
    │      MySQL (tp1_db)
    │
    └──► list.jsp / form.jsp  ←── Vue (V)
```

**Flux d'une requête :**
1. Le navigateur envoie une requête HTTP à la servlet
2. La servlet lit le paramètre `action` (`list`, `new`, `insert`, `edit`, `update`, `delete`)
3. Elle appelle la méthode correspondante du DAO
4. Le DAO exécute la requête SQL et retourne les données
5. La servlet transmet les données à la JSP via `request.setAttribute()`
6. La JSP génère le HTML et l'envoie au navigateur

---

## Fonctionnalités

- ✅ **Lister** tous les étudiants dans un tableau interactif
- ✅ **Ajouter** un nouvel étudiant via un formulaire
- ✅ **Modifier** les informations d'un étudiant existant
- ✅ **Supprimer** un étudiant avec confirmation
- ✅ **Recherche** en temps réel dans le tableau (côté client)
- ✅ **Badges colorés** par filière (Informatique, Mathématiques, Physique...)
- ✅ **Interface responsive** avec sidebar de navigation

---

## Déploiement

### Développement (avec IntelliJ IDEA Ultimate)

1. `Run → Edit Configurations → + → Tomcat Server → Local`
2. Onglet **Server** : pointer vers votre dossier Tomcat
3. Onglet **Deployment** : ajouter `StudentApp:war exploded`
4. Context path : `/StudentApp`
5. Lancer avec ▶ ou `Shift+F10`

### Production (fichier WAR)

```bash
# Compiler
mvn clean package

# Copier le WAR dans Tomcat
sudo cp target/StudentApp.war /var/lib/tomcat10/webapps/

# Redémarrer Tomcat
sudo systemctl restart tomcat10

# Vérifier les logs
sudo journalctl -u tomcat10 -f
```

---

## Problèmes fréquents

### ❌ `No suitable driver found for jdbc:mysql`

Le driver JDBC n'est pas chargé. Vérifiez que la méthode `getConnection()` contient :

```java
Class.forName("com.mysql.cj.jdbc.Driver");
```

Et que la dépendance est présente dans `pom.xml` **sans** `<scope>provided</scope>` :

```xml
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <version>8.3.0</version>
</dependency>
```

### ❌ `Access denied for user 'root'@'localhost'`

Sur Ubuntu, MySQL utilise `auth_socket` par défaut. Corrigez avec :

```bash
sudo mysql
```
```sql
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'votre_mot_de_passe';
FLUSH PRIVILEGES;
```

### ❌ Erreur 404 après soumission du formulaire

Vérifiez deux choses :

1. Le formulaire JSP utilise bien `method="post"` et la servlet a une méthode `doPost`
2. L'`action` du formulaire pointe vers la bonne URL :
```jsp
<form action="${pageContext.request.contextPath}/?action=insert" method="post">
```

### ❌ La servlet n'est jamais appelée (index.jsp prioritaire)

Supprimez `src/main/webapp/index.jsp` — Tomcat le charge en priorité sur la servlet mappée sur `/`.

---

## Auteur

Projet réalisé dans le cadre d'un TP académique Java Web.
