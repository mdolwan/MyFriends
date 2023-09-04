<?php
include_once ('Connection.php');


$city = $_POST['city'];
 
/*

 $city = "سمعان";*/
$json_array = array();
$sql = "SELECT  id, street from street where city = '$city'";
//$sql = "SELECT  id, street from street where city = (select id from city where city = '$city' )";
$result = $conn->query($sql);
 if ($result->num_rows > 0) {
     
     while($row = $result->fetch_assoc()){
   $response['id']=$row['id'];
   $response['street']= $row['street'];
   array_push($json_array, $response);}
} else {
    $response['error']=true;
    $response['username']= "null";
    $response['userid']= "-1";
    $response['message']= "An error is happened";
}
echo json_encode($json_array);
$conn->close();
?>
