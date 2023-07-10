<?php
include_once ('Connection.php');

$myId = $_POST['myId'];
$hisId = $_POST['hisId'];
$wanted = $_POST['wanted'];

//$myId = 2;
//$hisId = 4;
//$wanted = "all";
//

if ($wanted == "all") {
    $sql = "select user.userid as uuserid, user.username as uusername, favorite.hisId from user, favorite
             where favorite.hisId = user.userid AND favorite.myId = $myId";
    $result = $conn->query($sql);
    $json_array = array();
    if ($result->num_rows > 0) {

        while($row = $result->fetch_assoc()) {
            $row_array['hisId'] =$row['uuserid'];
            $row_array['Username'] =$row['uusername'];
            $row_array['result'] = "yes";
          array_push($json_array, $row_array);
        }
      } else {
          $row_array['hisId'] ="-1";
          $row_array['Username'] ="no";
          $row_array['result'] = "no";
//          $hisId = "-1";
//          $username = 'no';
//          $result = "no";
         // $getData = array("hisID" => $hisId, "username" => $username, "result" => $result);
          array_push($json_array, $row_array);
          //array_push($json_array, $getData);
       }
}
 if ($wanted == "toKnow")
{
    $sql = "select * from favorite where myId = $myId AND hisId = $hisId";

    $result = $conn->query($sql);
    $json_array = array();
    if ($result->num_rows > 0) {
        $result = "yes";
        $getData = array("result" => $result);
        array_push($json_array, $getData);
      } else {
          $result = "no";
          $getData = array("result" => $result);
          array_push($json_array, $getData);
       }
}
 if ($wanted == "add"){
    $sql = "insert into favorite (myId, hisId) values ($myId, $hisId) ";
     $json_array = array();

    if ($conn->query($sql) === TRUE) {
        $row_array['result'] = "added";
        array_push($json_array, $row_array);
    } else {
        $result = "no";
        $getData = array("result" => $result);
        array_push($json_array, $getData);
    }
}
 if ($wanted == "delete"){
    $sql = " delete from favorite where hisId = $hisId AND myId = $myId";
    if ($conn->query($sql) === TRUE) {
        $json_array = array();
        $result = "deleted";
        $getData = array("result" => $result);
        array_push($json_array, $getData);
    } else {
        $json_array = array();
        $result = "no";
        $getData = array("result" => $result);
        array_push($json_array, $getData);
    }
}
echo json_encode($json_array);
$conn->close();
?>
