<?php
include_once ('Connection.php');
//
//$sql1 = "INSERT INTO city (street_name) VALUES";
//$a=0;
//$sql = "select DISTINCT street FROM schools";
////$sql = "INSERT INTO city (city_name) VALUES  select DISTINCT city FROM schools";
//$result = $conn->query($sql);
//
//if ($result->num_rows > 0) {
////  // output data of each row
//              while($row = $result->fetch_assoc())
//              {
//                  $sql1 =$sql1." ('".$row['street']."'),";
//                  $a +=1;
//                }
//} else {
//  echo "0 results";
//}
////echo $a;
//echo $sql1.";";
//$conn->close();



//$sql="INSERT INTO street (street_name) VALUES ('السريان');";
//if (mysqli_multi_query($conn, $sql)) {
//  echo "New records created successfully";
//} else {
//  echo "Error: " . $sql . "<br>" . mysqli_error($conn);
//}

//$sql= "UPDATE street SET city = (select schools.city from schools where schools.street_id = street.id);";
//$sql = "UPDATE street a
//INNER JOIN schools b ON a.id = b.street_id
//SET a.city = b.city";
//echo $sql;
//if ($conn->query($sql) === TRUE) {
//  echo "Record updated successfully1";
//} else {
//  echo "Error updating record: " . $conn->error;
//}


//$sql = "select user.userid as uuserid, user.username as uusername, recordedSchools.schoolid, recordedSchools.school recschool       from user   join recordedSchools   on user.userid = recordedSchools.userid   join school  on  recordedSchools.schoolid = school.id  where school.level = 'إبتدائي'";

//$userId = $_POST['userId'];
//$level = $_POST['level'];
//$page = $_POST['page'];
//$username = $_POST['username'];
$userId = 2;
$level = "إبتدائي";
//$page = $_POST['page'];
//$username = $_POST['username'];
////  let username,level, userid, schoolname, year: String
//$sql = "SELECT recordedSchools.userid as ruserid, recordedSchools.schoolid, user.username AS uname, schools.school AS sname
//        FROM ((recordedSchools
//        INNER JOIN user ON recordedSchools.userid = user.userid)
//        INNER JOIN schools ON recordedSchools.schoolid = schools.id)
//        where schools.level = '$level' AND recordedSchools.schoolid = ( select schoolid from recordedSchools
//        where userid = '$userId')
//        AND NOT recordedSchools.userid = '$userId'";
$sql = "select user.userid as uuserid, user.username as uusername, recordedSchools.schoolid as rschoolid, schools.school as sschool from user
INNER JOIN recordedSchools ON recordedSchools.userid = user.userid
INNER JOIN schools ON recordedSchools.userid = schools.id";
echo "A";
$result = $conn->query($sql);
echo "B";
 if ($result->num_rows > 0) {
     echo "c";
   while($row = $result->fetch_assoc()) {
   $response['userid']=$row['uuserid'];
   $response['username']= $row['uusername'];
   $response['schoolid']= $row['rschoolid'];
   $response['schoolname']= $row['sschool'];
       echo "D";
      }
   
 } else {
     echo "E";
     $response['userid']= -1;
     $response['username']= "null";
     $response['school']= "noschool";
 }
echo "f";
echo json_encode($response);
echo "g";
$conn->close();

?>
