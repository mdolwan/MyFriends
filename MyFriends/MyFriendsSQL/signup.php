<?php
include_once ('Connection.php');

$name = $_POST['username'];
$email = $_POST['useremail'];
$password = $_POST['password'];
*
$name = "Lea";
$email = "lea@gmail.com";
$password = "abc123";*/

$sql = "INSERT INTO user (username, useremail, password) VALUES ('$name','$email', '$password')";

if (mysqli_query($conn, $sql)) {
     $last_id = $conn->insert_id;
     $response['error']=false;
     $response['userid']=$last_id;
     $response['message']="New record created successfully";
} else {
    $response['error']=true;
    $response['id']= -1;
    $response['message']="Error: " . $sql . "<br>" .     mysqli_error($conn);
}

echo json_encode($response);

$conn->close();
?>

