<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">Private chatlogs</li>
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
                    <th>Date</th>
                </tr>
                </thead>
                <tbody>
                <?php
                $SQL1 = CMS::$SQL->Query("SELECT * FROM chatlogs_private ORDER BY timestamp DESC LIMIT 1000");
                while ($SQL1R = $SQL1->fetch_object()) {
                    echo '
                         <tr>
                            <td>'.Users::Id2Name($SQL1R->user_from_id).'</td>
                            <td>'.Users::Id2Name($SQL1R->user_to_id).'</td>
                            <td>'.htmlspecialchars($SQL1R->message).'</td>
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