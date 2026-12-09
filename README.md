# NativeConvert

## Installer et tester (Windows)

1. Sur la page GitHub du projet, ouvre **Releases** et sélectionne la dernière version.
2. Dans **Assets**, télécharge `NativeConvert-Setup-x64.exe`.
3. Ouvre le fichier et suis les instructions d'installation.
4. Fais un clic droit sur une image PNG, JPG, JPEG ou WebP, ou sur un dossier, puis sélectionne **NativeConvert**. Avec cet installeur EXE, Windows 11 peut placer l'option dans **Afficher plus d'options**.

### Tester l'intégration au menu principal de Windows 11

L'installeur EXE ajoute une commande de menu contextuel classique. Pour tester l'extension intégrée au menu principal de Windows 11, construis et installe le paquet MSIX signé :

```powershell
$cert = Get-ChildItem Cert:\CurrentUser\My |
    Where-Object { $_.Subject -eq 'CN=NativeConvertDev' -and $_.HasPrivateKey -and $_.NotAfter -gt (Get-Date) } |
    Select-Object -First 1
if (-not $cert) {
    $cert = New-SelfSignedCertificate -Type CodeSigningCert -Subject 'CN=NativeConvertDev' -CertStoreLocation Cert:\CurrentUser\My
}
.\package\build-msix.ps1 -CertificateThumbprint $cert.Thumbprint
Import-Certificate -FilePath ".\package\dist\NativeConvertDev.cer" -CertStoreLocation Cert:\CurrentUser\TrustedPeople
Add-AppxPackage -Path ".\package\dist\NativeConvert.Dev_1.0.0.1_x64.msix"
```

Le certificat de développement est auto-signé et destiné aux tests. Pour distribuer l'application au public sans demander aux utilisateurs de faire confiance à un certificat de développement, il faut la signer avec un certificat reconnu ou la publier dans le Microsoft Store.

L'installation est réservée à l'utilisateur courant et ne demande pas les droits administrateur. Pour désinstaller l'application, ouvre **Paramètres > Applications > Applications installées**, puis désinstalle NativeConvert.

> **Avertissement — projet en développement :** NativeConvert est encore un prototype. La conversion de fichiers n'est pas implémentée. Pour le moment, l'entrée du menu contextuel lance l'application avec le chemin du fichier ou du dossier sélectionné, mais ne convertit rien.

L'installeur n'est pas signé. Windows peut donc afficher un avertissement SmartScreen. Ne lance le fichier que si tu fais confiance à sa provenance.

## Pour les développeurs

L'installeur prend en charge Windows 10 version 2004 (build 19041) ou plus récent, et Windows 11, en 64 bits.

Pour générer l'installeur EXE depuis le dépôt, il faut Rust et Inno Setup 6. Dans PowerShell, exécute :

```powershell
.\package\build-setup.ps1
```

Le fichier `package\dist\NativeConvert-Setup-x64.exe` est prêt à être ajouté aux **Assets** d'une GitHub Release.

## Licence

NativeConvert est distribué sous licence MIT. Voir [LICENSE](LICENSE).
