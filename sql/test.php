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
$sql = "UPDATE street a
INNER JOIN schools b ON a.id = b.street_id
SET a.city = b.city";
echo $sql;
if ($conn->query($sql) === TRUE) {
  echo "Record updated successfully1";
} else {
  echo "Error updating record: " . $conn->error;
}
$conn->close();
?>

