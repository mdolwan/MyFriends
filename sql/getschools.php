<?php

include_once ('Connection.php');

$city = $_POST['city'];
$level = $_POST['level'];

      $sql = "SELECT id, name FROM school where city = '$city' AND level = '$level'";
       $result = $conn->query($sql);

      if ($result->num_rows > 0) {
     // output data of each row
      $json_array = array();
      $return_arr = array();
      while($row = $result->fetch_assoc()) {
  
      $row_array['id'] = utf8_encode(htmlentities($row['id'], ENT_QUOTES, "UTF-8"));
      $row_array['name'] = utf8_encode(htmlentities($row['name'], ENT_QUOTES, "UTF-8"));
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
