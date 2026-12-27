<?php
// Uniquement des informations non sensibles.
// phpinfo() est volontairement évité : il expose les variables d'environnement et les chemins du serveur.
$infos = [
    "Application"       => "TP Docker PHP/Apache (D-CLIC DevOps, semaine 3)",
    "Version"           => getenv("APP_VERSION") ?: "inconnue",
    "Version PHP"       => PHP_MAJOR_VERSION . "." . PHP_MINOR_VERSION,
    "Serveur"           => "Apache",
    "Fuseau horaire"    => date_default_timezone_get(),
    "Pages disponibles" => "/, /info.php, /health.php",
];
?>
<!doctype html>
<html lang="fr">
<head>
<meta charset="utf-8">
<title>Informations - TP Docker PHP</title>
<style>body{font-family:Arial;margin:3rem;line-height:1.5}
td,th{border:1px solid #ccc;padding:.4rem .8rem;text-align:left}table{border-collapse:collapse}</style>
</head>
<body>
<h1>Informations sur l'application</h1>
<table>
<?php foreach ($infos as $nom => $valeur): ?>
<tr><th><?= htmlspecialchars($nom) ?></th><td><?= htmlspecialchars($valeur) ?></td></tr>
<?php endforeach; ?>
</table>
<p><a href="/">Retour à l'accueil</a></p>
</body>
</html>
