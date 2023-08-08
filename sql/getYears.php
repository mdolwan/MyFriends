<?php
include_once ('Connection.php');

$userid = $_POST['userId'];
$level = $_POST['level'];


//$userid = 1;
//$level = "إعدادي";
//$page = 0;


$json_array = array();
//$sql="select distinct(year) as years from recordedSchools
//      where schoolid in
//      (select recordedSchools.schoolid from recordedSchools, schools
//       where schools.id = recordedSchools.schoolid and schools.level = '$level' and recordedSchools.userid = '$userid') order by year";
$sql= "SELECT DISTINCT rs.year AS years
FROM recordedSchools rs
JOIN schools s ON s.id = rs.schoolid
WHERE s.level = '$level'
  AND rs.userid <> '$userid'
  AND EXISTS (
    SELECT 1
    FROM recordedSchools rs_inner
    WHERE rs_inner.userid <> '$userid'
      AND rs_inner.schoolid = rs.schoolid
      AND rs_inner.year = rs.year
  )
ORDER BY rs.year";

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
       $years = "No result";
       $getData = array( "year" => $years);
       array_push($json_array, $getData);
    }
echo json_encode($json_array, JSON_UNESCAPED_UNICODE);
$conn->close();
?>
