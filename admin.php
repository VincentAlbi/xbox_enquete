<?php
session_start();

// Connexion à la base
$conn = new mysqli("localhost", "root", "", "xbox_enquete");

// Autoriser admin OU utilisateur normal
if (!isset($_SESSION["id_utilisateur"]) && !isset($_SESSION["admin"])) {
    header("Location: connexion.php");
    exit;
}

// Récupération des statistiques
$total_users = $conn->query("SELECT COUNT(*) AS total FROM utilisateur")->fetch_assoc()['total'];
$total_questions = $conn->query("SELECT COUNT(*) AS total FROM question")->fetch_assoc()['total'];
$total_reponses = $conn->query("SELECT COUNT(*) AS total FROM reponse")->fetch_assoc()['total'];

?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Admin - Tableau de bord</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<!-- Barre de navigation --> 
<nav class="navbar navbar-dark bg-dark">
    <div class="container-fluid">
        <span class="navbar-brand">Admin - Enquête Xbox</span>
        <a href="deconnexion.php" class="btn btn-danger">Se déconnecter</a>
    </div>
</nav>

<div class="container mt-4">

    <h2>Bienvenue dans l’espace administrateur</h2>
    <p>Voici un aperçu des données de votre enquête :</p>

    <!--Statistiques-->
    <div class="row">
        <div class="col-md-4">
            <div class="p-3 bg-primary text-white rounded">
                <h4>Utilisateurs inscrits</h4>
                <p class="fs-3"><?php echo $total_users; ?></p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="p-3 bg-success text-white rounded">
                <h4>Questions</h4>
                <p class="fs-3"><?php echo $total_questions; ?></p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="p-3 bg-warning text-dark rounded">
                <h4>Réponses enregistrées</h4>
                <p class="fs-3"><?php echo $total_reponses; ?></p>
            </div>
        </div>
    </div>

    <hr>

    <!-- Liste des utilisateurs -->
    <h3>Liste des utilisateurs</h3>
    <table class="table table-striped">
        <thead>
            <tr>
                <th>ID</th>
                <th>Pseudo</th>
                <th>Email</th>
                <th>Âge</th>
                <th>Type de joueur</th>
            </tr>
        </thead>
        <tbody>
            <?php
            $users = $conn->query("SELECT * FROM utilisateur ORDER BY id_utilisateur");
            while ($u = $users->fetch_assoc()) {
                echo "<tr>
                        <td>{$u['id_utilisateur']}</td>
                        <td>{$u['pseudo']}</td>
                        <td>{$u['mail']}</td>
                        <td>{$u['age']}</td>
                        <td>{$u['type_joueur']}</td>
                      </tr>";
            }
            ?>
        </tbody>
    </table>

    <hr>

    <!--Liens utiles -->
    <h3>Gestion</h3>
    <ul>
        <li><a href="enquete.php">Voir la page enquête</a></li>
        <li><a href="questions.php">Gérer les questions</a></li>
        <li><a href="choix.php">Gérer les choix</a></li>
        <li><a href="statistiques.php">Voir les statistiques détaillées</a></li>
    </ul>

</div>

</body>
</html>
