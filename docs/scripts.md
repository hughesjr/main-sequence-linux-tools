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

- Links UE4SS mods from **~/Games/MainSequence/mods/** into the game.
- Links Unreal pak files (`.pak`, `.utoc`, `.ucas`) from **~/Games/MainSequence/paks/** into `Content/Paks/~mods/`.
- Links **designs** from [Main Sequence Tools](https://mainsequence.tools/designs) placed in **~/Games/MainSequence/designs/** into the game.

```
Usage: ms-link.sh [all|mods|paks|designs|prune]
```

| Command | Purpose |
| :--- | :--- |
| mods | link all mods in *mods/* into ue4ss |
| paks | link `.pak`/`.utoc`/`.ucas` files from *paks/* into `Content/Paks/~mods/` |
| designs | link all *designs/* (blueprints) into the game for ships and buildings |
| prune | check and remove any broken links across *mods/*, *paks/*, and *designs/* |
| all | link *mods/*, *paks/*, and *designs/*, then prune broken links |

