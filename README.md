# NativeConvert

## Installer et tester (Windows)

1. Sur la page GitHub du projet, ouvre **Releases** et sélectionne la dernière version.
2. Dans **Assets**, télécharge `NativeConvert-Setup-x64.exe`.
3. Lance l'installeur et accepte la demande pour ajouter le certificat auto-signé NativeConvert aux certificats racines de confiance de ton compte Windows.
4. Après l'installation, fais un clic droit sur une image PNG, JPG, JPEG ou WebP, ou sur un dossier. **NativeConvert** doit apparaître dans le menu principal de Windows 11.

Cet installeur de test ajoute le certificat auto-signé de NativeConvert aux magasins « Autorités de certification racines de confiance » et « Personnes approuvées » de l'utilisateur courant. Il affiche son empreinte et demande une confirmation ; le certificat reste approuvé jusqu'à sa suppression manuelle. N'accepte cette demande que si l'installeur provient de la Release officielle du projet. Windows peut également afficher un avertissement SmartScreen, car l'installeur lui-même n'est pas signé.

Pour désinstaller NativeConvert, ouvre **Paramètres > Applications > Applications installées**, puis désinstalle le paquet NativeConvert.

> **Avertissement — projet en développement :** NativeConvert est encore un prototype. La conversion de fichiers n'est pas implémentée. Pour le moment, l'entrée du menu contextuel lance l'application avec le chemin du fichier ou du dossier sélectionné, mais ne convertit rien.

L'installeur n'est pas signé. Windows peut donc afficher un avertissement SmartScreen. Ne lance le fichier que si tu fais confiance à sa provenance.

## Pour les développeurs

L'installeur prend en charge Windows 10 version 2004 (build 19041) ou plus récent, et Windows 11, en 64 bits.

Pour générer le MSIX et l'installeur EXE unique depuis le dépôt, il faut Rust, Inno Setup 6 et le Windows 10 SDK. Le certificat de signature doit se trouver dans le magasin personnel de l'utilisateur et son sujet doit correspondre à `Publisher` dans `package\AppxManifest.xml`. Dans PowerShell, exécute :

```powershell
.\package\build-setup.ps1
```

Si plusieurs certificats correspondent, indique l'empreinte voulue avec `-CertificateThumbprint`. Le fichier unique `package\dist\NativeConvert-Setup-x64.exe` est prêt à être ajouté aux **Assets** d'une GitHub Release. Il embarque le MSIX et le certificat public ; ne distribue jamais la clé privée.

## Licence

NativeConvert est distribué sous licence MIT. Voir [LICENSE](LICENSE).
