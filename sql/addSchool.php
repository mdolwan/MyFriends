<?php
header('Content-Type: text/html; charset=iso-8859-1');
include_once ('Connection.php');


$userid = $_POST['userId'];
$schoolid = $_POST['schoolId'];
$year = $_POST['year'];
 
 

//$userid = 2;
//$year = 1977;
//$schoolid = 109;
 
if (isset($userid) && isset($year) && isset($schoolid)  ) {
    $sql = "INSERT INTO recordedSchools (userid, year, schoolid) VALUES ('$userid','$year', '$schoolid')";

    if (mysqli_query($conn, $sql)) {
         $last_id = $conn->insert_id;
         $response['error']=false;
         $response['userid']=$last_id;
         $response['message']="New school created successfully";
    } else {
        $response['error']=true;
        $response['userid']= -1;
        $response['message']="Error: " . $sql . "<br>" .     mysqli_error($conn);
    }
    echo json_encode($response);
    $conn->close();
}
else if (isset($userid) && !isset($year) && !isset($schoolid)  ){
    $sql = "UPDATE user SET noschool= noschool + 1 WHERE userid='$userid'";

    if ($conn->query($sql) === TRUE) {
        
        //----------------------------------------------
        $sql = "SELECT userid, noschool FROM user where userid='$userid'";
        $result = $conn->query($sql);

        if ($result->num_rows > 0) {
          // output data of each row
          while($row = $result->fetch_assoc()) {
              $response['userid']=$row["userid"];
              $response['noschool']=$row["noschool"];
              echo json_encode($response);
          }
        } else {
          echo "0 results";
        }
        //----------------------------------------------
        
      
    } else {
      echo "Error updating record: " . $conn->error;
    }
    
}

?>
