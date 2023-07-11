<?php

//$userId = $_POST['userId'];
//$level = $_POST['level'];
//$name = $_POST['username'];
//$page = $_POST['page'];

$userId = "1";
$level = "one";
$name = null;
$page = "10";
$field= "";
$value= "";
$one = 0;
if (isset($userId)){
    $one = 1;
    $field .= " id";
    $value .= " $userId";
    $ufield .= "id = $userId,";
}
if (isset($level)){
    if ($one == 1) {
        $field .= " , ";
        $value .= " , ";
        $field .= " level";
        $value .= " $level";
    }
    else{
        $one = 1;
        $field .= " level";
        $value .= " $level";
    }
    $ufield .= "level = $level,";
}
if (isset($name)){
    if ($one == 1){
        $field .= " , ";
        $value .= " , ";
        $field .= " name";
        $value .= " $name";
    }
    else {
        $one = 1;
        $field .= " name";
        $value .= " $name";
    }
    $ufield .=" name = $name,";
}
if (isset($page)){
    if ($one == 1){
        $field .= " , ";
        $value .= " , ";
        $field .= " page";
        $value .= " $page";
    }
    else{
        $field .= " page";
        $value .= " $page";
    }
    $ufield .= "page = $page";
}
$sql = "insert into mytable (".$field.") values (".$value.")"."<br>";
$sql1 = "UPDATE Customers SET ".$ufield." WHERE CustomerID = 1";
echo $sql;
echo $sql1;
?>




