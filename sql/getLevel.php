<?php
header('Content-Type: text/html; charset=iso-8859-1');
include_once ('Connection.php');
 
$street = $_POST['street'];

//$street = 1;
$json_array = array();
$sql = "SELECT  distinct level from schools where street_id = '$street'";
$result = $conn->query($sql);
 if ($result->num_rows > 0) {
   
     while($row = $result->fetch_assoc()) {
    $row_array['level'] = $row['level'];
    array_push($json_array, $row_array);
      }
} else {
     $row_array['level'] = 'null';
     array_push($json_array, $row_array);
}
echo json_encode($json_array, JSON_HEX_APOS|JSON_HEX_QUOT);

$conn->close();
?>
