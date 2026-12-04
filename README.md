# NativeConvert

## Installer et tester (Windows)

1. Sur la page GitHub du projet, ouvre **Releases** et sélectionne la dernière version.
2. Dans **Assets**, télécharge `NativeConvert-Setup-x64.exe`.
3. Ouvre le fichier et suis les instructions d'installation.
4. Fais un clic droit sur une image PNG, JPG, JPEG ou WebP, ou sur un dossier, puis sélectionne **NativeConvert**. Sous Windows 11, l'option peut se trouver dans **Afficher plus d'options**.

L'installation est réservée à l'utilisateur courant et ne demande pas les droits administrateur. Pour désinstaller l'application, ouvre **Paramètres > Applications > Applications installées**, puis désinstalle NativeConvert.

> **Avertissement — projet en développement :** NativeConvert est encore un prototype. La conversion de fichiers n'est pas implémentée. Pour le moment, l'entrée du menu contextuel lance l'application avec le chemin du fichier ou du dossier sélectionné, mais ne convertit rien.

L'installeur n'est pas signé. Windows peut donc afficher un avertissement SmartScreen. Ne lance le fichier que si tu fais confiance à sa provenance.

## Pour les développeurs

L'installeur prend en charge Windows 10 version 2004 (build 19041) ou plus récent, et Windows 11, en 64 bits.

Pour générer l'installeur depuis le dépôt, il faut Rust et Inno Setup 6. Dans PowerShell, exécute :

```powershell
.\package\build-setup.ps1
```

Le fichier `package\dist\NativeConvert-Setup-x64.exe` est prêt à être ajouté aux **Assets** d'une GitHub Release.

## Licence

NativeConvert est distribué sous licence MIT. Voir [LICENSE](LICENSE).
