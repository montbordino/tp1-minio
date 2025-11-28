# ☁️ Déploiement d'un Site Statique sur MinIO avec OpenTofu

Ce projet est un TP visant à démontrer l'utilisation de l'**Infrastructure as Code (IaC)** via **OpenTofu** pour déployer et gérer un site web statique hébergé sur un serveur **MinIO**.

## 🛠️ Pré-requis

Pour exécuter ce projet, vous devez avoir installé et configuré les éléments suivants sur votre machine :

1.  **OpenTofu** : L'outil d'IaC.
2.  **MinIO Server et Client** : MinIO est le serveur de stockage S3.
3.  **MinIO Server Démarré** : Le serveur MinIO doit être en cours d'exécution.

-----

## 💾 Structure du Projet

L'architecture des fichiers est organisée comme suit :

```
.
├── infra/              # Contient tous les fichiers OpenTofu (IaC)
│   ├── main.tf
│   ├── variables.tf
│   └── terraform.tfvars
└── website/
    └── src/            # Contient les fichiers du site web statique
        ├── index.html
        └── style.css
```

-----

## ⚙️ Lancement du Serveur MinIO

Avant tout déploiement, vous devez démarrer votre serveur MinIO.

1.  Ouvrez un terminal et exécutez la commande MinIO :

    ```bash
    minio server ~/minio-data --console-address ":9001"
    ```

2.  Le serveur MinIO sera alors accessible à l'adresse par défaut `http://127.0.0.1:9000` et la console d'administration sur `http://127.0.0.1:9001/`.

-----

## 🚀 Déploiement avec OpenTofu

Suivez ces étapes pour déployer le bucket S3.

```bash
cd infra
tofu init
tofu apply
```

*Lors de l'exécution, OpenTofu vous demandera les valeurs des variables sensibles (`minio_user` et `minio_password`) si elles ne sont pas définies via des variables d'environnement ou un autre fichier de variables.*

-----

## 👁️ Vérification du Rendu

Une fois le déploiement réussi, votre site web est accessible via l'API S3 de MinIO.

  * **Console MinIO (Vérification du Bucket et des Objets)** :

      * Dans le navigateur : `http://127.0.0.1:9001/browser/tp1-webbucket/`

  * **Rendu du Site Web** :

      * Dans le navigateur : `http://127.0.0.1:9000/tp1-webbucket/index.html`

-----

## 🗑️ Destruction et Nettoyage

Pour détruire proprement les ressources créées par OpenTofu (le bucket S3 et tous les objets qu'il contient), utiliser la commande `destroy`.

### 1\. Destruction des Ressources

```bash
tofu destroy
```

### 2\. Actualisation (Nettoyage et Redéploiement)

Après la destruction, peut modifier le code source (`website/src/`) et relancer le déploiement avec :

```bash
tofu apply
```