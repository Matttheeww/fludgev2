<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">Banned users</li>
</ol>

<div class="container-fluid">
    <div class="card">
        <div class="card-body">

            <h2>Banned $Sitename(s)</h2>
            <hr />
            <table id="table" class="table table-striped table-bordered" width="100%" cellspacing="0">
                <thead>
                <tr>
                    <th width="1px;">Username</th>
                    <th>Banned By</th>
                    <th>Ban date</th>
                    <th>Expires on</th>
                    <th>Type</th>
                    <th>Reason</th>
                </tr>
                </thead>
                <tbody>
                <?php
                $SQL1 = CMS::$SQL->Query("SELECT * FROM bans ORDER BY timestamp DESC");
                while ($SQL1R = $SQL1->fetch_object()) {
                    echo '
                     <tr>
                        <td>'.Users::Id2Name($SQL1R->user_id).'</td>
                        <td>'.Users::Id2Name($SQL1R->user_staff_id).'</td>
                        <td>'.date('d F Y H:i', $SQL1R->timestamp).'</td>
                        <td>'.date('d F Y H:i', $SQL1R->ban_expire).'</td>
                        <td>'.htmlspecialchars($SQL1R->type).'</td>
                        <td>'.htmlspecialchars($SQL1R->ban_reason).'</td>
                    </tr>
                    ';
                }
                ?>
                </tbody>
            </table>
        </div>
    </div>
</div>