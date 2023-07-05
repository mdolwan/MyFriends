<?php

include_once ('Connection.php');

//if (($_POST['level'] == "q") && ($_POST['city'] == "q")) {


      $sql = "SELECT id, city FROM city ";
       $result = $conn->query($sql);

      if ($result->num_rows > 0) {
     // output data of each row
      $json_array = array();
      $return_arr = array();
      while($row = $result->fetch_assoc()) {
      $row_array['city'] = ($row['city']);
      $row_array['id'] = ($row['id']);
      //$row_array['city'] = utf8_encode(htmlentities($row['city'], ENT_QUOTES, "UTF-8"));
      array_push($json_array, $row_array);
  }
} else {
  echo "0 results";
}
//echo json_encode($json_array, JSON_HEX_APOS|JSON_HEX_QUOT);
echo json_encode($json_array);
   //return
//}
$conn->close();
?>
