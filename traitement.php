<?php
session_start();

// Vérifie si l'utilisateur est connecté
if (!isset($_SESSION["id_utilisateur"])) {
    header("Location: connexion.php");
    exit;
}

// Connexion à la base de données
$conn = new mysqli("localhost", "root", "", "xbox_enquete");
if ($conn->connect_error) {
    die("Erreur de connexion : " . $conn->connect_error);
}

// Récupération de l'ID utilisateur
$id_utilisateur = $_SESSION["id_utilisateur"];

// Vérifie que le formulaire a été soumis
if ($_SERVER["REQUEST_METHOD"] == "POST") {

    foreach ($_POST as $key => $value) {
        if (strpos($key, 'q') === 0) {
            $id_question = substr($key, 1);
            $id_choix = intval($value);

            $stmt = $conn->prepare("
                INSERT INTO reponse (id_utilisateur, id_question, id_choix)
                VALUES (?, ?, ?)
            ");
            $stmt->bind_param("iii", $id_utilisateur, $id_question, $id_choix);
            $stmt->execute();
        }
    }
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Traitement des réponses</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
    <style>
        body {
            background: #f0f2f5;
        }
        .result-box {
            max-width: 600px;
            margin: 80px auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }
    </style>
</head>

<body>

<div class="result-box text-center">

    <h3 class="mb-4">Merci pour votre participation 🎉</h3>

    <p class="fs-5">
        Vos réponses ont été enregistrées avec succès.
    </p>

    <div class="mt-4">
        <a href="enquete.php" class="btn btn-primary w-100 mb-2">Retour à l'enquête</a>
        <a href="deconnexion.php" class="btn btn-danger w-100">Se déconnecter</a>
    </div>

</div>

</body>
</html>

