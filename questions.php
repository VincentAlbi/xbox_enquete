<?php
session_start();

// Accès réservé à l’admin
if (!isset($_SESSION["admin"])) {
    header("Location: connexion.php");
    exit;
}

$conn = new mysqli("localhost", "root", "", "xbox_enquete");

// Ajouter une question
if (isset($_POST["ajouter"])) {
    $texte = trim($_POST["texte_question"]);
    $stmt = $conn->prepare("INSERT INTO question (texte_question) VALUES (?)");
    $stmt->bind_param("s", $texte);
    $stmt->execute();
}

// Supprimer une question
if (isset($_GET["supprimer"])) {
    $id = intval($_GET["supprimer"]);
    $conn->query("DELETE FROM question WHERE id_question = $id");
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des questions</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>
<body class="p-4">

<h2>Gestion des questions</h2>

<!-- Formulaire d'ajout -->
<form method="post" class="mb-4">
    <label>Nouvelle question :</label>
    <input type="text" name="texte_question" class="form-control" required>
    <button type="submit" name="ajouter" class="btn btn-primary mt-2">Ajouter</button>
</form>

<!-- Liste des questions -->
<table class="table table-bordered">
    <tr>
        <th>ID</th>
        <th>Question</th>
        <th>Action</th>
    </tr>

    <?php
    $q = $conn->query("SELECT * FROM question ORDER BY id_question");
    while ($row = $q->fetch_assoc()) {
        echo "<tr>
                <td>{$row['id_question']}</td>
                <td>{$row['texte_question']}</td>
                <td><a href='questions.php?supprimer={$row['id_question']}' class='btn btn-danger'>Supprimer</a></td>
              </tr>";
    }
    ?>
</table>

<a href="admin.php" class="btn btn-secondary">Retour admin</a>

</body>
</html>
