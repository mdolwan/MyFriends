<?php
header('Content-Type: text/html; charset=iso-8859-1');
include_once ('Connection.php');

$userId = $_POST['userId'];
$level = $_POST['level'];
$page = $_POST['page'];
$username = $_POST['username'];
/*

$userId = 1;
$level = 'إبتدائي';
$page = 0;
 $username = 'lea';
 */
 



$sql = "SELECT recordedSchools.userid as ruserid, recordedSchools.schoolid, recordedSchools.level AS rlevel,  user.username AS uname,  school.name AS sname
FROM ((recordedSchools 
INNER JOIN user ON recordedSchools.userId = user.userid) 
INNER JOIN school ON recordedSchools.schoolId = school.id)
where recordedSchools.level = '$level' AND recordedSchools.schoolId = ( select schoolId from recordedSchools where level='$level' AND userId = '$userId') AND NOT recordedSchools.userId = '$userId' LIMIT 20 OFFSET ".($page * 20);

$result = $conn->query($sql);
if ($result->num_rows > 0) {
  // output data of each row
  $json_array = array();
  while($row = $result->fetch_assoc()) {
    $userid = $row['ruserid'];
    $username = $row['uname'];
    $level = utf8_encode(htmlentities($row['rlevel'], ENT_QUOTES, "UTF-8"));
    $schoolname = $row['sname'];
    $getData = array("username" => $username, "userid" => $userid, "level" => $level, "schoolname" => $schoolname);
    array_push($json_array, $getData);
  }
} else {
   // echo $result->num_rows;
    $json_array = array();
    $userid = '-1';
    $username = 'jjj';
    $level = 'lll';
    $schoolname = 'emile zola';
    $getData = array("username" => $username, "userid" => $userid, "level" => $level, "schoolname" => $schoolname);
    array_push($json_array, $getData);
}

echo json_encode($json_array, JSON_HEX_APOS|JSON_HEX_QUOT);
$conn->close();
?>
