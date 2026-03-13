<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">ASE logs</li>
</ol>

<div class="container-fluid">
    <div class="card">
        <div class="card-body">
            <table id="table" class="table table-striped table-bordered" width="100%" style="overflow-x: scroll" cellspacing="0">
                <thead>
                <tr>
                    <th width="1px;">ID</th>
                    <th>Staff member</th>
                    <th>Information</th>
                    <th>Date</th>
                </tr>
                </thead>
                <tbody>
                <?php
                $SQL1 = CMS::$SQL->Query("SELECT * FROM ase_logs ORDER BY timestamp");
                while ($SQL1R = $SQL1->fetch_object()) {

                    if($SQL1R->user_id == '0')
                    {
                        $username = 'Console';
                    } else {
                        $username = Users::Id2Name($SQL1R->user_id);
                    }

                    echo '
                         <tr>
                            <td>'.$SQL1R->id.'</td>
                            <td>'.$username.'</td>
                            <td>'.htmlspecialchars($SQL1R->information).'</td>
                            <td>'.Site::Date($SQL1R->timestamp).'</td>
                        </tr>
                        ';
                }
                ?>
                </tbody>
            </table>
        </div>
    </div>
</div>