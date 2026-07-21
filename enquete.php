<?php
session_start();

// Connexion à la base
$conn = new mysqli("localhost", "root", "", "xbox_enquete");

 //Redirection si l'admin arrive ici

//Vérifie si l'utilisateur est connecté
if (!isset($_SESSION["id_utilisateur"]) && !isset($_SESSION["admin"])) {
    header("Location: connexion.php");
    exit;
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Enquête Xbox</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<!-- Barre de navigation -->
<nav class="navbar navbar-light bg-light">
    <div class="container-fluid">
        <span class="navbar-brand mb-0 h1">Enquête Xbox</span>

        <a href="deconnexion.php" class="btn btn-danger">Se déconnecter</a>
    </div>
</nav>

<div class="container mt-4">
<h2>Bienvenue, <?php echo isset($_SESSION["pseudo"]) ? htmlspecialchars($_SESSION["pseudo"]) : "Administrateur"; ?> </h2>
    <p>Répondez aux questions ci-dessous :</p>

    <form action="traitement.php" method="post">

<?php
// Récupérer toutes les questions
$q = $conn->query("SELECT * FROM question ORDER BY id_question");

while ($question = $q->fetch_assoc()) {
    echo "<div class='mb-4 p-3 border rounded'>";
    echo "<h5>" . $question['id_question'] . ". " . htmlspecialchars($question['texte_question']) . "</h5>";

    // Récupérer les choix de la question
    $idq = $question['id_question'];
    $c = $conn->query("SELECT * FROM choix WHERE id_question = $idq");

    while ($choix = $c->fetch_assoc()) {
        echo "
        <div class='form-check'>
            <input class='form-check-input' type='radio' name='q$idq' value='" . $choix['id_choix'] . "' required>
            <label class='form-check-label'>" . htmlspecialchars($choix['texte_choix']) . "</label>
        </div>";
    }

    echo "</div>";
}
?>

        <button type="submit" class="btn btn-primary">Valider mes réponses</button>

    </form>
</div>
</body>
</html>
