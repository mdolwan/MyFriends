<?php
include_once ('Connection.php');
//$userId = 1;
$userId = $_POST["myId"];
$page = $_POST['page'];

$sql=" SELECT
    m1.*,
    CASE
        WHEN m1.FromId = '$userId' THEN u2.username
        ELSE u1.username
    END AS Name
FROM chat m1
LEFT JOIN user u1 ON m1.FromId = u1.userid
LEFT JOIN user u2 ON m1.ToId = u2.userid
WHERE ('$userId' IN (m1.FromId, m1.ToId))
AND m1.Time = (
    SELECT MAX(Time)
    FROM chat m2
    WHERE ('$userId' IN (m2.FromId, m2.ToId))
    AND ((m1.FromId = m2.FromId AND m1.ToId = m2.ToId) OR (m1.FromId = m2.ToId AND m1.ToId = m2.FromId))
    AND m1.Time <= m2.Time )
ORDER BY m1.Time DESC";

$result = $conn->query($sql);
$json_array = array();
if ($result->num_rows > 0) {

    while($row = $result->fetch_assoc()) {
       // $row_array['Id'] =$row['chatid'];
        $row_array['Name'] =$row['Name'];
        $row_array['FromId'] =$row['FromId'];
        $row_array['ToId'] =$row['ToId'];
        $row_array['Text'] =$row['Text'];
        $row_array['Time'] = $row['Time'];
        array_push($json_array, $row_array);
    }
  } else {
     // $row_array['Id'] = "-1";
      $row_array['Name'] ="";
      $row_array['FromId'] ="-1";
      $row_array['ToId'] ="no";
      $row_array['Text'] = "no";
      $row_array['Time'] = "no";
      array_push($json_array, $row_array);
   }
echo json_encode($json_array);
$conn->close();
?>
