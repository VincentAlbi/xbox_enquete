<?php
session_start();

if (!isset($_SESSION["admin"])) {
    header("Location: connexion.php");
    exit;
}

$conn = new mysqli("localhost", "root", "", "xbox_enquete");
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Statistiques</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>
<body class="p-4">

<h2>Statistiques détaillées</h2>

<?php
$q = $conn->query("SELECT * FROM question");

while ($question = $q->fetch_assoc()) {
    echo "<h4>{$question['id_question']}. {$question['texte_question']}</h4>";

    $idq = $question['id_question'];

    // Total réponses pour cette question
    $total = $conn->query("SELECT COUNT(*) AS total FROM reponse WHERE id_question = $idq")
                  ->fetch_assoc()['total'];

    // Choix
    $c = $conn->query("SELECT * FROM choix WHERE id_question = $idq");

    echo "<ul>";
    while ($choix = $c->fetch_assoc()) {
        $idc = $choix['id_choix'];

        $count = $conn->query("SELECT COUNT(*) AS total FROM reponse WHERE id_choix = $idc")
                      ->fetch_assoc()['total'];

        $percent = ($total > 0) ? round(($count / $total) * 100, 1) : 0;

        echo "<li>{$choix['texte_choix']} — $count réponses ($percent%)</li>";
    }
    echo "</ul><hr>";
}
?>

<a href="admin.php" class="btn btn-secondary">Retour admin</a>

</body>
</html>
