<?php
header('Content-Type: text/html; charset=iso-8859-1');
include_once ('Connection.php');

$userid = $_POST['userId'];
$level = $_POST['level'];
$schoolId = $_POST['schoolId'];
/*
$userid = 1;
$level = "Primary";
$schoolId = 109;*/

$sql = "INSERT INTO recordedSchools (userId, level, schoolId) VALUES ('$userid','$level', '$schoolId')";


if (mysqli_query($conn, $sql)) {
   
     $last_id = $conn->insert_id;
     $response['error']=false;
     $response['userid']=$last_id;
     $response['message']="New school created successfully";
} else {
    $response['error']=true;
    $response['userid']= -1;
    $response['message']="Error: " . $sql . "<br>" .     mysqli_error($conn);
}

echo json_encode($response);$conn->close();

?>
