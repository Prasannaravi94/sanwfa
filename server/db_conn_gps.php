<?php

$serverName = "13.234.203.88, 10433";
$connectionInfo = array(
    "Database" => "SanWFA_Twelve",
    "LoginTimeout" => 30,
    "UID" => "sa",
    "PWD" => "k]f?6LHQNNjM-`]g"
);

$conn = sqlsrv_connect( $serverName, $connectionInfo );
if ( $conn === false ) {
  echo "Unable to connect.</br>";
  die( print_r( sqlsrv_errors(), true ) );
}
?>