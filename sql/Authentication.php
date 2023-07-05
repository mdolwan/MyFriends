<?php
include_once ('Connection.php');

$useremail = $_POST['useremail'];
$password = $_POST['password'];
 
/*
   $useremail = "lea@gmail.com";
  $password = "abc123";
  /*$response['error']=false;
  $response['userid']=0;
  $response['message']=""*/

$sql = "SELECT  userid, username, useremail, password, noschool from user where useremail = '$useremail' AND  password ='$password'";
$result = $conn->query($sql);
 if ($result->num_rows > 0) {
    $response['userid']=0;
   while($row = $result->fetch_assoc()) {
   $response['userid']=$row['userid'];
   $response['username']= $row['username'];
   $response['noschool']= $row['noschool'];
      }
    $response['error']=false;
    $response['message']="Log In successfully";
   
} else {
    $response['error']=true;
    $response['username']= "null";
    $response['userid']= "-1";
    $response['message']= "An error is happened";
}
echo json_encode($response);
$conn->close();
?>
