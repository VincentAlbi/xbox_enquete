<?php
// --- Connexion à la base de données ---
$host = "localhost";
$user = "root";
$pass = "";
$dbname = "xbox_enquete";

$conn = new mysqli($host, $user, $pass, $dbname);

if ($conn->connect_error) {
    die("Erreur de connexion : " . $conn->connect_error);
}

// --- Traitement du formulaire ---
$message = "";

if (isset($_POST['submit'])) {

    $pseudo = trim($_POST['pseudo']);
    $mail = trim($_POST['mail']);
    $mdp = trim($_POST['mdp']);
    $age = intval($_POST['age']);
    $type_joueur = $_POST['type_joueur'];

    // Vérifier si l'email existe déjà
    $check = $conn->prepare("SELECT id_utilisateur FROM utilisateur WHERE mail = ?");
    $check->bind_param("s", $mail);
    $check->execute();
    $check->store_result();

    if ($check->num_rows > 0) {
        $message = "Cet email est déjà utilisé.";
    } else {
        // Hash du mot de passe
        $mdp_hash = password_hash($mdp, PASSWORD_DEFAULT);

        // Insertion
        $stmt = $conn->prepare("
            INSERT INTO utilisateur (pseudo, mail, mdp, age, type_joueur)
            VALUES (?, ?, ?, ?, ?)
        ");
        $stmt->bind_param("sssds", $pseudo, $mail, $mdp_hash, $age, $type_joueur);

        if ($stmt->execute()) {

    // Connexion automatique après inscription
    session_start();
    $_SESSION["id_utilisateur"] = $conn->insert_id;
    $_SESSION["pseudo"] = $pseudo;

    // Redirection vers la page d'enquête
    header("Location: enquete.php");
    exit;

}else {
            $message = "Erreur lors de l'inscription.";
        }
    }
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Inscription</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
    <style>
        .register-box {
            max-width: 520px;
            margin: 60px auto;
            color: black;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }
    </style>
</head>

<body>

<div class="register-box">
    <h3 class="text-center mb-4">Créer un compte</h3>

    <?php if (!empty($message)) : ?>
        <div class="alert alert-info"><?php echo $message; ?></div>
    <?php endif; ?>

    <form method="post">

        <div class="mb-3">
            <label class="form-label">Pseudo :</label>
            <input type="text" name="pseudo" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Email :</label>
            <input type="email" name="mail" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Mot de passe :</label>
            <input type="password" name="mdp" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Âge :</label>
            <input type="number" name="age" class="form-control" min="10" max="99" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Type de joueur :</label>
            <select name="type_joueur" class="form-select" required>
                <option value="competitif">Compétitif</option>
                <option value="nomade">Nomade</option>
                <option value="casual">Casual</option>
                <option value="hardcore">Hardcore</option>
            </select>
        </div>

        <button type="submit" name="submit" class="btn btn-success w-100">S'inscrire</button>
    </form>

    <p class="text-center mt-3">
        Déjà inscrit ? <a href="connexion.php">Se connecter</a>
    </p>
</div>

</body>
</html>
