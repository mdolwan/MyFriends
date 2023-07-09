<?php
//$userId = 2;
//$filename = "eee";
$userId = $_POST['userId'];
//$filename = $_POST['fileToUpload']['name'];
$filename = basename($_FILES['fileToUpload']['name']);
$target_dir = "uploads/";
$target_file = $target_dir.$filename;
$fileType = pathinfo($target_file,PATHINFO_EXTENSION);
$json_array = array();

  if (move_uploaded_file($_FILES["fileToUpload"]["tmp_name"], $target_file)) {
      $row_array['Message'] = "Photo has been uploaded";
      $row_array['Status'] = "OK";
      $row_array['userId'] = $userId;
      array_push($json_array, $row_array);
  } else {
//      $row_array['Message'] = "Sorry, there was an error uploading your file.";
      $row_array['Message'] = $target_file;
      $row_array['Status'] = "Error";
      $row_array['userId'] = $userId;
      array_push($json_array, $row_array);
  }
echo json_encode($json_array);
?>




