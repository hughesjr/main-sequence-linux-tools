# Using *ms-backup.sh* and *ms-link.sh*

## ms-backup.sh

```
Usage: ms-backup.sh [backup|restore [archive]|list|clean|all]
```
| Command | Purpose |
| :--- | :--- |
| backup | backs up your save games and game configs, is the default if no switches are passed in |
| restore [archive] | restore by itself restores the last back, or you can use a name from *list* |
| list | lists all saved backups |
| clean | removes ue4ss debug files from Saves area |
| all | does a *backup* and *clean* | 

## ms-link.sh

ms-link.sh has two purposes.

It creates links of ue4ss mods from inside the **~/Games/MainSequence/mods/** directory to install them in game.

It creates links of **designs** you download from [Main Sequence Tools](https://mainsequence.tools/designs) place into the **~/Games/MainSequence/designs/** directory.

```
ms-link.sh [all|mods|designs|prune]
```

| Command | Purpose |
| :--- | :--- |
| mods | create links for all mods in *mods/* directory to install in ue4ss |
| designs | create links for all *designs/* (blueprints) into the game for ships and buildings |
| prune | check and remove any links when you remove itesm from either the *mods/* or *designs/* directories |
| all | do all 3 items (mods/, designs, prune anything removed) |


