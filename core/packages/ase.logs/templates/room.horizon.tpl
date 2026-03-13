<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">Room chatlogs</li>
</ol>

<div class="container-fluid">
    <div class="card">
        <div class="card-body">
            <table id="table" class="table table-striped table-bordered" width="100%" style="overflow-x: scroll" cellspacing="0">
                <thead>
                <tr>
                    <th width="1px;">From</th>
                    <th>To</th>
                    <th>Message</th>
                    <th>Room</th>
                    <th>Date</th>
                </tr>
                </thead>
                <tfoot>
                <tr>
                    <th width="1px;">From</th>
                    <th>To</th>
                    <th>Message</th>
                    <th>Room</th>
                    <th>Date</th>
                </tr>
                </tfoot>
                <tbody>
                <?php
                $SQL1 = CMS::$SQL->Query("SELECT * FROM chatlogs_room ORDER BY timestamp DESC LIMIT 1000");
                while ($SQL1R = $SQL1->fetch_object()) {
                    if($SQL1R->user_to_id != '0') {
                        $user_to_id = Users::Id2Name($SQL1R->user_to_id);
                    } else {
                        $user_to_id = 'Room';
                    }

                    if($SQL1R->room_id === '0')
                    {
                        $room_name = 'Unknown';
                    } else {
                        $room_name = CMS::$SQL->Query("SELECT `name` FROM `rooms` WHERE `id` = '$SQL1R->room_id'")->fetch_object()->name;
                    }

                    echo '
                         <tr>
                            <td>'.Users::Id2Name($SQL1R->user_from_id).'</td>
                            <td>'.$user_to_id.'</td>
                            <td>'.htmlspecialchars($SQL1R->message).'</td>
                            <td>'.$room_name.'</td>
                            <td>'.date('d F Y H:i', $SQL1R->timestamp).'</td>
                        </tr>
                        ';
                }
                ?>
                </tbody>
            </table>
        </div>
    </div>
</div>