<?php

$serverName = "10.10.37.81,28975";
$connectionInfo = array(
    "Database" => "SanWFA_Twelve",
    "LoginTimeout" => 30,
    "UID" => "PHFIREW25",
    "PWD" => "CmBcQDKTKU!h3j0px23DsI@rB*6="
);

/* Connect using Windows Authentication. */
$conn = sqlsrv_connect($serverName, $connectionInfo);
$NeedRollBack=false;
if ($conn === false) {
    echo "Unable to connect.</br>";
    die(print_r(sqlsrv_errors(), true));
}
?>
