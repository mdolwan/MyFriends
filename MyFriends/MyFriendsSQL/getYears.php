<?php
include_once ('Connection.php');

$userid = $_POST['userId'];
$level = $_POST['level'];
if ((!isset($level)) || $level == "" ){$all = "";}
else {$all = "s.level ='$level' and "; }

//
//$userid = 1;
//$level = "إعدادي";
//if ((!isset($level)) || $level == "" ){$all = "";}
//else {$all = "s.level ='$level' and "; }
//$page = 0;


$json_array = array();
//$sql="select distinct(year) as years from recordedSchools
//      where schoolid in
//      (select recordedSchools.schoolid from recordedSchools, schools
//       where schools.id = recordedSchools.schoolid and schools.level = '$level' and recordedSchools.userid = '$userid') order by year";
$sql= "SELECT DISTINCT rs.year AS years
FROM recordedSchools rs
JOIN schools s ON s.id = rs.schoolid
WHERE rs.userid <> '$userid'
  AND ".$all."
  NOT EXISTS (
    SELECT 1
    FROM recordedSchools rs_inner
    WHERE rs_inner.userid = '$userid'
      AND rs_inner.schoolid = rs.schoolid
      AND rs_inner.year = rs.year
  )
  AND rs.schoolid in (
    SELECT schoolid FROM recordedSchools WHERE userid = '$userid'
  )
ORDER BY rs.year";

$result = $conn->query($sql); if ($result->num_rows > 0) {
     $json_array = array();
     while($row = $result->fetch_assoc()) {
       $years = $row['years'];
       $getData = array( "year" => $years);
       array_push($json_array, $getData);
     }
   } else {
        $json_array = array();
       $years = "No result";
       $getData = array( "year" => $years);
       array_push($json_array, $getData);
    }
echo json_encode($json_array, JSON_UNESCAPED_UNICODE);
$conn->close();
?>
