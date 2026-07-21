<?php
session_start();

if (!isset($_SESSION["admin"])) {
    header("Location: connexion.php");
    exit;
}

$conn = new mysqli("localhost", "root", "", "xbox_enquete");

// Ajouter un choix
if (isset($_POST["ajouter"])) {
    $idq = intval($_POST["id_question"]);
    $texte = trim($_POST["texte_choix"]);
    $stmt = $conn->prepare("INSERT INTO choix (id_question, texte_choix) VALUES (?, ?)");
    $stmt->bind_param("is", $idq, $texte);
    $stmt->execute();
}

// Supprimer un choix
if (isset($_GET["supprimer"])) {
    $id = intval($_GET["supprimer"]);
    $conn->query("DELETE FROM choix WHERE id_choix = $id");
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des choix</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>
<body class="p-4">

<h2>Gestion des choix</h2>

<!-- Formulaire d'ajout -->
<form method="post" class="mb-4">
    <label>Question :</label>
    <select name="id_question" class="form-control" required>
        <?php
        $q = $conn->query("SELECT * FROM question ORDER BY id_question");
        while ($row = $q->fetch_assoc()) {
            echo "<option value='{$row['id_question']}'>{$row['id_question']} - {$row['texte_question']}</option>";
        }
        ?>
    </select>

    <label class="mt-2">Texte du choix :</label>
    <input type="text" name="texte_choix" class="form-control" required>

    <button type="submit" name="ajouter" class="btn btn-primary mt-2">Ajouter</button>
</form>

<!-- Liste des choix -->
<table class="table table-bordered">
    <tr>
        <th>ID</th>
        <th>Question</th>
        <th>Choix</th>
        <th>Action</th>
    </tr>

    <?php
    $c = $conn->query("SELECT choix.*, question.texte_question 
                       FROM choix 
                       JOIN question ON choix.id_question = question.id_question
                       ORDER BY choix.id_question");

    while ($row = $c->fetch_assoc()) {
        echo "<tr>
                <td>{$row['id_choix']}</td>
                <td>{$row['texte_question']}</td>
                <td>{$row['texte_choix']}</td>
                <td><a href='choix.php?supprimer={$row['id_choix']}' class='btn btn-danger'>Supprimer</a></td>
              </tr>";
    }
    ?>
</table>

<a href="admin.php" class="btn btn-secondary">Retour admin</a>

</body>
</html>
