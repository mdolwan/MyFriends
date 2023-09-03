<?php

include_once ('Connection.php');

$street = $_POST['street'];
$level = $_POST['level'];
$userid = $_POST['userid'];
//$street = 1;
//$level = 'إعدادي';
//$userid = 2;


      $sql = "SELECT id, school FROM schools where street = '$street' AND level = '$level'
       AND NOT id in (select schoolid from recordedSchools where userid = '$userid') ";
       $result = $conn->query($sql);

      if ($result->num_rows > 0) {
     // output data of each row
      $json_array = array();
      $return_arr = array();
      while($row = $result->fetch_assoc()) {
          $row_array['id'] = $row['id'];
          $row_array['school'] = $row['school'];
          array_push($json_array, $row_array);
  }
} else {
  echo "0 results";
}
echo json_encode($json_array, JSON_HEX_APOS|JSON_HEX_QUOT);
   return
//}
$conn->close();
?>
