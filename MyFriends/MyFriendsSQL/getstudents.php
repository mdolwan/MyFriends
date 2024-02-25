<?php
include_once ('Connection.php');

$userid = $_POST['userId'];
$level = $_POST['level'];
$name = $_POST['username'];
$page = $_POST['page'];
$year = $_POST['year'];

if ((!isset($level)) || $level == "" ){$all = "";}
else {$all = "schools.level ='$level' and "; }

//$userid = 1;
////$level = "إعدادي";
////$all = "schools.level = 'إعدادي' and ";
//$name = "";
//$page = 0;
////$year = '1950';
//if (!isset($level)){$all = "";}
//else {$all = "schools.level ='$level' and "; }

$json_array = array();
$sql=" select schools.id as sid, schools.school as sschool, schools.level as slevel,
       user.userid as uuserid, user.username as uusername,
       recordedSchools.schoolid as rschoolid, recordedSchools.userid as ruserid, recordedSchools.year as ryear
       from schools, user, recordedSchools
       where schools.id = recordedSchools.schoolid and user.userid = recordedSchools.userid  AND NOT recordedSchools.userid = '$userid' and year like '%$year%' and ".$all." schools.id in (select schoolid from recordedSchools where userid ='$userid') AND LOWER(user.username) LIKE LOWER('%$name%')  LIMIT 20 OFFSET ".($page * 20);

$result = $conn->query($sql);
 if ($result->num_rows > 0) {
     $json_array = array();
     while($row = $result->fetch_assoc()) {
       $userid = $row['uuserid'];
       $username = $row['uusername'];
       $level = $row['slevel'];
       $schoolname = $row['sschool'];
         $year = $row['ryear'];
       $getData = array("username" => $username, "userid" => $userid, "level" => $level, "schoolname" => $schoolname, "year" => $year);
       array_push($json_array, $getData);
     }
   } else {
        $json_array = array();
        $userid = '-1';
        $username = 'jjj';
        $level = 'lll';
        $schoolname = 'emile zola';
        $getData = array("username" => $username, "userid" => $userid, "level" => $level, "schoolname" => $schoolname);
        array_push($json_array, $getData);
    }
echo json_encode($json_array, JSON_UNESCAPED_UNICODE);
$conn->close();
?>
