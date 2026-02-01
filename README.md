# 🛠️ Générateur de Trafic Réseau pour ntopng

Ce projet permet de déployer une infrastructure légère via *Docker* (Docker) afin de simuler des flux réseaux réels. Il sert de cible d'entraînement pour les étudiants utilisant *ntopng* (*Next Generation ntop*), leur permettant d'analyser différents protocoles et volumes de données.

---

## 📋 Présentation du service

Le serveur fonctionne sur une machine unique partagée sur le réseau. Il expose deux services principaux qui puisent dans un volume de données généré dynamiquement au lancement :

1. **Serveur Web (Nginx)** : Pour le trafic *HTTP* (*HyperText Transfer Protocol*).
2. **Serveur FTP (Alpine FTP)** : Pour le trafic *FTP* (*File Transfer Protocol*).

---

## 🚀 Déploiement (Admin)

Pour démarrer l'infrastructure sur la machine hôte :

1. Assurez-vous que *Docker Compose* (*Docker Compose*) est installé.
2. Lancez la commande suivante dans le dossier du projet :
```bash
docker-compose up -d

```



### Gestion des fichiers de test

À chaque démarrage, le conteneur `generator` utilise la commande `dd` (*Data Duplicate*) pour créer :

* Un fichier `index.html` pour la navigation.
* `file_100M.dat` : Un fichier de 100 Mo de données aléatoires.
* `file_500M.dat` : Un fichier de 500 Mo de données aléatoires.

> **Note :** L'utilisation de données aléatoires via `/dev/urandom` empêche toute compression réseau qui fausserait les mesures de débit dans *ntopng*.

---

## 📂 Ressources disponibles pour les étudiants

Les étudiants doivent utiliser l'*IP* (*Internet Protocol*) de la machine serveur (ex: `192.168.1.50`) pour générer du trafic.

| Service | Port | Identifiants | Ressource / URL |
| --- | --- | --- | --- |
| **HTTP** | `8080` | Aucun | `http://<IP>:8080/file_100M.dat` |
| **HTTP** | `8080` | Aucun | `http://<IP>:8080/file_500M.dat` |
| **FTP** | `21` | `ntop` / `pass123` | `ftp://<IP>:21/file_100M.dat` |

---

## 🛠️ Guide de génération de trafic (Étudiants)

Pour tester la détection et l'analyse dans *ntopng*, voici les commandes à exécuter depuis un poste client ou un autre conteneur :

### 1. Générer du trafic HTTP

Utilisez la commande `wget` ou `curl` (*Client URL*) pour télécharger les fichiers en boucle :

```bash
# Téléchargement simple
wget http://<IP_SERVEUR>:8080/file_500M.dat

# Téléchargement en boucle (pour un flux constant)
while true; do wget -O /dev/null http://<IP_SERVEUR>:8080/file_500M.dat; sleep 2; done

```

### 2. Générer du trafic FTP

Utilisez `curl` pour simuler un transfert de fichier lourd :

```bash
# Téléchargement via FTP
curl -u ntop:pass123 -O ftp://<IP_SERVEUR>:21/file_500M.dat

```

---

## 🔍 Analyse dans ntopng

Les flux générés apparaîtront dans l'interface de *ntopng* sous les catégories suivantes :

* **Protocole :** « HTTP » ou « FTP ».
* **Application :** « Nginx » ou « ProFTPD/Vsftpd ».
* **Débit :** Analyse en temps réel de la bande passante consommée sur l'interface de collecte.
