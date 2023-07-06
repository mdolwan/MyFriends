<?php

include_once ('Connection.php');

$street = $_POST['street'];
$level = $_POST['level'];
//$street = 1;
//$level = 'إعدادي';

      $sql = "SELECT id, school FROM schools where street = '$street' AND level = '$level'";
       $result = $conn->query($sql);

      if ($result->num_rows > 0) {
     // output data of each row
      $json_array = array();
      $return_arr = array();
      while($row = $result->fetch_assoc()) {
  
//      $row_array['id'] = utf8_encode(htmlentities($row['id'], ENT_QUOTES, "UTF-8"));
//      $row_array['school'] = utf8_encode(htmlentities($row['school'], ENT_QUOTES, "UTF-8"));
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
