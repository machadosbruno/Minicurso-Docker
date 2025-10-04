<?php


//Habilitar exibição de erros no PHP
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

// index.php
require_once 'conexao.php';

// Buscar todos os clientes
$sql = "SELECT * FROM Clientes ORDER BY Id_Cliente";
$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Lista de Clientes</title>
    <style>
        table {
            border-collapse: collapse;
            width: 80%;
            margin: 20px auto;
        }
        th, td {
            padding: 8px 12px;
            border: 1px solid #999;
            text-align: left;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        /* Cores alternadas nas linhas */
        tr:nth-child(even) {background-color: #f2f2f2;}
        tr:nth-child(odd)  {background-color: #e0e0e0;}
    </style>
</head>
<body>
    <h2 style="text-align:center;">Lista de Clientes</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>Nome</th>
            <th>Endereço</th>
            <th>Cidade</th>
            <th>Telefone</th>
        </tr>

        <?php
        if ($result->num_rows > 0) {
            // Exibir cada registro
            while($row = $result->fetch_assoc()) {
                echo "<tr>";
                echo "<td>" . $row["Id_Cliente"] . "</td>";
                echo "<td>" . htmlspecialchars($row["Nome"], ENT_QUOTES, 'UTF-8') . "</td>";
                echo "<td>" . htmlspecialchars($row["Endereco"], ENT_QUOTES, 'UTF-8') . "</td>";
                echo "<td>" . htmlspecialchars($row["Cidade"], ENT_QUOTES, 'UTF-8') . "</td>";
                echo "<td>" . htmlspecialchars($row["Telefone"], ENT_QUOTES, 'UTF-8') . "</td>";
                echo "</tr>";
            }
        } else {
            echo "<tr><td colspan='5' style='text-align:center;'>Nenhum cliente encontrado</td></tr>";
        }

        $conn->close();
        ?>
    </table>
</body>
</html>
