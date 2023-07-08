<?php
include_once ('Connection.php');

$myId = $_POST['myId'];
$hisId = $_POST['hisId'];
$wanted = $_POST['wanted'];

//$myId = 2;
//$hisId = 6;
//$wanted = "delete";


if ($wanted == "all") {
    $sql = " select user.userid as uuserid, user.username as uusername, favorite.hisId from user, favorite where favorite.hisId = user.userid AND (favorite.myId in ($myId, $hisId) OR favorite.hisId in ($myId, $hisId))";


    $result = $conn->query($sql);
    $json_array = array();
    if ($result->num_rows > 0) {

        while($row = $result->fetch_assoc()) {
            $row_array['hisId'] =$row['uuserid'];
         // $hisId =
         // $username = $row['uusername'];
            $row_array['username'] =$row['uusername'];
            $row_array['result'] = "yes";
          //$getData = array("hisID" => $hisId, "username" => $username, "result" => $result);
          array_push($json_array, $row_array);
        }
      } else {
          $hisId = -1;
          $username = 'no';
          $result = "NO";
          $getData = array("hisID" => $hisId, "username" => $username, "result" => $result);
          array_push($json_array, $getData);
       }
}
 if ($wanted == "toKnow")
{
    $sql = " select myId, hisId from favorite where hisId = '$myId' or hisId = '$hisId'";

    $result = $conn->query($sql);

    if ($result->num_rows > 0) {
        $json_array = array();
        $result = "yes";
        $getData = array("result" => $result);
        array_push($json_array, $getData);
      } else {
          $result = "no";
          $getData = array("result" => $result);
          array_push($json_array, $getData);
          echo "r";
       }
}
 if ($wanted == "add"){
    $sql = "insert into favorite (myId, hisId) values ($myId, $hisId) ";
     $json_array = array();

    if ($conn->query($sql) === TRUE) {
        $row_array['result'] = "yes";
        array_push($json_array, $row_array);
    } else {
        $result = "no";
        $getData = array("result" => $result);
        array_push($json_array, $getData);
        echo "noo";
    }
}
 if ($wanted == "delete"){
    $sql = " delete from favorite where hisId in ($myId, $hisId) AND myId in ($myId, $hisId)";
    if ($conn->query($sql) === TRUE) {
        $json_array = array();
        $result = "ok";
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
