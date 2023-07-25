<?php
include_once ('Connection.php');

$userid = $_POST['userId'];
$level = $_POST['level'];


//$userid = 1;
//$level = "إعدادي";
//$page = 0;


$json_array = array();
$sql="select distinct(year) as years from recordedSchools
      where schoolid in
      (select recordedSchools.schoolid from recordedSchools, schools
       where schools.id = recordedSchools.schoolid and schools.level = '$level' and recordedSchools.userid = '$userid') order by year";
$result = $conn->query($sql);
 if ($result->num_rows > 0) {
     $json_array = array();
     while($row = $result->fetch_assoc()) {
       $years = $row['years'];
       $getData = array( "year" => $years);
       array_push($json_array, $getData);
     }
   } else {
        $json_array = array();
       $years = "";
       $getData = array( "year" => $years);
       array_push($json_array, $getData);
    }
echo json_encode($json_array, JSON_UNESCAPED_UNICODE);
$conn->close();
?>
