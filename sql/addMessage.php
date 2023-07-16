 <?php
header('Content-Type: text/html; charset=iso-8859-1');
include_once ('Connection.php');

$From = $_POST['FromId'];
$To = $_POST['ToId'];
$Text = $_POST['Text'];


//$From = 5;
//$To = 6;
//$Text = "hiiii";
 


$sql = "INSERT INTO chat (FromId, ToId, Time, Text)  VALUES  ( $From, $To,  curtime(), '$Text')";


if (mysqli_query($conn, $sql)) {
        $response['error']=false;
        $response['lastMessageId']=$conn->insert_id;
        $response['message']="New Message created successfully";
} else {
        $response['error']=true;
        $response['lastMessageId']= -1;
        $response['message']="Error:" .mysqli_error($conn);
    }
echo json_encode($response);
$conn->close();
?>
