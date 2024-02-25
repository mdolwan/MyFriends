<?php
header('Content-Type: text/html; charset=iso-8859-1');
include_once ('Connection.php');

$sender = $_POST['FromId'];
$receiver = $_POST['ToId'];
$lastTime = $_POST['Time'];


//$sender = 1;
//$receiver = 3;
//$lastTime = "2022-07-20 20:34:54";
//$page = 0;
 



    $sql = "SELECT chatid, FromId, ToId, Time, Text from chat where FromId IN ('$sender','$receiver') AND ToId In ('$sender','$receiver') AND Time > '$lastTime' ORDER BY Time DESC";
    $result = $conn->query($sql);
     //echo $sql;
    $json_array = array();
    if ($result->num_rows > 0) {
      // output data of each row

      while($row = $result->fetch_assoc()) {
        $messegeId = $row['chatid'];
        $fromId = $row['FromId'];
        $toId = $row['ToId'];
        $time = $row['Time'];
        $text = $row['Text'];
        $getData = array("MessegeId" => $messegeId, "FromId" => $fromId, "ToId" => $toId,  "Time" => $time, "Message"=> $text);
        array_push($json_array, $getData);
      }
    } else {
        $messegeId = '0';
        $fromId = '-1';
        $toId = '-1';
        $time = '0';
        $text = '0';
        $getData = array("MessegeId" => $messegeId, "FromId" => $fromId, "ToId" => $toId, "Time" => $time, "Message"=> $text);
        array_push($json_array, $getData);
    }


echo json_encode($json_array, JSON_HEX_APOS|JSON_HEX_QUOT);
$conn->close();

?>
