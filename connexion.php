<?php
session_start();

// Connexion à la base
$conn = new mysqli("localhost", "root", "", "xbox_enquete");
if ($conn->connect_error) {
    die("Erreur de connexion : " . $conn->connect_error);
}

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $mail = trim($_POST["mail"]);
    $mdp = trim($_POST["mdp"]);

    // Vérification du compte administrateur
    if ($mail === "admin@xbox.fr" && $mdp === "admin") {
        $_SESSION["admin"] = true;
        header("Location: admin.php");
        exit;
    }

    // Vérification d'un utilisateur normal
    $stmt = $conn->prepare("SELECT * FROM utilisateur WHERE mail = ?");
    $stmt->bind_param("s", $mail);
    $stmt->execute();
    $result = $stmt->get_result();
    $utilisateur = $result->fetch_assoc();

    if ($utilisateur && password_verify($mdp, $utilisateur["mdp"])) {
        $_SESSION["id_utilisateur"] = $utilisateur["id_utilisateur"];
        $_SESSION["pseudo"] = $utilisateur["pseudo"];
        header("Location: enquete.php");
        exit;
    } else {
        $message = "Identifiants incorrects.";
    }
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
    <style>
        .login-box {
            max-width: 420px;
            margin: 80px auto;
            padding: 30px;
            background: white;
            color: black;
            border-radius: 12px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }
    </style>
</head>

<body>

<div class="login-box">
    <h3 class="text-center mb-4">Connexion</h3>

    <?php if (!empty($message)) : ?>
        <div class="alert alert-danger"><?php echo $message; ?></div>
    <?php endif; ?>

    <form method="post">
        <div class="mb-3">
            <label class="form-label">Email :</label>
            <input type="email" name="mail" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Mot de passe :</label>
            <input type="password" name="mdp" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-primary w-100">Se connecter</button>
    </form>

    <p class="text-center mt-3">
        Pas encore inscrit ? <a href="inscription.php">Créer un compte</a>
    </p>
</div>

</body>
</html>

